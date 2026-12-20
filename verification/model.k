import std;
import locale_gettext from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for loc in 0..3 {
        for k_i in 0..3 {
            for cnt_i in 0..4 {
                let key: const u8[:] = if k_i == 0 { "" } else if k_i == 1 { "file" } else { "other" };
                let cnt = cnt_i - 1;
                let exp = loc <= 1 && key.len > 0 && cnt >= 0;
                let r = locale_gettext::lookup_message(loc, key, cnt);
                let epl = loc == 0 && cnt != 1 && k_i == 1;
                let post = if exp {
                    r.rc == 0 && r.fallback == (k_i == 2) && r.used_plural == epl && r.text.len > 0
                } else {
                    r.rc == 1 && r.text.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
