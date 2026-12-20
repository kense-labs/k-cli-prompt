import std;
import cli_prompt from "..";
import os;

fn main() {
    var direct: u8[>..] = [];
    assert(cli_prompt::accept("hello world", "fallback", 20, direct));
    assert(direct == "hello world");
    assert(cli_prompt::accept("", "-fb", 20, direct));
    assert(direct == "hello world-fb");
    assert(!cli_prompt::accept("too long input", "fb", 5, direct));
    assert(!cli_prompt::accept("bad\nline", "fb", 20, direct));
    var args = str(""); for a in ["k", "run", "tests/child.k"] { args.append(a); args.push(0); } args.push(0);
    let id = proc_spawn_ex(args, "", "", true, "two words\n\n", true, false); assert(id > 0);
    let status = proc_wait(id); var b: u8[>..] = []; proc_read_out(id, b, 256); proc_close(id); assert(status == 0 && trim(b) == "two words-default");
    print("E2E OK");
}
