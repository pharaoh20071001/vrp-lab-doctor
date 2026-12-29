///|
fn main {
  let args = @env.args()
  // args[0] 是程序名
  let mut json = false
  let mut color = false
  let mut demo = false
  let parts : Array[String] = []
  for i in 1..<args.length() {
    let arg = args[i]
    if arg == "--help" || arg == "-h" {
      println(@doctor.cli_usage())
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
    } else if arg.length() >= 2 && arg[0] == '-' && arg[1] == '-' {
      // 不认识的 --选项 是参数错误，不要当成配置文本体检
      println("不认识的选项：\{arg}\n")
      println(@doctor.cli_usage())
      @env.exit(2)
    } else {
      parts.push(arg)
    }
  }
  let text = if demo {
    @doctor.example_config()
  } else if parts.length() > 0 {
    let joined = StringBuilder()
    for i in 0..<parts.length() {
      if i > 0 {
        joined.write_string("\n")
      }
      joined.write_string(parts[i])
    }
    joined.to_string()
  } else {
    println(@doctor.cli_usage())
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
