namespace web_extract_core;
import std;

fn find_param(raw: const u8[:], key: const u8[:], vs: i64&, ve: i64&) -> bool {
    var start: i64 = 0;
    for i in 0..raw.len + 1 {
        if i == raw.len || raw[i] == 38 {
            let seg = raw[start..i];
            var eq: i64 = -1;
            for j in seg.len {
                if seg[j] == 61 { eq = j; break; }
            }
            if eq > 0 && seg[..eq] == key {
                vs = start + eq + 1;
                ve = i;
                return true;
            }
            start = i + 1;
        }
    }
    return false;
}

fn parse_i64(s: const u8[:], ok: bool&) -> i64 {
    if s.len == 0 { ok = false; return 0; }
    var neg = false;
    var i: i64 = 0;
    if s[0] == 45 { neg = true; i = 1; }
    if i >= s.len { ok = false; return 0; }
    var v: i64 = 0;
    while i < s.len {
        let c = s[i];
        if c < 48 || c > 57 { ok = false; return 0; }
        v = v * 10 + (c - 48) as i64;
        if v > 1000000000 { ok = false; return 0; }
        i += 1;
    }
    ok = true;
    return if neg { -v } else { v };
}
