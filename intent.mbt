// ---------- 实验意图对照 ----------

///|
/// 实验意图：老师/手册要求配成什么样。
/// 用 parse_intent 从简单文本解析，也可以直接构造。
#derive(Debug)
pub(all) struct LabIntent {
  vlans : Array[Int32]
  gateways : Array[(Int32, String, Int32)]
  subnets : Array[(String, Int64, Int32)]
  trunk_allow : Array[Int32]
  access_assignments : Array[(String, Int32)]
}

///|
/// 意图达成情况：总项数、达成项数、达成率百分比（向下取整，
/// 无要求时 100）、分类 (分类, 达成, 总数)、未达成清单（逐项短标签）。
#derive(Debug)
pub(all) struct IntentScore {
  total : Int32
  achieved : Int32
  percent : Int32
  categories : Array[(String, Int32, Int32)]
  unmet : Array[String]
}

///|
/// 解析意图文本，一行一条，`#` 开头是注释：
/// `vlan 10`、`gateway 10 192.168.10.1/24`、`subnet 192.168.20.0/24`、
/// `trunk-allow 10 20`、`access GigabitEthernet0/0/1 vlan 10`
/// 写错的项（VLAN 编号越界、网段/前缀格式不对）不悄悄丢掉，
/// 留下来在对照时报「意图写法不对」，达成率也不会虚高。
pub fn parse_intent(text : String) -> LabIntent {
  let vlans : Array[Int32] = []
  let gateways : Array[(Int32, String, Int32)] = []
  let subnets : Array[(String, Int64, Int32)] = []
  let trunk_allow : Array[Int32] = []
  let access_assignments : Array[(String, Int32)] = []
  for line in split_lines(text) {
    let tokens = split_tokens(line)
    if tokens.length() == 0 {
      continue
    }
    let head = lower_ascii(tokens[0])
    if head == "vlan" && tokens.length() >= 2 {
      for vlan in parse_vlan_list(tokens, 1) {
        if !contains_int(vlans, vlan) {
          vlans.push(vlan)
        }
      }
      // parse_vlan_list 只保留合法编号，越界的原始编号也要留下来报
      for i in 1..<tokens.length() {
        match parse_int(tokens[i]) {
          Some(vlan) =>
            if (vlan < 1 || vlan > 4094) && !contains_int(vlans, vlan) {
              vlans.push(vlan)
            }
          None => ()
        }
      }
    } else if head == "gateway" && tokens.length() >= 3 {
      match parse_int(tokens[1]) {
        Some(vlan) => {
          let mut ip_text = tokens[2]
          let mut prefix = -1
          if tokens[2].contains("/") {
            let parts : Array[String] = []
            let mut cur = StringBuilder()
            for c in tokens[2] {
              if c == '/' {
                parts.push(cur.to_string())
                cur = StringBuilder()
              } else {
                cur.write_char(c)
              }
            }
            parts.push(cur.to_string())
            if parts.length() == 2 {
              ip_text = parts[0]
              match parse_int(parts[1]) {
                Some(v) =>
                  // 前缀越界记 -2，对照时报意图写法不对
                  prefix = if v >= 0 && v <= 32 { v } else { -2 }
                None => prefix = -2
              }
            } else {
              prefix = -2
            }
          }
          gateways.push((vlan, ip_text, prefix))
        }
        None => ()
      }
    } else if head == "subnet" && tokens.length() >= 2 {
      let mut recorded = false
      if tokens[1].contains("/") {
        let parts : Array[String] = []
        let mut cur = StringBuilder()
        for c in tokens[1] {
          if c == '/' {
            parts.push(cur.to_string())
            cur = StringBuilder()
          } else {
            cur.write_char(c)
          }
        }
        parts.push(cur.to_string())
        if parts.length() == 2 {
          match (parse_ipv4(parts[0]), parse_int(parts[1])) {
            (Some(v), Some(prefix)) =>
              if prefix >= 0 && prefix <= 32 {
                subnets.push((tokens[1], network_of(v, prefix), prefix))
                recorded = true
              }
            _ => ()
          }
        }
      }
      if !recorded {
        // 格式不对的网段要求也记下来（前缀 -2），对照时报写法不对
        subnets.push((tokens[1], -1, -2))
      }
    } else if head == "trunk-allow" {
      for vlan in parse_vlan_list(tokens, 1) {
        if !contains_int(trunk_allow, vlan) {
          trunk_allow.push(vlan)
        }
      }
      for i in 1..<tokens.length() {
        match parse_int(tokens[i]) {
          Some(vlan) =>
            if (vlan < 1 || vlan > 4094) && !contains_int(trunk_allow, vlan) {
              trunk_allow.push(vlan)
            }
          None => ()
        }
      }
    } else if head == "access" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[2]) == "vlan" {
      match parse_int(tokens[3]) {
        Some(vlan) => access_assignments.push((tokens[1], vlan))
        None => ()
      }
    }
  }
  { vlans, gateways, subnets, trunk_allow, access_assignments, }
}

