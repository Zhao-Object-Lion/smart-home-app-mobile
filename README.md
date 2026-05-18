# 智能家居控制应用 v5.0.0

一个基于 Capacitor 的跨平台智能家居控制移动应用。

## 功能特性

### v5.0.0 新特性

- **全新 UI 设计**：卡片式布局、渐变色、阴影效果
- **丰富动画**：10+ 种 CSS 动画效果
- **深色模式**：完整的深色主题支持
- **引导系统**：首次启动引导页
- **帮助系统**：上下文帮助提示
- **操作反馈**：涟漪效果、成功动画
- **离线提示**：网络状态检测

### 核心功能

- **设备控制**：灯光、空调、电视、窗帘等智能设备控制
- **场景联动**：回家模式、睡眠模式、离家模式、观影模式
- **能耗统计**：实时能耗监控和历史数据分析
- **消息中心**：设备告警、系统通知、场景执行记录
- **家庭管理**：家庭成员管理、设备管理、权限控制

## 技术栈

- **前端框架**：HTML5 + CSS3 + JavaScript
- **跨平台**：Capacitor 8
- **后端 API**：Node.js + Express + MySQL
- **构建工具**：Gradle 9.4.1

## 项目结构

```
smart-home-app-mobile/
├── www/                    # Web 资源
│   ├── index.html         # 主入口文件
│   ├── index-v5.html      # v5.0 基础版
│   ├── index-v5-enhanced.html  # v5.0 增强版
│   └── index-v5-final.html     # v5.0 最终版
├── android/               # Android 项目
│   ├── app/
│   ├── build.gradle
│   └── settings.gradle
├── ios/                   # iOS 项目（待开发）
├── package.json           # 项目配置
├── capacitor.config.json  # Capacitor 配置
├── manifest.json          # PWA 配置
└── README.md              # 项目说明
```

## 快速开始

### 环境要求

- Node.js >= 18.0.0
- npm >= 9.0.0
- Java JDK >= 17
- Android Studio（Android 开发）
- Xcode（iOS 开发，仅 macOS）

### 安装依赖

```bash
npm install
```

### 开发模式

```bash
# 启动本地服务器
npx cap serve

# 打开 Android Studio
npx cap open android

# 打开 Xcode
npx cap open ios
```

### 构建应用

```bash
# 同步到原生平台
npx cap sync

# 构建 Android APK
cd android
./gradlew assembleDebug

# APK 输出位置
# android/app/build/outputs/apk/debug/app-debug.apk
```

## API 配置

应用默认连接到 `http://10.0.2.2:3000`（Android 模拟器访问本地服务器）。

修改 API 地址：

```javascript
// www/index.html
const API_BASE = 'http://your-server:3000';
```

## 后端服务

后端项目位于 `C:\Users\Administrator\Desktop\backend\`

### 启动后端

```bash
cd backend
npm install
npm start
```

### 数据库配置

```env
DB_HOST=localhost
DB_PORT=3306
DB_NAME=smart_home
DB_USER=root
DB_PASSWORD=root
```

## 版本历史

### v5.0.0 (2026-05-18)
- 全新 UI 设计和动画效果
- 添加引导页和帮助系统
- 实现设备详情页和数据可视化
- 添加消息中心和设置页面
- 性能优化：懒加载、缓存、代码分割

### v4.0.0
- 语音控制
- 天气联动
- 位置联动
- 设备共享
- 多房屋支持

### v3.0.0
- 设备分组
- 场景编辑器
- 状态监控
- 智能推荐
- 快捷方式

### v2.0.0
- 能耗统计
- 定时任务
- 家庭成员
- 离线模式
- 生物识别

### v1.0.0
- 基础设备控制
- 场景管理
- 房间管理
- 自动化规则

## 性能优化

详见 [性能优化指南.md](./性能优化指南.md)

- 图片懒加载
- 虚拟滚动
- Service Worker 缓存
- IndexedDB 数据缓存
- 代码分割
- 图片优化（WebP、响应式图片）

## 测试

### 测试账号

- **管理员**：admin / 123456
- **普通用户**：user1 / 123456
- **访客**：guest / 123456

### 测试文档

- [测试计划-v4.0.0.md](./测试计划-v4.0.0.md)
- [质量保障方案.md](./质量保障方案.md)

## 部署

详见 [部署指南.md](./部署指南.md)

## 开发文档

- [用户手册.md](./用户手册.md)
- [API文档.md](./API文档.md)
- [开发者文档.md](./开发者文档.md)

## 许可证

MIT License

## 联系方式

如有问题，请提交 Issue 或联系开发团队。
