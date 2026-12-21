namespace locale_gettext;

import std;
import .internal.locale_gettext_core;

struct MsgResult {
    ok:          bool     = false,
    rc:          i64      = 0,
    fallback:    bool     = false,
    used_plural: bool     = false,
    text:        u8[..31] = "",
}

inline fn gettext_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_message_query"; }
    return "unknown_error";
}

inline fn lookup_message(locale_id: i64, key: const u8[:], count: i64) -> MsgResult {
    if key.len == 0 || key.len > 31 || locale_id < 0 || locale_id > 1 || count < 0 {
        return MsgResult { ok: false, rc: 1, .. };
    }
    let plural = locale_gettext_core::is_plural(locale_id, count);
    if key == "file" {
        var r = MsgResult { ok: true, rc: 0, fallback: false, used_plural: plural, .. };
        if locale_id == 1 {
            r.text = "wenjian";
        } else {
            r.text = if plural { "files" } else { "file" };
        }
        return r;
    }
    var fb = MsgResult { ok: true, rc: 0, fallback: true, used_plural: false, .. };
    fb.text = key;
    return fb;
}
