# 智能家居移动应用打包指南

## 项目信息

- **应用名称**：智能家居
- **包名**：com.smarthome.app
- **项目位置**：C:\Users\Administrator\Desktop\smart-home-app-mobile

## 已完成

✅ 创建 Capacitor 项目
✅ 添加 Android 平台
✅ 添加 iOS 平台
✅ 同步 Web 资源

## 构建 Android APK

### 方法一：使用 Android Studio（推荐）

#### 前置要求

1. **安装 Android Studio**
   - 下载：https://developer.android.com/studio
   - 安装时选择 Android SDK、Android Virtual Device

2. **配置环境变量**
   ```
   ANDROID_HOME=C:\Users\<用户名>\AppData\Local\Android\Sdk
   ANDROID_SDK_ROOT=C:\Users\<用户名>\AppData\Local\Android\Sdk
   ```

3. **安装 Java JDK 17+**
   - 下载：https://adoptium.net/

#### 构建步骤

1. **打开项目**
   ```bash
   cd C:\Users\Administrator\Desktop\smart-home-app-mobile
   build-app.bat
   ```
   
   或手动打开：
   ```bash
   npx cap open android
   ```

2. **在 Android Studio 中**
   - 等待 Gradle 同步完成
   - 菜单：Build → Build Bundle(s) / APK(s) → Build APK(s)
   - 等待构建完成
   - 点击通知中的 "locate" 找到 APK

3. **APK 位置**
   ```
   android/app/build/outputs/apk/debug/app-debug.apk
   ```

### 方法二：使用命令行（需要 Gradle）

```bash
cd C:\Users\Administrator\Desktop\smart-home-app-mobile\android
gradlew assembleDebug
```

APK 输出位置：
```
app/build/outputs/apk/debug/app-debug.apk
```

### 方法三：生成签名 APK（生产环境）

1. **创建密钥库**
   ```bash
   keytool -genkey -v -keystore smarthome.keystore -alias smarthome -keyalg RSA -keysize 2048 -validity 10000
   ```

2. **配置签名**
   编辑 `android/app/build.gradle`：
   ```gradle
   android {
       ...
       signingConfigs {
           release {
               storeFile file("../../smarthome.keystore")
               storePassword "your-password"
               keyAlias "smarthome"
               keyPassword "your-password"
           }
       }
       buildTypes {
           release {
               signingConfig signingConfigs.release
               minifyEnabled false
               proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
           }
       }
   }
   ```

3. **构建签名 APK**
   ```bash
   cd android
   gradlew assembleRelease
   ```

   输出位置：
   ```
   app/build/outputs/apk/release/app-release.apk
   ```

## 构建 iOS IPA

### 前置要求

- **macOS 操作系统**
- **Xcode 14+**
- **Apple Developer 账号**（可选，用于发布到 App Store）

### 构建步骤

#### 在 macOS 上

1. **打开项目**
   ```bash
   cd /path/to/smart-home-app-mobile
   npx cap open ios
   ```

2. **在 Xcode 中配置**
   - 选择开发团队
   - 配置 Bundle Identifier
   - 设置版本号

3. **构建 Archive**
   - 菜单：Product → Archive
   - 等待构建完成
   - Organizer 窗口自动打开

4. **导出 IPA**
   - 在 Organizer 中选择 Archive
   - 点击 "Distribute App"
   - 选择分发方式：
     - **Ad Hoc**：测试设备
     - **Development**：开发测试
     - **Enterprise**：企业分发
     - **App Store**：上架应用商店
   - 按向导完成导出

5. **IPA 位置**
   - 导出时选择的目录

### 无 macOS 的替代方案

如果没有 macOS，可以：

1. **使用云构建服务**
   - **Codemagic**：https://codemagic.io/
   - **Bitrise**：https://bitrise.io/
   - **App Center**：https://appcenter.ms/

2. **使用远程 Mac 服务**
   - **MacStadium**：https://www.macstadium.com/
   - **AWS Mac 实例**

3. **仅构建 Android 版本**
   - iOS 用户可通过 Web 访问：http://10.0.2.2:8080

## 应用配置

### 修改应用信息

编辑 `capacitor.config.json`：

```json
{
  "appId": "com.smarthome.app",
  "appName": "智能家居",
  "webDir": "www",
  "bundledWebRuntime": false
}
```

### 修改应用图标

#### Android

替换以下文件：
```
android/app/src/main/res/
  mipmap-mdpi/ic_launcher.png    (48x48)
  mipmap-hdpi/ic_launcher.png    (72x72)
  mipmap-xhdpi/ic_launcher.png   (96x96)
  mipmap-xxhdpi/ic_launcher.png  (144x144)
  mipmap-xxxhdpi/ic_launcher.png (192x192)
```

#### iOS

替换以下文件：
```
ios/App/App/Assets.xcassets/AppIcon.appiconset/
  AppIcon-20x20@2x.png    (40x40)
  AppIcon-20x20@3x.png    (60x60)
  AppIcon-29x29@2x.png    (58x58)
  AppIcon-29x29@3x.png    (87x87)
  AppIcon-40x40@2x.png    (80x80)
  AppIcon-40x40@3x.png    (120x120)
  AppIcon-60x60@2x.png    (120x120)
  AppIcon-60x60@3x.png    (180x180)
  AppIcon-76x76@2x.png    (152x152)
  AppIcon-83.5x83.5@2x.png (167x167)
  AppIcon-1024x1024.png   (1024x1024)
```

