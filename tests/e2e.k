import std;
import json_merge from "..";

fn check(a: const u8[:], b: const u8[:], want: const u8[:]) {
    var out = str(""); var p = str(""); var off = 0; var side = false;
    assert(json_merge::merge_patch(a, b, 8, out, p, off, side) == 0 && out[..] == want);
}

fn main() {
    check("{\"中\":{\"a\":1,\"b\":2},\"x\":0}", "{\"\\u4e2d\":{\"a\":null,\"z\":[null]}}", "{\"x\":0,\"中\":{\"b\":2,\"z\":[null]}}");
    check("[1,2]", "{\"a\":{\"b\":null}}", "{\"a\":{}}");
    check("{\"a\":1}", "null", "null");
    check("true", "[0,1]", "[0,1]");
    var out = str("keep"); var p = str(""); var off = 0; var side = false;
    assert(json_merge::merge_diagnostic(json_merge::merge_patch("{}", "{\"x\":[]}", 1, out, p, off, side)) == "depth limit" && p[..] == "/x" && side && off == 5);
    assert(json_merge::merge_patch("[", "null", 4, out, p, off, side) == 1 && !side && out[..] == "keep");
    check("{\"中\":{\"a\":1,\"b\":2},\"x\":0}", "{\"\\u4e2d\":{\"a\":null,\"z\":[null]}}", "{\"x\":0,\"中\":{\"b\":2,\"z\":[null]}}");
    check("{\"a\":\"😀\"}", "{\"b\":\"ok\"}", "{\"a\":\"😀\",\"b\":\"ok\"}");

    let ms, rc = json_merge::merge_patch_str("{\"a\":1}", "{\"b\":2}", 4);
    assert(rc == 0 && ms[..] == "{\"a\":1,\"b\":2}");
    var m2: u8[>..] = [];
    assert(json_merge::merge_many("{\"a\":1}", "{\"b\":2}", "{\"a\":null}", 4, m2) == 0 && m2[..] == "{\"b\":2}");
    assert(json_merge::is_valid_patch("{\"a\":1}", 4));
    assert(!json_merge::is_valid_patch("[", 4));
    assert(json_merge::is_noop_patch("{}", 4));
    assert(!json_merge::is_noop_patch("{\"a\":1}", 4));

    print("E2E OK");
}
