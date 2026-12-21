# `json_merge` API

Namespace: `json_merge`

## Public Functions

- `merge_diagnostic(rc: i64) -> const u8[:]` — Returns a human-readable error message for status code `rc`.
- `merge_patch(target: const u8[:], patch: const u8[:], limit: i64, out: u8[>..]&, path: u8[>..]&, offset: i64&, in_patch: bool&) -> i64` — Applies RFC 7396 JSON Merge Patch `patch` to `target` with nesting limit `limit`, appending the merged JSON to `out` on success (`rc == 0`).
- `merge_patch_str(target: const u8[:], patch: const u8[:], limit: i64) -> u8[>..], i64` — Convenience wrapper returning `(merged_bytes, rc)`.
- `merge_many(target: const u8[:], patch1: const u8[:], patch2: const u8[:], limit: i64, out: u8[>..]&) -> i64` — Applies two merge patches sequentially (`patch1` then `patch2`).
- `is_valid_patch(patch: const u8[:], limit: i64) -> bool` — Returns `true` if `patch` is valid JSON within `limit`.
- `is_noop_patch(patch: const u8[:], limit: i64) -> bool` — Returns `true` if `patch` is an empty JSON object (`{}`).
