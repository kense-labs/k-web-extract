import std;
import web_extract from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let qs = ["limit=1", "limit=5", "limit=10", "limit=0", "limit=11", "limit=x", "other=2"];
    let vals = [1, 5, 10, 0, 11, -99, -100];
    for qi in 7 {
        for req_i in 2 {
            let req = req_i == 1;
            let r = web_extract::extract_arg(qs[qi], "limit", req, 1, 10, 5);
            let exp = if qi == 6 { !req } else { vals[qi] >= 1 && vals[qi] <= 10 };
            let post = if exp {
                r.rc == 0 && (if qi == 6 { r.used_default && r.int_value == 5 } else { !r.used_default && r.int_value == vals[qi] })
            } else {
                r.rc != 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
