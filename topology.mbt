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
/// 在已按 keys 排序的下标数组里二分找第一个键 >= target 的位置。
fn lower_bound_by(
  keys : Array[Int64],
  order : Array[Int32],
  target : Int64,
) -> Int32 {
  let mut lo = 0
  let mut hi = order.length()
  while lo < hi {
    let mid = (lo + hi) / 2
    if keys[order[mid]] < target {
      lo = mid + 1
    } else {
      hi = mid
    }
  }
  lo
}

///|
/// 整机拓扑对比的分类顺序（报告与网页汇总都按这个顺序展示）。
fn topology_categories() -> Array[String] {
  ["VLAN与Trunk", "IP与网关", "OSPF", "BGP", "VRRP"]
}

///|
fn config_has_ip(config : ParsedConfig, value : Int64) -> Bool {
  for iface in config.interfaces {
    if iface.ip_value == value {
      return true
    }
  }
  false
}

///|
/// 一台设备上生效的 OSPF router-id（进程内配的 + 全局 router id），
/// 只收格式合法的，按数值去重：(原文, 行号, 数值)。
fn effective_router_ids(config : ParsedConfig) -> Array[(String, Int32, Int64)] {
  let result : Array[(String, Int32, Int64)] = []
  let candidates : Array[(String, Int32)] = []
  for process in config.ospf_processes {
    if process.router_id_text != "" {
      candidates.push((process.router_id_text, process.router_id_line))
    }
  }
  if config.ospf_processes.length() > 0 {
    for (text, line) in config.global_router_ids {
      candidates.push((text, line))
    }
  }
  for (text, line) in candidates {
    match parse_ipv4(text) {
      Some(value) => {
        let mut seen = false
        for (_, _, known) in result {
          if known == value {
            seen = true
          }
        }
        if !seen {
          result.push((text, line, value))
        }
      }
      None => ()
    }
  }
  result
}

