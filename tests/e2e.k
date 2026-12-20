import std;
import web_extract from "..";

fn main() {
    // 01: extract present value & optional default
    let r1 = web_extract::extract_arg("page=3&limit=50", "limit", true, 1, 50, 10);
    assert(r1.ok && r1.present && r1.int_value == 50 && !r1.used_default);
    let r2 = web_extract::extract_arg("page=3", "limit", false, 1, 50, 10);
    assert(r2.ok && !r2.present && r2.int_value == 10 && r2.used_default);

    // 02: diagnostics for missing required, bad syntax, out of bounds
    let e1 = web_extract::extract_arg("page=3", "limit", true, 1, 50, 10);
    assert(!e1.ok && e1.rc == 2 && web_extract::extract_diagnostic(e1.rc) == "missing_required_parameter");
    let e2 = web_extract::extract_arg("limit=abc", "limit", true, 1, 50, 10);
    assert(!e2.ok && e2.rc == 3 && web_extract::extract_diagnostic(e2.rc) == "invalid_integer_syntax");
    let e3 = web_extract::extract_arg("limit=51", "limit", true, 1, 50, 10);
    assert(!e3.ok && e3.rc == 4 && web_extract::extract_diagnostic(e3.rc) == "integer_out_of_bounds");

    // 03: isolated replay
    let r3 = web_extract::extract_arg("limit=1", "limit", true, 1, 50, 10);
    assert(r3.ok && r3.int_value == 1);
    // diagnostic coverage
    assert(web_extract::extract_diagnostic(0) == "ok");
    assert(web_extract::extract_diagnostic(1) == "invalid_parameter_name");
    assert(web_extract::extract_diagnostic(2) == "missing_required_parameter");
    assert(web_extract::extract_diagnostic(3) == "invalid_integer_syntax");
    assert(web_extract::extract_diagnostic(4) == "integer_out_of_bounds");
    assert(web_extract::extract_diagnostic(99) == "unknown_extract_error");
    assert(web_extract::extract_diagnostic(-1) == "unknown_extract_error");
    // edge coverage
    let e4 = web_extract::extract_arg("limit=10", "", true, 1, 50, 10);
    assert(!e4.ok && e4.rc == 1 && web_extract::extract_diagnostic(e4.rc) == "invalid_parameter_name");
    print("E2E OK");
}
