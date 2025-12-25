//
//  CurfewRule.swift
//  Curfew
//
//  核心规则数据模型
//

import Foundation

struct CurfewRule: Codable, Equatable {
    /// 关机时间 (小时:分钟)
    var shutdownHour: Int
    var shutdownMinute: Int
    
    /// 唤醒时间 (小时:分钟)
    var wakeHour: Int
    var wakeMinute: Int
    
    /// 提醒时间 (小时:分钟)
    var reminderHour: Int
    var reminderMinute: Int
    
    /// 每日宽限次数上限
    var graceLimit: Int
    
    /// 宽限分钟数
    var graceMinutes: Int
    
    /// 是否启用
    var isEnabled: Bool
    
    /// 默认规则
    static let `default` = CurfewRule(
        shutdownHour: 23,
        shutdownMinute: 30,
        wakeHour: 10,
        wakeMinute: 0,
        reminderHour: 22,
        reminderMinute: 30,
        graceLimit: 1,
        graceMinutes: 15,
        isEnabled: true
    )
    
    /// 格式化显示关机时间
    var shutdownTimeString: String {
        String(format: "%02d:%02d", shutdownHour, shutdownMinute)
    }
    
    /// 格式化显示唤醒时间
    var wakeTimeString: String {
        String(format: "%02d:%02d", wakeHour, wakeMinute)
    }
    
    /// 格式化显示提醒时间
    var reminderTimeString: String {
        String(format: "%02d:%02d", reminderHour, reminderMinute)
    }
    
    /// 获取今日关机时间
    func todayShutdownDate() -> Date {
        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month, .day], from: Date())
        components.hour = shutdownHour
        components.minute = shutdownMinute
        components.second = 0
        return calendar.date(from: components) ?? Date()
    }
    
    /// 获取今日提醒时间
    func todayReminderDate() -> Date {
        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month, .day], from: Date())
        components.hour = reminderHour
        components.minute = reminderMinute
        components.second = 0
        return calendar.date(from: components) ?? Date()
    }
    
    /// 获取明日唤醒时间
    func tomorrowWakeDate() -> Date {
        let calendar = Calendar.current
        guard let tomorrow = calendar.date(byAdding: .day, value: 1, to: Date()) else {
            return Date()
        }
        var components = calendar.dateComponents([.year, .month, .day], from: tomorrow)
        components.hour = wakeHour
        components.minute = wakeMinute
        components.second = 0
        return calendar.date(from: components) ?? Date()
    }
}
