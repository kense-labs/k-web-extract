namespace web_extract;
import std;
import .internal.web_extract_core;

struct ExtractResult {
    ok:           bool = false,
    rc:           i64  = 0,
    present:      bool = false,
    int_value:    i64  = 0,
    used_default: bool = false,
}

inline fn extract_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_parameter_name"; }
    if rc == 2 { return "missing_required_parameter"; }
    if rc == 3 { return "invalid_integer_syntax"; }
    if rc == 4 { return "integer_out_of_bounds"; }
    return "unknown_extract_error";
}

inline fn extract_arg(
    params:    const u8[:],
    name:      const u8[:],
    required:  bool,
    min_v:     i64,
    max_v:     i64,
    default_v: i64,
) -> ExtractResult {
    if name.len == 0 || min_v > max_v {
        return ExtractResult { ok: false, rc: 1, .. };
    }
    var vs: i64 = 0;
    var ve: i64 = 0;
    if !web_extract_core::find_param(params, name, vs, ve) {
        if required {
            return ExtractResult { ok: false, rc: 2, present: false, .. };
        }
        return ExtractResult { ok: true, rc: 0, present: false, int_value: default_v, used_default: true };
    }
    var ok_i = false;
    let val = web_extract_core::parse_i64(web_extract_core::_k_sub(params[..], vs, ve), ok_i);
    if !ok_i {
        return ExtractResult { ok: false, rc: 3, present: true, .. };
    }
    if val < min_v || val > max_v {
        return ExtractResult { ok: false, rc: 4, present: true, int_value: val, .. };
    }
    return ExtractResult { ok: true, rc: 0, present: true, int_value: val, used_default: false };
}
