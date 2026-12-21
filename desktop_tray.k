namespace desktop_tray;

import std;
import .internal.desktop_tray_core;

struct TrayHost {
    alive:     bool = true,
    count:     i64  = 0,
    max_icons: i64  = 4,
    next_id:   i64  = 1,
}

struct TrayResult {
    ok:      bool = false,
    rc:      i64  = 0,
    icon_id: i64  = 0,
    count:   i64  = 0,
}

inline fn tray_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "tray_session_closed"; }
    if rc == 2 { return "unsupported_icon_size"; }
    if rc == 3 { return "tray_icon_limit_reached"; }
    return "unknown_error";
}

inline fn add_icon(tray: TrayHost&, icon_px: i64) -> TrayResult {
    if !tray.alive {
        return TrayResult { ok: false, rc: 1, count: tray.count, .. };
    }
    if !desktop_tray_core::valid_icon_px(icon_px) {
        return TrayResult { ok: false, rc: 2, count: tray.count, .. };
    }
    if tray.count >= tray.max_icons {
        return TrayResult { ok: false, rc: 3, count: tray.count, .. };
    }
    let id = tray.next_id;
    tray.next_id += 1;
    tray.count += 1;
    return TrayResult { ok: true, rc: 0, icon_id: id, count: tray.count };
}