///|
/// 整机拓扑对比（带分类）：VLAN 集合、单 trunk 放行对称、同 VLAN 网关
/// 网段、跨设备重复 IP、OSPF router-id 跨机重复、BGP 对等与 AS、
/// VRRP 同组虚拟 IP/优先级。分类供报告与网页做汇总计数。
fn check_topology_categorized(
  a_text : String,
  b_text : String,
) -> Array[(String, Diagnostic)] {
  let tagged : Array[(String, Diagnostic)] = []
  let a_config = parse_config(a_text)
  let b_config = parse_config(b_text)
  for vlan in a_config.vlans {
    if !contains_int(b_config.vlans, vlan) {
      tagged.push(
        (
          "VLAN与Trunk",
          warning_diag(
            1,
            "VLAN \{vlan} 只在设备A 建了，设备B 没建。如果这个 VLAN 的终端要跨设备通信，设备B 上也要建。",
            "在设备B 敲 vlan batch \{vlan}",
          ),
        ),
      )
    }
  }
  for vlan in b_config.vlans {
    if !contains_int(a_config.vlans, vlan) {
      tagged.push(
        (
          "VLAN与Trunk",
          warning_diag(
            1,
            "VLAN \{vlan} 只在设备B 建了，设备A 没建。如果这个 VLAN 的终端要跨设备通信，设备A 上也要建。",
            "在设备A 敲 vlan batch \{vlan}",
          ),
        ),
      )
    }
  }
  // 两台各只有一个 trunk 口时，基本就是互联口：放行表不对称直接点名。
  // 多个 trunk 时说不清连的哪台，交给 check_link_pair 逐条链路对，不误报。
  let a_trunks : Array[InterfaceConfig] = []
  let b_trunks : Array[InterfaceConfig] = []
  for iface in a_config.interfaces {
    if iface.link_type == "trunk" {
      a_trunks.push(iface)
    }
  }
  for iface in b_config.interfaces {
    if iface.link_type == "trunk" {
      b_trunks.push(iface)
    }
  }
  if a_trunks.length() == 1 &&
    b_trunks.length() == 1 &&
    !a_trunks[0].allow_all &&
    !b_trunks[0].allow_all {
    let a_trunk = a_trunks[0]
    let b_trunk = b_trunks[0]
    let only_a : Array[Int32] = []
    let only_b : Array[Int32] = []
    for vlan in a_trunk.allow_pass {
      if !contains_int(b_trunk.allow_pass, vlan) {
        only_a.push(vlan)
      }
    }
    for vlan in b_trunk.allow_pass {
      if !contains_int(a_trunk.allow_pass, vlan) {
        only_b.push(vlan)
      }
    }
    if only_a.length() > 0 || only_b.length() > 0 {
      let line = if b_trunk.allow_pass_line > 0 {
        b_trunk.allow_pass_line
      } else {
        b_trunk.line
      }
      tagged.push(
        (
          "VLAN与Trunk",
          warning_diag(
            line,
            "两台唯一的 trunk 口放行不对称：设备A \{a_trunk.name} 放行 \{vlan_set_text(a_trunk.allow_pass)}，设备B \{b_trunk.name} 放行 \{vlan_set_text(b_trunk.allow_pass)}。只在一端放行的 VLAN（\{vlan_set_text(only_a)}\{if only_a.length() > 0 && only_b.length() > 0 { " / " } else { "" }}\{vlan_set_text(only_b)}）流量到对端就被拦下，跨交换机 ping 不通最常见就是这个。如果这两个 trunk 不是互联口可忽略。",
            "两端放行改成一致，如都敲 port trunk allow-pass vlan \{vlan_set_text(a_trunk.allow_pass)}\{if only_b.length() > 0 { " " + vlan_set_text(only_b) } else { "" }}",
          ),
        ),
      )
    }
  }
  // 跨机 IP 冲突与同 Vlanif 网关：B 的接口按 IP / Vlanif 编号排序后
  // 逐个二分查找，大配置下避免 A×B 平方级两两循环。
  let b_ip_keys : Array[Int64] = []
  let b_ip_order : Array[Int32] = []
  let b_vlanif_keys : Array[Int64] = []
  let b_vlanif_order : Array[Int32] = []
  for i in 0..<b_config.interfaces.length() {
    let iface = b_config.interfaces[i]
    b_ip_keys.push(iface.ip_value)
    b_vlanif_keys.push(iface.vlanif_id.to_int64())
    if iface.ip_value >= 0 {
      b_ip_order.push(i)
    }
    if iface.vlanif_id > 0 {
      b_vlanif_order.push(i)
    }
  }
  sort_indices_by(b_ip_keys, b_ip_order)
  sort_indices_by(b_vlanif_keys, b_vlanif_order)
  for a in a_config.interfaces {
    if a.ip_value >= 0 {
      let mut pos = lower_bound_by(b_ip_keys, b_ip_order, a.ip_value)
      while pos < b_ip_order.length() &&
            b_ip_keys[b_ip_order[pos]] == a.ip_value {
        let b = b_config.interfaces[b_ip_order[pos]]
        tagged.push(
          (
            "IP与网关",
            error_diag(
              b.ip_line,
              "设备A 接口 \{a.name} 和设备B 接口 \{b.name} 用了同一个 IP \{a.ip_text}。跨设备 IP 冲突，ARP 会乱、时通时不通。",
              "把其中一台的 IP 改成网段里空闲的地址",
            ),
          ),
        )
        pos += 1
      }
    }
    if a.vlanif_id > 0 && a.ip_value >= 0 && a.prefix >= 0 && a.mask_valid {
      let mut pos = lower_bound_by(
        b_vlanif_keys,
        b_vlanif_order,
        a.vlanif_id.to_int64(),
      )
      while pos < b_vlanif_order.length() &&
            b_vlanif_keys[b_vlanif_order[pos]] == a.vlanif_id.to_int64() {
        let b = b_config.interfaces[b_vlanif_order[pos]]
        if b.ip_value >= 0 &&
          b.prefix >= 0 &&
          b.mask_valid &&
          a.ip_value != b.ip_value &&
          network_of(a.ip_value, a.prefix) != network_of(b.ip_value, b.prefix) {
          tagged.push(
            (
              "IP与网关",
              error_diag(
                b.ip_line,
                "两台设备的 Vlanif\{a.vlanif_id} 网关不在同一网段：设备A 是 \{a.ip_text}/\{a.prefix}，设备B 是 \{b.ip_text}/\{b.prefix}。同一个 VLAN 的网关网段必须一致，终端不知道该听谁的。",
                "对照实验拓扑，把两台 Vlanif\{a.vlanif_id} 改到同一网段（做 VRRP 时真实 IP 不同、虚拟 IP 相同）",
              ),
            ),
          )
        }
        pos += 1
      }
    }
  }
  // OSPF router-id 跨机重复：邻居建不起来，单机看每台都「配了」查不出来。
  for (a_text_id, _, a_value) in effective_router_ids(a_config) {
    for (_, b_line, b_value) in effective_router_ids(b_config) {
      if a_value == b_value {
        tagged.push(
          (
            "OSPF",
            error_diag(
              b_line,
              "两台设备的 OSPF router-id 都是 \{a_text_id}。router-id 在整个 OSPF 域里必须唯一，重复了邻居关系建不起来、路由表会乱。",
              "把其中一台改成自己的 loopback 或唯一地址，如 ospf 1 router-id 2.2.2.2，并 reset ospf process 让它生效",
            ),
          ),
        )
      }
    }
  }
  // BGP：A 把 B 的接口 IP 当邻居时，as-number 要等于 B 的本地 AS，
  // 且 B 也要配回指 A 的 peer，单边配置邻居永远起不来。
  let mut a_points_to_b = false
  let mut b_points_to_a = false
  for peer in a_config.bgp_peers {
    if config_has_ip(b_config, peer.peer_value) {
      a_points_to_b = true
      if peer.as_number > 0 &&
        b_config.bgp_local_as > 0 &&
        peer.as_number != b_config.bgp_local_as {
        tagged.push(
          (
            "BGP",
            error_diag(
              if peer.as_line > 0 {
                peer.as_line
              } else {
                peer.line
              },
              "设备A 给邻居 \{peer.peer_text} 写的 as-number 是 \{peer.as_number}，但设备B 本地 AS 是 \{b_config.bgp_local_as}。对端 AS 写错，BGP 邻居建不起来。",
              "在设备A 改成 peer \{peer.peer_text} as-number \{b_config.bgp_local_as}",
            ),
          ),
        )
      }
    }
  }
  for peer in b_config.bgp_peers {
    if config_has_ip(a_config, peer.peer_value) {
      b_points_to_a = true
      if peer.as_number > 0 &&
        a_config.bgp_local_as > 0 &&
        peer.as_number != a_config.bgp_local_as {
        tagged.push(
          (
            "BGP",
            error_diag(
              if peer.as_line > 0 {
                peer.as_line
              } else {
                peer.line
              },
              "设备B 给邻居 \{peer.peer_text} 写的 as-number 是 \{peer.as_number}，但设备A 本地 AS 是 \{a_config.bgp_local_as}。对端 AS 写错，BGP 邻居建不起来。",
              "在设备B 改成 peer \{peer.peer_text} as-number \{a_config.bgp_local_as}",
            ),
          ),
        )
      }
    }
  }
  if a_points_to_b && !b_points_to_a {
    tagged.push(
      (
        "BGP",
        warning_diag(
          if b_config.bgp_line > 0 {
            b_config.bgp_line
          } else {
            1
          },
          "设备A 配了指向设备B 的 BGP peer，但设备B 没有配回指设备A 的 peer。BGP 要两边都配邻居，单边配邻居状态起不来。",
          "在设备B 的 bgp 视图里补 peer 设备A接口IP as-number 设备A的AS",
        ),
      ),
    )
  }
  if b_points_to_a && !a_points_to_b {
    tagged.push(
      (
        "BGP",
        warning_diag(
          1, "设备B 配了指向设备A 的 BGP peer，但设备A 没有配回指设备B 的 peer。BGP 要两边都配邻居，单边配邻居状态起不来。",
          "在设备A 的 bgp 视图里补 peer 设备B接口IP as-number 设备B的AS",
        ),
      ),
    )
  }
  // VRRP：同组号两台虚拟 IP 必须一致，优先级相等则主备选不出来。
  let reported_vrids : Array[Int32] = []
  for entry_a in a_config.vrrp_entries {
    for entry_b in b_config.vrrp_entries {
      if entry_a.vrid != entry_b.vrid ||
        contains_int(reported_vrids, entry_a.vrid) {
        continue
      }
      if entry_a.virtual_ip_value >= 0 &&
        entry_b.virtual_ip_value >= 0 &&
        entry_a.virtual_ip_value != entry_b.virtual_ip_value {
        reported_vrids.push(entry_a.vrid)
        tagged.push(
          (
            "VRRP",
            error_diag(
              entry_b.virtual_ip_line,
              "VRRP 组 \{entry_a.vrid} 两台虚拟 IP 不一致：设备A 是 \{entry_a.virtual_ip_text}，设备B 是 \{entry_b.virtual_ip_text}。同组虚拟 IP 必须一模一样，终端网关指的那个地址才有人应答。",
              "把两台 vrrp vrid \{entry_a.vrid} virtual-ip 改成同一个地址",
            ),
          ),
        )
      } else if entry_a.virtual_ip_value >= 0 &&
        entry_a.virtual_ip_value == entry_b.virtual_ip_value &&
        entry_a.priority > 0 &&
        entry_a.priority == entry_b.priority {
        reported_vrids.push(entry_a.vrid)
        tagged.push(
          (
            "VRRP",
            warning_diag(
              entry_b.priority_line,
              "VRRP 组 \{entry_a.vrid} 两台优先级都是 \{entry_a.priority}。优先级相等只能靠接口 IP 大小选主，切换结果和预期可能相反。",
              "把想当主的那台 priority 调高，如 vrrp vrid \{entry_a.vrid} priority 120",
            ),
          ),
        )
      }
    }
  }
  tagged
}

