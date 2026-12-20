import std;
import cli_table from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cols in 0..4 {
        for cw in 1..4 {
            for b in 0..2 {
                for mw in 0..2 {
                    let border = b == 1;
                    let max_w = if mw == 0 { 12 } else { 24 };
                    var spec = cli_table::TableSpec { cols: cols, col_width: cw, max_width: max_w, border: border, right_align: false };
                    let valid_spec = cols > 0 && cols <= 4 && cw > 0 && cw <= 16;
                    let sep = if border { 3 } else { 1 };
                    let edges = if border { 4 } else { 0 };
                    let w = if valid_spec { cols * cw + (cols - 1) * sep + edges } else { 0 };
                    let exp = valid_spec && w <= max_w;
                    let r = cli_table::print_table(spec, "ab", "cd");
                    let post = if exp {
                        r.rc == 0 && r.line_width == w && r.output.len == w
                    } else {
                        r.rc > 0 && r.output.len == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
