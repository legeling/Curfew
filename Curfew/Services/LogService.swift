//
//  LogService.swift
//  Curfew
//
//  日志服务 - 记录所有事件用于审计
//

import Foundation

class LogService {
    
    // MARK: - Private Properties
    
    private var logs: [LogEntry] = []
    private let maxLogCount = 100
    private let logsKey = "CurfewLogs"
    private let userDefaults = UserDefaults.standard
    
    // MARK: - Initialization
    
    init() {
        loadLogs()
    }
    
    // MARK: - Public Methods
    
    /// 记录日志
    func log(_ eventType: LogEntry.EventType, message: String) {
        let entry = LogEntry(
            timestamp: Date(),
            eventType: eventType,
            message: message
        )
        
        logs.insert(entry, at: 0)
        
        // 限制日志数量
        if logs.count > maxLogCount {
            logs = Array(logs.prefix(maxLogCount))
        }
        
        saveLogs()
        
        // 同时打印到控制台
        print("[\(entry.eventIcon)] \(formatDate(entry.timestamp)) - \(message)")
    }
    
    /// 获取最近的日志
    func getRecentLogs(count: Int = 50) -> [LogEntry] {
        return Array(logs.prefix(count))
    }
    
    /// 获取今日日志
    func getTodayLogs() -> [LogEntry] {
        let calendar = Calendar.current
        return logs.filter { calendar.isDateInToday($0.timestamp) }
    }
    
    /// 清除所有日志
    func clearLogs() {
        logs.removeAll()
        saveLogs()
    }
    
    // MARK: - Private Methods
    
    private func loadLogs() {
        if let data = userDefaults.data(forKey: logsKey),
           let savedLogs = try? JSONDecoder().decode([LogEntry].self, from: data) {
            self.logs = savedLogs
        }
    }
    
    private func saveLogs() {
        if let data = try? JSONEncoder().encode(logs) {
            userDefaults.set(data, forKey: logsKey)
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM-dd HH:mm:ss"
        return formatter.string(from: date)
    }
}
