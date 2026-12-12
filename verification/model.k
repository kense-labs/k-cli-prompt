import std;
import cli_prompt from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 { var out: u8[>..] = []; let n = i % 16; let s = "abcdefghijklmno"[..n]; let ok = cli_prompt::accept(s, "x", i / 16, out);
        law(i, max(1, n) <= i / 16, ok, if ok { out.len == max(1, n) } else { out.len == 0 }); }
}