///|
/// 逐项对照的内部结果：(分类, 逐项标签, 诊断?)，诊断为空表示该项达成。
/// check_intent 与 intent_score 共用这一份，达成率和诊断不会各算各的。
fn intent_items(
  config_text : String,
  intent : LabIntent,
) -> Array[(String, String, Diagnostic?)] {
  let items : Array[(String, String, Diagnostic?)] = []
  let config = parse_config(config_text)
  for vlan in intent.vlans {
    let label = "VLAN \{vlan} 已建"
    if vlan < 1 || vlan > 4094 {
      items.push(
        (
          "VLAN",
          label,
          Some(
            error_diag(
              1,
              "实验要求里写的 VLAN 编号 \{vlan} 超出 1-4094，意图这一行本身写错了。",
              "把意图改成实验拓扑里的 VLAN 号，如 vlan 10",
            ),
          ),
        ),
      )
    } else if vlan != 1 && !contains_int(config.vlans, vlan) {
      items.push(
        (
          "VLAN",
          label,
          Some(
            error_diag(
              1,
              "实验要求建 VLAN \{vlan}，但配置里没建。",
              "敲 vlan batch \{vlan}",
            ),
          ),
        ),
      )
    } else {
      items.push(("VLAN", label, None))
    }
  }
  for (vlan, ip_text, prefix) in intent.gateways {
    let label = "VLAN \{vlan} 网关 \{ip_text}\{if prefix >= 0 { "/\{prefix}" } else { "" }}"
    if vlan < 1 || vlan > 4094 {
      items.push(
        (
          "网关",
          label,
          Some(
            error_diag(
              1,
              "实验要求里网关的 VLAN 编号 \{vlan} 超出 1-4094，意图这一行本身写错了。",
              "把意图改成如 gateway 10 192.168.10.1/24",
            ),
          ),
        ),
      )
      continue
    }
    if prefix == -2 {
      items.push(
        (
          "网关",
          label,
          Some(
            error_diag(
              1,
              "实验要求里 VLAN \{vlan} 网关的前缀长度写法不对，前缀只能是 0-32，意图这一行本身写错了。",
              "把意图改成如 gateway \{vlan} \{ip_text}/24",
            ),
          ),
        ),
      )
      continue
    }
    match parse_ipv4(ip_text) {
      None => {
        items.push(
          (
            "网关",
            label,
            Some(
              error_diag(
                1,
                "实验要求里 VLAN \{vlan} 网关地址「\{ip_text}」不是合法 IP，意图这一行本身写错了。",
                "把意图改成如 gateway \{vlan} 192.168.10.1/24",
              ),
            ),
          ),
        )
        continue
      }
      Some(_) => ()
    }
    let mut found : InterfaceConfig? = None
    for iface in config.interfaces {
      if iface.vlanif_id == vlan {
        found = Some(iface)
      }
    }
    match found {
      None =>
        items.push(
          (
            "网关",
            label,
            Some(
              error_diag(
                1,
                "实验要求 VLAN \{vlan} 的网关是 \{ip_text}，但配置里没有 Vlanif\{vlan} 接口。",
                "敲 interface Vlanif\{vlan}，进去配 ip address \{ip_text} \{if prefix >= 0 { "\{prefix}" } else { "255.255.255.0" }}",
              ),
            ),
          ),
        )
      Some(iface) =>
        if iface.ip_text != ip_text {
          items.push(
            (
              "网关",
              label,
              Some(
                error_diag(
                  iface.ip_line,
                  "VLAN \{vlan} 网关配错了：实验要求 \{ip_text}，实际 Vlanif\{vlan} 配的是 \{if iface.ip_text == "" { "（没配 IP）" } else { iface.ip_text }}。终端网关指 \{ip_text} 会找不到出口。",
                  "进 interface Vlanif\{vlan} 把 ip address 改成 \{ip_text}",
                ),
              ),
            ),
          )
        } else if prefix >= 0 && iface.prefix >= 0 && iface.prefix != prefix {
          items.push(
            (
              "网关",
              label,
              Some(
                warning_diag(
                  iface.ip_line,
                  "VLAN \{vlan} 网关 IP 对了，但掩码和实验要求不一致：要求 /\{prefix}，实际 /\{iface.prefix}。",
                  "把 Vlanif\{vlan} 的掩码改成 /\{prefix}",
                ),
              ),
            ),
          )
        } else {
          items.push(("网关", label, None))
        }
    }
  }
  for (subnet_text, subnet_net, prefix) in intent.subnets {
    let label = "网段 \{subnet_text} 有接口"
    if prefix == -2 {
      items.push(
        (
          "网段",
          label,
          Some(
            error_diag(
              1,
              "实验要求里的网段「\{subnet_text}」写法不对，要写成网段地址/前缀（前缀 0-32），意图这一行本身写错了。",
              "把意图改成如 subnet 192.168.20.0/24",
            ),
          ),
        ),
      )
      continue
    }
    let mut exists = false
    for iface in config.interfaces {
      if iface.ip_value >= 0 &&
        iface.prefix == prefix &&
        iface.mask_valid &&
        network_of(iface.ip_value, prefix) == subnet_net {
        exists = true
      }
    }
    if !exists {
      items.push(
        (
          "网段",
          label,
          Some(
            error_diag(
              1,
              "实验要求有网段 \{subnet_text}，但配置里没有任何接口落在这个网段。",
              "对照拓扑给对应接口/Vlanif 配上这个网段的 IP",
            ),
          ),
        ),
      )
    } else {
      items.push(("网段", label, None))
    }
  }
  if intent.trunk_allow.length() > 0 {
    let label = "trunk 放行 VLAN \{vlan_set_text(intent.trunk_allow)}"
    let mut has_invalid = false
    for vlan in intent.trunk_allow {
      if vlan < 1 || vlan > 4094 {
        has_invalid = true
      }
    }
    if has_invalid {
      items.push(
        (
          "Trunk放行",
          label,
          Some(
            error_diag(
              1, "实验要求 trunk-allow 里有超出 1-4094 的 VLAN 编号，意图这一行本身写错了。",
              "把意图改成如 trunk-allow 10 20",
            ),
          ),
        ),
      )
    } else {
      let mut any_trunk = false
      let mut satisfied = false
      for iface in config.interfaces {
        if iface.link_type == "trunk" {
          any_trunk = true
          if iface.allow_all {
            satisfied = true
          } else {
            let mut all_allowed = true
            for vlan in intent.trunk_allow {
              if !contains_int(iface.allow_pass, vlan) {
                all_allowed = false
              }
            }
            if all_allowed {
              satisfied = true
            }
          }
        }
      }
      if !any_trunk {
        items.push(
          (
            "Trunk放行",
            label,
            Some(
              error_diag(
                1,
                "实验要求 trunk 放行 VLAN \{vlan_set_text(intent.trunk_allow)}，但配置里一个 trunk 接口都没有。",
                "把互联口配成 port link-type trunk 并放行这些 VLAN",
              ),
            ),
          ),
        )
      } else if !satisfied {
        items.push(
          (
            "Trunk放行",
            label,
            Some(
              error_diag(
                1,
                "实验要求 trunk 放行 VLAN \{vlan_set_text(intent.trunk_allow)}，但没有一个 trunk 接口把这些 VLAN 全放行。",
                "在 trunk 口敲 port trunk allow-pass vlan \{vlan_set_text(intent.trunk_allow)}",
              ),
            ),
          ),
        )
      } else {
        items.push(("Trunk放行", label, None))
      }
    }
  }
  for (iface_name, vlan) in intent.access_assignments {
    let label = "接口 \{iface_name} 划入 VLAN \{vlan}"
    if vlan < 1 || vlan > 4094 {
      items.push(
        (
          "接口划分",
          label,
          Some(
            error_diag(
              1,
              "实验要求里接口 \{iface_name} 的 VLAN 编号 \{vlan} 超出 1-4094，意图这一行本身写错了。",
              "把意图改成如 access \{iface_name} vlan 10",
            ),
          ),
        ),
      )
      continue
    }
    match find_interface(config, iface_name) {
      None =>
        items.push(
          (
            "接口划分",
            label,
            Some(
              error_diag(
                1,
                "实验要求接口 \{iface_name} 划入 VLAN \{vlan}，但配置里找不到这个接口。",
                "确认接口名，或进 interface \{iface_name} 配 port link-type access 和 port default vlan \{vlan}",
              ),
            ),
          ),
        )
      Some(iface) =>
        if iface.default_vlan != vlan {
          items.push(
            (
              "接口划分",
              label,
              Some(
                error_diag(
                  if iface.default_vlan_line > 0 {
                    iface.default_vlan_line
                  } else {
                    iface.line
                  },
                  "接口 \{iface_name} 应该划入 VLAN \{vlan}，实际\{if iface.default_vlan > 0 { "在 VLAN \{iface.default_vlan}" } else { "没配 port default vlan" }}。接这个口的终端会进错 VLAN。",
                  "进 interface \{iface_name} 敲 port link-type access 和 port default vlan \{vlan}",
                ),
              ),
            ),
          )
        } else {
          items.push(("接口划分", label, None))
        }
    }
  }
  items
}

