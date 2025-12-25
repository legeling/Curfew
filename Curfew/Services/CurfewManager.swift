//
//  CurfewManager.swift
//  Curfew
//
//  核心管理器 - 协调各服务并管理状态
//

import Foundation
import Combine
import UserNotifications
import ServiceManagement

class CurfewManager: ObservableObject {
    static let shared = CurfewManager()
    
    // MARK: - Enums
    
    enum CurfewDisplayStatus: Equatable {
        case paused
        case passed
        case countingDown(hours: Int, minutes: Int)
        case imminent
    }

    // MARK: - Published Properties
    
    @Published var displayStatus: CurfewDisplayStatus = .paused
    
    @Published var startAtLogin: Bool = SMAppService.mainApp.status == .enabled {
        didSet {
            guard oldValue != startAtLogin else { return }
            do {
                if startAtLogin {
                    if SMAppService.mainApp.status != .enabled {
                        try SMAppService.mainApp.register()
                    }
                } else {
                    if SMAppService.mainApp.status == .enabled {
                        try SMAppService.mainApp.unregister()
                    }
                }
            } catch {
                print("Failed to update start at login: \(error)")
                DispatchQueue.main.async {
                    self.startAtLogin = oldValue
                }
            }
        }
    }

    @Published var rule: CurfewRule {
        didSet {
            saveRule()
            if rule != oldValue {
                logService.log(.settingsChanged, message: "规则已更新")
                scheduleService.updateSchedule(rule: rule)
                notificationService.scheduleNotifications(rule: rule, state: dailyState)
                updateStatus()
            }
        }
    }
    
    @Published var dailyState: DailyState {
        didSet {
            saveDailyState()
        }
    }
    
    @Published var isEnabled: Bool {
        didSet {
            rule.isEnabled = isEnabled
            if isEnabled {
                logService.log(.enabled, message: "宵禁已启用")
                scheduleService.updateSchedule(rule: rule)
                notificationService.scheduleNotifications(rule: rule, state: dailyState)
            } else {
                logService.log(.disabled, message: "宵禁已暂停")
                scheduleService.cancelSchedule()
                notificationService.cancelAllNotifications()
            }
            updateStatus()
        }
    }
    
    @Published var timeUntilShutdown: TimeInterval = 0
    @Published var showWarningBubble: Bool = false
    
    // MARK: - Services
    
    let scheduleService: ScheduleService
    let notificationService: NotificationService
    let logService: LogService
    
    // MARK: - Private
    
    private var timer: Timer?
    private var cancellables = Set<AnyCancellable>()
    
    private let userDefaults = UserDefaults.standard
    private let ruleKey = "CurfewRule"
    private let stateKey = "DailyState"
    
    // MARK: - Initialization
    
    private init() {
        // 初始化服务
        self.logService = LogService()
        self.scheduleService = ScheduleService()
        self.notificationService = NotificationService()
        
        // 加载或创建规则
        let loadedRule: CurfewRule
        if let data = userDefaults.data(forKey: ruleKey),
           let savedRule = try? JSONDecoder().decode(CurfewRule.self, from: data) {
            loadedRule = savedRule
        } else {
            loadedRule = .default
        }
        self.rule = loadedRule
        
        // 加载或创建今日状态
        if let data = userDefaults.data(forKey: stateKey),
           let savedState = try? JSONDecoder().decode(DailyState.self, from: data),
           savedState.isToday() {
            self.dailyState = savedState
        } else {
            self.dailyState = .today()
        }
        
        self.isEnabled = loadedRule.isEnabled
        
        // 设置计划
        if isEnabled {
            scheduleService.updateSchedule(rule: rule)
            notificationService.scheduleNotifications(rule: rule, state: dailyState)
        }
        
        // 启动定时器更新状态
        startTimer()
        updateStatus()
        
        // 请求通知权限
        notificationService.requestAuthorization()
        
        // 监听关机回调
        scheduleService.onShutdownTriggered = { [weak self] in
            self?.handleShutdown()
        }
    }
    
    // MARK: - Public Methods
    
    func requestGrace() -> Bool {
        guard dailyState.canUseGrace(rule: rule) else {
            return false
        }
        
        dailyState.graceUsed += 1
        
        let currentShutdown = dailyState.effectiveShutdownTime ?? rule.todayShutdownDate()
        let newShutdown = currentShutdown.addingTimeInterval(TimeInterval(rule.graceMinutes * 60))
        dailyState.effectiveShutdownTime = newShutdown
        
        scheduleService.updateSchedule(rule: rule, delayedShutdownTime: newShutdown)
        
        logService.log(.graceUsed, message: "延迟 \(rule.graceMinutes) 分钟")
        
        updateStatus()
        return true
    }
    
    func canUseGrace() -> Bool {
        return dailyState.canUseGrace(rule: rule)
    }
    
    func getLogs() -> [LogEntry] {
        return logService.getRecentLogs()
    }
    
    func clearLogs() {
        logService.clearLogs()
    }
    
    // MARK: - Private Methods
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.updateStatus()
        }
    }
    
    private func updateStatus() {
        guard isEnabled else {
            displayStatus = .paused
            timeUntilShutdown = 0
            return
        }
        
        let now = Date()
        let shutdownTime = dailyState.effectiveShutdownTime ?? rule.todayShutdownDate()
        
        if shutdownTime < now {
            displayStatus = .passed
            timeUntilShutdown = 0
        } else {
            timeUntilShutdown = shutdownTime.timeIntervalSince(now)
            let hours = Int(timeUntilShutdown) / 3600
            let minutes = (Int(timeUntilShutdown) % 3600) / 60
            
            if hours > 0 || minutes > 0 {
                displayStatus = .countingDown(hours: hours, minutes: minutes)
            } else {
                displayStatus = .imminent
            }
            
            // Show warning bubble if within 5 minutes (300 seconds)
            if timeUntilShutdown <= 300 && timeUntilShutdown > 0 {
                if !showWarningBubble {
                    showWarningBubble = true
                }
            } else {
                if showWarningBubble {
                    showWarningBubble = false
                }
            }
        }
    }
    
    private func handleShutdown() {
        dailyState.actualShutdownTime = Date()
        logService.log(.shutdown, message: "执行关机")
        scheduleService.scheduleWake(at: rule.tomorrowWakeDate())
    }
    
    private func saveRule() {
        if let data = try? JSONEncoder().encode(rule) {
            userDefaults.set(data, forKey: ruleKey)
        }
    }
    
    private func saveDailyState() {
        if let data = try? JSONEncoder().encode(dailyState) {
            userDefaults.set(data, forKey: stateKey)
        }
    }
    
    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
}
