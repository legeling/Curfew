<h1 align="center">🛏️ Curfew</h1>

<p align="center">
  <strong>Engineering your sleep schedule. Replenishing your willpower.</strong>
</p>

<p align="center">
  <a href="https://github.com/legeling/curfew/actions/workflows/ci.yml">
    <img src="https://github.com/legeling/curfew/actions/workflows/ci.yml/badge.svg" alt="CI Status">
  </a>
  <a href="https://github.com/legeling/curfew/releases/latest">
    <img src="https://img.shields.io/github/v/release/legeling/curfew?color=blue" alt="Latest Release">
  </a>
  <a href="https://github.com/legeling/curfew/blob/main/LICENSE">
    <img src="https://img.shields.io/github/license/legeling/curfew" alt="License">
  </a>
  <img src="https://img.shields.io/badge/platform-macOS%2013%2B-lightgrey" alt="Platform">
  <img src="https://img.shields.io/badge/swift-5.9-orange" alt="Swift">
</p>

<p align="center">
  <a href="README_CN.md">中文文档</a> •
  <a href="#features">Features</a> •
  <a href="#installation">Installation</a> •
  <a href="#usage">Usage</a> •
  <a href="#contributing">Contributing</a>
</p>

---

**Curfew** is a macOS menu bar application designed to help you maintain a healthy sleep schedule by enforcing system shutdowns and wake-up times. Instead of relying on willpower, let engineering do the heavy lifting!

<!--
<p align="center">
  <img src="docs/screenshot.png" alt="Curfew Screenshot" width="600">
</p>
-->

<a id="features"></a>

## ✨ Features

| Feature                   | Description                                                 |
| ------------------------- | ----------------------------------------------------------- |
| 🌙 **Automated Shutdown** | Automatically shuts down your Mac at your scheduled bedtime |
| ☀️ **Wake Up Schedule**   | Automatically wakes up your Mac using native `pmset`        |
| ⏰ **Bedtime Reminder**   | Get notified before shutdown so you can wrap up             |
| 🔄 **Emergency Grace**    | Need 15 more minutes? Use your daily grace period           |
| 🚀 **Start at Login**     | Set it and forget it — runs silently in menu bar            |
| 🌍 **Multi-language**     | Supports English and Simplified Chinese (instant switch!)   |
| 🎨 **Native Design**      | Built with SwiftUI for a seamless macOS experience          |

<a id="installation"></a>

## 📦 Installation

### Download (Recommended)

1. Go to the [Releases](https://github.com/legeling/curfew/releases/latest) page
2. Download the latest `Curfew-x.x.x-macOS.dmg`
3. Open the DMG and drag **Curfew** to your Applications folder
4. Launch from Applications

### Build from Source

```bash
# Clone the repository
git clone git@github.com:legeling/Curfew.git
cd Curfew

# Build release version
swift build -c release

# Create app bundle (optional)
mkdir -p Curfew.app/Contents/MacOS
cp .build/release/Curfew Curfew.app/Contents/MacOS/

# Run
open Curfew.app
```

<a id="usage"></a>

## 🚀 Usage

1. **Launch Curfew** — A bed icon (🛏️) appears in your menu bar
2. **Click the icon** — View your sleep schedule and status
3. **Open Settings** — Configure shutdown time, wake time, and preferences
4. **Enable "Start at Login"** — Ensure protection runs every day

### Menu Bar Interface

- **Toggle Switch**: Enable/disable curfew protection
- **Countdown Timer**: Shows time remaining until shutdown
- **Emergency Grace**: Delay shutdown by 15 minutes (limited uses per day)
- **View Logs**: See your activity history

## 📊 Star History

<a href="https://star-history.com/#legeling/curfew&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=legeling/curfew&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=legeling/curfew&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=legeling/curfew&type=Date" />
 </picture>
</a>

## 🛠️ Tech Stack

- **Language**: Swift 5.9
- **UI Framework**: SwiftUI
- **Platform**: macOS 13+ (Ventura and later)
- **Architecture**: Menu bar application with background services

<a id="contributing"></a>

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request. For major changes, please open an issue first to discuss what you would like to change.

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

## 📄 License

This project is licensed under the GNU Affero General Public License v3.0 - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by the need for better sleep habits
- Built with ❤️ using SwiftUI

---

<p align="center">
  Designed by <strong>legeling</strong> · <a href="https://github.com/legeling/curfew/issues">Report Bug</a> · <a href="https://github.com/legeling/curfew/issues">Request Feature</a>
</p>
