namespace desktop_tray_core;

fn valid_icon_px(px: i64) -> bool {
    return px == 16 || px == 24 || px == 32 || px == 48;
}
