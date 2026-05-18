# 智能家居iOS应用构建指南

## 一、构建概述

**目标平台**：iOS 12.0+  
**开发工具**：Xcode 14.0+  
**开发语言**：Swift / Objective-C  
**框架**：Capacitor 8  
**最低要求**：macOS 12.0+ (Monterey)

---

## 二、环境准备

### 2.1 硬件要求

- Mac电脑（MacBook Pro / iMac / Mac mini）
- 至少8GB内存（推荐16GB）
- 至少50GB可用磁盘空间

### 2.2 软件要求

| 软件 | 版本要求 | 用途 |
|------|---------|------|
| macOS | 12.0+ | 操作系统 |
| Xcode | 14.0+ | iOS开发工具 |
| Node.js | 18.0+ | JavaScript运行环境 |
| CocoaPods | 1.12+ | iOS依赖管理 |
| Homebrew | 最新版 | 包管理器 |

### 2.3 安装开发工具

#### 安装Xcode

1. 从App Store下载并安装Xcode
2. 安装完成后，打开Xcode并同意许可协议
3. 安装命令行工具：

```bash
xcode-select --install
```

#### 安装Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### 安装Node.js

```bash
# 使用Homebrew安装
brew install node@22

# 或使用nvm安装
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install 22
nvm use 22
```

#### 安装CocoaPods

```bash
sudo gem install cocoapods
```

---

## 三、项目配置

### 3.1 克隆或复制项目

```bash
# 如果使用Git
git clone <your-repository-url>
cd smart-home-app-mobile

# 或从Windows复制项目
# 使用U盘、网络传输或云存储将项目从Windows复制到Mac
```

### 3.2 安装项目依赖

```bash
# 安装npm依赖
npm install

# 安装Capacitor CLI
npm install -g @capacitor/cli

# 构建Web应用
npm run build

# 同步到iOS平台
npx cap sync ios
```

### 3.3 配置capacitor.config.json

确保配置正确：

```json
{
  "appId": "com.smarthome.app",
  "appName": "智能家居",
  "webDir": "www",
  "bundledWebRuntime": false,
  "ios": {
    "contentInset": "automatic",
    "preferredContentMode": "mobile",
    "scheme": "SmartHome"
  },
  "plugins": {
    "SplashScreen": {
      "launchShowDuration": 2000,
      "launchAutoHide": true,
      "backgroundColor": "#1a73e8",
      "androidSplashResourceName": "splash",
      "androidScaleType": "CENTER_CROP",
      "showSpinner": false,
      "splashFullScreen": true,
      "splashImmersive": true
    }
  }
}
```

---

## 四、iOS项目设置

### 4.1 打开Xcode项目

```bash
# 打开iOS项目
npx cap open ios
```

或手动打开：

```bash
open ios/App/App.xcworkspace
```

### 4.2 配置Bundle Identifier

1. 在Xcode中，选择项目导航器中的项目
2. 选择Target "App"
3. 在"General"标签页中，找到"Bundle Identifier"
4. 设置为：`com.yourcompany.smarthome`

### 4.3 配置Team和签名

1. 在"Signing & Capabilities"标签页
2. 勾选"Automatically manage signing"
3. 选择你的Team（需要Apple开发者账号）
4. Xcode会自动创建 provisioning profile

### 4.4 配置权限

在`Info.plist`中添加必要的权限：

```xml
<!-- 位置权限 -->
<key>NSLocationWhenInUseUsageDescription</key>
<string>需要访问您的位置以提供到家/离家自动化服务</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>需要访问您的位置以提供到家/离家自动化服务</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>需要访问您的位置以提供到家/离家自动化服务</string>

<!-- 麦克风权限（语音控制） -->
<key>NSMicrophoneUsageDescription</key>
<string>需要访问麦克风以实现语音控制功能</string>

<!-- 语音识别权限 -->
<key>NSSpeechRecognitionUsageDescription</key>
<string>需要语音识别权限以实现语音控制功能</string>

<!-- 相机权限（如果需要扫码添加设备） -->
<key>NSCameraUsageDescription</key>
<string>需要访问相机以扫描设备二维码</string>

<!-- 蓝牙权限（如果需要蓝牙设备） -->
<key>NSBluetoothAlwaysUsageDescription</key>
<string>需要蓝牙权限以连接智能设备</string>
<key>NSBluetoothPeripheralUsageDescription</key>
<string>需要蓝牙权限以连接智能设备</string>
```

### 4.5 配置后台模式

1. 在"Signing & Capabilities"标签页
2. 点击"+ Capability"
3. 添加"Background Modes"
4. 勾选以下选项：
   - Location updates
   - Background fetch
   - Remote notifications

