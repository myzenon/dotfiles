hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("OZONE_PLATFORM", "wayland")
hl.env("GTK_IM_MODULE", "fcitx")
hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
-- kitty reads dotfiles/machine/pc/kitty; ~/.config/kitty is left to end-4.
hl.env("KITTY_CONFIG_DIRECTORY", os.getenv("HOME") .. "/.config/kitty-pc")
-- Intentional: HyprGlass often lags behind Hyprland releases; keep loading it anyway.
hl.env("HYPRGLASS_SKIP_VERSION_CHECK", "1")
