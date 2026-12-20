import std;
import desktop_tray from "..";

fn main() {
    var t = desktop_tray::TrayHost { alive: true, count: 0, max_icons: 2, next_id: 1 };
    let r = desktop_tray::add_icon(t, 24);
    assert(r.ok && r.icon_id == 1 && t.count == 1);

    t.alive = false;
    let closed = desktop_tray::add_icon(t, 24);
    assert(!closed.ok && closed.rc == 1 && t.count == 1);
    assert(desktop_tray::tray_diagnostic(closed.rc) == "tray_session_closed");

    t.alive = true;
    let bad = desktop_tray::add_icon(t, 13);
    assert(!bad.ok && bad.rc == 2);
    assert(desktop_tray::tray_diagnostic(0) == "ok");
    assert(desktop_tray::tray_diagnostic(1) == "tray_session_closed");
    assert(desktop_tray::tray_diagnostic(2) == "unsupported_icon_size");
    assert(desktop_tray::tray_diagnostic(3) == "tray_icon_limit_reached");
    assert(desktop_tray::tray_diagnostic(99) == "unknown_error");
    var cov_tf = desktop_tray::TrayHost { alive: true, count: 2, max_icons: 2, next_id: 3 };
    let cov_full = desktop_tray::add_icon(cov_tf, 24);
    assert(!cov_full.ok && cov_full.rc == 3);
    print("E2E OK");
}