///|
/// 整机拓扑对比：两台设备的 VLAN 集合、trunk 放行、同 VLAN 网关网段、
/// 跨设备重复 IP、OSPF router-id、BGP 对等、VRRP 同组一致性。
pub fn check_topology(a_text : String, b_text : String) -> Array[Diagnostic] {
  let diagnostics : Array[Diagnostic] = []
  for (_, diag) in check_topology_categorized(a_text, b_text) {
    diagnostics.push(diag)
  }
  sort_diagnostics(diagnostics)
  diagnostics
}

///|
/// 双机对比分类汇总：(分类, 错误数, 提醒数)，只列有问题的分类，
/// 顺序固定为 VLAN与Trunk / IP与网关 / OSPF / BGP / VRRP。
pub fn topology_summary(
  a_text : String,
  b_text : String,
) -> Array[(String, Int32, Int32)] {
  summary_of_tagged(check_topology_categorized(a_text, b_text))
}

///|
fn summary_of_tagged(
  tagged : Array[(String, Diagnostic)],
) -> Array[(String, Int32, Int32)] {
  let summary : Array[(String, Int32, Int32)] = []
  for category in topology_categories() {
    let mut errors = 0
    let mut warnings = 0
    for (cat, diag) in tagged {
      if cat == category {
        match diag.severity {
          Error => errors += 1
          Warning => warnings += 1
        }
      }
    }
    if errors + warnings > 0 {
      summary.push((category, errors, warnings))
    }
  }
  summary
}

