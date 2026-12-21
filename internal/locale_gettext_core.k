namespace locale_gettext_core;

// locale_id: 0=en (n != 1), 1=zh (always single form)
inline fn is_plural(locale_id: i64, count: i64) -> bool {
    if locale_id == 1 { return false; }
    return count != 1;
}
