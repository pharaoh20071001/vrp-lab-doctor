// ---------- 报告 ----------

///|
/// 生成中文体检报告（Markdown 兼容的纯文本）。
pub fn report(text : String) -> String {
  let config = parse_config(text)
  let diagnostics = check_config(text)
  let mut errors = 0
  let mut warnings = 0
  for diag in diagnostics {
    match diag.severity {
      Error => errors += 1
      Warning => warnings += 1
    }
  }
  let out = StringBuilder()
  out.write_string("# 华为实验配置体检报告\n\n")
  out.write_string(
    "共检查 \{config.interfaces.length()} 个接口、\{config.vlans.length()} 个已建 VLAN。\n\n",
  )
  if diagnostics.length() == 0 {
    out.write_string(
      "✅ 体检通过：没发现 VLAN 未建、接口关闭、IP 重复、网段冲突或 trunk 没放行的问题。\n",
    )
    out.write_string(
      "如果还是 ping 不通，下一步查对端设备配置、PC 的 IP/网关有没有填对、线有没有接对口。\n",
    )
    return out.to_string()
  }
  out.write_string(
    "❌ 发现 \{errors} 个错误、\{warnings} 个提醒，按行号排好了：\n\n",
  )
  for diag in diagnostics {
    let label = match diag.severity {
      Error => "错误"
      Warning => "提醒"
    }
    out.write_string("- 第 \{diag.line} 行【\{label}】\{diag.message}\n")
    out.write_string("  改法：`\{diag.fix}`\n")
  }
  out.write_string(
    "\n改完再贴回来体检一遍，全绿了再去 ping，少走弯路。\n",
  )
  out.to_string()
}

///|
/// 示例配置：埋了实验课上最常见的几个坑，给 demo 和 README 用。
pub fn example_config() -> String {
  let text =
    #|#
    #|sysname SW1
    #|#
    #|vlan batch 10 20
    #|#
    #|interface GigabitEthernet0/0/1
    #| port link-type access
    #| port default vlan 10
    #|#
    #|interface GigabitEthernet0/0/2
    #| port link-type access
    #| port default vlan 30
    #|#
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #|#
    #|interface Vlanif10
    #| ip address 192.168.10.1 255.255.255.0
    #| shutdown
    #|#
    #|interface Vlanif20
    #| ip address 192.168.10.2 24
    #|#
    #|return
    #|
  text
}

///|
/// 示例配置的体检报告。
pub fn example_report() -> String {
  report(example_config())
}

///|
/// JSON 字符串转义：引号、反斜杠和控制字符。
fn json_escape(text : String) -> String {
  let out = StringBuilder()
  for c in text {
    match c {
      '"' => out.write_string("\\\"")
      '\\' => out.write_string("\\\\")
      '\n' => out.write_string("\\n")
      '\r' => out.write_string("\\r")
      '\t' => out.write_string("\\t")
      _ => out.write_char(c)
    }
  }
  out.to_string()
}

///|
/// 诊断数组的 JSON 片段，单机/拓扑/意图共用。
fn diagnostics_array_json(diagnostics : Array[Diagnostic]) -> String {
  let out = StringBuilder()
  out.write_string("[")
  for i in 0..<diagnostics.length() {
    if i > 0 {
      out.write_string(",")
    }
    let diag = diagnostics[i]
    let severity = match diag.severity {
      Error => "error"
      Warning => "warning"
    }
    out.write_string(
      "{\"line\":\{diag.line},\"severity\":\"\{severity}\",\"message\":\"\{json_escape(diag.message)}\",\"fix\":\"\{json_escape(diag.fix)}\"}",
    )
  }
  out.write_string("]")
  out.to_string()
}

///|
fn count_severities(diagnostics : Array[Diagnostic]) -> (Int32, Int32) {
  let mut errors = 0
  let mut warnings = 0
  for diag in diagnostics {
    match diag.severity {
      Error => errors += 1
      Warning => warnings += 1
    }
  }
  (errors, warnings)
}

///|
/// 诊断列表的 JSON 输出，方便接编辑器、教学平台或脚本：
/// {"errors":1,"warnings":0,"diagnostics":[{"line":4,"severity":"error",
/// "message":"...","fix":"..."}]}
fn diagnostics_json(diagnostics : Array[Diagnostic]) -> String {
  let (errors, warnings) = count_severities(diagnostics)
  "{\"errors\":\{errors},\"warnings\":\{warnings},\"diagnostics\":\{diagnostics_array_json(diagnostics)}}"
}

///|
/// 单机体检的 JSON 输出，形状见 diagnostics_json。
pub fn report_json(text : String) -> String {
  diagnostics_json(check_config(text))
}

///|
/// 两台设备拓扑对比的 JSON 输出：诊断形状与 report_json 相同，
/// 另带 summary 分类汇总 [{"category":"VLAN与Trunk","errors":0,"warnings":1}]。
pub fn topology_json(a_text : String, b_text : String) -> String {
  let tagged = check_topology_categorized(a_text, b_text)
  let diagnostics : Array[Diagnostic] = []
  for (_, diag) in tagged {
    diagnostics.push(diag)
  }
  sort_diagnostics(diagnostics)
  let (errors, warnings) = count_severities(diagnostics)
  let summary = StringBuilder()
  summary.write_string("[")
  let rows = summary_of_tagged(tagged)
  for i in 0..<rows.length() {
    let (category, cat_errors, cat_warnings) = rows[i]
    if i > 0 {
      summary.write_string(",")
    }
    summary.write_string(
      "{\"category\":\"\{json_escape(category)}\",\"errors\":\{cat_errors},\"warnings\":\{cat_warnings}}",
    )
  }
  summary.write_string("]")
  "{\"errors\":\{errors},\"warnings\":\{warnings},\"summary\":\{summary.to_string()},\"diagnostics\":\{diagnostics_array_json(diagnostics)}}"
}