---

## 五、添加iOS原生功能

### 5.1 安装Capacitor插件

```bash
# 地理位置插件
npm install @capacitor/geolocation
npx cap sync

# 推送通知插件
npm install @capacitor/push-notifications
npx cap sync

# 本地通知插件
npm install @capacitor/local-notifications
npx cap sync

# 设备信息插件
npm install @capacitor/device
npx cap sync

# 网络状态插件
npm install @capacitor/network
npx cap sync

# 生物识别插件
npm install @capacitor-community/biometric
npx cap sync
```

### 5.2 配置推送通知

在`AppDelegate.swift`中添加：

```swift
import UIKit
import Capacitor
import UserNotifications

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // 注册推送通知
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                DispatchQueue.main.async {
                    application.registerForRemoteNotifications()
                }
            }
        }
        
        return true
    }

    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        let token = deviceToken.map { String(format: "%02.2hhx", $0) }.joined()
        print("APNs token: \(token)")
        // 将token发送到服务器
    }

    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        print("Failed to register for remote notifications: \(error)")
    }
}
```

### 5.3 配置Siri快捷指令（可选）

在`Info.plist`中添加：

```xml
<key>NSUserActivityTypes</key>
<array>
    <string>com.smarthome.app.OpenScene</string>
    <string>com.smarthome.app.ControlDevice</string>
</array>
```

---

## 六、构建iOS应用

### 6.1 选择目标设备

在Xcode顶部工具栏，选择目标设备：
- iOS Simulator（模拟器）用于测试
- iOS Device（真机）用于实际部署

### 6.2 构建应用

#### 方式一：使用Xcode构建

1. 选择Product > Build（或按Cmd+B）
2. 等待构建完成
3. 检查构建日志，确保没有错误

#### 方式二：使用命令行构建

```bash
# 构建Debug版本
xcodebuild -workspace ios/App/App.xcworkspace \
  -scheme App \
  -sdk iphonesimulator \
  -configuration Debug \
  build

# 构建Release版本
xcodebuild -workspace ios/App/App.xcworkspace \
  -scheme App \
  -sdk iphoneos \
  -configuration Release \
  build
```

### 6.3 运行应用

#### 在模拟器上运行

1. 选择iOS Simulator
2. 点击Run按钮（或按Cmd+R）
3. 应用将自动安装并启动

#### 在真机上运行

1. 连接iPhone到Mac
2. 在Xcode中选择你的设备
3. 点击Run按钮
4. 首次运行需要在设备上信任开发者证书：
   - 设置 > 通用 > VPN与设备管理
   - 点击信任开发者

---

## 七、打包和发布

### 7.1 准备发布版本

1. 更新版本号和构建号
   - 在Xcode中选择项目
   - 更新"Version"（例如：4.0.0）
   - 更新"Build"（例如：1）

2. 配置Release模式
   - 选择Product > Scheme > Edit Scheme
   - 在"Run"标签页，将"Build Configuration"设置为"Release"

### 7.2 归档应用

1. 选择Product > Archive
2. 等待归档完成
3. 归档完成后，Organizer窗口会自动打开

### 7.3 上传到App Store Connect

#### 方式一：使用Xcode上传

1. 在Organizer中选择归档
2. 点击"Distribute App"
3. 选择"App Store Connect"
4. 选择"Upload"
5. 按照向导完成上传

#### 方式二：使用Transporter上传

1. 导出IPA文件
   - 在Organizer中选择"Export"
   - 选择"App Store Distribution"
   - 导出IPA文件

2. 使用Transporter上传
   ```bash
   # 安装Transporter
   xcrun altool --upload-app -f "App.ipa" -u "your-apple-id" -p "app-specific-password"
   ```

### 7.4 App Store Connect配置

