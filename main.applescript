-- HideAnyway — 一键回到干净的桌面
-- 等效于 Windows 的"显示桌面"按钮(Mac 版缺失的功能)
--
-- 原理:
--   1. 对所有可见的非 Finder 应用执行"隐藏"(Command + H)——瞬间消失,无动画
--   2. 对 Finder 执行"关闭所有窗口"(Command + W)——窗口瞬间消失,无动画
--
-- 被隐藏的应用不会退出:通过 Command + Tab 或点击 Dock 图标即可恢复。

-- 步骤 1: 隐藏所有可见的非 Finder 应用程序 (无动画)
tell application "System Events"
	-- 查找所有可见的、非 Finder 的应用程序进程列表
	set appList to every process whose visible is true and name is not "Finder"
end tell

repeat with proc in appList
	try
		-- 隐藏应用程序 (Command + H),效果是瞬间消失,无动画
		set visible of proc to false
	end try
end repeat

-- 步骤 2: 处理 Finder 窗口 (关闭窗口,实现无动画消失)
tell application "Finder"
	try
		-- 关闭所有 Finder 窗口 (Command + W),窗口会瞬间消失,无动画
		close every window
	on error
		-- 忽略错误
	end try
end tell
