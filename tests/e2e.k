import std;
import time_format from "..";
fn main() {
    let pattern = "%Y-%m-%dT%H:%M:%S%z %j %u %%"; var a = str("");
    assert(time_format::format_wall(-1, 0, pattern, a) == 0 && a[..] == "1969-12-31T23:59:59+0000 365 3 %");
    var b = str(""); assert(time_format::format_wall(951782400, 345, pattern, b) == 0 && b[..] == "2000-02-29T05:45:00+0545 060 2 %");
    assert(time_format::format_diagnostic(time_format::format_wall(0, 0, "%Y%", b)) == "invalid directive" && b[..] == "2000-02-29T05:45:00+0545 060 2 %");
    assert(time_format::format_wall(-62135596800, -1, pattern, b) == 1 && time_format::format_wall(253402300799, 1, pattern, b) == 1);
    var c = str(""); assert(time_format::format_wall(-1, 0, pattern, c) == 0 && c[..] == a[..]);
    var d = str(""); assert(time_format::format_wall(-62135596800, 0, "%Y年%m月%d日", d) == 0 && d[..] == "0001年01月01日");
    print("E2E OK");
}
