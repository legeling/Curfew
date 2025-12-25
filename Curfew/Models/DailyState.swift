//
//  DailyState.swift
//  Curfew
//
//  每日状态数据模型
//

import Foundation

struct DailyState: Codable, Equatable {
    /// 日期 (仅年月日)
    var date: Date
    
    /// 已使用的宽限次数
    var graceUsed: Int
    
    /// 实际关机时间 (如果发生)
    var actualShutdownTime: Date?
    
    /// 当前规则下的有效关机时间 (可能因宽限延迟)
    var effectiveShutdownTime: Date?
    
    /// 创建今日状态
    static func today() -> DailyState {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        return DailyState(
            date: today,
            graceUsed: 0,
            actualShutdownTime: nil,
            effectiveShutdownTime: nil
        )
    }
    
    /// 判断是否为今日
    func isToday() -> Bool {
        let calendar = Calendar.current
        return calendar.isDateInToday(date)
    }
    
    /// 是否还可以使用宽限
    func canUseGrace(rule: CurfewRule) -> Bool {
        return graceUsed < rule.graceLimit
    }
}

/// 日志记录条目
struct LogEntry: Codable, Identifiable {
    var id = UUID()
    var timestamp: Date
    var eventType: EventType
    var message: String
    
    enum EventType: String, Codable {
        case graceUsed = "grace_used"      // 使用宽限
        case shutdown = "shutdown"          // 关机
        case wake = "wake"                  // 唤醒
        case reminder = "reminder"          // 提醒发送
        case settingsChanged = "settings"   // 设置变更
        case enabled = "enabled"            // 启用
        case disabled = "disabled"          // 禁用
    }
    
    var eventIcon: String {
        switch eventType {
        case .graceUsed: return "⏰"
        case .shutdown: return "🌙"
        case .wake: return "☀️"
        case .reminder: return "🔔"
        case .settingsChanged: return "⚙️"
        case .enabled: return "✅"
        case .disabled: return "⏸️"
        }
    }
}
