hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("OZONE_PLATFORM", "wayland")
hl.env("GTK_IM_MODULE", "fcitx")
hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
-- Intentional: HyprGlass often lags behind Hyprland releases; keep loading it anyway.
hl.env("HYPRGLASS_SKIP_VERSION_CHECK", "1")
