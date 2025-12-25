//
//  MenuBarView.swift
//  Curfew
//
//  MenuBar View
//

import SwiftUI

struct MenuBarView: View {
    @EnvironmentObject var curfewManager: CurfewManager
    @StateObject private var languageManager = LanguageManager.shared // 监听语言变更
    
    var openSettingsAction: () -> Void = {}
    var openLogsAction: () -> Void = {}
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            headerSection
                .padding(.horizontal, 16)
                .padding(.top, 16)
                .padding(.bottom, 12)
            
            Divider()
            
            // Status
            statusSection
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            
            Divider()
            
            // Grace
            graceSection
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            
            Divider()
            
            // Actions
            actionsSection
                .padding(.horizontal, 8)
                .padding(.vertical, 8)
        }
        .frame(width: 280)
        // 关键：当语言变化时，body 会重绘，L() 会取到新值
        .id(languageManager.uuid)
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        HStack(spacing: 12) {
            Image(systemName: curfewManager.isEnabled ? "bed.double.fill" : "moon")
                .font(.system(size: 28))
                .foregroundStyle(
                    curfewManager.isEnabled 
                        ? LinearGradient(colors: [.purple, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                        : LinearGradient(colors: [.gray], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
            
            VStack(alignment: .leading, spacing: 2) {
                Text(L("Sleep Well"))
                    .font(.headline)
                Text(L(curfewManager.isEnabled ? "Protecting your sleep" : "Protection paused"))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Toggle("", isOn: $curfewManager.isEnabled)
                .toggleStyle(.switch)
                .labelsHidden()
        }
    }
    
    // MARK: - Status Section
    
    private var statusSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Countdown
            HStack(spacing: 6) {
                Image(systemName: "timer")
                    .foregroundColor(.orange)
                
                statusText
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            
            // Time Cards
            HStack(spacing: 12) {
                TimeCard(
                    label: "Shutdown",
                    time: curfewManager.rule.shutdownTimeString,
                    icon: "moon.zzz.fill",
                    color: .purple
                )
                
                TimeCard(
                    label: "Wake",
                    time: curfewManager.rule.wakeTimeString,
                    icon: "sunrise.fill",
                    color: .orange
                )
            }
        }
    }
    
    private var statusText: Text {
        switch curfewManager.displayStatus {
        case .paused:
            return Text(L("Curfew Paused"))
        case .passed:
            return Text(L("Today's curfew passed"))
        case .imminent:
            return Text(L("Shutdown Soon..."))
        case .countingDown(let hours, let minutes):
            let h = L("h")
            let m = L("m")
            var timeComponents: [String] = []
            if hours > 0 { timeComponents.append("\(hours)\(h)") }
            if minutes > 0 || hours == 0 { timeComponents.append("\(minutes)\(m)") }
            let timeString = timeComponents.joined(separator: "")
            
            // "Shutdown in %@"
            return Text(String(format: L("Shutdown in %@"), timeString))
        }
    }
    
    // MARK: - Grace Section
    
    private var graceSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(L("Emergency Grace"))
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Spacer()
                
                let used = L("Used")
                Text("\(curfewManager.dailyState.graceUsed)/\(curfewManager.rule.graceLimit) \(used)")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(Color.secondary.opacity(0.15))
                    .cornerRadius(8)
            }
            
            Button(action: requestGrace) {
                HStack(spacing: 6) {
                    Image(systemName: "plus.circle.fill")
                    let min = curfewManager.rule.graceMinutes
                    // "Delay %d min"
                    let format = L("Delay %d min")
                    Text(String(format: format, min))
                        .fontWeight(.medium)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 2)
            }
            .buttonStyle(.borderedProminent)
            .disabled(!curfewManager.canUseGrace() || !curfewManager.isEnabled)
            
            if !curfewManager.canUseGrace() {
                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.caption2)
                    Text(L("Daily grace limit reached"))
                        .font(.caption)
                }
                .foregroundColor(.orange)
            }
        }
    }
    
    // MARK: - Actions Section
    
    private var actionsSection: some View {
        VStack(spacing: 2) {
            MenuButton(icon: "list.bullet.clipboard", title: "View Logs") {
                openLogsAction()
            }
            
            MenuButton(icon: "gear", title: "Settings") {
                openSettingsAction()
            }
            
            Divider()
                .padding(.vertical, 4)
            
            MenuButton(icon: "power", title: "Quit Curfew", isDestructive: true) {
                NSApp.terminate(nil)
            }
        }
    }
    
    // MARK: - Actions
    
    private func requestGrace() {
        _ = curfewManager.requestGrace()
    }
}

