//
//  ScheduleService.swift
//  Curfew
//
//  定时任务服务 - 管理关机和唤醒计划
//

import Foundation
import AppKit

class ScheduleService {
    
    // MARK: - Callbacks
    
    var onShutdownTriggered: (() -> Void)?
    
    // MARK: - Private Properties
    
    private var shutdownTimer: Timer?
    private var warningTimer: Timer?
    private var currentRule: CurfewRule?
    private var delayedShutdownTime: Date?
    private var lastScheduledWakeDate: Date?
    
    // MARK: - Public Methods
    
    /// 更新定时计划
    func updateSchedule(rule: CurfewRule, delayedShutdownTime: Date? = nil) {
        self.currentRule = rule
        self.delayedShutdownTime = delayedShutdownTime
        
        guard rule.isEnabled else {
            cancelSchedule()
            return
        }
        
        // 取消现有计划
        cancelSchedule()
        
        // 计算关机时间
        let shutdownTime = delayedShutdownTime ?? rule.todayShutdownDate()
        let now = Date()
        
        // 如果关机时间还没到，设置定时器
        if shutdownTime > now {
            let interval = shutdownTime.timeIntervalSince(now)
            
            // 设置关机定时器
            shutdownTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: false) { [weak self] _ in
                self?.executeShutdown()
            }
            
            // 如果距离关机超过2分钟，设置2分钟警告
            if interval > 120 {
                warningTimer = Timer.scheduledTimer(withTimeInterval: interval - 120, repeats: false) { [weak self] _ in
                    self?.showShutdownWarning()
                }
            }
        }
        
        // 从 UserDefaults 加载上次调度时间
        if lastScheduledWakeDate == nil {
            lastScheduledWakeDate = UserDefaults.standard.object(forKey: "LastScheduledWakeDate") as? Date
        }
        
        // 只在唤醒时间变化时设置唤醒（避免重复请求密码）
        let wakeDate = rule.tomorrowWakeDate()
        if lastScheduledWakeDate == nil || !Calendar.current.isDate(wakeDate, equalTo: lastScheduledWakeDate!, toGranularity: .minute) {
            scheduleWake(at: wakeDate)
            lastScheduledWakeDate = wakeDate
            UserDefaults.standard.set(wakeDate, forKey: "LastScheduledWakeDate")
        }
    }
    
    /// 取消所有计划
    func cancelSchedule() {
        shutdownTimer?.invalidate()
        shutdownTimer = nil
        warningTimer?.invalidate()
        warningTimer = nil
    }
    
    /// 设置唤醒时间
    func scheduleWake(at date: Date) {
        // 使用 pmset 命令设置唤醒
        // 格式: pmset schedule wake "MM/dd/yy HH:mm:ss"
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yy HH:mm:ss"
        let dateString = formatter.string(from: date)
        
        // 需要管理员权限，使用 AppleScript
        let script = """
        do shell script "pmset schedule wake '\(dateString)'" with administrator privileges
        """
        
        executeAppleScript(script) { success in
            if success {
                print("✅ Wake scheduled for \(dateString)")
            } else {
                print("❌ Failed to schedule wake")
            }
        }
    }
    
    // MARK: - Private Methods
    
    private func executeShutdown() {
        // 回调通知管理器
        onShutdownTriggered?()
        
        // 执行关机 - 使用 System Events 不需要密码
        let script = """
        tell application "System Events"
            shut down
        end tell
        """
        
        executeAppleScript(script) { success in
            if !success {
                print("❌ Shutdown via System Events failed")
            }
        }
    }
    
    private func showShutdownWarning() {
        // 通过通知中心发送2分钟警告
        NotificationService.shared?.sendWarningNotification()
    }
    
    private func executeAppleScript(_ source: String, completion: @escaping (Bool) -> Void) {
        DispatchQueue.global(qos: .userInitiated).async {
            var error: NSDictionary?
            if let script = NSAppleScript(source: source) {
                script.executeAndReturnError(&error)
                DispatchQueue.main.async {
                    completion(error == nil)
                }
            } else {
                DispatchQueue.main.async {
                    completion(false)
                }
            }
        }
    }
}