1. 登录[App Store Connect](https://appstoreconnect.apple.com)
2. 创建新应用或选择现有应用
3. 填写应用信息：
   - 应用名称
   - 主要语言
   - Bundle ID
   - SKU

4. 上传截图和预览
   - iPhone 6.7英寸（iPhone 14 Pro Max）
   - iPhone 6.5英寸（iPhone 11 Pro Max）
   - iPhone 5.5英寸（iPhone 8 Plus）
   - iPad Pro 12.9英寸（如支持iPad）

5. 填写应用描述和关键词

6. 提交审核

---

## 八、TestFlight测试

### 8.1 配置TestFlight

1. 在App Store Connect中，选择"TestFlight"标签
2. 上传构建版本
3. 等待处理完成（通常需要几分钟到几小时）

### 8.2 添加测试人员

1. 内部测试人员
   - 添加团队成员（最多100人）
   - 立即可用

2. 外部测试人员
   - 邀请公众测试（最多10000人）
   - 需要Beta App Review（通常1-2天）

### 8.3 分发测试版本

1. 选择构建版本
2. 点击"Add Build to Group"
3. 选择测试组
4. 测试人员将收到邀请邮件

---

## 九、常见问题

### 9.1 签名问题

**问题**：无法签名应用

**解决方案**：
```bash
# 清理构建
xcodebuild clean -workspace ios/App/App.xcworkspace -scheme App

# 删除派生数据
rm -rf ~/Library/Developer/Xcode/DerivedData

# 重新生成签名
# 在Xcode中取消勾选"Automatically manage signing"，然后重新勾选
```

### 9.2 Pod安装问题

**问题**：CocoaPods安装失败

**解决方案**：
```bash
# 更新CocoaPods
pod repo update

# 清理并重新安装
cd ios/App
pod deintegrate
pod install
```

### 9.3 模拟器问题

**问题**：模拟器无法启动

**解决方案**：
```bash
# 重置模拟器
xcrun simctl erase all

# 重启模拟器
killall Simulator
open -a Simulator
```

### 9.4 真机调试问题

**问题**：无法在真机上调试

**解决方案**：
1. 确保设备已信任开发者
2. 检查 provisioning profile 是否有效
3. 确保设备UDID已添加到开发者账号

---

## 十、优化建议

### 10.1 性能优化

1. 启用Bitcode
   - 在Build Settings中搜索"Enable Bitcode"
   - 设置为"Yes"

2. 优化资源
   - 压缩图片资源
   - 使用App Thinning
   - 移除未使用的资源

3. 减少启动时间
   - 延迟加载非必要组件
   - 优化首屏渲染

### 10.2 用户体验优化

1. 支持深色模式
   - 在Info.plist中添加UIUserInterfaceStyle

2. 支持动态字体
   - 使用系统字体
   - 响应字体大小变化

3. 支持多任务
   - 配置iPad多任务支持
   - 支持分屏浏览

### 10.3 安全优化

1. 启用App Transport Security (ATS)
2. 使用Keychain存储敏感信息
3. 实现越狱检测
4. 添加反调试保护

---

## 十一、自动化构建

### 11.1 使用Fastlane

安装Fastlane：

```bash
sudo gem install fastlane
```

创建`Fastfile`：

```ruby
default_platform(:ios)

platform :ios do
  desc "Build and upload to TestFlight"
  lane :beta do
    # 构建应用
    build_app(
      workspace: "ios/App/App.xcworkspace",
      scheme: "App",
      configuration: "Release"
    )
    
    # 上传到TestFlight
    upload_to_testflight(
      skip_waiting_for_build_processing: true
    )
  end
  
  desc "Build and upload to App Store"
  lane :release do
    # 构建应用
    build_app(
      workspace: "ios/App/App.xcworkspace",
      scheme: "App",
      configuration: "Release"
    )
    
    # 上传到App Store
    upload_to_app_store(
      force: true,
      submit_for_review: true,
      automatic_release: true
    )
  end
end
```

运行Fastlane：

```bash
# 构建并上传到TestFlight
fastlane beta

# 构建并上传到App Store
fastlane release
```

### 11.2 使用GitHub Actions

创建`.github/workflows/ios-build.yml`：

```yaml
name: iOS Build

on:
  push:
    branches: [ main ]

jobs:
  build:
    runs-on: macos-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: '22'
    
    - name: Install dependencies
      run: |
        npm install
        npm run build
        npx cap sync ios
    
    - name: Setup Xcode
      uses: maxim-lobanov/setup-xcode@v1
      with:
        xcode-version: '14.2'
    
    - name: Build iOS
      run: |
        cd ios/App
        pod install
        xcodebuild -workspace App.xcworkspace \
          -scheme App \
          -sdk iphoneos \
          -configuration Release \
          -archivePath build/App.xcarchive \
          archive
```

---

## 十二、检查清单

- [ ] Xcode和开发工具已安装
- [ ] Apple开发者账号已配置
- [ ] 项目依赖已安装
- [ ] Bundle Identifier已配置
- [ ] 签名和证书已配置
- [ ] 权限描述已添加
- [ ] 后台模式已配置
- [ ] 应用图标已设置
- [ ] 启动屏幕已配置
- [ ] 在模拟器上测试通过
- [ ] 在真机上测试通过
- [ ] 性能测试通过
- [ ] 应用已归档
- [ ] 已上传到App Store Connect
- [ ] App Store信息已填写
- [ ] 截图和预览已上传
- [ ] 已提交审核

---

**构建指南编写人**：AI Assistant  
**最后更新日期**：2026-05-17