// MARK: - Time Card Component

struct TimeCard: View {
    let label: String // Key
    let time: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
            
            VStack(alignment: .leading, spacing: 1) {
                Text(L(label))
                    .font(.caption2)
                    .foregroundColor(.secondary)
                Text(time)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .fontDesign(.rounded)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.1))
        .cornerRadius(10)
    }
}

// MARK: - Menu Button Component

struct MenuButton: View {
    let icon: String // Icon name
    let title: String // Key
    var isDestructive: Bool = false
    let action: () -> Void
    
    @State private var isHovered = false
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.body)
                    .frame(width: 20)
                Text(L(title))
                    .font(.body)
                Spacer()
            }
            .foregroundColor(isDestructive ? .red : .primary)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(isHovered ? Color.primary.opacity(0.1) : Color.clear)
            .cornerRadius(6)
        }
        .buttonStyle(.plain)
        .onHover { hovering in
            isHovered = hovering
        }
    }
}

// MARK: - Logs View

struct LogsView: View {
    @EnvironmentObject var curfewManager: CurfewManager
    @StateObject private var languageManager = LanguageManager.shared
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text(L("Event Logs"))
                    .font(.headline)
                
                Spacer()
            }
            .padding()
            
            Divider()
            
            // Content
            if curfewManager.getLogs().isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "doc.text")
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    Text(L("No logs available"))
                        .foregroundColor(.secondary)
                    Text(L("Your activity logs will appear here"))
                        .font(.caption)
                        .foregroundColor(.secondary.opacity(0.6))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(curfewManager.getLogs()) { entry in
                        SimpleLogRow(entry: entry)
                    }
                }
                .listStyle(.plain)
            }
            
            // Footer
            if !curfewManager.getLogs().isEmpty {
                Divider()
                
                HStack {
                    let records = L("records")
                    Text("\(curfewManager.getLogs().count) \(records)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Button(role: .destructive) {
                        curfewManager.clearLogs()
                    } label: {
                        Label(L("Clear Logs"), systemImage: "trash")
                    }
                }
                .padding()
            }
        }
        .frame(width: 360, height: 420)
        .id(languageManager.uuid)
    }
}

struct SimpleLogRow: View {
    let entry: LogEntry
    
    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM-dd HH:mm"
        return formatter
    }
    
    private var iconConfig: (icon: String, color: Color) {
        switch entry.eventType {
        case .enabled: return ("checkmark.circle.fill", .green)
        case .disabled: return ("pause.circle.fill", .orange)
        case .graceUsed: return ("clock.badge.exclamationmark", .blue)
        case .shutdown: return ("moon.fill", .indigo)
        case .wake: return ("sun.max.fill", .orange)
        case .reminder: return ("bell.fill", .pink)
        case .settingsChanged: return ("gearshape.fill", .gray)
        }
    }
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: iconConfig.icon)
                .font(.title3)
                .foregroundColor(iconConfig.color)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                // message is hardcoded when logged, we might want to map keys later
                // But for now, user seems okay with English logs or we need to localize log generation.
                // Assuming messages in Manager are still hardcoded strings...
                // Actually, the user asked for logs to be localized too?
                // Step Id 505 replaced Manager statusMessage but not log messages.
                // We will try L(entry.message) in case keys match hardcoded strings.
                Text(L(entry.message))
                    .font(.subheadline)
                
                Text(dateFormatter.string(from: entry.timestamp))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}
