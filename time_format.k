namespace time_format;
import std;
import .internal.time_civil;
fn format_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "outside years 1-9999"; } if rc == 2 { return "invalid UTC offset"; } return "invalid directive"; }
fn digits(bytes: u8[>..]&, n: i64, width: i64) {
    let s = str(n); if width > s.len { for j in width - s.len { bytes.push(48); } } bytes.append(s);
}
// Fixed minutes east of UTC. Unknown directives do not append partial output.
fn format_wall(seconds: i64, offset_min: i64, pattern: const u8[:], out: u8[>..]&) -> i64 {
    if offset_min < -1439 || offset_min > 1439 { return 2; }
    if seconds < -62135596800 || seconds > 253402300799 { return 1; }
    let local = seconds + offset_min * 60; var d = time_civil::Date { .. }; if time_civil::from_unix(local, d) != 0 { return 1; }
    let time = (local + 62135596800) % 86400; var bytes = str(""); var i = 0;
    while i < pattern.len {
        let c = pattern[i]; i += 1; if c != 37 { bytes.push(c); continue; }
        if i == pattern.len { return 3; } let code = pattern[i]; i += 1;
        if code == '%' { bytes.push(37); }
        else if code == 'Y' { digits(bytes, d.year, 4); }
        else if code == 'm' { digits(bytes, d.month, 2); }
        else if code == 'd' { digits(bytes, d.day, 2); }
        else if code == 'H' { digits(bytes, time / 3600, 2); }
        else if code == 'M' { digits(bytes, time / 60 % 60, 2); }
        else if code == 'S' { digits(bytes, time % 60, 2); }
        else if code == 'u' { digits(bytes, time_civil::ordinal(d) % 7 + 1, 1); }
        else if code == 'j' { digits(bytes, time_civil::ordinal(d) - time_civil::before_year(d.year) + 1, 3); }
        else if code == 'z' {
            let n = if offset_min < 0 { -offset_min } else { offset_min };
            bytes.push(if offset_min < 0 { 45 } else { 43 }); digits(bytes, n / 60, 2); digits(bytes, n % 60, 2);
        } else { return 3; }
    }
    out.append(bytes); return 0;
}
