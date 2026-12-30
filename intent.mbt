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
/// 解析意图文本，一行一条，`#` 开头是注释：
/// `vlan 10`、`gateway 10 192.168.10.1/24`、`subnet 192.168.20.0/24`、
/// `trunk-allow 10 20`、`access GigabitEthernet0/0/1 vlan 10`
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
                Some(v) => prefix = v
                None => ()
              }
            }
          }
          gateways.push((vlan, ip_text, prefix))
        }
        None => ()
      }
    } else if head == "subnet" && tokens.length() >= 2 {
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
              subnets.push((tokens[1], network_of(v, prefix), prefix))
            _ => ()
          }
        }
      }
    } else if head == "trunk-allow" {
      for vlan in parse_vlan_list(tokens, 1) {
        if !contains_int(trunk_allow, vlan) {
          trunk_allow.push(vlan)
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
/// 实际配置和实验意图逐项对照，输出差异（缺了什么、配错了什么）。
pub fn check_intent(
  config_text : String,
  intent : LabIntent,
) -> Array[Diagnostic] {
  let diagnostics : Array[Diagnostic] = []
  let config = parse_config(config_text)
  for vlan in intent.vlans {
    if vlan != 1 && !contains_int(config.vlans, vlan) {
      diagnostics.push(
        error_diag(
          1,
          "实验要求建 VLAN \{vlan}，但配置里没建。",
          "敲 vlan batch \{vlan}",
        ),
      )
    }
  }
  for (vlan, ip_text, prefix) in intent.gateways {
    let mut found : InterfaceConfig? = None
    for iface in config.interfaces {
      if iface.vlanif_id == vlan {
        found = Some(iface)
      }
    }
    match found {
      None =>
        diagnostics.push(
          error_diag(
            1,
            "实验要求 VLAN \{vlan} 的网关是 \{ip_text}，但配置里没有 Vlanif\{vlan} 接口。",
            "敲 interface Vlanif\{vlan}，进去配 ip address \{ip_text} \{if prefix >= 0 { "\{prefix}" } else { "255.255.255.0" }}",
          ),
        )
      Some(iface) =>
        if iface.ip_text != ip_text {
          diagnostics.push(
            error_diag(
              iface.ip_line,
              "VLAN \{vlan} 网关配错了：实验要求 \{ip_text}，实际 Vlanif\{vlan} 配的是 \{if iface.ip_text == "" { "（没配 IP）" } else { iface.ip_text }}。终端网关指 \{ip_text} 会找不到出口。",
              "进 interface Vlanif\{vlan} 把 ip address 改成 \{ip_text}",
            ),
          )
        } else if prefix >= 0 && iface.prefix >= 0 && iface.prefix != prefix {
          diagnostics.push(
            warning_diag(
              iface.ip_line,
              "VLAN \{vlan} 网关 IP 对了，但掩码和实验要求不一致：要求 /\{prefix}，实际 /\{iface.prefix}。",
              "把 Vlanif\{vlan} 的掩码改成 /\{prefix}",
            ),
          )
        }
    }
  }
  for (subnet_text, subnet_net, prefix) in intent.subnets {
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
      diagnostics.push(
        error_diag(
          1,
          "实验要求有网段 \{subnet_text}，但配置里没有任何接口落在这个网段。",
          "对照拓扑给对应接口/Vlanif 配上这个网段的 IP",
        ),
      )
    }
  }
  if intent.trunk_allow.length() > 0 {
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
      diagnostics.push(
        error_diag(
          1,
          "实验要求 trunk 放行 VLAN \{vlan_set_text(intent.trunk_allow)}，但配置里一个 trunk 接口都没有。",
          "把互联口配成 port link-type trunk 并放行这些 VLAN",
        ),
      )
    } else if !satisfied {
      diagnostics.push(
        error_diag(
          1,
          "实验要求 trunk 放行 VLAN \{vlan_set_text(intent.trunk_allow)}，但没有一个 trunk 接口把这些 VLAN 全放行。",
          "在 trunk 口敲 port trunk allow-pass vlan \{vlan_set_text(intent.trunk_allow)}",
        ),
      )
    }
  }
  for (iface_name, vlan) in intent.access_assignments {
    match find_interface(config, iface_name) {
      None =>
        diagnostics.push(
          error_diag(
            1,
            "实验要求接口 \{iface_name} 划入 VLAN \{vlan}，但配置里找不到这个接口。",
            "确认接口名，或进 interface \{iface_name} 配 port link-type access 和 port default vlan \{vlan}",
          ),
        )
      Some(iface) =>
        if iface.default_vlan != vlan {
          diagnostics.push(
            error_diag(
              if iface.default_vlan_line > 0 {
                iface.default_vlan_line
              } else {
                iface.line
              },
              "接口 \{iface_name} 应该划入 VLAN \{vlan}，实际\{if iface.default_vlan > 0 { "在 VLAN \{iface.default_vlan}" } else { "没配 port default vlan" }}。接这个口的终端会进错 VLAN。",
              "进 interface \{iface_name} 敲 port link-type access 和 port default vlan \{vlan}",
            ),
          )
        }
    }
  }
  sort_diagnostics(diagnostics)
  diagnostics
}

///|
/// 意图对照的中文报告。
pub fn intent_report(config_text : String, intent_text : String) -> String {
  let diagnostics = check_intent(config_text, parse_intent(intent_text))
  let out = StringBuilder()
  out.write_string("# 实验意图对照报告\n\n")
  if diagnostics.length() == 0 {
    out.write_string(
      "✅ 全部对上：实验要求的 VLAN、网关、网段、trunk 放行和接口划分都配对了。\n",
    )
    return out.to_string()
  }
  out.write_string("和实验要求差了 \{diagnostics.length()} 处：\n\n")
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
