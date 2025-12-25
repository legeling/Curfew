//
//  NotificationService.swift
//  Curfew
//
//  通知服务 - 管理睡前提醒和倒计时警告
//

import Foundation
import UserNotifications

class NotificationService: NSObject {
    
    // MARK: - Shared Instance
    
    static var shared: NotificationService?
    
    // MARK: - Notification Identifiers
    
    private enum NotificationID {
        static let reminder = "curfew.reminder"
        static let warning = "curfew.warning"
        static let countdown = "curfew.countdown"
    }
    
    // MARK: - Initialization
    
    override init() {
        super.init()
        NotificationService.shared = self
        UNUserNotificationCenter.current().delegate = self
    }
    
    // MARK: - Authorization
    
    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                print("✅ Notification permission granted")
            } else if let error = error {
                print("❌ Notification permission error: \(error)")
            }
        }
    }
    
    // MARK: - Schedule Notifications
    
    func scheduleNotifications(rule: CurfewRule, state: DailyState) {
        guard rule.isEnabled else {
            cancelAllNotifications()
            return
        }
        
        // 取消所有现有通知
        cancelAllNotifications()
        
        // 调度睡前提醒
        scheduleReminderNotification(rule: rule)
        
        // 调度关机警告 (关机前2分钟)
        scheduleWarningNotification(rule: rule, state: state)
    }
    
    func cancelAllNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
    
    // MARK: - Immediate Notifications
    
    func sendWarningNotification() {
        let content = UNMutableNotificationContent()
        content.title = "⚠️ 即将关机"
        content.body = "您的设备将在 2 分钟后关机。请保存工作！"
        content.sound = .default
        content.interruptionLevel = .critical
        
        let request = UNNotificationRequest(
            identifier: NotificationID.countdown,
            content: content,
            trigger: nil // 立即发送
        )
        
        UNUserNotificationCenter.current().add(request)
    }
    
    // MARK: - Private Methods
    
    private func scheduleReminderNotification(rule: CurfewRule) {
        let content = UNMutableNotificationContent()
        content.title = "🌙 睡前提醒"
        content.body = "距离宵禁还有 \(rule.shutdownHour * 60 + rule.shutdownMinute - rule.reminderHour * 60 - rule.reminderMinute) 分钟，请准备休息。"
        content.sound = .default
        content.categoryIdentifier = "CURFEW_REMINDER"
        
        // 创建日历触发器
        var dateComponents = DateComponents()
        dateComponents.hour = rule.reminderHour
        dateComponents.minute = rule.reminderMinute
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        
        let request = UNNotificationRequest(
            identifier: NotificationID.reminder,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("❌ Failed to schedule reminder: \(error)")
            } else {
                print("✅ Reminder scheduled for \(rule.reminderTimeString)")
            }
        }
    }
    
    private func scheduleWarningNotification(rule: CurfewRule, state: DailyState) {
        let shutdownTime = state.effectiveShutdownTime ?? rule.todayShutdownDate()
        let warningTime = shutdownTime.addingTimeInterval(-120) // 2分钟前
        
        // 如果警告时间已过，不调度
        guard warningTime > Date() else { return }
        
        let content = UNMutableNotificationContent()
        content.title = "⚠️ 宵禁警告"
        content.body = "您的设备将在 2 分钟后关机。请保存工作！"
        content.sound = UNNotificationSound.defaultCritical
        content.interruptionLevel = .critical
        content.categoryIdentifier = "CURFEW_WARNING"
        
        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: warningTime.timeIntervalSinceNow,
            repeats: false
        )
        
        let request = UNNotificationRequest(
            identifier: NotificationID.warning,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("❌ Failed to schedule warning: \(error)")
            } else {
                print("✅ Warning scheduled for 2 min before shutdown")
            }
        }
    }
}

// MARK: - UNUserNotificationCenterDelegate

extension NotificationService: UNUserNotificationCenterDelegate {
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        // 即使应用在前台也显示通知
        completionHandler([.banner, .sound, .badge])
    }
    
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        // 处理通知点击
        switch response.actionIdentifier {
        case UNNotificationDefaultActionIdentifier:
            // 用户点击了通知
            break
        default:
            break
        }
        completionHandler()
    }
}
