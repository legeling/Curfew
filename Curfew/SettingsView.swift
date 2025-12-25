//
//  SettingsView.swift
//  Curfew
//
//  设置视图 - 本地化与多语言切换
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var curfewManager: CurfewManager
    @StateObject private var languageManager = LanguageManager.shared
    
    @State private var shutdownHour: Int = 23
    @State private var shutdownMinute: Int = 30
    @State private var wakeHour: Int = 10
    @State private var wakeMinute: Int = 0
    @State private var reminderHour: Int = 22
    @State private var reminderMinute: Int = 30
    @State private var graceMinutes: Int = 15
    @State private var graceLimit: Int = 1
    
    var body: some View {
        TabView {
            settingsTab
                .tabItem {
                    Label(L("Settings"), systemImage: "gearshape")
                }
            
            aboutTab
                .tabItem {
                    Label(L("About"), systemImage: "info.circle")
                }
        }
        .frame(width: 450, height: 480)
        .onAppear {
            loadSettings()
        }
        .id(languageManager.uuid) // 强制刷新
    }
    
    // MARK: - Settings Tab
    
    private var settingsTab: some View {
        VStack(spacing: 0) {
            VStack(spacing: 12) {
                timeRulesSection
                functionSettingsSection
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            
            // Save Button
            Button(action: saveSettings) {
                Text(L("Save Settings"))
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(20)
        }
    }
    
    // MARK: - Subviews
    
    private var timeRulesSection: some View {
        VStack(spacing: 0) {
            SectionHeader(title: "Time Rule")
            
            SettingTimeRow(
                icon: "moon.fill",
                iconColor: .accentColor,
                title: "Shutdown Time",
                hour: $shutdownHour,
                minute: $shutdownMinute
            )
            
            Divider().padding(.leading, 52)
            
            SettingTimeRow(
                icon: "sun.max.fill",
                iconColor: .accentColor,
                title: "Wake Time",
                hour: $wakeHour,
                minute: $wakeMinute
            )
            
            Divider().padding(.leading, 52)
            
            SettingTimeRow(
                icon: "bell.fill",
                iconColor: .accentColor,
                title: "Bedtime Reminder",
                hour: $reminderHour,
                minute: $reminderMinute
            )
        }
        .background(Color(NSColor.controlBackgroundColor))
        .cornerRadius(10)
    }
    
    private var functionSettingsSection: some View {
        VStack(spacing: 0) {
            SectionHeader(title: "Function Settings")
            
            startAtLoginRow
            
            Divider().padding(.leading, 52)
            
            languageRow
            
            Divider().padding(.leading, 52)
            
            dailyLimitRow
        }
        .background(Color(NSColor.controlBackgroundColor))
        .cornerRadius(10)
    }
    
    private var startAtLoginRow: some View {
        HStack {
            Image(systemName: "power.circle.fill")
                .font(.title2)
                .foregroundColor(.accentColor)
                .frame(width: 32)
            Text(L("Start at Login"))
            Spacer()
            Toggle("", isOn: $curfewManager.startAtLogin)
                .toggleStyle(.switch)
                .labelsHidden()
        }
        .padding()
    }
    
    private var languageRow: some View {
        HStack {
            Image(systemName: "globe")
                .font(.title2)
                .foregroundColor(.accentColor)
                .frame(width: 32)
            Text(L("Language"))
            Spacer()
            languageMenu
                .frame(width: 120)
        }
        .padding()
    }
    
    private var languageMenu: some View {
        Menu {
            ForEach(languageManager.availableLanguages, id: \.0) { code, name in
                Button(action: {
                    languageManager.setLanguage(code)
                }) {
                    HStack {
                        Text(name)
                        if isSelectedLanguage(code) {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            Text(languageManager.currentLanguageDisplayName())
        }
        .menuStyle(.borderedButton)
    }
    
    private func isSelectedLanguage(_ code: String) -> Bool {
        return code == languageManager.languageCode
    }
    
    private var dailyLimitRow: some View {
        HStack {
            Image(systemName: "number.circle.fill")
                .font(.title2)
                .foregroundColor(.accentColor)
                .frame(width: 32)
            Text(L("Daily Limit"))
            Spacer()
            Picker("", selection: $graceLimit) {
                ForEach(0...5, id: \.self) { count in
                    Text("\(count) " + L("times")).tag(count)
                }
            }
            .pickerStyle(.menu)
            .frame(width: 80)
        }
        .padding()
    }
    
    // MARK: - About Tab
    
    private var aboutTab: some View {
        VStack(spacing: 16) {
            Spacer()
            
            Image(systemName: "bed.double.fill")
                .font(.system(size: 48))
                .foregroundColor(.accentColor)
            
            VStack(spacing: 4) {
                Text(L("Curfew")) // "Curfew"
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(L("Sleep Well"))
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
            
            Text(L("v1.0.0"))
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text(L("Engineering your sleep schedule\nReplenishing your willpower"))
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.top, 8)
                .padding(.horizontal)
            
            Spacer()
            
            // Links
            HStack(spacing: 20) {
                Link(destination: URL(string: "https://github.com/legeling/curfew")!) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left.forwardslash.chevron.right")
                        Text(L("Source Code"))
                    }
                }
                
                Link(destination: URL(string: "https://github.com/legeling/curfew/issues")!) {
                    HStack(spacing: 4) {
                        Image(systemName: "ant.fill")
                        Text(L("Report Issue"))
                    }
                }
            }
            .font(.caption)
            .buttonStyle(.link)
            
            VStack(spacing: 4) {
                Text(L("Designed by legeling"))
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                let yearString = String(format: "%d", Calendar.current.component(.year, from: Date()))
                Text("\(L("Copyright")) © \(yearString) · GNU AGPL v3.0")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding(.bottom, 20)
        }
    }
    
    // MARK: - Methods
    
    private func loadSettings() {
        shutdownHour = curfewManager.rule.shutdownHour
        shutdownMinute = curfewManager.rule.shutdownMinute
        wakeHour = curfewManager.rule.wakeHour
        wakeMinute = curfewManager.rule.wakeMinute
        reminderHour = curfewManager.rule.reminderHour
        reminderMinute = curfewManager.rule.reminderMinute
        graceMinutes = curfewManager.rule.graceMinutes
        graceLimit = curfewManager.rule.graceLimit
    }
    
    private func saveSettings() {
        curfewManager.rule = CurfewRule(
            shutdownHour: shutdownHour,
            shutdownMinute: shutdownMinute,
            wakeHour: wakeHour,
            wakeMinute: wakeMinute,
            reminderHour: reminderHour,
            reminderMinute: reminderMinute,
            graceLimit: graceLimit,
            graceMinutes: graceMinutes,
            isEnabled: curfewManager.isEnabled
        )
    }
}

// MARK: - Section Header

struct SectionHeader: View {
    let title: String // Key
    
    var body: some View {
        HStack {
            Text(L(title))
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.secondary)
                .textCase(.uppercase)
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 4)
    }
}

// MARK: - Setting Time Row

struct SettingTimeRow: View {
    let icon: String
    let iconColor: Color
    let title: String // Key
    @Binding var hour: Int
    @Binding var minute: Int
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(iconColor)
                .frame(width: 32)
            
            Text(L(title))
            
            Spacer()
            
            HStack(spacing: 4) {
                Picker("", selection: $hour) {
                    ForEach(0..<24, id: \.self) { h in
                        Text(String(format: "%02d", h)).tag(h)
                    }
                }
                .pickerStyle(.menu)
                .labelsHidden()
                .frame(width: 60)
                
                Text(":")
                    .foregroundColor(.secondary)
                
                Picker("", selection: $minute) {
                    ForEach([0, 15, 30, 45], id: \.self) { m in
                        Text(String(format: "%02d", m)).tag(m)
                    }
                }
                .pickerStyle(.menu)
                .labelsHidden()
                .frame(width: 60)
            }
        }
        .padding()
    }
}
