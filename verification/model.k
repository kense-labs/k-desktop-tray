import std;
import desktop_tray from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for al in 0..2 {
        for cnt in 0..3 {
            for px_i in 0..4 {
                let px = if px_i == 0 { 12 } else if px_i == 1 { 16 } else if px_i == 2 { 32 } else { 64 };
                var t = desktop_tray::TrayHost { alive: al == 1, count: cnt, max_icons: 2, next_id: 1 };
                let valid_px = px == 16 || px == 32;
                let exp = al == 1 && valid_px && cnt < 2;
                let r = desktop_tray::add_icon(t, px);
                let post = if exp {
                    r.rc == 0 && r.icon_id == 1 && t.count == cnt + 1
                } else {
                    r.rc > 0 && r.icon_id == 0 && t.count == cnt
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
