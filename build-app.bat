@echo off
chcp 65001 >nul
echo ========================================
echo    Smart Home App - Build APK/IPA
echo ========================================
echo.

echo [INFO] This script will help you build Android APK and iOS IPA
echo.

echo [1/4] Checking project structure...
cd C:\Users\Administrator\Desktop\smart-home-app-mobile
if not exist "android" (
    echo [ERROR] Android platform not found!
    echo Please run: npx cap add android
    pause
    exit /b 1
)
echo [OK] Project structure ready
echo.

echo [2/4] Syncing web assets...
call npx cap sync
echo [OK] Web assets synced
echo.

echo [3/4] Building Android APK...
echo.
echo [INFO] To build APK, you need:
echo   - Android Studio installed
echo   - Android SDK configured
echo   - Java JDK 17+
echo.
echo [INFO] Opening Android Studio...
echo.
echo Steps to build APK in Android Studio:
echo   1. Wait for Gradle sync to complete
echo   2. Go to Build ^> Build Bundle(s) / APK(s) ^> Build APK(s)
echo   3. Wait for build to complete
echo   4. APK will be in: android/app/build/outputs/apk/debug/app-debug.apk
echo.

call npx cap open android

echo.
echo [4/4] iOS Build Instructions...
echo.
echo [INFO] iOS build requires macOS with Xcode
echo.
echo Steps to build iOS IPA on macOS:
echo   1. Open Terminal
echo   2. cd C:\Users\Administrator\Desktop\smart-home-app-mobile
echo   3. npx cap open ios
echo   4. In Xcode: Product ^> Archive
echo   5. Distribute App ^> Ad Hoc or Development
echo   6. Export IPA file
echo.

echo ========================================
echo Build Instructions
echo ========================================
echo.
echo Android APK:
echo   - Opened in Android Studio
echo   - Build APK: Build ^> Build Bundle(s) / APK(s) ^> Build APK(s)
echo   - Output: android/app/build/outputs/apk/debug/app-debug.apk
echo.
echo iOS IPA:
echo   - Requires macOS with Xcode
echo   - Open: npx cap open ios
echo   - Archive in Xcode: Product ^> Archive
echo   - Export IPA from organizer
echo.

pause
