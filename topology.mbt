// ---------- 多设备拓扑对比 ----------

///|
fn find_interface(config : ParsedConfig, name : String) -> InterfaceConfig? {
  for iface in config.interfaces {
    if lower_ascii(iface.name) == lower_ascii(name) {
      return Some(iface)
    }
  }
  None
}

///|
fn vlan_set_text(vlans : Array[Int32]) -> String {
  if vlans.length() == 0 {
    return "（无）"
  }
  let parts = StringBuilder()
  for i in 0..<vlans.length() {
    if i > 0 {
      parts.write_string(" ")
    }
    parts.write_string("\{vlans[i]}")
  }
  parts.to_string()
}

///|
/// 对比两台设备之间一条互联链路的两端接口：
/// 模式（access/trunk）对不上、access VLAN 不一致、trunk 放行不对称、
/// PVID 不一致、三层口网段不一致/同 IP、任一端 shutdown。
/// 行号指各自配置里的行，说明里标明是哪台设备。
pub fn check_link_pair(
  a_text : String,
  a_iface_name : String,
  b_text : String,
  b_iface_name : String,
) -> Array[Diagnostic] {
  let diagnostics : Array[Diagnostic] = []
  let a_config = parse_config(a_text)
  let b_config = parse_config(b_text)
  let a_iface = find_interface(a_config, a_iface_name)
  let b_iface = find_interface(b_config, b_iface_name)
  match a_iface {
    None =>
      diagnostics.push(
        error_diag(
          1,
          "设备A 的配置里找不到接口 \{a_iface_name}，接口名是不是抄错了？",
          "对照 display interface brief 确认接口名",
        ),
      )
    Some(_) => ()
  }
  match b_iface {
    None =>
      diagnostics.push(
        error_diag(
          1,
          "设备B 的配置里找不到接口 \{b_iface_name}，接口名是不是抄错了？",
          "对照 display interface brief 确认接口名",
        ),
      )
    Some(_) => ()
  }
  match (a_iface, b_iface) {
    (Some(a), Some(b)) => {
      if a.shutdown || b.shutdown {
        let who = if a.shutdown && b.shutdown {
          "两端接口都"
        } else if a.shutdown {
          "设备A 接口 \{a.name}"
        } else {
          "设备B 接口 \{b.name}"
        }
        diagnostics.push(
          error_diag(
            if a.shutdown {
              a.shutdown_line
            } else {
              b.shutdown_line
            },
            "\{who}处于 shutdown 状态。互联链路一端关着，另一端配得再对也通不了。",
            "两端都进接口敲 undo shutdown",
          ),
        )
      }
      if a.link_type != "" && b.link_type != "" && a.link_type != b.link_type {
        diagnostics.push(
          error_diag(
            b.line,
            "互联两端模式对不上：设备A \{a.name} 是 \{a.link_type}，设备B \{b.name} 是 \{b.link_type}。一端 access 一端 trunk，带标签的帧过不去。",
            "两端改成同一种模式，交换机互联一般两端都 trunk",
          ),
        )
      }
      if a.link_type == "access" &&
        b.link_type == "access" &&
        a.default_vlan > 0 &&
        b.default_vlan > 0 &&
        a.default_vlan != b.default_vlan {
        diagnostics.push(
          error_diag(
            b.default_vlan_line,
            "互联两端 access VLAN 不一致：设备A 在 VLAN \{a.default_vlan}，设备B 在 VLAN \{b.default_vlan}。两端不在同一个 VLAN，帧过去就被丢了。",
            "把两端 port default vlan 改成同一个",
          ),
        )
      }
      if a.link_type == "trunk" &&
        b.link_type == "trunk" &&
        !a.allow_all &&
        !b.allow_all {
        let only_a : Array[Int32] = []
        let only_b : Array[Int32] = []
        for vlan in a.allow_pass {
          if !contains_int(b.allow_pass, vlan) {
            only_a.push(vlan)
          }
        }
        for vlan in b.allow_pass {
          if !contains_int(a.allow_pass, vlan) {
            only_b.push(vlan)
          }
        }
        if only_a.length() > 0 || only_b.length() > 0 {
          diagnostics.push(
            error_diag(
              b.allow_pass_line,
              "trunk 两端放行的 VLAN 不对称：设备A 放行 \{vlan_set_text(a.allow_pass)}，设备B 放行 \{vlan_set_text(b.allow_pass)}。只在一端放行的 VLAN 流量到对端就被拦下，这是跨交换机 ping 不通最常见的原因。",
              "两端都敲 port trunk allow-pass vlan \{vlan_set_text(a.allow_pass)} \{vlan_set_text(only_b)}，保持一致",
            ),
          )
        }
        if a.pvid_vlan > 0 && b.pvid_vlan > 0 && a.pvid_vlan != b.pvid_vlan {
          diagnostics.push(
            warning_diag(
              b.pvid_line,
              "trunk 两端 PVID 不一致：设备A 是 \{a.pvid_vlan}，设备B 是 \{b.pvid_vlan}。不带标签的帧会被划进不同 VLAN。",
              "两端 port trunk pvid vlan 改成同一个",
            ),
          )
        }
      }
      if a.ip_value >= 0 && b.ip_value >= 0 {
        if a.ip_value == b.ip_value {
          diagnostics.push(
            error_diag(
              b.ip_line,
              "互联两端 IP 一模一样（\{a.ip_text}）。两台设备不能用同一个 IP，会冲突。",
              "把一端改成网段里另一个地址",
            ),
          )
        } else if a.prefix >= 0 && b.prefix >= 0 && a.mask_valid && b.mask_valid {
          let a_net = network_of(a.ip_value, a.prefix)
          let b_net = network_of(b.ip_value, b.prefix)
          if a_net != b_net || a.prefix != b.prefix {
            diagnostics.push(
              error_diag(
                b.ip_line,
                "互联两端不在同一网段：设备A 是 \{a.ip_text}/\{a.prefix}，设备B 是 \{b.ip_text}/\{b.prefix}。直连口不在同一网段，邻居和路由都建不起来。",
                "把两端改到同一网段，如 A 用 10.0.0.1/30、B 用 10.0.0.2/30",
              ),
            )
          }
        }
      }
    }
    _ => ()
  }
  sort_diagnostics(diagnostics)
  diagnostics
}

