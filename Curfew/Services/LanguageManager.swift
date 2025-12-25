//
//  LanguageManager.swift
//  Curfew
//
//  语言管理器 - 处理应用内语言切换
//

import SwiftUI

class LanguageManager: ObservableObject {
    static let shared = LanguageManager()
    
    @AppStorage("selectedLanguage") var languageCode: String = ""
    
    var currentLocale: Locale {
        if languageCode.isEmpty {
            let sys = Locale.current.identifier
            if sys.hasPrefix("zh") {
                return Locale(identifier: "zh-Hans")
            } else {
                return Locale(identifier: "en")
            }
        }
        return Locale(identifier: languageCode)
    }
    
    @Published var uuid = UUID()
    @Published var bundle: Bundle = .main
    
    init() {
        if languageCode.isEmpty {
            let sys = Locale.current.identifier
            if sys.hasPrefix("zh") {
                languageCode = "zh-Hans"
            } else {
                languageCode = "en"
            }
        }
        updateBundle()
    }
    
    func setLanguage(_ code: String) {
        languageCode = code
        // 更新系统偏好（保留作为备份）
        UserDefaults.standard.set([code], forKey: "AppleLanguages")
        UserDefaults.standard.synchronize()
        
        // 立即更新内存中的 Bundle
        updateBundle()
        
        // 触发视图更新
        uuid = UUID()
    }
    
    private func updateBundle() {
        // 尝试找到对应语言的 .lproj 路径
        if let path = Bundle.module.path(forResource: languageCode, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            self.bundle = bundle
        } else if let path = Bundle.main.path(forResource: languageCode, ofType: "lproj"),
                  let bundle = Bundle(path: path) {
             // 兼容非 SPM 环境
            self.bundle = bundle
        } else {
            // 回退到英语
            if let path = Bundle.module.path(forResource: "en", ofType: "lproj"),
               let bundle = Bundle(path: path) {
                self.bundle = bundle
            } else {
                self.bundle = .main
            }
        }
    }
    
    /// 获取当前显示的语言名称
    func currentLanguageDisplayName() -> String {
        switch languageCode {
        case "en": return "English"
        case "zh-Hans": return "简体中文"
        default: return "English"
        }
    }
    
    /// 可用语言列表
    let availableLanguages = [
        ("en", "English"),
        ("zh-Hans", "简体中文")
    ]
}

/// 全局本地化辅助函数 (用于即时切换)
/// 使用方式: Text(L("Key"))
func L(_ key: String) -> String {
    return LanguageManager.shared.bundle.localizedString(forKey: key, value: nil, table: nil)
}
