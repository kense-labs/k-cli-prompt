namespace cli_prompt;

import std;
import os;

inline fn accept(line: const u8[:], fallback: const u8[:], limit: i64, out: u8[>..]&) -> bool {
    let value = if line.len == 0 { fallback } else { line };
    if value.len > limit || contains(value, 0) || contains(value, 10) || contains(value, 13) { return false; }
    out.append(value); return true;
}
inline fn ask_input(prompt: const u8[:], fallback: const u8[:], limit: i64, out: u8[>..]&) -> bool {
    if prompt.len > 0 { print(prompt); }
    var b: u8[>..] = []; if !read_line(b) { return false; }
    return accept(b, fallback, limit, out);
}
