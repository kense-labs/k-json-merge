namespace json_merge;
import std;
import .internal.tree;
import json;
inline fn merge_diagnostic(rc: i64) -> const u8[:] { return tree::message(rc); }
recursive fn apply(a: const u8[:], an: const tree::Node[:], ak: u8[:], x: i64, b: const u8[:], bn: const tree::Node[:], bk: u8[:], y: i64, out: u8[>..]&) {
    let patch = bn[y];
    if patch.kind != 123 { out.append(b[patch.start..patch.stop]); return; }
    out.push(123);
    var count = 0;
    let object = x >= 0 && an[x].kind == 123;
    if object {
        var i = x + 1;
        while i < an[x].next {
            let n = an[i]; let key = ak[n.key..n.end_key];
            if tree::find(bn, bk, y, patch.next, key) < 0 {
                if count > 0 { out.push(44); } count += 1;
                json::format_key(out, key); out.append(a[n.start..n.stop]);
            }
            i = n.next;
        }
    }
    var j = y + 1;
    while j < patch.next {
        let n = bn[j];
        if n.kind != 110 {
            if count > 0 { out.push(44); } count += 1;
            let key = bk[n.key..n.end_key]; json::format_key(out, key);
            var old = -1; if object { old = tree::find(an, ak, x, an[x].next, key); }
            apply(a, an, ak, old, b, bn, bk, j, out);
        }
        j = n.next;
    }
    out.push(125);
}
fn merge_patch(target: const u8[:], patch: const u8[:], limit: i64, out: u8[>..]&, path: u8[>..]&, offset: i64&, in_patch: bool&) -> i64 {
    var an: tree::Node[>..] = []; var bn: tree::Node[>..] = []; var ak = str(""); var bk = str("");
    in_patch = false; let first = tree::parse(target, limit, an, ak, path, offset); if first != 0 { return first; }
    in_patch = true; let second = tree::parse(patch, limit, bn, bk, path, offset); if second != 0 { return second; }
    apply(target, an, ak, 0, patch, bn, bk, 0, out); return 0;
}
