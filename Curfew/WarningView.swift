//
//  WarningView.swift
//  Curfew
//
//  Shutdown Warning Bubble
//

import SwiftUI

struct WarningView: View {
    @EnvironmentObject var curfewManager: CurfewManager
    
    // 获取今日文案
    private let quote = QuoteService.shared.getTodayQuote()
    
    var body: some View {
        VStack(spacing: 16) {
            // 每日一句
            Text(quote)
                .font(.system(.body, design: .serif))
                .italic()
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
                .fixedSize(horizontal: false, vertical: true)
            
            Divider()
            
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 40)) // 稍微调小一点以免太大
                .foregroundColor(.yellow)
            
            VStack(spacing: 4) {
                Text(L("Shutdown Imminent"))
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(L("Device will shutdown soon"))
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            
            if case .countingDown(let h, let m) = curfewManager.displayStatus {
                 // Even if imminent, we might still have seconds but status only tracks minutes
                 // Let's use timeUntilShutdown for precision if possible, standardizing on displayStatus
                 // displayStatus is updated every second in Manager.
                 // Actually manager only has minutes resolution in enum if hours/min > 0
                 // If less than 1 min, it shows imminent.
                 if curfewManager.rule.graceLimit > curfewManager.dailyState.graceUsed {
                     Button(action: {
                         _ = curfewManager.requestGrace()
                         // requesting grace should naturally update status and hide bubble
                     }) {
                         Text(L("Emergency Grace") + " (+15m)")
                     }
                     .buttonStyle(.borderedProminent)
                     .tint(.orange)
                 }
            } else if case .imminent = curfewManager.displayStatus {
                Text(L("Saving work..."))
                    .font(.caption)
                    .padding(.top, 4)
            }
        }
        .padding(24)
        .frame(width: 320) // Match window width
        .background(
            Material.ultraThin
        )
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.3), radius: 15, x: 0, y: 5) // Stronger shadow for floating effect
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.2), lineWidth: 1)
        )
    }
}
