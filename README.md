# 股票助手 - Stock Demo

一个基于Flutter和GetX框架开发的证券类移动应用，类似同花顺的功能架构。

## 项目特性

- 🏗️ **模块化架构** - 基于GetX的清晰模块分离
- 📱 **响应式设计** - 支持多种屏幕尺寸
- 🎨 **现代化UI** - Material Design 3设计语言
- 🔄 **状态管理** - GetX轻量级状态管理
- 📊 **数据可视化** - 集成fl_chart图表库
- 🌐 **网络请求** - Dio网络请求库
- 💾 **本地存储** - GetStorage轻量级存储

## 技术栈

- **框架**: Flutter 3.9+
- **状态管理**: GetX 4.6+
- **网络请求**: Dio 5.4+
- **本地存储**: GetStorage 2.1+
- **图表库**: fl_chart 0.66+
- **其他**: connectivity_plus, permission_handler等

## 项目结构

```
lib/
├── app/
│   ├── modules/           # 功能模块
│   │   ├── auth/         # 认证模块
│   │   ├── market/       # 行情模块
│   │   ├── portfolio/    # 自选股模块
│   │   ├── trading/      # 交易模块
│   │   ├── news/         # 资讯模块
│   │   └── main/         # 主界面模块
│   ├── routes/           # 路由配置
│   ├── services/         # 基础服务
│   ├── theme/            # 主题配置
│   ├── widgets/          # 通用组件
│   └── utils/            # 工具类
└── main.dart             # 应用入口
```

## 核心功能模块

### 1. 认证模块 (auth)
- 用户登录/注册
- 个人资料管理
- 主题设置

### 2. 行情模块 (market)
- 股票列表展示
- 实时价格更新
- 搜索和筛选功能

### 3. 自选股模块 (portfolio)
- 自选股管理
- 分组功能
- 价格提醒

### 4. 交易模块 (trading)
- 模拟交易
- 持仓管理
- 交易记录

### 5. 资讯模块 (news)
- 财经新闻
- 分类浏览
- 搜索功能

## 快速开始

### 环境要求
- Flutter SDK 3.9+
- Dart 3.0+
- Android Studio / VS Code
- Android SDK / Xcode

### 安装依赖
```bash
flutter pub get
```

### 运行应用
```bash
# 调试模式
flutter run

# 发布模式
flutter run --release
```

### 构建应用
```bash
# Android APK
flutter build apk

# iOS IPA
flutter build ios
```

## 开发指南

### 添加新模块
1. 在 `lib/app/modules/` 下创建新目录
2. 创建 `*_page.dart`, `*_controller.dart`, `*_binding.dart`
3. 在 `app_pages.dart` 中注册路由

### 添加新服务
1. 在 `lib/app/services/` 下创建服务类
2. 继承 `GetxService`
3. 在 `main.dart` 中初始化

### 主题定制
- 修改 `lib/app/theme/app_theme.dart`
- 添加新颜色到 `app_colors.dart`
- 更新组件样式

## 登录信息
- 用户名: `admin`
- 密码: `123456`

## 项目特色

### 架构设计
- **分层架构**: 清晰的分层设计，职责分离
- **模块化**: 每个功能模块独立，便于维护
- **可扩展**: 易于添加新功能和模块

### 代码质量
- **类型安全**: 严格的类型检查
- **错误处理**: 完善的错误处理机制
- **性能优化**: 合理的状态管理和内存使用

### 用户体验
- **流畅动画**: 丰富的过渡动画
- **响应式**: 适配不同屏幕尺寸
- **直观操作**: 符合用户习惯的交互设计

## 后续开发计划

- [ ] 集成真实股票API
- [ ] 添加K线图功能
- [ ] 实现推送通知
- [ ] 添加更多技术指标
- [ ] 支持多语言
- [ ] 添加暗黑模式
- [ ] 实现数据同步

## 贡献指南

1. Fork 项目
2. 创建功能分支
3. 提交更改
4. 推送到分支
5. 创建 Pull Request

## 许可证

MIT License - 详见 [LICENSE](LICENSE) 文件

## 联系方式

如有问题或建议，请通过以下方式联系：
- 提交 Issue
- 发送邮件
- 微信交流群

---

**注意**: 这是一个演示项目，仅用于学习和开发参考。实际使用时请确保遵守相关法律法规。
