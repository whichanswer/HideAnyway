# HideAnyway

> Back to a clean desktop in one click — the missing Windows "Show Desktop" button for macOS
>
> 一键回到干净的桌面 —— macOS 上缺失的 Windows「显示桌面」按钮

**English** | [简体中文](#中文文档)

---

## TL;DR

HideAnyway is a minimalist macOS app written in pure AppleScript (~30 lines, zero dependencies, no background process). Click its icon and every window vanishes instantly — no animations, no fluff — leaving you a pristine desktop, just like the "Show Desktop" button in the Windows 11 taskbar corner. Hidden apps keep running; bring them back with `Command + Tab`.

## The Problem

Windows 11 has a "Show Desktop" button in the taskbar's bottom-right corner — one click and every window gracefully steps aside.

**macOS has no such thing.** Your options are:

- Press `F11` / `fn + F11` for Mission Control's desktop preview — with a sluggish animation, and clicking again just switches back; nothing is actually hidden;
- Minimize or close every window one by one — tedious, and you lose window state;
- Install a third-party "window manager" — usually bloated, paid, or requires a resident background helper process.

## What It Does

HideAnyway is a minimalist applet written in AppleScript. **Click its icon and every window disappears instantly — leaving a spotless desktop.**

It does exactly two things:

1. **Hides every visible non-Finder app** (equivalent to pressing `Command + H` on each) — windows vanish instantly, zero animation;
2. **Closes every Finder window** (equivalent to `Command + W`) — same instant vanish.

No resident process, no menu-bar icon, no background helper. It's just an icon on your Dock or Desktop — click, and the world goes quiet.

## Getting Windows Back

"Hidden" apps **never quit** — all state intact:

- `Command + Tab` to the app you want, it's back;
- Or simply click its Dock icon.

> Note: Finder windows are *closed*, not hidden (Finder doesn't fully respond to `Command + H`). Reopen with `Command + N` — Finder remembers where you were.

## Installation

### Option A: Build from source

```bash
git clone <this-repo>
cd HideAnyway
./build.sh          # produces HideAnyway.app
mv HideAnyway.app /Applications/
```

### Option B: via Script Editor

1. Open **Script Editor**;
2. Paste the contents of `main.applescript`;
3. `File → Export → File Format: Application`, name it `HideAnyway`.

### Add to Dock / Desktop

Drag `HideAnyway.app` into the right section of your Dock and it works like the Win11 taskbar button; or keep it on the Desktop and double-click.

## First-Run Permission

On first run, macOS will ask:

> **"HideAnyway" wants to control "System Events"**

Allow it under **System Settings → Privacy & Security → Automation** (this system-automation permission is what makes hiding other apps possible). One-time only.

If the entry doesn't appear in the list, run HideAnyway once first — it shows up only after the app has requested it.

## How It Works

The core AppleScript (full source in [`main.applescript`](main.applescript)):

```applescript
tell application "System Events"
    set appList to every process whose visible is true and name is not "Finder"
end tell

repeat with proc in appList
    try
        set visible of proc to false   -- Command + H, no animation
    end try
end repeat

tell application "Finder"
    close every window                 -- close Finder windows
end tell
```

## Known Limitations

- Finder windows are **closed**, not hidden (tab layout is lost; normal browsing state is remembered);
- Cannot hide some system-level surfaces in fullscreen/Space-switching contexts, e.g. Mission Control itself;
- Requires the macOS "Automation" permission — approve once on first run.

## Why "HideAnyway"

No matter how many windows, which apps — **Anyway, Hide them all.**

## License

MIT

---

# 中文文档

[English](#english) | **简体中文**

> 一键回到干净的桌面 —— macOS 上缺失的 Windows「显示桌面」按钮

## 简介

HideAnyway 是一个用 AppleScript 编写的极简 macOS 应用(仅约 30 行脚本,无任何依赖、无常驻进程)。单击它的图标,所有窗口瞬间消失、毫无动画,还你一个干干净净的桌面——就像 Windows 11 任务栏右下角的「显示桌面」按钮一样。被隐藏的应用不会退出,`Command + Tab` 即可恢复。

## 痛点

Windows 11 在任务栏右下角有一个「显示桌面」按钮,鼠标一点,所有窗口优雅地让开,瞬间回到桌面。

**macOS 没有这个功能。** 你只能:

- 按 `F11` / `fn + F11` 进入「调度中心」预览桌面 —— 有碍眼的滑入动画,而且再点一下只是切回来,窗口并没有真正隐藏;
- 手动把每个窗口一个个最小化或关掉 —— 繁琐且丢失窗口状态;
- 使用第三方「窗口管理」工具 —— 大多臃肿、收费,或者需要在后台常驻一个 helper 进程。

## HideAnyway 是什么

HideAnyway 是一个用 AppleScript 编写的极简应用。**单击它的图标,所有窗口瞬间消失,桌面上干干净净。**

它做的事只有两步:

1. **隐藏所有可见的非 Finder 应用**(等效于对每个应用按 `Command + H`)—— 窗口瞬间消失,无任何动画;
2. **关闭所有 Finder 窗口**(等效于 `Command + W`)—— 同样瞬间消失。

没有常驻进程,没有菜单栏图标,没有后台 helper。它就是桌面 / Dock 上的一个图标,点一下,世界清净了。

## 恢复窗口

被「隐藏」的应用**不会退出**,状态完好:

- `Command + Tab` 切换到目标应用即恢复;
- 或直接点击 Dock 上的应用图标。

> 注意:Finder 窗口是「关闭」而非「隐藏」(Finder 不响应 `Command + H` 的完整隐藏),重新按 `Command + N` 打开即可, Finder 会记住上次浏览的路径。

## 安装

### 方式一:直接构建

```bash
git clone <this-repo>
cd HideAnyway
./build.sh          # 生成 HideAnyway.app
mv HideAnyway.app /Applications/
```

### 方式二:使用 Script Editor

1. 打开 **Script Editor**(脚本编辑器);
2. 粘贴 `main.applescript` 的内容;
3. `File → Export → File Format: Application`,命名为 `HideAnyway`。

### 添加到 Dock / 桌面

把 `HideAnyway.app` 拖进 Dock 右侧区域,就能像 Win11 任务栏按钮一样一键回到桌面;也可以放在桌面上直接双击。

## 首次运行的权限

首次点击运行时,macOS 会弹出授权提示:

> **"HideAnyway" 想要控制 "System Events"**

请在 **系统设置 → 隐私与安全性 → 自动化** 中允许它(这是隐藏其他应用所必需的系统自动化权限)。允许一次即可。

若系统弹出的设置窗看不到对应条目,先运行一次 HideAnyway,该条目才会出现在列表里。

## 工作原理

核心 AppleScript(完整代码见 [`main.applescript`](main.applescript)):

```applescript
tell application "System Events"
    set appList to every process whose visible is true and name is not "Finder"
end tell

repeat with proc in appList
    try
        set visible of proc to false   -- Command + H, 无动画隐藏
    end try
end repeat

tell application "Finder"
    close every window                 -- 关闭 Finder 窗口
end tell
```

## 已知限制

- Finder 窗口被**关闭**而非隐藏(角标位置、Tab 布局会丢失,普通路径浏览不受影响);
- 无法隐藏全屏(Space 切换场景下的)某些系统级界面,如调度中心本身;
- 需要 macOS 的「自动化」权限,首次使用需手动允许一次。

## 为什么叫 HideAnyway

无论前面有多少窗口、什么应用 —— **Anyway,全部 Hide。**

## License

MIT
