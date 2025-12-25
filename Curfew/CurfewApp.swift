//
//  CurfewApp.swift
//  Curfew
//
//  Personal Time Governor - 个人时间治理应用
//

import SwiftUI

@main
struct CurfewApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var curfewManager = CurfewManager.shared
    
    @StateObject private var languageManager = LanguageManager.shared
    
    var body: some Scene {
        MenuBarExtra {
            MenuBarView(
                openSettingsAction: appDelegate.openSettingsWindow,
                openLogsAction: appDelegate.openLogsWindow
            )
            .environmentObject(curfewManager)
            .environment(\.locale, languageManager.currentLocale)
            .id(languageManager.uuid)
        } label: {
            Label("Curfew", systemImage: "bed.double.fill")
        }
        .menuBarExtraStyle(.window)
    }
    
    // Listen for warning bubble state changes
            .onChange(of: curfewManager.showWarningBubble) { show in
                appDelegate.toggleWarningWindow(show)
            }
    }
}

// MARK: - App Delegate

class AppDelegate: NSObject, NSApplicationDelegate {
    var settingsWindow: NSWindow?
    var logsWindow: NSWindow?
    var warningWindow: NSWindow?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        // 让应用作为菜单栏应用运行 (不在 Dock 显示)
        NSApp.setActivationPolicy(.accessory)
        
        // 首次启动自动打开设置
        let hasLaunched = UserDefaults.standard.bool(forKey: "hasLaunchedBefore")
        
        if !hasLaunched {
            UserDefaults.standard.set(true, forKey: "hasLaunchedBefore")
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.showWelcomeAlert()
            }
        }
    }
    
    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        // 点击 Dock 图标时打开设置
        openSettingsWindow()
        return true
    }
    
    func openSettingsWindow() {
        // 每次都重新创建窗口以确保使用最新的视图
        if settingsWindow != nil {
            settingsWindow?.close()
        }
        
        let settingsView = SettingsView()
            .environmentObject(CurfewManager.shared)
        
        settingsWindow = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 450, height: 480),
            styleMask: [.titled, .closable, .miniaturizable],
            backing: .buffered,
            defer: false
        )
        settingsWindow?.title = "Curfew - 睡个好觉"
        settingsWindow?.contentView = NSHostingView(rootView: settingsView)
        settingsWindow?.center()
        settingsWindow?.isReleasedWhenClosed = false
        
        settingsWindow?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
    
    func openLogsWindow() {
        if logsWindow != nil {
            logsWindow?.close()
        }
        
        // 使用 LogsView，需要注意它在 MenuBarView.swift 中定义
        let logsView = LogsView()
            .environmentObject(CurfewManager.shared)
        
        logsWindow = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 360, height: 440),
            styleMask: [.titled, .closable, .miniaturizable, .resizable], // 允许调整大小
            backing: .buffered,
            defer: false
        )
        logsWindow?.title = "事件日志"
        logsWindow?.contentView = NSHostingView(rootView: logsView)
        logsWindow?.center()
        logsWindow?.isReleasedWhenClosed = false
        
        logsWindow?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
    
    func toggleWarningWindow(_ show: Bool) {
        if show {
            if warningWindow == nil {
                let warningView = WarningView()
                    .environmentObject(CurfewManager.shared)
                
                let window = NSWindow(
                    contentRect: NSRect(x: 0, y: 0, width: 320, height: 320),
                    styleMask: [.borderless], // 无边框
                    backing: .buffered,
                    defer: false
                )
                window.isOpaque = false
                window.backgroundColor = .clear
                window.level = .floating // 置顶
                window.contentView = NSHostingView(rootView: warningView)
                window.center()
                window.isReleasedWhenClosed = false
                
                warningWindow = window
            }
            warningWindow?.makeKeyAndOrderFront(nil)
        } else {
            warningWindow?.close()
            warningWindow = nil
        }
    }
    
    private func showWelcomeAlert() {
        let alert = NSAlert()
        alert.messageText = "欢迎使用 睡个好觉 🌙"
        alert.informativeText = """
        “睡个好觉”会帮助您建立稳定的作息规律。
        
        • 菜单栏月亮图标：查看状态和使用宽限
        • 设置：配置关机和唤醒时间
        
        点击"打开设置"开始配置您的作息规则。
        """
        alert.alertStyle = .informational
        alert.addButton(withTitle: "打开设置")
        alert.addButton(withTitle: "稍后")
        
        let response = alert.runModal()
        if response == .alertFirstButtonReturn {
            openSettingsWindow()
        }
    }
}