### 修改启动画面

#### Android

替换：
```
android/app/src/main/res/drawable/splash.png
```

#### iOS

替换：
```
ios/App/App/Assets.xcassets/Splash.imageset/
  splash-2732x2732.png (2732x2732)
  splash-1920x1920.png (1920x1920)
  splash-1280x1280.png (1280x1280)
```

## API 配置

应用默认连接到 `http://10.0.2.2:3000`（Android 模拟器访问本地服务）。

### 修改 API 地址

编辑 `www/index.html`，找到：

```javascript
const API_BASE = 'http://10.0.2.2:3000';
```

修改为实际服务器地址：

```javascript
// 真机测试
const API_BASE = 'http://192.168.1.100:3000';

// 生产环境
const API_BASE = 'https://api.yourdomain.com';
```

### Android 网络安全配置

编辑 `android/app/src/main/AndroidManifest.xml`，添加：

```xml
<application
    android:usesCleartextTraffic="true"
    ...>
    ...
</application>
```

## 测试应用

### Android 模拟器测试

1. **启动模拟器**
   - Android Studio → AVD Manager
   - 创建或启动虚拟设备

2. **安装 APK**
   ```bash
   adb install app-debug.apk
   ```

3. **运行应用**
   - 在模拟器中打开应用

### Android 真机测试

1. **启用开发者选项**
   - 设置 → 关于手机 → 连续点击"版本号"7次
   - 设置 → 开发者选项 → 启用 USB 调试

2. **连接手机**
   - 使用 USB 线连接电脑
   - 授权 USB 调试

3. **安装 APK**
   ```bash
   adb install app-debug.apk
   ```
   
   或直接复制 APK 到手机安装

### iOS 模拟器测试（macOS）

```bash
npx cap open ios
```

在 Xcode 中：
- 选择模拟器
- 点击运行按钮

### iOS 真机测试（macOS）

1. **连接 iPhone**
2. **在 Xcode 中选择设备**
3. **配置签名**
4. **点击运行**

## 发布应用

### Android - Google Play Store

1. **创建签名 APK**
   ```bash
   cd android
   gradlew assembleRelease
   ```

2. **上传到 Google Play Console**
   - https://play.google.com/console
   - 创建应用
   - 上传 APK
   - 填写商店信息
   - 提交审核

### iOS - App Store（macOS）

1. **Archive 应用**
   - Xcode → Product → Archive

2. **上传到 App Store Connect**
   - Organizer → Distribute App → App Store

3. **配置商店信息**
   - https://appstoreconnect.apple.com
   - 填写应用信息
   - 提交审核

## 故障排查

### Android 构建失败

**问题**：Gradle 同步失败
**解决**：
```bash
cd android
gradlew clean
gradlew build
```

**问题**：SDK 未找到
**解决**：
- 安装 Android Studio
- 配置 ANDROID_HOME 环境变量

**问题**：Java 版本错误
**解决**：
- 安装 JDK 17+
- 配置 JAVA_HOME 环境变量

### iOS 构建失败（macOS）

**问题**：签名错误
**解决**：
- Xcode → Preferences → Accounts
- 添加 Apple ID
- 选择开发团队

**问题**：CocoaPods 错误
**解决**：
```bash
cd ios/App
pod install
```

### 应用无法连接服务器

**问题**：网络请求失败
**解决**：
1. 检查 API 地址是否正确
2. 确认服务器正在运行
3. Android：添加 `android:usesCleartextTraffic="true"`
4. iOS：配置 App Transport Security

## 项目结构

```
smart-home-app-mobile/
├── www/                    # Web 资源
│   └── index.html         # 应用主页面
├── android/               # Android 原生项目
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── assets/public/  # Web 资源
│   │   │   ├── res/            # 资源文件
│   │   │   └── AndroidManifest.xml
│   │   └── build.gradle
│   └── gradlew
├── ios/                   # iOS 原生项目
│   └── App/
│       ├── App/
│       │   ├── public/        # Web 资源
│       │   └── Assets.xcassets
│       └── App.xcworkspace
├── capacitor.config.json  # Capacitor 配置
├── package.json
└── build-app.bat          # 构建脚本
```

## 快速命令

```bash
# 同步 Web 资源
npx cap sync

# 打开 Android Studio
npx cap open android

# 打开 Xcode（macOS）
npx cap open ios

# 复制 Web 资源
npx cap copy

# 更新原生项目
npx cap update

# 运行 Android
npx cap run android

# 运行 iOS（macOS）
npx cap run ios
```

## 下一步

1. **测试应用**
   - 在模拟器或真机上测试
   - 验证所有功能正常

2. **优化应用**
   - 添加应用图标
   - 配置启动画面
   - 优化性能

3. **发布应用**
   - 生成签名 APK
   - 上传到应用商店

## 需要帮助？

- Capacitor 文档：https://capacitorjs.com/docs
- Android 开发文档：https://developer.android.com
- iOS 开发文档：https://developer.apple.com

---

**项目位置**：`C:\Users\Administrator\Desktop\smart-home-app-mobile`
