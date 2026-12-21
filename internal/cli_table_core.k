namespace cli_table_core;

import std;

inline fn calc_table_width(cols: i64, col_w: i64, border: bool) -> i64 {
    let sep = if border { 3 } else { 1 };
    let edges = if border { 4 } else { 0 };
    return cols * col_w + (cols - 1) * sep + edges;
}

inline fn append_pad(out: u8[>..]&, ch: u8, n: i64) {
    for _ in 0..n {
        out.push(ch);
    }
}

inline fn render_cell(out: u8[>..]&, text: const u8[:], width: i64, right_align: bool) {
    let n = if text.len < width { text.len } else { width };
    let pad_n = width - n;
    if right_align {
        append_pad(out, 32, pad_n);
    }
    for i in 0..n {
        out.push(text[i]);
    }
    if !right_align {
        append_pad(out, 32, pad_n);
    }
}
