import std;
import locale_gettext from "..";

fn main() {
    let p = locale_gettext::lookup_message(0, "file", 3);
    assert(p.ok && !p.fallback && p.used_plural && p.text[..] == "files");

    let bad = locale_gettext::lookup_message(0, "", 1);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_gettext::gettext_diagnostic(bad.rc) == "invalid_message_query");

    let fb = locale_gettext::lookup_message(1, "unknown_key", 2);
    assert(fb.ok && fb.fallback && fb.text[..] == "unknown_key");
    assert(locale_gettext::gettext_diagnostic(0) == "ok");
    assert(locale_gettext::gettext_diagnostic(1) == "invalid_message_query");
    assert(locale_gettext::gettext_diagnostic(99) == "unknown_error");
    let cov_zh = locale_gettext::lookup_message(1, "file", 2);
    assert(cov_zh.ok && !cov_zh.fallback && cov_zh.text[..] == "wenjian");
    print("E2E OK");
}