///|
/// 实际配置和实验意图逐项对照，输出差异（缺了什么、配错了什么）。
pub fn check_intent(
  config_text : String,
  intent : LabIntent,
) -> Array[Diagnostic] {
  let diagnostics : Array[Diagnostic] = []
  for (_, _, diag) in intent_items(config_text, intent) {
    match diag {
      Some(d) => diagnostics.push(d)
      None => ()
    }
  }
  sort_diagnostics(diagnostics)
  diagnostics
}

///|
/// 实验意图达成率：逐项算达成/未达成，给总百分比、分类达成和未达成清单。
/// 掩码不一致这类提醒也算未完全达成（和诊断条数一一对应）。
pub fn intent_score(config_text : String, intent : LabIntent) -> IntentScore {
  score_of_items(intent_items(config_text, intent))
}

///|
fn score_of_items(items : Array[(String, String, Diagnostic?)]) -> IntentScore {
  let total = items.length()
  let unmet : Array[String] = []
  let mut achieved = 0
  for (_, label, diag) in items {
    match diag {
      Some(_) => unmet.push(label)
      None => achieved += 1
    }
  }
  let categories : Array[(String, Int32, Int32)] = []
  for category in ["VLAN", "网关", "网段", "Trunk放行", "接口划分"] {
    let mut cat_achieved = 0
    let mut cat_total = 0
    for (cat, _, diag) in items {
      if cat == category {
        cat_total += 1
        match diag {
          Some(_) => ()
          None => cat_achieved += 1
        }
      }
    }
    if cat_total > 0 {
      categories.push((category, cat_achieved, cat_total))
    }
  }
  let percent = if total == 0 { 100 } else { achieved * 100 / total }
  { total, achieved, percent, categories, unmet, }
}

