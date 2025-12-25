<h1 align="center">🛏️ Curfew（宵禁）</h1>

<p align="center">
  <strong>用工程手段替代意志消耗，帮助您建立稳定作息节律。</strong>
</p>

<p align="center">
  <a href="https://github.com/legeling/curfew/actions/workflows/ci.yml">
    <img src="https://github.com/legeling/curfew/actions/workflows/ci.yml/badge.svg" alt="CI 状态">
  </a>
  <a href="https://github.com/legeling/curfew/releases/latest">
    <img src="https://img.shields.io/github/v/release/legeling/curfew?color=blue" alt="最新版本">
  </a>
  <a href="https://github.com/legeling/curfew/blob/main/LICENSE">
    <img src="https://img.shields.io/github/license/legeling/curfew" alt="许可证">
  </a>
  <img src="https://img.shields.io/badge/平台-macOS%2013%2B-lightgrey" alt="平台">
  <img src="https://img.shields.io/badge/swift-5.9-orange" alt="Swift">
</p>

<p align="center">
  <a href="README.md">English</a> •
  <a href="#features">功能特性</a> •
  <a href="#installation">安装方式</a> •
  <a href="#usage">使用说明</a> •
  <a href="#contributing">贡献指南</a>
</p>

---

**Curfew（宵禁）** 是一款 macOS 菜单栏应用，通过强制执行系统关机和唤醒时间，帮助您建立健康的作息规律。与其消耗意志力对抗熬夜冲动，不如让工程手段为你代劳！

<!--
<p align="center">
  <img src="docs/screenshot.png" alt="Curfew 截图" width="600">
</p>
-->

<a id="features"></a>

## ✨ 功能特性

| 功能            | 描述                               |
| --------------- | ---------------------------------- |
| 🌙 **定时关机** | 在设定的睡眠时间自动关闭 Mac       |
| ☀️ **定时唤醒** | 使用原生 `pmset` 自动唤醒 Mac      |
| ⏰ **睡前提醒** | 关机前发送通知，让您有时间保存工作 |
| 🔄 **紧急宽限** | 需要多 15 分钟？使用每日宽限额度   |
| 🚀 **开机自启** | 设置后无需操心——静默运行在菜单栏   |
| 🌍 **多语言**   | 支持中英文切换（即时生效！）       |
| 🎨 **原生设计** | 使用 SwiftUI 构建，完美融入 macOS  |

<a id="installation"></a>

## 📦 安装方式

### 下载安装（推荐）

1. 前往 [Releases](https://github.com/legeling/curfew/releases/latest) 页面
2. 下载最新的 `Curfew-x.x.x-macOS.dmg`
3. 打开 DMG 并将 **Curfew** 拖入"应用程序"文件夹
4. 从"应用程序"启动

### 源码构建

```bash
# 克隆仓库
git clone git@github.com:legeling/Curfew.git
cd Curfew

# 构建 Release 版本
swift build -c release

# 创建 App Bundle（可选）
mkdir -p Curfew.app/Contents/MacOS
cp .build/release/Curfew Curfew.app/Contents/MacOS/

# 运行
open Curfew.app
```

<a id="usage"></a>

## 🚀 使用说明

1. **启动 Curfew** — 菜单栏出现床铺图标（🛏️）
2. **点击图标** — 查看睡眠计划和当前状态
3. **打开设置** — 配置关机时间、唤醒时间和其他选项
4. **启用"开机自启动"** — 确保每天自动运行

### 菜单栏界面

- **开关切换**：启用/禁用宵禁保护
- **倒计时**：显示距离关机的剩余时间
- **紧急宽限**：延迟关机 15 分钟（每日次数有限）
- **查看日志**：查看活动历史记录

## 📊 星标趋势

<a href="https://star-history.com/#legeling/curfew&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=legeling/curfew&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=legeling/curfew&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=legeling/curfew&type=Date" />
 </picture>
</a>

## 🛠️ 技术栈

- **语言**：Swift 5.9
- **UI 框架**：SwiftUI
- **平台**：macOS 13+（Ventura 及更高版本）
- **架构**：菜单栏应用 + 后台服务

<a id="contributing"></a>

## 🤝 贡献指南

欢迎贡献代码！请随时提交 Pull Request。对于重大更改，请先创建 Issue 讨论您的想法。

详细指南请参阅 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 📄 许可证

本项目采用 GNU Affero General Public License v3.0 许可证 - 详见 [LICENSE](LICENSE) 文件。

## 🙏 致谢

- 灵感来源于对健康睡眠习惯的追求
- 使用 SwiftUI 用 ❤️ 构建

---

<p align="center">
  Designed by <strong>legeling</strong> · <a href="https://github.com/legeling/curfew/issues">报告 Bug</a> · <a href="https://github.com/legeling/curfew/issues">功能建议</a>
</p>
