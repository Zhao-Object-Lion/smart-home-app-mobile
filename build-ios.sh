#!/bin/bash

# 智能家居iOS应用构建脚本
# 使用方法: ./build-ios.sh [选项]
# 选项:
#   --debug     构建Debug版本
#   --release   构建Release版本
#   --archive   归档应用
#   --upload    上传到TestFlight

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 配置
PROJECT_NAME="智能家居"
APP_NAME="App"
WORKSPACE="ios/App/App.xcworkspace"
SCHEME="App"
BUNDLE_ID="com.smarthome.app"

# 日志函数
log() {
    echo -e "${GREEN}[$(date '+%Y-%m-%d %H:%M:%S')]${NC} $1"
}

info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

warn() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
    exit 1
}

# 检查命令
check_command() {
    if ! command -v $1 &> /dev/null; then
        error "$1 未安装"
    fi
}

# 检查环境
check_environment() {
    log "检查构建环境..."
    
    # 检查操作系统
    if [[ "$OSTYPE" != "darwin"* ]]; then
        error "此脚本只能在macOS上运行"
    fi
    
    # 检查必要工具
    check_command node
    check_command npm
    check_command xcodebuild
    check_command pod
    
    # 检查Xcode版本
    XCODE_VERSION=$(xcodebuild -version | head -1 | awk '{print $2}')
    log "Xcode版本: $XCODE_VERSION"
    
    # 检查Node.js版本
    NODE_VERSION=$(node -v)
    log "Node.js版本: $NODE_VERSION"
}

# 安装依赖
install_dependencies() {
    log "安装项目依赖..."
    
    # 安装npm依赖
    npm install
    
    # 构建Web应用
    npm run build
    
    # 同步到iOS平台
    npx cap sync ios
    
    # 安装CocoaPods依赖
    cd ios/App
    pod install
    cd ../..
    
    log "依赖安装完成"
}

# 构建Debug版本
build_debug() {
    log "构建Debug版本..."
    
    xcodebuild \
        -workspace "$WORKSPACE" \
        -scheme "$SCHEME" \
        -sdk iphonesimulator \
        -configuration Debug \
        -destination 'platform=iOS Simulator,name=iPhone 14 Pro' \
        clean build \
        | xcpretty
    
    log "Debug版本构建完成"
}

# 构建Release版本
build_release() {
    log "构建Release版本..."
    
    xcodebuild \
        -workspace "$WORKSPACE" \
        -scheme "$SCHEME" \
        -sdk iphoneos \
        -configuration Release \
        clean build \
        | xcpretty
    
    log "Release版本构建完成"
}

# 归档应用
archive_app() {
    log "归档应用..."
    
    ARCHIVE_PATH="build/$APP_NAME.xcarchive"
    EXPORT_PATH="build/$APP_NAME"
    
    # 清理旧的构建
    rm -rf build
    
    # 归档
    xcodebuild \
        -workspace "$WORKSPACE" \
        -scheme "$SCHEME" \
        -sdk iphoneos \
        -configuration Release \
        -archivePath "$ARCHIVE_PATH" \
        archive \
        | xcpretty
    
    # 导出IPA
    xcodebuild \
        -exportArchive \
        -archivePath "$ARCHIVE_PATH" \
        -exportPath "$EXPORT_PATH" \
        -exportOptionsPlist ios/App/ExportOptions.plist \
        | xcpretty
    
    log "归档完成: $EXPORT_PATH/$APP_NAME.ipa"
}

# 上传到TestFlight
upload_to_testflight() {
    log "上传到TestFlight..."
    
    IPA_PATH="build/$APP_NAME/$APP_NAME.ipa"
    
    if [ ! -f "$IPA_PATH" ]; then
        error "IPA文件不存在，请先归档应用"
    fi
    
    # 使用altool上传
    xcrun altool \
        --upload-app \
        --type ios \
        --file "$IPA_PATH" \
        --username "${APPLE_ID}" \
        --password "${APP_SPECIFIC_PASSWORD}" \
        || error "上传失败"
    
    log "上传完成"
}

# 运行测试
run_tests() {
    log "运行测试..."
    
    xcodebuild \
        -workspace "$WORKSPACE" \
        -scheme "$SCHEME" \
        -sdk iphonesimulator \
        -destination 'platform=iOS Simulator,name=iPhone 14 Pro' \
        test \
        | xcpretty
    
    log "测试完成"
}

# 清理构建
clean_build() {
    log "清理构建..."
    
    # 清理Xcode构建
    xcodebuild \
        -workspace "$WORKSPACE" \
        -scheme "$SCHEME" \
        clean
    
    # 删除派生数据
    rm -rf ~/Library/Developer/Xcode/DerivedData
    
    # 删除构建目录
    rm -rf build
    
    log "清理完成"
}

# 显示帮助
show_help() {
    echo "智能家居iOS应用构建脚本"
    echo ""
    echo "使用方法: $0 [选项]"
    echo ""
    echo "选项:"
    echo "  --debug       构建Debug版本"
    echo "  --release     构建Release版本"
    echo "  --archive     归档应用"
    echo "  --upload      上传到TestFlight"
    echo "  --test        运行测试"
    echo "  --clean       清理构建"
    echo "  --all         执行完整构建流程（依赖安装 + Release构建 + 归档）"
    echo "  --help        显示帮助信息"
    echo ""
    echo "环境变量:"
    echo "  APPLE_ID             Apple ID"
    echo "  APP_SPECIFIC_PASSWORD App专用密码"
}

# 主函数
main() {
    log "========================================="
    log "智能家居iOS应用构建"
    log "========================================="
    
    # 检查环境
    check_environment
    
    # 解析参数
    BUILD_TYPE=""
    
    while [[ $# -gt 0 ]]; do
        case $1 in
            --debug)
                BUILD_TYPE="debug"
                shift
                ;;
            --release)
                BUILD_TYPE="release"
                shift
                ;;
            --archive)
                BUILD_TYPE="archive"
                shift
                ;;
            --upload)
                BUILD_TYPE="upload"
                shift
                ;;
            --test)
                BUILD_TYPE="test"
                shift
                ;;
            --clean)
                BUILD_TYPE="clean"
                shift
                ;;
            --all)
                BUILD_TYPE="all"
                shift
                ;;
            --help)
                show_help
                exit 0
                ;;
            *)
                error "未知参数: $1"
                ;;
        esac
    done
    
    # 执行构建
    case $BUILD_TYPE in
        debug)
            install_dependencies
            build_debug
            ;;
        release)
            install_dependencies
            build_release
            ;;
        archive)
            install_dependencies
            archive_app
            ;;
        upload)
            upload_to_testflight
            ;;
        test)
            run_tests
            ;;
        clean)
            clean_build
            ;;
        all)
            install_dependencies
            build_release
            archive_app
            ;;
        "")
            show_help
            ;;
    esac
    
    log "========================================="
    log "构建完成"
    log "========================================="
}

# 执行主函数
main "$@"