///|
/// 意图对照的中文报告，带达成率、分类达成和未达成清单。
pub fn intent_report(config_text : String, intent_text : String) -> String {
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
  let score = score_of_items(items)
  let out = StringBuilder()
  out.write_string("# 实验意图对照报告\n\n")
  out.write_string(
    "达成率 \{score.percent}%（\{score.achieved}/\{score.total} 项达成）",
  )
  if score.categories.length() > 0 {
    out.write_string("：")
    for i in 0..<score.categories.length() {
      let (category, cat_achieved, cat_total) = score.categories[i]
      if i > 0 {
        out.write_string("；")
      }
      out.write_string("\{category} \{cat_achieved}/\{cat_total}")
    }
  }
  out.write_string("\n\n")
  if diagnostics.length() == 0 {
    out.write_string(
      "✅ 全部对上：实验要求的 VLAN、网关、网段、trunk 放行和接口划分都配对了。\n",
    )
    return out.to_string()
  }
  out.write_string("未达成清单：\n")
  for label in score.unmet {
    out.write_string("- \{label}\n")
  }
  out.write_string("\n和实验要求差了 \{diagnostics.length()} 处：\n\n")
  for diag in diagnostics {
    let label = match diag.severity {
      Error => "错误"
      Warning => "提醒"
    }
    out.write_string("- 【\{label}】\{diag.message}\n")
    out.write_string("  改法：`\{diag.fix}`\n")
  }
  out.to_string()
}
