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
    print("E2E OK");
}
