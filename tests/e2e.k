import std;
import cli_table from "..";

fn main() {
    var spec = cli_table::TableSpec { cols: 2, col_width: 4, max_width: 20, border: true, right_align: false };
    let r = cli_table::print_table(spec, "id", "ok");
    assert(r.ok && r.rc == 0 && r.line_width == 15);
    assert(r.output[..] == "| id   | ok   |");

    var bad = cli_table::TableSpec { cols: 3, col_width: 8, max_width: 20, border: true, right_align: false };
    let e = cli_table::print_table(bad, "a", "b");
    assert(!e.ok && e.rc == 2);
    assert(cli_table::table_diagnostic(e.rc) == "table_width_exceeded");

    var iso = cli_table::TableSpec { cols: 2, col_width: 4, max_width: 12, border: false, right_align: true };
    let r2 = cli_table::print_table(iso, "1", "2");
    assert(r2.ok && r2.output[..] == "   1    2");
    assert(cli_table::table_diagnostic(99) == "unknown_error");
    var bad0 = cli_table::TableSpec { cols: 0, col_width: 4, max_width: 20, border: true, right_align: false };
    let e0 = cli_table::print_table(bad0, "a", "b");
    assert(!e0.ok && e0.rc == 1);
    var t3 = cli_table::TableSpec { cols: 3, col_width: 3, max_width: 30, border: true, right_align: false };
    let r3 = cli_table::print_table(t3, "a", "b");
    assert(r3.ok && r3.output[..] == "| a   | b   | -   |");
    print("E2E OK");
}
