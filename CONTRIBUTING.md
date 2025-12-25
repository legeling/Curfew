# Contributing to Curfew

感谢您对 Curfew 项目的关注！我们欢迎各种形式的贡献。

## 如何贡献

### 报告 Bug

1. 确保 Bug 尚未被报告（检查 [Issues](../../issues)）
2. 创建新 Issue，使用 Bug 报告模板
3. 提供详细的复现步骤和环境信息

### 提交功能建议

1. 检查是否已有相似建议
2. 创建新 Issue，描述功能需求和使用场景
3. 等待社区讨论

### 提交代码

1. Fork 仓库
2. 创建特性分支：`git checkout -b feature/your-feature`
3. 编写代码并遵循代码规范
4. 添加必要的测试
5. 提交更改：`git commit -m 'Add some feature'`
6. 推送分支：`git push origin feature/your-feature`
7. 创建 Pull Request

## 代码规范

- 使用 Swift 官方代码风格
- 添加必要的注释
- 变量和函数命名清晰明了
- UI 文本使用中文

## 开发环境

- macOS 13.0+
- Xcode 15.0+ 或 Swift 5.9+
- 建议安装 SwiftLint

## 构建与测试

```bash
# 构建
swift build

# 测试
swift test

# 代码检查
swiftlint
```

## 许可证

提交代码即表示您同意将代码以 GNU Affero General Public License v3.0 (AGPL-3.0) 许可证开源。
