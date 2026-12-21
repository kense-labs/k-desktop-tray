namespace desktop_tray_core;

inline fn valid_icon_px(px: i64) -> bool {
    return ((px as! u64) <= 63) && ((((1 as! u64) << (px as! u64)) & 281479288520704) != 0);
}
