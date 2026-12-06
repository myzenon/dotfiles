hl.bind(
	"CTRL+SUPER+ALT+Slash",
	hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"),
	{ description = "Edit user keybinds" }
)

hl.bind("code:66", hl.dsp.exec_cmd("fcitx5-remote -t"), { description = "Toggle Thai input" })

local mainModPlus = "ALT + "

hl.unbind("ALT + F4")

-- Leave Super+Alt+number available for Toshy shortcuts.
for i = 1, 10 do
	hl.unbind("SUPER + ALT + " .. (i % 10))
end

-- Screenshots (Toshy): Cmd+Shift+3 = Print (end-4 default), Cmd+Shift+4 = Shift+Print
hl.unbind("CTRL + Print")
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("qs -c $qsConfig ipc call region screenshot"),
	{ locked = true, non_consuming = true })

hl.bind("ALT + F4", hl.dsp.window.close(), { description = "Window: Close" })

-- Mouse Drag/Resize
hl.bind(mainModPlus .. "mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Window: Move" })
hl.bind(mainModPlus .. "mouse:274", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainModPlus .. "mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Window: Resize" })

-- Quickshell & Global Binds
hl.bind(mainModPlus .. "SPACE", hl.dsp.global("quickshell:searchToggle"))
hl.bind(
	mainModPlus .. "CTRL + V",
	hl.dsp.global("quickshell:overviewClipboardToggle"),
	{ description = "Clipboard history >> clipboard" }
)
hl.bind(mainModPlus .. "Period", hl.dsp.global("quickshell:overviewEmojiToggle"), { description = "Emoji >> clipboard" })

hl.bind(mainModPlus .. "A", hl.dsp.global("quickshell:sidebarLeftToggle"), { description = "Toggle left sidebar" })
hl.bind(mainModPlus .. "N", hl.dsp.global("quickshell:sidebarRightToggle"), { description = "Toggle right sidebar" })
hl.bind(mainModPlus .. "Slash", hl.dsp.global("quickshell:cheatsheetToggle"), { description = "Toggle cheatsheet" })
hl.bind(mainModPlus .. "M", hl.dsp.global("quickshell:mediaControlsToggle"), { description = "Toggle media controls" })
hl.bind(mainModPlus .. "O", hl.dsp.global("quickshell:regionOcr"))
-- Window split ratio
hl.bind(mainModPlus .. "Semicolon", hl.dsp.layout("splitratio -0.1"), { repeating = true })
hl.bind(mainModPlus .. "Apostrophe", hl.dsp.layout("splitratio +0.1"), { repeating = true })

-- Positioning mode
hl.bind(mainModPlus .. "V", hl.dsp.window.float({ action = "toggle" }), { description = "Float/Tile" })
hl.bind(
	mainModPlus .. "D",
	hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),
	{ description = "Maximize" }
)
hl.bind(
	mainModPlus .. "F",
	hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),
	{ description = "Fullscreen" }
)
hl.bind(mainModPlus .. "Backslash", hl.dsp.layout("togglesplit"))

-- Focus in direction (Vim keys)
hl.bind(mainModPlus .. "H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainModPlus .. "L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainModPlus .. "K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainModPlus .. "J", hl.dsp.focus({ direction = "d" }))

-- Workspaces & Scratchpad
for i = 1, 8 do
	hl.bind(mainModPlus .. i, function()
		hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(i) }))
	end, { description = "Workspace: Focus " .. i })

	hl.bind(mainModPlus .. "SHIFT + " .. i, function()
		hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
	end, { description = "Window: Move to workspace " .. i })
end

hl.bind(mainModPlus .. "P", function()
	hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(9) }))
end, { description = "Workspace: Focus P" })

hl.bind(mainModPlus .. "SHIFT + P", function()
	hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(9), follow = false }))
end, { description = "Window: Move to workspace P" })

hl.bind(mainModPlus .. "W", function()
	hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(10) }))
end, { description = "Workspace: Focus W" })

hl.bind(mainModPlus .. "SHIFT + W", function()
	hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(10), follow = false }))
end, { description = "Window: Move to workspace W" })

-- Scratchpad / Special Workspace
hl.bind(
	mainModPlus .. "SHIFT + S",
	hl.dsp.window.move({ workspace = "special", follow = false }),
	{ description = "Send to scratchpad" }
)
hl.bind(mainModPlus .. "S", hl.dsp.workspace.toggle_special("special"))

-- Apps
hl.bind(
	mainModPlus .. "T",
	hl.dsp.exec_cmd(
		[[~/.config/hypr/hyprland/scripts/launch_first_available.sh "$TERMINAL" "kitty -1" "foot" "alacritty" "wezterm" "konsole" "kgx" "uxterm" "xterm"]]
	),
	{ description = "Terminal" }
)
hl.bind(
	"CTRL + E",
	hl.dsp.exec_cmd(
		[[~/.config/hypr/hyprland/scripts/launch_first_available.sh "nautilus" "dolphin" "nemo" "thunar" "$TERMINAL"]]
	),
	{ description = "File manager" }
)
hl.bind(
	mainModPlus .. "B",
	hl.dsp.exec_cmd(
		[[~/.config/hypr/hyprland/scripts/launch_first_available.sh "zen-browser" "google-chrome-stable" "firefox" "brave" "chromium" "microsoft-edge-stable" "opera" "librewolf"]]
	),
	{ description = "Browser" }
)

hl.bind(mainModPlus .. "mouse_left", hl.dsp.focus({ workspace = "+1", on_current_monitor = true }))
hl.bind(mainModPlus .. "mouse_right", hl.dsp.focus({ workspace = "-1", on_current_monitor = true }))
