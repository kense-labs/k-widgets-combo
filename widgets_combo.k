namespace widgets_combo;

import std;
import .internal.widgets_combo_core;

struct ComboResult {
    ok:          bool = false,
    rc:          i64  = 0,
    matched:     bool = false,
    matched_len: i64  = 0,
}

inline fn combo_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "combo_disabled"; }
    if rc == 2 { return "empty_choice_item"; }
    return "unknown_error";
}

inline fn filter_choices(disabled: bool, item: const u8[:], query: const u8[:]) -> ComboResult {
    if disabled {
        return ComboResult { ok: false, rc: 1, .. };
    }
    if item.len == 0 {
        return ComboResult { ok: false, rc: 2, .. };
    }
    if query.len > item.len {
        return ComboResult { ok: true, rc: 0, matched: false, matched_len: 0 };
    }
    let m = widgets_combo_core::has_prefix(item, query);
    return ComboResult { ok: true, rc: 0, matched: m, matched_len: if m { query.len } else { 0 } };
}
