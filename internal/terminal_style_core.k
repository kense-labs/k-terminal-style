namespace terminal_style_core;

fn degrade_color(idx: i64, cap: i64) -> i64 {
    if cap == 0 { return 0; }
    if cap == 1 { return idx % 16; }
    return idx;
}