///|
/// 整机拓扑对比：两台设备的 VLAN 集合、同 VLAN 网关网段、跨设备重复 IP。
pub fn check_topology(a_text : String, b_text : String) -> Array[Diagnostic] {
  let diagnostics : Array[Diagnostic] = []
  let a_config = parse_config(a_text)
  let b_config = parse_config(b_text)
  for vlan in a_config.vlans {
    if !contains_int(b_config.vlans, vlan) {
      diagnostics.push(
        warning_diag(
          1,
          "VLAN \{vlan} 只在设备A 建了，设备B 没建。如果这个 VLAN 的终端要跨设备通信，设备B 上也要建。",
          "在设备B 敲 vlan batch \{vlan}",
        ),
      )
    }
  }
  for vlan in b_config.vlans {
    if !contains_int(a_config.vlans, vlan) {
      diagnostics.push(
        warning_diag(
          1,
          "VLAN \{vlan} 只在设备B 建了，设备A 没建。如果这个 VLAN 的终端要跨设备通信，设备A 上也要建。",
          "在设备A 敲 vlan batch \{vlan}",
        ),
      )
    }
  }
  for a in a_config.interfaces {
    for b in b_config.interfaces {
      if a.ip_value >= 0 && a.ip_value == b.ip_value {
        diagnostics.push(
          error_diag(
            b.ip_line,
            "设备A 接口 \{a.name} 和设备B 接口 \{b.name} 用了同一个 IP \{a.ip_text}。跨设备 IP 冲突，ARP 会乱、时通时不通。",
            "把其中一台的 IP 改成网段里空闲的地址",
          ),
        )
      }
      if a.vlanif_id > 0 &&
        a.vlanif_id == b.vlanif_id &&
        a.ip_value >= 0 &&
        b.ip_value >= 0 &&
        a.prefix >= 0 &&
        b.prefix >= 0 &&
        a.mask_valid &&
        b.mask_valid &&
        a.ip_value != b.ip_value &&
        network_of(a.ip_value, a.prefix) != network_of(b.ip_value, b.prefix) {
        diagnostics.push(
          error_diag(
            b.ip_line,
            "两台设备的 Vlanif\{a.vlanif_id} 网关不在同一网段：设备A 是 \{a.ip_text}/\{a.prefix}，设备B 是 \{b.ip_text}/\{b.prefix}。同一个 VLAN 的网关网段必须一致，终端不知道该听谁的。",
            "对照实验拓扑，把两台 Vlanif\{a.vlanif_id} 改到同一网段（做 VRRP 时真实 IP 不同、虚拟 IP 相同）",
          ),
        )
      }
    }
  }
  sort_diagnostics(diagnostics)
  diagnostics
}

///|
/// 两台设备拓扑对比的中文报告。
pub fn topology_report(a_text : String, b_text : String) -> String {
  let diagnostics = check_topology(a_text, b_text)
  let out = StringBuilder()
  out.write_string("# 两台设备拓扑对比报告\n\n")
  if diagnostics.length() == 0 {
    out.write_string(
      "✅ 对比通过：两台设备 VLAN 集合一致、网关网段一致、没有跨设备 IP 冲突。互联口再用 check_link_pair 逐条链路对一遍。\n",
    )
    return out.to_string()
  }
  out.write_string(
    "发现 \{diagnostics.length()} 个对不上的地方：\n\n",
  )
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