///|
/// 实验意图对照的 JSON 输出：诊断形状与 report_json 相同，另带 score
/// 达成情况 {"total":8,"achieved":6,"percent":75,
/// "categories":[{"name":"VLAN","achieved":2,"total":3}],"unmet":["..."]}。
pub fn intent_json(config_text : String, intent_text : String) -> String {
  let intent = parse_intent(intent_text)
  let items = intent_items(config_text, intent)
  let diagnostics : Array[Diagnostic] = []
  for (_, _, diag) in items {
    match diag {
      Some(d) => diagnostics.push(d)
      None => ()
    }
  }
  sort_diagnostics(diagnostics)
  let (errors, warnings) = count_severities(diagnostics)
  let score = score_of_items(items)
  let categories = StringBuilder()
  categories.write_string("[")
  for i in 0..<score.categories.length() {
    let (name, cat_achieved, cat_total) = score.categories[i]
    if i > 0 {
      categories.write_string(",")
    }
    categories.write_string(
      "{\"name\":\"\{json_escape(name)}\",\"achieved\":\{cat_achieved},\"total\":\{cat_total}}",
    )
  }
  categories.write_string("]")
  let unmet = StringBuilder()
  unmet.write_string("[")
  for i in 0..<score.unmet.length() {
    if i > 0 {
      unmet.write_string(",")
    }
    unmet.write_string("\"\{json_escape(score.unmet[i])}\"")
  }
  unmet.write_string("]")
  "{\"errors\":\{errors},\"warnings\":\{warnings},\"score\":{\"total\":\{score.total},\"achieved\":\{score.achieved},\"percent\":\{score.percent},\"categories\":\{categories.to_string()},\"unmet\":\{unmet.to_string()}},\"diagnostics\":\{diagnostics_array_json(diagnostics)}}"
}

///|
/// 工具版本号。
pub fn version() -> String {
  "0.8.0"
}

///|
/// 退出码约定：0 = 没错误（提醒不算失败），1 = 有错误。脚本/CI 用。
pub fn exit_code_of(text : String) -> Int32 {
  for diag in check_config(text) {
    if diag.severity == Error {
      return 1
    }
  }
  0
}

///|
/// 终端彩色报告：错误红色、提醒黄色、通过绿色（ANSI 转义）。
/// 管道/重定向时请用普通 report，避免颜色码污染文件。
pub fn report_colored(text : String) -> String {
  let diagnostics = check_config(text)
  let mut errors = 0
  let mut warnings = 0
  for diag in diagnostics {
    match diag.severity {
      Error => errors += 1
      Warning => warnings += 1
    }
  }
  let out = StringBuilder()
  out.write_string("\u{1b}[1m华为实验配置体检报告\u{1b}[0m\n")
  if diagnostics.length() == 0 {
    out.write_string(
      "\u{1b}[32m✅ 体检通过，没发现问题。\u{1b}[0m\n",
    )
    return out.to_string()
  }
  out.write_string("发现 \{errors} 个错误、\{warnings} 个提醒：\n")
  for diag in diagnostics {
    match diag.severity {
      Error =>
        out.write_string(
          "\u{1b}[31m- 第 \{diag.line} 行【错误】\{diag.message}\u{1b}[0m\n",
        )
      Warning =>
        out.write_string(
          "\u{1b}[33m- 第 \{diag.line} 行【提醒】\{diag.message}\u{1b}[0m\n",
        )
    }
    out.write_string("  改法：`\{diag.fix}`\n")
  }
  out.to_string()
}

///|
/// CLI 帮助文本。
pub fn cli_usage() -> String {
  let text =
    #|vrp-lab-doctor 华为实验配置体检
    #|
    #|用法：
    #|  moon run cmd/cli -- --demo                          跑内置示例配置
    #|  moon run cmd/cli -- --file examples/correct.cfg     体检一个配置文件
    #|  moon run cmd/cli -- --file=examples/correct.cfg     同上（等号写法）
    #|  moon run cmd/cli -- examples/correct.cfg            同上（单个 .cfg 路径）
    #|  cat 配置.cfg | moon run cmd/cli -- -                从标准输入读配置
    #|  cat 配置.cfg | moon run cmd/cli -- --stdin          同上
    #|  moon run cmd/cli -- "配置文本"                      体检一段配置（多行用引号包住）
    #|  moon run cmd/cli -- --json --file 配置.cfg          输出 JSON 诊断
    #|  moon run cmd/cli -- --color "配置"                  彩色报告
    #|  moon run cmd/cli -- --help                          本帮助
    #|  moon run cmd/cli -- --version                       版本号
    #|
    #|退出码：0 没错误，1 有错误，2 参数不对。
    #|说明：--file/--stdin 可与 --json/--color 组合；配置来源只能选一个。
    #|      作为库使用时直接把文件内容读成 String 调 report/check_config。
    #|
  text
}
