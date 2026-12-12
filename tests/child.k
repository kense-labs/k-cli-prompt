import std;
import cli_prompt from "..";
fn main() { var b: u8[>..] = []; assert(cli_prompt::ask_input("", "x", 20, b)); b.push(45); assert(cli_prompt::ask_input("", "default", 20, b)); print(b); }
