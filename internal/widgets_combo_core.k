namespace widgets_combo_core;

inline fn has_prefix(item: const u8[:], query: const u8[:]) -> bool {
    if query.len > item.len { return false; }
    for i in 0..query.len {
        if item[i] != query[i] { return false; }
    }
    return true;
}
