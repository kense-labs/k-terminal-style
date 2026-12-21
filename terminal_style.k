namespace terminal_style;

import std;
import .internal.terminal_style_core;

struct ResolvedStyle {
    ok:    bool = false,
    rc:    i64  = 0,
    fg:    i64  = 0,
    attrs: i64  = 0,
}

inline fn style_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_color_or_capability"; }
    return "unknown_error";
}

// color_cap: 0=mono, 1=ansi16, 2=ansi256
inline fn resolve_style(fg_idx: i64, attrs: i64, color_cap: i64) -> ResolvedStyle {
    if fg_idx < 0 || fg_idx > 255 || attrs < 0 || attrs > 15 || color_cap < 0 || color_cap > 2 {
        return ResolvedStyle { ok: false, rc: 1, .. };
    }
    if color_cap == 0 {
        return ResolvedStyle { ok: true, rc: 0, fg: 0, attrs: attrs };
    }
    let out_fg = terminal_style_core::degrade_color(fg_idx, color_cap);
    return ResolvedStyle { ok: true, rc: 0, fg: out_fg, attrs: attrs };
}
