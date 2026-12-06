hl.on("hyprland.start", function()
	hl.exec_cmd("fcitx5 -d")
	hl.exec_cmd("hyprpm reload && hyprctl reload config-only")
	hl.exec_cmd("uwsm app -- dex --autostart --environment Hyprland")
	hl.exec_cmd("sh -c 'sleep 2; pkill -x hypridle; exec hypridle -c ~/.config/hypr/custom/hypridle.conf'")
	-- TEMP disabled 2026-12-05: using plain end-4 (ii) only. Uncomment to restore ukishima.
	-- hl.exec_cmd("quickshell --config ~/.local/share/quickshell/ukishima")
end)
