///|
/// 帮助文本：直接用核心 cli_usage（已含读文件/管道用法）。
fn usage() -> String {
  @doctor.cli_usage()
}

///|
fn fail(message : String) -> Unit {
  println(message)
  println(usage())
  @env.exit(2)
}

///|
async fn main {
  let args = @env.args()
  // args[0] 是程序名
  let mut json = false
  let mut color = false
  let mut demo = false
  let mut file_path : String? = None
  let mut use_stdin = false
  let parts : Array[String] = []
  let mut i = 1
  while i < args.length() {
    let arg = args[i]
    if arg == "--help" || arg == "-h" {
      println(usage())
      @env.exit(0)
    } else if arg == "--version" || arg == "-v" {
      println(@doctor.version())
      @env.exit(0)
    } else if arg == "--json" {
      json = true
    } else if arg == "--color" {
      color = true
    } else if arg == "--demo" {
      demo = true
    } else if arg == "--file" {
      if i + 1 >= args.length() {
        fail(
          "选项 --file 后面要跟配置文件路径，例如 --file examples/correct.cfg\n",
        )
      }
      if file_path is Some(_) {
        fail("选项 --file 只能给一次。\n")
      }
      i += 1
      file_path = Some(args[i])
    } else if arg.has_prefix("--file=") {
      if file_path is Some(_) {
        fail("选项 --file 只能给一次。\n")
      }
      let path = arg[7:].to_owned()
      if path.length() == 0 {
        fail(
          "选项 --file= 后面要跟配置文件路径，例如 --file=examples/correct.cfg\n",
        )
      }
      file_path = Some(path)
    } else if arg == "--stdin" || arg == "-" {
      use_stdin = true
    } else if arg.length() >= 2 && arg[0] == '-' && arg[1] == '-' {
      // 不认识的 --选项 是参数错误，不要当成配置文本体检
      fail("不认识的选项：\{arg}\n")
    } else {
      parts.push(arg)
    }
    i += 1
  }
  // 配置来源只能选一个（--demo 沿用旧行为：给了就跑示例）
  let sources = (if file_path is Some(_) { 1 } else { 0 }) +
    (if use_stdin { 1 } else { 0 }) +
    (if parts.length() > 0 { 1 } else { 0 })
  if !demo && sources > 1 {
    fail(
      "配置来源只能选一个：--file、--stdin（或 -）、配置文本不要混着给。\n",
    )
  }
  let text = if demo {
    @doctor.example_config()
  } else if file_path is Some(path) {
    read_config_file(path)
  } else if use_stdin {
    let input = @stdio.stdin.text.read_all() catch {
      _ => {
        fail("读取标准输入失败。\n")
        ""
      }
    }
    if input.trim().length() == 0 {
      fail(
        "标准输入是空的，没有读到配置。用法：cat 配置.cfg | moon run cmd/cli -- -\n",
      )
    }
    input
  } else if parts.length() == 1 && parts[0].has_suffix(".cfg") {
    // 单个 .cfg 位置参数按文件路径处理，不再当配置文本
    read_config_file(parts[0])
  } else if parts.length() > 0 {
    let joined = StringBuilder()
    for j in 0..<parts.length() {
      if j > 0 {
        joined.write_string("\n")
      }
      joined.write_string(parts[j])
    }
    joined.to_string()
  } else {
    println(usage())
    @env.exit(2)
  }
  if json {
    println(@doctor.report_json(text))
  } else if color {
    println(@doctor.report_colored(text))
  } else {
    println(@doctor.report(text))
  }
  @env.exit(@doctor.exit_code_of(text))
}

///|
/// 读配置文件；不存在/读不了/为空都中文报错、退出码 2。
async fn read_config_file(path : String) -> String {
  let content = @fs.read_text(path) catch {
    _ => {
      fail(
        "读不到配置文件：\{path}（文件不存在或没有读取权限）\n",
      )
      ""
    }
  }
  if content.trim().length() == 0 {
    fail("配置文件是空的：\{path}\n")
  }
  content
}
