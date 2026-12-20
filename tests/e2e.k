import std;
import terminal_style from "..";

fn main() {
    let r = terminal_style::resolve_style(196, 3, 1);
    assert(r.ok && r.fg == 4 && r.attrs == 3);

    let bad = terminal_style::resolve_style(300, 1, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(terminal_style::style_diagnostic(bad.rc) == "invalid_color_or_capability");

    let mono = terminal_style::resolve_style(196, 1, 0);
    assert(mono.ok && mono.fg == 0 && mono.attrs == 1);
    assert(terminal_style::style_diagnostic(0) == "ok");
    assert(terminal_style::style_diagnostic(1) == "invalid_color_or_capability");
    assert(terminal_style::style_diagnostic(99) == "unknown_error");
    let cov_256 = terminal_style::resolve_style(196, 3, 2);
    assert(cov_256.ok && cov_256.fg == 196 && cov_256.attrs == 3);
    print("E2E OK");
}
