import std;
import json_merge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k = 0;
    for a in ["0", "null", "[]", "\"中\"", "{}", "false"] {
        for b in ["null", "[]", "\"中\"", "1", "false", "{}"] {
            for limit in 4 {
                var src = str("{\"y\":1,\"x\":"); src.append(a); src.push(125);
                var patch = str("{\"x\":"); patch.append(b); patch.push(125);
                var want = str("!{\"y\":1"); if b != "null" { want.append(",\"x\":"); want.append(b); } want.push(125);
                let deep = a == "[]" || a == "{}" || b == "[]" || b == "{}";
                let valid = limit >= 1 && (!deep || limit >= 2);
                var out = str("!"); var p = str(""); var off = 0; var side = false;
                let rc = json_merge::merge_patch(src, patch, limit, out, p, off, side);
                let ok = if valid { out[..] == want[..] && p.len == 0 } else { rc == 2 && out[..] == "!" && (if limit == 0 { p.len == 0 && !side } else { p[..] == "/x" && side == (a != "[]" && a != "{}") }) };
                law(k, valid, rc == 0, ok); k += 1;
            }
        }
    }
    var m2: u8[>..] = [];
    let rc2 = json_merge::merge_many("{\"a\":1}", "{\"b\":2}", "{\"a\":null}", 4, m2);
    law(k, true, rc2 == 0, m2[..] == "{\"b\":2}" && json_merge::is_noop_patch("{}", 4));
}
