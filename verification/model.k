import std;
import terminal_style from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for fg_i in 0..4 {
        for cap in 0..4 {
            for at_i in 0..3 {
                let fg = if fg_i == 0 { -1 } else if fg_i == 1 { 7 } else if fg_i == 2 { 196 } else { 260 };
                let at = if at_i == 0 { 0 } else if at_i == 1 { 5 } else { 20 };
                let exp = fg >= 0 && fg <= 255 && at >= 0 && at <= 15 && cap >= 0 && cap <= 2;
                let r = terminal_style::resolve_style(fg, at, cap);
                let exp_fg = if !exp { 0 } else if cap == 0 { 0 } else if cap == 1 { fg % 16 } else { fg };
                let post = if exp {
                    r.rc == 0 && r.fg == exp_fg && r.attrs == at
                } else {
                    r.rc == 1 && r.fg == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