///|
/// 两台设备拓扑对比的中文报告，带分类汇总。
pub fn topology_report(a_text : String, b_text : String) -> String {
  let tagged = check_topology_categorized(a_text, b_text)
  let diagnostics : Array[Diagnostic] = []
  for (_, diag) in tagged {
    diagnostics.push(diag)
  }
  sort_diagnostics(diagnostics)
  let out = StringBuilder()
  out.write_string("# 两台设备拓扑对比报告\n\n")
  if diagnostics.length() == 0 {
    out.write_string(
      "✅ 对比通过：两台设备 VLAN 集合、trunk 放行、网关网段一致，没有跨设备 IP 冲突，OSPF router-id、BGP 对等、VRRP 同组也没对不上。互联口再用 check_link_pair 逐条链路对一遍。\n",
    )
    return out.to_string()
  }
  out.write_string(
    "发现 \{diagnostics.length()} 个对不上的地方：\n\n",
  )
  let summary = summary_of_tagged(tagged)
  if summary.length() > 0 {
    out.write_string("分类汇总：")
    for i in 0..<summary.length() {
      let (category, errors, warnings) = summary[i]
      if i > 0 {
        out.write_string("；")
      }
      out.write_string("\{category} 错误 \{errors} · 提醒 \{warnings}")
    }
    out.write_string("\n\n")
  }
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
