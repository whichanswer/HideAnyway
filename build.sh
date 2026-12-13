#!/bin/bash
# HideAnyway 构建脚本
# 将 main.applescript 编译为 HideAnyway.app
set -euo pipefail

cd "$(dirname "$0")"

# 编译 AppleScript 为应用
osacompile -o HideAnyway.app main.applescript

# 设置应用名称和 Bundle Identifier
# (osacompile 会自动设置 CFBundleName,这里做兼容处理;CFBundleIdentifier 需要添加)
/usr/libexec/PlistBuddy -c "Set :CFBundleName HideAnyway" \
    HideAnyway.app/Contents/Info.plist 2>/dev/null || \
/usr/libexec/PlistBuddy -c "Add :CFBundleName string HideAnyway" \
    HideAnyway.app/Contents/Info.plist
/usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier com.zhangyajie.HideAnyway" \
    HideAnyway.app/Contents/Info.plist 2>/dev/null || \
/usr/libexec/PlistBuddy -c "Add :CFBundleIdentifier string com.zhangyajie.HideAnyway" \
    HideAnyway.app/Contents/Info.plist

# 复制原始图标(如果存在)
ICON_SRC="/Applications/back_desktop.app/Contents/Resources/applet.icns"
if [ -f "$ICON_SRC" ]; then
    cp "$ICON_SRC" HideAnyway.app/Contents/Resources/applet.icns
    /usr/libexec/PlistBuddy -c "Set :CFBundleIconFile applet" \
        HideAnyway.app/Contents/Info.plist
fi

# 重新进行 ad-hoc 签名(修改 Info.plist 后原签名失效)
codesign --force --sign - HideAnyway.app

echo "✅ 构建完成: $(pwd)/HideAnyway.app"
echo "安装: mv HideAnyway.app /Applications/"
