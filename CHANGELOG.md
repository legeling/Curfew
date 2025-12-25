# Changelog

## [Unreleased]

### Added

- Multi-language support with instant switching (English / 简体中文)
- Star history chart in README
- Improved README with badges, feature table, and documentation

### Changed

- Language switching now works instantly without restart
- Settings window made larger (450x480) for better usability
- Improved code structure by splitting complex SwiftUI views
- Updated to use dynamic Bundle loading for localization

### Fixed

- Application now runs as menu bar only (no Dock icon)
- Removed outdated "Restart required" hint for language changes

## [1.0.0] - 2024-12-25

### Added

- 🌙 Scheduled shutdown functionality (default 23:30)
- ☀️ Scheduled wake functionality using `pmset` (default 10:00)
- ⏰ Bedtime reminder notifications (default 22:30)
- 🔄 Grace period mechanism (15 minutes, once per day)
- 📝 Event logging system
- ⚙️ Settings interface for time configuration
- 🎉 Welcome dialog for first-time users
- 🚀 Start at Login option using `SMAppService`

### Security

- Admin privileges required only for setting wake schedule
- All settings stored locally in UserDefaults
