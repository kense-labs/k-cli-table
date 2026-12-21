namespace cli_table;

import std;
import .internal.cli_table_core;

struct TableSpec {
    cols:        i64  = 2,
    col_width:   i64  = 6,
    max_width:   i64  = 40,
    border:      bool = true,
    right_align: bool = false,
}

struct TableResult {
    ok:         bool      = false,
    rc:         i64       = 0,
    line_width: i64       = 0,
    output:     u8[..127] = "",
}

inline fn table_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_column_spec"; }
    if rc == 2 { return "table_width_exceeded"; }
    return "unknown_error";
}

inline fn print_table(spec: TableSpec&, c0: const u8[:], c1: const u8[:]) -> TableResult {
    if spec.cols <= 0 || spec.cols > 4 || spec.col_width <= 0 || spec.col_width > 16 || spec.max_width <= 0 {
        return TableResult { ok: false, rc: 1, line_width: 0, .. };
    }
    let total_width = cli_table_core::calc_table_width(spec.cols, spec.col_width, spec.border);
    if total_width > spec.max_width {
        return TableResult { ok: false, rc: 2, line_width: total_width, .. };
    }
    var buf: u8[>..] = [];
    if spec.border { buf.append("| "); }
    cli_table_core::render_cell(buf, c0, spec.col_width, spec.right_align);
    if spec.cols >= 2 {
        buf.append(if spec.border { " | " } else { " " });
        cli_table_core::render_cell(buf, c1, spec.col_width, spec.right_align);
    }
    for _ in 2..spec.cols {
        buf.append(if spec.border { " | " } else { " " });
        cli_table_core::render_cell(buf, "-", spec.col_width, spec.right_align);
    }
    if spec.border { buf.append(" |"); }
    var res = TableResult { ok: true, rc: 0, line_width: total_width, .. };
    let cap = if buf.len <= 127 { buf.len } else { 127 };
    res.output = buf[0..cap];
    return res;
}
