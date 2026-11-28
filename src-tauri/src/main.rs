// Prevents an additional console window on Windows in release builds.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

fn main() {
    // Claude Desktop starts Earshot this way to reach its meetings (see `claude.rs`).
    let args: Vec<String> = std::env::args().collect();
    if args.get(1).map(String::as_str) == Some("--mcp") {
        std::process::exit(earshot_lib::serve_mcp(&args[2..]));
    }
    earshot_lib::run()
}
