// ---------- 单机检查（38 类） ----------

///|
fn error_diag(line : Int32, message : String, fix : String) -> Diagnostic {
  { line, severity: Error, message, fix, }
}

///|
fn warning_diag(line : Int32, message : String, fix : String) -> Diagnostic {
  { line, severity: Warning, message, fix, }
}

///|
/// 检查 a：VLAN 未建先用。VLAN 1 是设备默认就有的，不报。
fn check_uncreated_vlans(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  let reported : Array[String] = []
  for iface in config.interfaces {
    let refs : Array[(Int32, Int32, String)] = []
    if iface.default_vlan > 0 {
      refs.push(
        (
          iface.default_vlan,
          iface.default_vlan_line,
          "接口 \{iface.name} 的 port default vlan",
        ),
      )
    }
    if iface.pvid_vlan > 0 {
      refs.push(
        (
          iface.pvid_vlan,
          iface.pvid_line,
          "接口 \{iface.name} 的 port trunk pvid vlan",
        ),
      )
    }
    for vlan in iface.allow_pass {
      refs.push(
        (
          vlan,
          iface.allow_pass_line,
          "接口 \{iface.name} 的 port trunk allow-pass vlan",
        ),
      )
    }
    if iface.vlanif_id > 0 {
      refs.push((iface.vlanif_id, iface.line, "三层接口 \{iface.name}"))
    }
    for vlan in iface.hybrid_vlans {
      refs.push(
        (
          vlan,
          iface.hybrid_vlans_line,
          "接口 \{iface.name} 的 port hybrid vlan",
        ),
      )
    }
    for (vlan, line, where_used) in refs {
      // 越界编号由检查 ac 报，这里不重复报「没建」
      if vlan < 1 ||
        vlan > 4094 ||
        vlan == 1 ||
        contains_int(config.vlans, vlan) {
        continue
      }
      let key = "\{line}:\{vlan}"
      if contains_str(reported, key) {
        continue
      }
      reported.push(key)
      diagnostics.push(
        error_diag(
          line,
          "\{where_used} 用了 VLAN \{vlan}，但整段配置里没建这个 VLAN。VLAN 没建，接口划进去也不生效，ping 不通很可能就卡在这。",
          "system-view 后敲 vlan batch \{vlan}，再回来配接口",
        ),
      )
    }
  }
}

///|
fn contains_str(values : Array[String], target : String) -> Bool {
  for value in values {
    if value == target {
      return true
    }
  }
  false
}

///|
/// 检查 b：配了 IP 或 VLAN 的接口还处于 shutdown。
fn check_shutdown(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    if !iface.shutdown {
      continue
    }
    let configured = iface.ip_text != "" ||
      iface.default_vlan > 0 ||
      iface.allow_pass.length() > 0 ||
      iface.vlanif_id > 0
    if configured {
      let line = if iface.shutdown_line > 0 {
        iface.shutdown_line
      } else {
        iface.line
      }
      diagnostics.push(
        error_diag(
          line,
          "接口 \{iface.name} 已经配了 IP/VLAN，但还处于 shutdown（关闭）状态。接口关着，配置再对也通不了。",
          "进 interface \{iface.name} 敲 undo shutdown",
        ),
      )
    }
  }
}

///|
/// 检查 c：两个接口配了同一个 IP。
fn check_duplicate_ip(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  let ifaces = config.interfaces
  // 按 IP 排序后同组两两报：接口多时避免平方级两两循环，
  // 报的对和原来一样（后出现的接口对先出现的）。
  let keys : Array[Int64] = []
  let order : Array[Int32] = []
  for i in 0..<ifaces.length() {
    keys.push(ifaces[i].ip_value)
    if ifaces[i].ip_value >= 0 {
      order.push(i)
    }
  }
  sort_indices_by(keys, order)
  let mut group_start = 0
  while group_start < order.length() {
    let mut group_end = group_start + 1
    while group_end < order.length() &&
          keys[order[group_end]] == keys[order[group_start]] {
      group_end += 1
    }
    for q in group_start..<group_end {
      for p in group_start..<q {
        let i = order[q]
        let j = order[p]
        diagnostics.push(
          error_diag(
            ifaces[i].ip_line,
            "接口 \{ifaces[i].name} 的 IP \{ifaces[i].ip_text} 和接口 \{ifaces[j].name}（第 \{ifaces[j].ip_line} 行）一模一样。同一台设备两个接口不能用同一个 IP，设备会冲突、路由会乱。",
            "把其中一个改成网段里没人用的地址，例如把 \{ifaces[i].name} 的 IP 改掉",
          ),
        )
      }
    }
    group_start = group_end
  }
}

///|
/// 检查 d：网关/网段问题。
/// - IP 本身或掩码写错
/// - IP 是网络地址或广播地址（/31、/32 特殊用途不报）
/// - 同一设备两个三层接口网段重叠
fn check_subnets(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  let ifaces = config.interfaces
  for iface in ifaces {
    if iface.ip_line == 0 {
      continue
    }
    if iface.ip_value < 0 {
      diagnostics.push(
        error_diag(
          iface.ip_line,
          "接口 \{iface.name} 的 IP「\{iface.ip_text}」格式不对，IP 应该是四段 0-255 的数字。",
          "改成类似 ip address 192.168.10.1 255.255.255.0",
        ),
      )
      continue
    }
    if !iface.mask_valid || iface.prefix < 0 {
      diagnostics.push(
        error_diag(
          iface.ip_line,
          "接口 \{iface.name} 的掩码写得不对。掩码要么写点分形式（如 255.255.255.0），要么写前缀长度（如 24），而且 1 必须是连着的。",
          "改成 ip address \{iface.ip_text} 255.255.255.0 这种写法",
        ),
      )
      continue
    }
    if iface.prefix <= 30 {
      let network = network_of(iface.ip_value, iface.prefix)
      let broadcast = network + subnet_size(iface.prefix) - 1
      if iface.ip_value == network {
        diagnostics.push(
          error_diag(
            iface.ip_line,
            "接口 \{iface.name} 的 IP \{iface.ip_text}/\{iface.prefix} 是这个网段的网络地址，网络地址不能配给接口用。",
            "把最后一位改成 1 这类可用地址，如 ip address \{suggest_host_ip(iface)} \{iface.prefix}",
          ),
        )
      } else if iface.ip_value == broadcast {
        diagnostics.push(
          error_diag(
            iface.ip_line,
            "接口 \{iface.name} 的 IP \{iface.ip_text}/\{iface.prefix} 是这个网段的广播地址，广播地址不能配给接口用。",
            "把最后一位改成 254 这类可用地址，如 ip address \{suggest_host_ip(iface)} \{iface.prefix}",
          ),
        )
      }
    }
  }
  // 网段/广播地址先各算一遍，再按网段地址排序扫描重叠区间：
  // 接口多时避免平方级两两循环（真重叠的对数本身是输出量，不算浪费）。
  let nets : Array[Int64] = []
  let bcasts : Array[Int64] = []
  let order : Array[Int32] = []
  for i in 0..<ifaces.length() {
    let iface = ifaces[i]
    if iface.ip_value >= 0 && iface.prefix >= 0 && iface.mask_valid {
      let net = network_of(iface.ip_value, iface.prefix)
      nets.push(net)
      bcasts.push(net + subnet_size(iface.prefix) - 1)
      order.push(i)
    } else {
      nets.push(0)
      bcasts.push(-1)
    }
  }
  sort_indices_by(nets, order)
  let active : Array[Int32] = []
  for pos in 0..<order.length() {
    let current = order[pos]
    // 剔除广播地址已经够不到当前网段的活跃区间
    let kept : Array[Int32] = []
    for other in active {
      if bcasts[other] >= nets[current] {
        kept.push(other)
      }
    }
    active.clear()
    for other in kept {
      active.push(other)
    }
    for other in active {
      if ifaces[current].ip_value == ifaces[other].ip_value {
        continue // 重复 IP 已经在检查 c 报过，不重复报
      }
      // 诊断方向和原来一致：后出现的接口（下标大）报在前面
      let i = if current > other { current } else { other }
      let j = if current > other { other } else { current }
      let a = ifaces[i]
      let b = ifaces[j]
      diagnostics.push(
        error_diag(
          a.ip_line,
          "接口 \{a.name}（\{a.ip_text}/\{a.prefix}）和接口 \{b.name}（\{b.ip_text}/\{b.prefix}，第 \{b.ip_line} 行）的网段重叠了。同一台设备两个三层接口不能落在同一个网段，设备不知道包该往哪个口发，Vlanif 网关最容易栽在这。",
          "把两个接口划到不同网段，如一个用 192.168.10.1/24、另一个用 192.168.20.1/24",
        ),
      )
    }
    active.push(current)
  }
}

///|
/// 给网络/广播地址错误建议一个可用 IP（网段里第一个可用地址）。
fn suggest_host_ip(iface : InterfaceConfig) -> String {
  let network = network_of(iface.ip_value, iface.prefix) + 1
  let a = network / 16777216
  let b = network % 16777216 / 65536
  let c = network % 65536 / 256
  let d = network % 256
  "\{a}.\{b}.\{c}.\{d}"
}

///|
/// 检查 e：trunk 口 allow-pass 没放行。
/// 单设备内看不到对端，所以只抓最明显的情况：trunk 口一条 allow-pass 都没有，
/// 或只放行了默认 VLAN 1——这种 trunk 跟没配一样，实验里其他 VLAN 全过不去。
fn check_trunk_allow_pass(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  // 本机 access 口实际在用的 VLAN，给修复建议用
  let used_vlans : Array[Int32] = []
  for iface in config.interfaces {
    if iface.default_vlan > 1 && !contains_int(used_vlans, iface.default_vlan) {
      used_vlans.push(iface.default_vlan)
    }
  }
  let suggestion = if used_vlans.length() > 0 {
    let parts = StringBuilder()
    for i in 0..<used_vlans.length() {
      if i > 0 {
        parts.write_string(" ")
      }
      parts.write_string("\{used_vlans[i]}")
    }
    parts.to_string()
  } else {
    "10 20"
  }
  for iface in config.interfaces {
    if iface.link_type != "trunk" || iface.allow_all {
      continue
    }
    let only_vlan1 = iface.allow_pass.length() == 1 && iface.allow_pass[0] == 1
    if iface.allow_pass.length() == 0 || only_vlan1 {
      let line = if iface.allow_pass_line > 0 {
        iface.allow_pass_line
      } else {
        iface.line
      }
      let detail = if iface.allow_pass.length() == 0 {
        "一条 port trunk allow-pass 都没有"
      } else {
        "只放行了默认的 VLAN 1"
      }
      diagnostics.push(
        warning_diag(
          line,
          "接口 \{iface.name} 配成了 trunk，但\{detail}。trunk 口默认只放行 VLAN 1，实验里其他 VLAN 的流量到这里就被拦下了，对端再怎么配也通不了。",
          "进 interface \{iface.name} 敲 port trunk allow-pass vlan \{suggestion}",
        ),
      )
    }
  }
}

///|
/// OSPF network 宣告是否覆盖某个接口 IP（按反掩码逐位比）。
fn ospf_covers(net : OspfNetwork, ip : Int64) -> Bool {
  let mut bit = 0
  while bit < 32 {
    let wildcard_bit = (net.wildcard_value >> bit) & 1L
    if wildcard_bit == 0L {
      let net_bit = (net.network_value >> bit) & 1L
      let ip_bit = (ip >> bit) & 1L
      if net_bit != ip_bit {
        return false
      }
    }
    bit += 1
  }
  true
}

///|
/// 检查 f：OSPF 基础问题。
/// - network 宣告的网段里没有任何接口 IP（多半网段或反掩码写错，邻居建不起来）
/// - 同一进程宣告了多个区域（可能是 ABR，也可能区域号抄错，只提醒）
/// - 接口 ospf enable 的区域和 network 宣告的区域对不上
fn check_ospf(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for net in config.ospf_networks {
    let mut covered = false
    for iface in config.interfaces {
      if iface.ip_value >= 0 && ospf_covers(net, iface.ip_value) {
        covered = true
      }
    }
    if !covered {
      diagnostics.push(
        error_diag(
          net.line,
          "OSPF 宣告的网段 \{net.network_text}（区域 \{net.area_text}）里没有任何接口的 IP。network 后面要写接口所在网段加反掩码，写错了这个接口就不会参与 OSPF，邻居建不起来。",
          "对照接口 IP 改，如接口是 192.168.10.1/24 就敲 network 192.168.10.0 0.0.0.255",
        ),
      )
    }
  }
  let areas : Array[String] = []
  let mut second_area_line = 0
  for net in config.ospf_networks {
    if net.area_text != "" && !contains_str(areas, net.area_text) {
      areas.push(net.area_text)
      if areas.length() == 2 {
        second_area_line = net.line
      }
    }
  }
  if areas.length() > 1 {
    diagnostics.push(
      warning_diag(
        second_area_line,
        "这台设备 OSPF 宣告了 \{areas.length()} 个区域。如果实验拓扑里它不是区域边界路由器（ABR），多半是区域号抄错了；两台设备相连接口的区域号必须一致才能建邻居。",
        "对照实验拓扑确认每个网段的区域号，和对端设备写成一样",
      ),
    )
  }
  for (iface_name, area, line) in config.ospf_interface_areas {
    if areas.length() > 0 && !contains_str(areas, area) {
      diagnostics.push(
        warning_diag(
          line,
          "接口 \{iface_name} 用 ospf enable 启用的是区域 \{area}，但 network 宣告里没有这个区域，两种启用方式混用容易对不上。",
          "统一成一种：要么只用 network 宣告，要么接口区域号和拓扑一致",
        ),
      )
    }
  }
}

///|
/// 检查 g：静态路由。
/// - 下一跳不在任何直连网段里（包发不出去，多半下一跳或接口 IP 写错）
/// - 目标网段和直连网段重叠（直连路由优先级更高，这条静态路由不会生效）
fn check_static_routes(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for route in config.static_routes {
    let mut nexthop_connected = false
    for iface in config.interfaces {
      if iface.ip_value >= 0 && iface.prefix >= 0 && iface.mask_valid {
        let net = network_of(iface.ip_value, iface.prefix)
        if route.nexthop_value >= net &&
          route.nexthop_value < net + subnet_size(iface.prefix) {
          nexthop_connected = true
        }
      }
    }
    if !nexthop_connected {
      diagnostics.push(
        error_diag(
          route.line,
          "静态路由到 \{route.dest_text}/\{route.prefix} 的下一跳 \{route.nexthop_text} 不在本机任何直连网段里。下一跳必须是直连网段里的对端地址，不然包发不出去。",
          "把下一跳改成对端接口的 IP，并确认本机接口和它在同一网段",
        ),
      )
    }
    if route.prefix > 0 {
      let dest_net = network_of(route.dest_value, route.prefix)
      let dest_end = dest_net + subnet_size(route.prefix) - 1
      for iface in config.interfaces {
        if iface.ip_value >= 0 && iface.prefix >= 0 && iface.mask_valid {
          let net = network_of(iface.ip_value, iface.prefix)
          let end = net + subnet_size(iface.prefix) - 1
          if dest_net <= end && net <= dest_end {
            diagnostics.push(
              warning_diag(
                route.line,
                "静态路由的目标网段 \{route.dest_text}/\{route.prefix} 和接口 \{iface.name} 的直连网段重叠。直连路由优先级更高，这条静态路由大概率不会生效，目标网段是不是写错了？",
                "确认目标是不是远端网段，如 192.168.30.0/24 这种本机没有直连的网段",
              ),
            )
          }
        }
      }
    }
  }
}

///|
/// 检查 h：ACL 引用未定义。traffic-filter 引了一个没建过的 ACL，
/// 过滤规则等于没生效，实验里查半天查不到。
fn check_acl_refs(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for (iface_name, acl_id, line) in config.acl_refs {
    if !contains_str(config.acls_defined, acl_id) {
      diagnostics.push(
        error_diag(
          line,
          "接口 \{iface_name} 的 traffic-filter 引用了 ACL \{acl_id}，但整段配置里没定义这个 ACL。ACL 没建，过滤规则不会生效。",
          "先在 system-view 敲 acl number \{acl_id} 并写 rule，再回来配 traffic-filter",
        ),
      )
    }
  }
}

///|
/// 检查 i：DHCP 基础问题。
/// - 接口 dhcp select global 但一个 ip pool 都没建（终端拿不到地址）
/// - 没敲 dhcp enable 就配了 DHCP（服务根本没开）
/// - 地址池网段和任何 Vlanif/接口网段都对不上
/// - gateway-list 的网关不在地址池网段里
fn check_dhcp(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for (iface_name, line) in config.dhcp_global_ifaces {
    if config.dhcp_pools.length() == 0 {
      diagnostics.push(
        error_diag(
          line,
          "接口 \{iface_name} 配了 dhcp select global，但整段配置里一个 ip pool 地址池都没建。没有地址池，终端接进来也拿不到 IP。",
          "先敲 ip pool 名字，进去配 network 网段和 gateway-list 网关",
        ),
      )
    }
    if !config.dhcp_enabled {
      diagnostics.push(
        warning_diag(
          line,
          "接口 \{iface_name} 配了 DHCP，但配置里没看到 dhcp enable，DHCP 服务没开的话地址发不出去。",
          "在 system-view 敲 dhcp enable",
        ),
      )
    }
  }
  for pool in config.dhcp_pools {
    if pool.network_value < 0 || pool.prefix < 0 {
      continue
    }
    let pool_net = network_of(pool.network_value, pool.prefix)
    let pool_end = pool_net + subnet_size(pool.prefix) - 1
    if pool.gateway_value >= 0 &&
      (pool.gateway_value < pool_net || pool.gateway_value > pool_end) {
      diagnostics.push(
        error_diag(
          pool.gateway_line,
          "地址池 \{pool.name} 的网关 \{pool.gateway_text} 不在地址池网段里。网关一般就是对应 Vlanif 的 IP，写错了终端拿到地址也上不了网。",
          "把 gateway-list 改成这个网段里 Vlanif 的 IP",
        ),
      )
    }
    let mut matched = false
    for iface in config.interfaces {
      if iface.ip_value >= 0 && iface.prefix >= 0 && iface.mask_valid {
        let net = network_of(iface.ip_value, iface.prefix)
        if net == pool_net && iface.prefix == pool.prefix {
          matched = true
        }
      }
    }
    if !matched {
      diagnostics.push(
        warning_diag(
          pool.line,
          "地址池 \{pool.name} 的网段和本机任何 Vlanif/接口的网段都对不上。地址池要和终端所在 VLAN 的网关网段一致，不然发出去的地址用不了。",
          "对照 Vlanif 的 IP 改地址池 network，如 Vlanif10 是 192.168.10.1/24，地址池就写 network 192.168.10.0 mask 255.255.255.0",
        ),
      )
    }
  }
}

///|
/// 接口名是不是 Eth-Trunk 聚合口，返回编号，普通接口 -1。
fn eth_trunk_id_of(name : String) -> Int32 {
  let lower = lower_ascii(name)
  let prefix = "eth-trunk"
  if lower.length() <= prefix.length() {
    return -1
  }
  let chars = chars_of(lower)
  let prefix_chars = chars_of(prefix)
  for i in 0..<prefix.length() {
    if chars[i] != prefix_chars[i] {
      return -1
    }
  }
  let rest = StringBuilder()
  for i in prefix.length()..<chars.length() {
    rest.write_char(chars[i])
  }
  match parse_int(rest.to_string()) {
    Some(id) => id
    None => -1
  }
}

///|
/// 检查 j：Eth-Trunk 成员与接口描述规范（都只提醒，不误报）。
/// - Eth-Trunk 只有一个成员（聚合没意义，多半漏加了成员口）
/// - trunkport 引用的成员口在配置里不存在
/// - 成员口自己还配了 IP（IP 应该配在 Eth-Trunk 口上）
/// - 接口描述和接口名一模一样或太短（写了等于没写）
/// - 两个接口描述完全相同（排错时分不清谁是谁）
fn check_eth_trunk_and_description(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    let trunk_id = eth_trunk_id_of(iface.name)
    if trunk_id >= 0 {
      let mut members = iface.trunk_members.length()
      for other in config.interfaces {
        if other.eth_trunk_id == trunk_id {
          members += 1
        }
      }
      if members == 1 {
        diagnostics.push(
          warning_diag(
            iface.line,
            "Eth-Trunk\{trunk_id} 只有一个成员口。链路聚合至少要两个成员才有意义，是不是漏加了成员接口？",
            "把另一条链路的接口也加入，如进接口敲 eth-trunk \{trunk_id}",
          ),
        )
      }
      for member_name in iface.trunk_members {
        let mut found = false
        for other in config.interfaces {
          if lower_ascii(other.name) == lower_ascii(member_name) {
            found = true
          }
        }
        if !found {
          diagnostics.push(
            warning_diag(
              iface.line,
              "Eth-Trunk\{trunk_id} 的成员口 \{member_name} 在配置里不存在，接口名是不是抄错了？",
              "对照 display interface brief 确认成员口名字",
            ),
          )
        }
      }
    }
    if iface.eth_trunk_id >= 0 && iface.ip_text != "" {
      diagnostics.push(
        warning_diag(
          iface.ip_line,
          "接口 \{iface.name} 已经加入 Eth-Trunk\{iface.eth_trunk_id}，但自己还配了 IP。聚合成员口不应该单独配 IP，IP 要配在 Eth-Trunk 口上。",
          "删掉成员口的 ip address，改配到 interface Eth-Trunk\{iface.eth_trunk_id} 上",
        ),
      )
    }
    if iface.description != "" &&
      (
        lower_ascii(iface.description) == lower_ascii(iface.name) ||
        iface.description.length() < 3
      ) {
      diagnostics.push(
        warning_diag(
          iface.description_line,
          "接口 \{iface.name} 的描述「\{iface.description}」写了等于没写。描述最好写清对端是谁、干什么用，排错时一眼能认出来。",
          "改成类似 description To-SW2-G0/0/24 这种写法",
        ),
      )
    }
  }
  for i in 0..<config.interfaces.length() {
    let a = config.interfaces[i]
    if a.description == "" {
      continue
    }
    for j in 0..<i {
      let b = config.interfaces[j]
      if b.description == a.description {
        diagnostics.push(
          warning_diag(
            a.description_line,
            "接口 \{a.name} 和接口 \{b.name} 的描述一模一样（「\{a.description}」），排错时分不清谁是谁。",
            "给每个接口写不同的描述，带上对端设备和端口",
          ),
        )
      }
    }
  }
}

///|
/// 检查 k：BGP 基础问题。
/// - peer 没写 as-number（邻居建不起来）
/// - eBGP 邻居不在直连网段且没配 ebgp-max-hop/connect-interface
/// - network 宣告的网段在本机路由表里不存在（无直连/静态对应，宣告不出去）
/// - 同一 peer 写了两个不同的 AS 号
fn check_bgp(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for peer in config.bgp_peers {
    if peer.as_number < 0 {
      diagnostics.push(
        error_diag(
          peer.line,
          "BGP 邻居 \{peer.peer_text} 没写 as-number。不知道对端在哪个 AS，邻居关系建不起来。",
          "在 bgp 视图敲 peer \{peer.peer_text} as-number 对端AS号",
        ),
      )
      continue
    }
    let is_ebgp = config.bgp_local_as > 0 &&
      peer.as_number > 0 &&
      peer.as_number != config.bgp_local_as
    if is_ebgp && !peer.multihop {
      let mut connected = false
      for iface in config.interfaces {
        if iface.ip_value >= 0 && iface.prefix >= 0 && iface.mask_valid {
          let net = network_of(iface.ip_value, iface.prefix)
          if peer.peer_value >= net &&
            peer.peer_value < net + subnet_size(iface.prefix) {
            connected = true
          }
        }
      }
      if !connected {
        diagnostics.push(
          error_diag(
            peer.line,
            "eBGP 邻居 \{peer.peer_text}（AS \{peer.as_number}）不在本机任何直连网段里，也没配 ebgp-max-hop。eBGP 默认只和直连邻居建关系，这样配邻居起不来。",
            "把 peer 改成直连对端接口 IP，或敲 peer \{peer.peer_text} ebgp-max-hop 2 并保证路由可达",
          ),
        )
      }
    }
  }
  for net in config.bgp_networks {
    let announced = network_of(net.network_value, net.prefix)
    let mut exists = false
    for iface in config.interfaces {
      if iface.ip_value >= 0 &&
        iface.prefix == net.prefix &&
        iface.mask_valid &&
        network_of(iface.ip_value, iface.prefix) == announced {
        exists = true
      }
    }
    for route in config.static_routes {
      if route.prefix == net.prefix &&
        network_of(route.dest_value, route.prefix) == announced {
        exists = true
      }
    }
    if !exists {
      diagnostics.push(
        warning_diag(
          net.line,
          "BGP 宣告的网段 \{net.network_text}/\{net.prefix} 在本机没有对应的直连或静态路由。BGP 的 network 要求路由表里先有这条路由，掩码写错一位都宣告不出去。",
          "对照接口网段改 network，或先加一条指向该网段的静态路由再宣告",
        ),
      )
    }
  }
}

///|
/// 检查 l：VRRP 基础问题。
/// - 虚拟 IP 和接口 IP 不在同一网段（终端网关指过去也通不了）
/// - 虚拟 IP 和接口真实 IP 一模一样
/// - 优先级超出 1-254（255 是 IP 地址拥有者专用，0 是放弃主设备）
fn check_vrrp(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for entry in config.vrrp_entries {
    let mut owner : InterfaceConfig? = None
    for iface in config.interfaces {
      if iface.name == entry.iface_name {
        owner = Some(iface)
      }
    }
    if entry.virtual_ip_text != "" && entry.virtual_ip_value < 0 {
      diagnostics.push(
        error_diag(
          entry.virtual_ip_line,
          "接口 \{entry.iface_name} 的 VRRP 虚拟 IP「\{entry.virtual_ip_text}」格式不对。",
          "改成网段里没人用的地址，如 vrrp vrid \{entry.vrid} virtual-ip 192.168.10.254",
        ),
      )
    }
    match owner {
      Some(iface) =>
        if entry.virtual_ip_value >= 0 &&
          iface.ip_value >= 0 &&
          iface.prefix >= 0 &&
          iface.mask_valid {
          if entry.virtual_ip_value == iface.ip_value {
            diagnostics.push(
              error_diag(
                entry.virtual_ip_line,
                "接口 \{entry.iface_name} 的 VRRP 虚拟 IP \{entry.virtual_ip_text} 和接口真实 IP 一模一样。虚拟 IP 是给终端当网关的共享地址，要用网段里另一个没人占的地址。",
                "把 virtual-ip 改成网段里空闲的地址，如 .254",
              ),
            )
          } else {
            let net = network_of(iface.ip_value, iface.prefix)
            if entry.virtual_ip_value < net ||
              entry.virtual_ip_value >= net + subnet_size(iface.prefix) {
              diagnostics.push(
                error_diag(
                  entry.virtual_ip_line,
                  "接口 \{entry.iface_name} 的 VRRP 虚拟 IP \{entry.virtual_ip_text} 和接口 IP \{iface.ip_text}/\{iface.prefix} 不在同一网段。终端把网关指向虚拟 IP 后，包根本到不了这台设备。",
                  "把 virtual-ip 改到接口所在网段里，如网段里空闲的 .254",
                ),
              )
            }
          }
        }
      None => ()
    }
    if entry.priority >= 0 && (entry.priority < 1 || entry.priority > 254) {
      diagnostics.push(
        error_diag(
          entry.priority_line,
          "接口 \{entry.iface_name} 的 VRRP 优先级 \{entry.priority} 超出范围。优先级只能填 1-254（默认 100，越大越优先当主设备），255 是 IP 地址拥有者专用的。",
          "改成 vrrp vrid \{entry.vrid} priority 120 这种，主设备比备设备大",
        ),
      )
    }
  }
}

///|
/// 检查 m：STP 优先级步长。根桥优先级必须是 4096 的倍数（0-61440），
/// 端口优先级必须是 16 的倍数（0-240），写错设备直接拒绝或不生效。
fn check_stp(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for (where_used, value, line) in config.stp_priorities {
    let is_port = where_used.contains("端口")
    let step = if is_port { 16 } else { 4096 }
    let max_value = if is_port { 240 } else { 61440 }
    if value < 0 || value > max_value || value % step != 0 {
      diagnostics.push(
        error_diag(
          line,
          "STP \{where_used}优先级 \{value} 写得不对。\{if is_port { "端口优先级必须是 16 的倍数，范围 0-240" } else { "根桥优先级必须是 4096 的倍数，范围 0-61440，越小越优先当根桥" }}。",
          if is_port {
            "改成 stp port priority 32 这种 16 的倍数"
          } else {
            "想当根桥就敲 stp priority 4096，或直接 stp root primary"
          },
        ),
      )
    }
  }
}

///|
/// 检查 n：NAT 基础问题。
/// - 地址池起止写反（起始大于结束）
/// - nat outbound 引用的 ACL / address-group 没定义
/// - nat outbound 配在没 IP 的接口上
/// - 地址池包含了本机接口 IP（转换后地址冲突）
fn check_nat(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for group in config.nat_groups {
    if group.start_value > group.end_value {
      diagnostics.push(
        error_diag(
          group.line,
          "NAT 地址池 \{group.id} 的起始地址 \{group.start_text} 比结束地址 \{group.end_text} 还大，起止写反了，地址池建不起来。",
          "改成 nat address-group \{group.id} \{group.end_text} \{group.start_text}",
        ),
      )
    }
    for iface in config.interfaces {
      if iface.ip_value >= group.start_value &&
        iface.ip_value <= group.end_value {
        diagnostics.push(
          warning_diag(
            group.line,
            "NAT 地址池 \{group.id}（\{group.start_text}-\{group.end_text}）包含了接口 \{iface.name} 的 IP \{iface.ip_text}。转换后的地址和接口地址撞车会冲突，地址池要用没人占的公网地址。",
            "把地址池挪到空闲地址段，避开接口 IP",
          ),
        )
      }
    }
  }
  for (iface_name, acl_id, group_id, line) in config.nat_outbounds {
    if !contains_str(config.acls_defined, acl_id) {
      diagnostics.push(
        error_diag(
          line,
          "接口 \{iface_name} 的 nat outbound 引用了 ACL \{acl_id}，但整段配置里没定义这个 ACL。哪些内网地址能转换全靠 ACL 圈定，没定义 NAT 就不生效。",
          "先敲 acl number \{acl_id} 并用 rule permit 圈定内网网段",
        ),
      )
    }
    if group_id != "" {
      let mut found = false
      for group in config.nat_groups {
        if group.id == group_id {
          found = true
        }
      }
      if !found {
        diagnostics.push(
          error_diag(
            line,
            "接口 \{iface_name} 的 nat outbound 引用了地址池 \{group_id}，但整段配置里没建这个 nat address-group。",
            "先敲 nat address-group \{group_id} 起始公网IP 结束公网IP",
          ),
        )
      }
    }
    for iface in config.interfaces {
      if iface.name == iface_name && iface.ip_text == "" {
        diagnostics.push(
          warning_diag(
            line,
            "接口 \{iface_name} 配了 nat outbound，但这个接口还没配 IP。NAT 要配在连外网的出口接口上，先确认接口选对了。",
            "给 \{iface_name} 配上公网 IP，或把 nat outbound 挪到出口接口",
          ),
        )
      }
    }
  }
}

///|
/// 子接口名拆分：GigabitEthernet0/0/1.10 -> ("GigabitEthernet0/0/1", 10)，
/// 普通接口返回 ("", -1)。
fn subinterface_parts(name : String) -> (String, Int32) {
  let chars = chars_of(name)
  let mut dot = -1
  for i in 0..<chars.length() {
    if chars[i] == '.' {
      dot = i
    }
  }
  if dot <= 0 || dot >= chars.length() - 1 {
    return ("", -1)
  }
  let parent = StringBuilder()
  for i in 0..<dot {
    parent.write_char(chars[i])
  }
  let suffix = StringBuilder()
  for i in (dot + 1)..<chars.length() {
    suffix.write_char(chars[i])
  }
  match parse_int(suffix.to_string()) {
    Some(id) => (parent.to_string(), id)
    None => ("", -1)
  }
}

///|
/// 检查 o：单臂路由子接口 dot1q 终结。
/// - 子接口配了 IP 却没写 dot1q termination vid（带标签的帧进不来）
/// - vid 超出 1-4094
/// - 同一父接口下两个子接口终结同一个 vid（流量分不清进哪个子接口）
/// - vid 与子接口编号不一致（实验约定俗成同号，不一致多半抄错，只提醒）
/// - 配了 IP 和 vid 却没开 arp broadcast enable（ARP 广播过不去，只提醒）
fn check_subinterfaces(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    let (parent, sub_id) = subinterface_parts(iface.name)
    if sub_id < 0 {
      continue
    }
    if iface.dot1q_vid > 4094 || iface.dot1q_vid == 0 {
      diagnostics.push(
        error_diag(
          iface.dot1q_line,
          "子接口 \{iface.name} 的 dot1q termination vid \{iface.dot1q_vid} 超出 VLAN 范围 1-4094，这个 vid 不存在，带标签的帧没人接。",
          "进 interface \{iface.name} 把 vid 改成实验的 VLAN 号，如 dot1q termination vid \{sub_id}",
        ),
      )
    }
    if iface.ip_text != "" && iface.dot1q_vid < 0 {
      diagnostics.push(
        error_diag(
          iface.ip_line,
          "子接口 \{iface.name} 配了 IP \{iface.ip_text}，但没写 dot1q termination vid。单臂路由靠这条命令认 VLAN 标签，没写的话交换机打了标签的帧到路由器就被丢掉，网关 ping 不通。",
          "进 interface \{iface.name} 敲 dot1q termination vid \{sub_id}，再敲 arp broadcast enable",
        ),
      )
    }
    if iface.dot1q_vid >= 1 &&
      iface.dot1q_vid <= 4094 &&
      iface.dot1q_vid != sub_id {
      diagnostics.push(
        warning_diag(
          iface.dot1q_line,
          "子接口 \{iface.name} 终结的是 VLAN \{iface.dot1q_vid}，和子接口编号 \{sub_id} 不一致。实验里约定俗成子接口 .10 对 VLAN 10，不一致多半是抄错了一边，排错时很容易看花眼。",
          "确认实验要求：要么把 vid 改成 \{sub_id}，要么把子接口改成 \{parent}.\{iface.dot1q_vid}",
        ),
      )
    }
    if iface.ip_text != "" && iface.dot1q_vid >= 1 && !iface.arp_broadcast {
      diagnostics.push(
        warning_diag(
          iface.ip_line,
          "子接口 \{iface.name} 配了 IP 和 dot1q 终结，但没敲 arp broadcast enable。子接口默认不转发 ARP 广播，终端找不到网关的 MAC，第一次 ping 就会卡住。",
          "进 interface \{iface.name} 敲 arp broadcast enable",
        ),
      )
    }
    for other in config.interfaces {
      let (other_parent, other_id) = subinterface_parts(other.name)
      if other_id >= 0 &&
        other_parent == parent &&
        other.name != iface.name &&
        iface.dot1q_vid >= 1 &&
        other.dot1q_vid == iface.dot1q_vid &&
        other.dot1q_line < iface.dot1q_line {
        diagnostics.push(
          error_diag(
            iface.dot1q_line,
            "子接口 \{iface.name} 和 \{other.name}（第 \{other.dot1q_line} 行）都终结 VLAN \{iface.dot1q_vid}。同一个父接口下两个子接口认同一个标签，流量不知道该进哪个子接口。",
            "把其中一个子接口的 vid 改成它自己的 VLAN 号",
          ),
        )
      }
    }
  }
}

///|
/// 检查 p：管理面安全（远程登录与网管口令）。
/// - SNMP 用默认 community（public/private），谁都能读/改设备
/// - 开了 Telnet 明文登录，密码在网线上裸奔
/// - VTY 免认证（authentication-mode none），谁连上谁进设备
/// - VTY 用 AAA 认证却一个 local-user 都没建，自己也登不进去
/// 没配管理面的配置不报——实验课只查连通性时不添乱。
fn check_management_security(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for (kind, line) in config.snmp_default_communities {
    let kind_text = if kind == "write" { "读写" } else { "只读" }
    diagnostics.push(
      warning_diag(
        line,
        "SNMP 的\{kind_text} community 用的是全世界都知道的默认值。网管实验里图省事可以理解，但只要设备连上真实网络，任何人都能用这个默认值读配置甚至改配置。",
        "改成自己定的 community：snmp-agent community \{kind} 你自己定的口令",
      ),
    )
  }
  if config.telnet_line > 0 {
    diagnostics.push(
      warning_diag(
        config.telnet_line,
        "开了 Telnet 远程登录（telnet server enable）。Telnet 是明文协议，登录密码在网线上裸奔，抓包就能看到；实验要求用 Telnet 的话做完记得关。",
        "改用加密的 SSH：stelnet server enable，并 undo telnet server enable",
      ),
    )
  }
  for (mode, line) in config.vty_auth_modes {
    if mode == "none" {
      diagnostics.push(
        error_diag(
          line, "VTY 远程登录设成了免认证（authentication-mode none）。只要网络通，任何人 telnet/ssh 过来不用密码就能进设备，这一步实验里最容易被老师抓。",
          "改成 authentication-mode aaa 并在 aaa 视图建 local-user，或至少 authentication-mode password",
        ),
      )
    } else if mode == "aaa" && config.local_user_count == 0 {
      diagnostics.push(
        error_diag(
          line, "VTY 远程登录用 AAA 认证，但整段配置里一个 local-user 都没建。认证时没有账号可比对，结果是连你自己都登不进去，只能跑去接 console 线。",
          "进 aaa 视图敲 local-user 你的用户名 password cipher 你的密码，再敲 local-user 你的用户名 service-type telnet ssh",
        ),
      )
    }
  }
}

///|
/// 检查 q：接口 MTU 与 TCP MSS 异常。
/// - MTU 超出 IP 允许范围 68-9600（多半多敲/少敲一位数）
/// - MTU 小于 576 明显异常小，大包全被分片、性能雪崩（只提醒）
/// - tcp adjust-mss 比 MTU-40 还大，钳制等于没钳（只提醒）
/// 没配 mtu 的接口用默认 1500，不报；PPPoE 的 1492 之类正常值不报。
fn check_mtu(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for iface in config.interfaces {
    if iface.mtu >= 0 && (iface.mtu < 68 || iface.mtu > 9600) {
      diagnostics.push(
        error_diag(
          iface.mtu_line,
          "接口 \{iface.name} 的 mtu \{iface.mtu} 超出合理范围 68-9600，多半是多敲或少敲了一位数。MTU 写错时小包能通、大包黑洞，是实验里最难查的那种半通不通。",
          "进 interface \{iface.name} 改回 mtu 1500（巨帧实验才用 9000 一类大值，且两端要一致）",
        ),
      )
    } else if iface.mtu >= 68 && iface.mtu < 576 {
      diagnostics.push(
        warning_diag(
          iface.mtu_line,
          "接口 \{iface.name} 的 mtu 只有 \{iface.mtu}，远小于以太网默认 1500。能通是能通，但大包全被切碎分片，传文件慢得离谱；不是实验专门要求的话多半写错了。",
          "确认实验要求，否则进 interface \{iface.name} 改回 mtu 1500",
        ),
      )
    }
    if iface.tcp_mss >= 0 && iface.mtu >= 68 && iface.tcp_mss > iface.mtu - 40 {
      diagnostics.push(
        warning_diag(
          iface.tcp_mss_line,
          "接口 \{iface.name} 的 tcp adjust-mss \{iface.tcp_mss} 比 mtu \{iface.mtu} 减去 IP/TCP 头 40 字节还大。MSS 钳制就是为了让 TCP 段塞得进 MTU，钳得比 MTU 还大等于没钳，大包照样被丢。",
          "把 tcp adjust-mss 改成 \{iface.mtu - 40} 或更小",
        ),
      )
    }
  }
}

///|
/// 检查 r：DHCP 中继（relay）。
/// - dhcp select relay 了却一条 server-ip 都没配（不知道转给谁）
/// - server-ip 不是合法 IPv4，或是广播/组播/0.0.0.0（当不了服务器）
/// - server-ip 落在本接口自己网段（中继一般指向另一网段，只提醒）
/// - 配了 server-ip 却没 dhcp select relay（中继没启用，不生效）
/// - 没敲 dhcp enable 就配中继（与检查 i 同风格；同一接口也配了
///   select global 时检查 i 已报过，这里不重复报）
fn check_dhcp_relay(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    let servers = iface.dhcp_relay_servers
    if !iface.dhcp_select_relay && servers.length() == 0 {
      continue
    }
    if iface.dhcp_select_relay && servers.length() == 0 {
      diagnostics.push(
        error_diag(
          iface.dhcp_select_relay_line,
          "接口 \{iface.name} 配了 dhcp select relay（DHCP 中继），但一条 dhcp relay server-ip 都没配。中继不知道把终端的请求转给哪台 DHCP 服务器，终端拿不到 IP。",
          "在接口视图敲 dhcp relay server-ip 192.168.100.10（换成 DHCP 服务器的真实 IP）",
        ),
      )
    }
    if !iface.dhcp_select_relay && servers.length() > 0 {
      diagnostics.push(
        warning_diag(
          servers[0].1,
          "接口 \{iface.name} 配了 dhcp relay server-ip \{servers[0].0}，但没配 dhcp select relay，中继没启用，这条 server-ip 不生效，终端的请求不会被转发。",
          "在接口视图补敲 dhcp select relay，或删掉不用的 dhcp relay server-ip",
        ),
      )
    }
    if !config.dhcp_enabled {
      let mut reported_by_global = false
      for (global_name, _) in config.dhcp_global_ifaces {
        if global_name == iface.name {
          reported_by_global = true
        }
      }
      if !reported_by_global {
        diagnostics.push(
          warning_diag(
            if iface.dhcp_select_relay {
              iface.dhcp_select_relay_line
            } else {
              servers[0].1
            },
            "接口 \{iface.name} 配了 DHCP 中继，但配置里没看到 dhcp enable，DHCP 服务没开的话中继不会转发请求。",
            "在 system-view 敲 dhcp enable",
          ),
        )
      }
    }
    for (server_text, server_line) in servers {
      match parse_ipv4(server_text) {
        None =>
          diagnostics.push(
            error_diag(
              server_line,
              "接口 \{iface.name} 的 dhcp relay server-ip \{server_text} 不是合法的 IPv4 地址，中继请求发不出去，终端拿不到 IP。",
              "把 server-ip 改成 DHCP 服务器的真实 IP，如 dhcp relay server-ip 192.168.100.10",
            ),
          )
        Some(server) => {
          let first_octet = server / 16777216
          if server == 0 ||
            server == 4294967295 ||
            (first_octet >= 224 && first_octet <= 239) {
            diagnostics.push(
              error_diag(
                server_line,
                "接口 \{iface.name} 的 dhcp relay server-ip \{server_text} 是广播、组播或 0.0.0.0 这类地址，不能当 DHCP 服务器，中继请求转过去也没人应答。",
                "把 server-ip 改成 DHCP 服务器的真实单播 IP，如 dhcp relay server-ip 192.168.100.10",
              ),
            )
          } else if iface.ip_value >= 0 &&
            iface.prefix > 0 &&
            iface.prefix <= 32 &&
            iface.mask_valid &&
            network_of(server, iface.prefix) ==
            network_of(iface.ip_value, iface.prefix) {
            diagnostics.push(
              warning_diag(
                server_line,
                "接口 \{iface.name} 的中继服务器 \{server_text} 就在本接口网段（\{iface.ip_text}/\{iface.prefix}）里。中继一般是把请求转给另一网段的服务器，写在本网段多半是 IP 写错了；服务器真在本网段的话终端广播就能找到它，根本不用中继。",
                "确认 DHCP 服务器 IP，改成另一网段服务器的地址；服务器就在本网段就删掉 dhcp select relay 和 dhcp relay server-ip",
              ),
            )
          }
        }
      }
    }
  }
}

///|
/// 检查 s：路由策略引用完整性。
/// - import-route / peer ... route-policy 名字，引用了没定义的策略
/// - filter-policy / if-match ip-prefix 名字，引用了没定义的前缀列表
/// - route-policy 定义了却一个 node 都没有（空策略，只提醒）
/// - ip ip-prefix 定义了却从没被引用（多半引用处名字写错，只提醒）
/// 解析宽容：不认识的行跳过，定义和引用谁先谁后都不影响判定。
fn check_route_policy(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for (name, line) in config.route_policy_refs {
    let mut found = false
    for (defined_name, _) in config.route_policies_defined {
      if defined_name == name {
        found = true
      }
    }
    if !found {
      diagnostics.push(
        error_diag(
          line,
          "这里引用了 route-policy \{name}，但整段配置里没定义这个路由策略。策略不存在，这条引用不会生效，路由引入/过滤达不到预期。",
          "先在 system-view 敲 route-policy \{name} permit node 10 建好策略，或把引用改成已定义的策略名",
        ),
      )
    }
  }
  for (name, line) in config.ip_prefix_refs {
    let mut found = false
    for (defined_name, _) in config.ip_prefixes_defined {
      if defined_name == name {
        found = true
      }
    }
    if !found {
      diagnostics.push(
        error_diag(
          line,
          "这里引用了 ip-prefix \{name}，但整段配置里没定义这个前缀列表。列表不存在，过滤规则不会生效，该拦的路由拦不住、该放的也放不了。",
          "先在 system-view 敲 ip ip-prefix \{name} index 10 permit 目标网段 前缀长度 建好，或把引用改成已定义的前缀列表名",
        ),
      )
    }
  }
  for (name, line) in config.route_policies_defined {
    if !contains_str(config.route_policies_with_node, name) {
      diagnostics.push(
        warning_diag(
          line,
          "route-policy \{name} 定义了但一个 node 节点都没有，空策略匹配不到任何路由，引用它的地方等于没做过滤。",
          "敲 route-policy \{name} permit node 10 补一个节点并写 if-match/apply，或删掉这个空策略",
        ),
      )
    }
  }
  for (name, line) in config.ip_prefixes_defined {
    let mut referenced = false
    for (ref_name, _) in config.ip_prefix_refs {
      if ref_name == name {
        referenced = true
      }
    }
    if !referenced {
      diagnostics.push(
        warning_diag(
          line,
          "ip ip-prefix \{name} 定义了但整段配置里从没被引用（filter-policy、if-match 都没用到它），多半是引用处名字写错了，或者这条定义是抄剩下的。",
          "检查引用处的名字拼写，或删掉没用的 ip ip-prefix \{name} 定义",
        ),
      )
    }
  }
}

///|
/// 检查 t：DHCP Snooping 与端口安全完整性（接入层防私接/防伪 DHCP）。
/// - 接口开了 dhcp snooping enable，全局却没 dhcp snooping enable（不生效）
/// - 全局开了 snooping，却没有一个接口配 dhcp snooping trust
///   （上行口不信任，合法 DHCP 服务器的应答也会被丢，终端拿不到 IP）
/// - port-security max-mac-num / sticky 配了却没 port-security enable（不生效）
/// - max-mac-num 小于 1（写错，端口学不到任何 MAC）
fn check_snooping_port_security(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  let mut any_trust = false
  for iface in config.interfaces {
    if iface.dhcp_snooping_trust {
      any_trust = true
    }
    if iface.dhcp_snooping_enable && !config.dhcp_snooping_global {
      diagnostics.push(
        error_diag(
          iface.dhcp_snooping_line,
          "接口 \{iface.name} 配了 dhcp snooping enable，但 system-view 里没敲全局 dhcp snooping enable，接口上的 snooping 不生效，私接的假 DHCP 服务器照样能给终端发错 IP。",
          "在 system-view 补敲 dhcp snooping enable，再回接口确认 dhcp snooping enable",
        ),
      )
    }
    if iface.port_security_max_mac >= 0 && iface.port_security_max_mac < 1 {
      diagnostics.push(
        error_diag(
          iface.port_security_max_mac_line,
          "接口 \{iface.name} 的 port-security max-mac-num 是 \{iface.port_security_max_mac}，小于 1 等于不许学任何 MAC，正常终端接上也通不了，多半是数字写错了。",
          "把 port-security max-mac-num 改成实验要求的正整数，如 port-security max-mac-num 2",
        ),
      )
    } else if iface.port_security_max_mac >= 1 && !iface.port_security_enable {
      diagnostics.push(
        warning_diag(
          iface.port_security_max_mac_line,
          "接口 \{iface.name} 配了 port-security max-mac-num \{iface.port_security_max_mac}，但没配 port-security enable，端口安全没启用，MAC 数量限制不生效，私接小交换机也拦不住。",
          "在接口视图补敲 port-security enable，或删掉不用的 max-mac-num",
        ),
      )
    }
    if iface.port_security_sticky && !iface.port_security_enable {
      diagnostics.push(
        warning_diag(
          iface.port_security_sticky_line,
          "接口 \{iface.name} 配了 port-security mac-address sticky（粘性 MAC），但没配 port-security enable，粘性学习不生效，重启后学到的 MAC 全丢。",
          "在接口视图补敲 port-security enable，或删掉不用的 sticky 配置",
        ),
      )
    }
  }
  if config.dhcp_snooping_global && !any_trust {
    diagnostics.push(
      warning_diag(
        config.dhcp_snooping_global_line,
        "全局开了 dhcp snooping enable，但没有一个接口配 dhcp snooping trust。连 DHCP 服务器的上行口不设信任，合法服务器的应答报文也会被当成伪造的丢掉，终端全都拿不到 IP。",
        "在连 DHCP 服务器/上行方向的接口视图敲 dhcp snooping trust，用户口不要配 trust",
      ),
    )
  }
}

///|
/// 检查 u：SSH 远程登录完整性（与检查 p 的免认证/AAA 互补，盯 SSH 本身）。
/// - VTY 只允许 ssh（protocol inbound ssh）却没 stelnet server enable（连不上）
/// - 开了 stelnet server enable 却没建 ssh user（没账号可登录，只提醒）
/// - 建了 ssh user 却没开 stelnet server enable（配置白配，只提醒）
/// - 开了 SSH 却没生成 RSA 密钥对 rsa local-key-pair create（只提醒）
fn check_ssh_login(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for (protocol, line) in config.vty_protocols {
    if protocol == "ssh" && config.stelnet_line == 0 {
      diagnostics.push(
        error_diag(
          line, "VTY 设成了只允许 SSH 登录（protocol inbound ssh），但整段配置里没敲 stelnet server enable，SSH 服务根本没开，远程谁都连不进来，只能接 console 线。",
          "在 system-view 敲 stelnet server enable，并确认已建 ssh user 和 RSA 密钥对",
        ),
      )
    }
  }
  if config.stelnet_line > 0 && config.ssh_users.length() == 0 {
    diagnostics.push(
      warning_diag(
        config.stelnet_line,
        "开了 SSH 服务（stelnet server enable），但没看到 ssh user 配置。SSH 登录要先有 ssh user 指定认证方式，只开服务没建用户，远程登录会卡在认证这一步。",
        "敲 ssh user 你的用户名 authentication-type password，并在 aaa 视图建同名 local-user（service-type ssh）",
      ),
    )
  }
  if config.stelnet_line == 0 {
    for (name, line) in config.ssh_users {
      diagnostics.push(
        warning_diag(
          line,
          "建了 ssh user \{name}，但没敲 stelnet server enable，SSH 服务没开，这个用户配置暂时不生效，远程还是连不进来。",
          "在 system-view 补敲 stelnet server enable，或删掉不用的 ssh user",
        ),
      )
    }
  }
  if config.stelnet_line > 0 && config.rsa_key_line == 0 {
    diagnostics.push(
      warning_diag(
        config.stelnet_line,
        "开了 SSH 服务，但配置里没看到 rsa local-key-pair create。SSH 服务端需要 RSA 密钥对，没生成密钥时服务可能起不来或首次登录异常。",
        "在 system-view 敲 rsa local-key-pair create 生成密钥对（按提示选密钥长度）",
      ),
    )
  }
}

///|
/// 32 位数值转点分十进制文本，给修复建议拼地址用。
fn ipv4_text(value : Int64) -> String {
  let a = value / 16777216
  let b = value % 16777216 / 65536
  let c = value % 65536 / 256
  let d = value % 256
  "\{a}.\{b}.\{c}.\{d}"
}

///|
/// 检查 v：接口 link-type 与 VLAN 配置矛盾。
/// - access 口配了 port trunk allow-pass / port trunk pvid（trunk 命令在
///   access 口上不生效，设备会拒绝或忽略，放行的 VLAN 全过不去）
/// - trunk 口配了 port default vlan（default vlan 是 access 口的命令，
///   trunk 口上不生效）
/// hybrid 口两种写法都合法、没写 link-type 的口不猜，都不报。
fn check_link_type_conflicts(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    if iface.link_type == "access" {
      if iface.allow_all || iface.allow_pass.length() > 0 {
        let vlan = if iface.allow_pass.length() > 0 {
          iface.allow_pass[0]
        } else {
          10
        }
        diagnostics.push(
          error_diag(
            iface.allow_pass_line,
            "接口 \{iface.name} 是 access 口（port link-type access），却配了 port trunk allow-pass。allow-pass 是 trunk 口的命令，在 access 口上不生效，这个口只能通 port default vlan 指定的那一个 VLAN，其他 VLAN 的流量到这里就被拦下了。",
            "二选一：这个口要接终端就删掉 port trunk allow-pass，敲 port default vlan \{vlan}；要接交换机就先敲 port link-type trunk 再配 allow-pass",
          ),
        )
      }
      if iface.pvid_vlan > 0 {
        diagnostics.push(
          error_diag(
            iface.pvid_line,
            "接口 \{iface.name} 是 access 口（port link-type access），却配了 port trunk pvid vlan \{iface.pvid_vlan}。pvid 是 trunk/hybrid 口的命令，在 access 口上不生效，不带标签的帧还是进 port default vlan 指定的 VLAN。",
            "二选一：接终端就删掉 port trunk pvid，敲 port default vlan \{iface.pvid_vlan}；接交换机就先敲 port link-type trunk",
          ),
        )
      }
    } else if iface.link_type == "trunk" && iface.default_vlan > 0 {
      diagnostics.push(
        error_diag(
          iface.default_vlan_line,
          "接口 \{iface.name} 是 trunk 口（port link-type trunk），却配了 port default vlan \{iface.default_vlan}。default vlan 是 access 口的命令，在 trunk 口上不生效，VLAN \{iface.default_vlan} 没写进 allow-pass 的话照样过不去。",
          "二选一：接交换机就删掉 port default vlan，敲 port trunk allow-pass vlan \{iface.default_vlan}（不带标签的帧归哪个 VLAN 用 port trunk pvid vlan \{iface.default_vlan}）；接终端就先敲 port link-type access",
        ),
      )
    }
  }
}

///|
/// 检查 w：ACL 规则通配符掩码写反。
/// ACL 的 source/destination 后面跟的是通配符（反掩码）：0 必须匹配、
/// 1 不管，正好和子网掩码反着。学生最容易把 255.255.255.0 这种正掩码
/// 直接抄进来，规则实际匹配的范围完全变样（只匹配末位为 0 的地址）。
/// 只抓第一段为 255 的正掩码形状（/8 及更长，现实里写反的就是这种）；
/// 合法通配符 0.0.0.255、any、主机规则的 0、等价于 any 的
/// 255.255.255.255 都不报，冷门反掩码写法也不猜。
fn check_acl_wildcards(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for (direction, addr_text, wildcard_text, line) in config.acl_rule_wildcards {
    let wildcard = match parse_ipv4(wildcard_text) {
      Some(v) => v
      None => continue
    }
    if wildcard == 4294967295 {
      continue // 255.255.255.255 等价于 any，是合法通配符
    }
    let prefix = match mask_to_prefix(wildcard_text) {
      Some(v) => v
      None => continue // 不是正掩码形状，是正常通配符
    }
    if prefix < 8 {
      continue
    }
    let correct = ipv4_text(4294967295 - wildcard)
    let direction_cn = if direction == "source" { "源" } else { "目的" }
    // 地址本身也不是网段地址时，顺带把该写的网段地址算出来
    let mut suggested_addr = addr_text
    let mut addr_note = ""
    match parse_ipv4(addr_text) {
      Some(addr) => {
        let network = network_of(addr, prefix)
        if network != addr {
          suggested_addr = ipv4_text(network)
          addr_note = "地址也要写成网段地址 \{suggested_addr}，不要写主机地址。"
        }
      }
      None => ()
    }
    diagnostics.push(
      error_diag(
        line,
        "ACL 规则的\{direction_cn}地址 \{addr_text} 后面跟的 \{wildcard_text} 是子网掩码的写法，但 ACL 里要写通配符（反掩码）：0 表示必须匹配、1 表示不管，正好和掩码反着。这样写规则实际匹配的范围完全变样，该拦的拦不住、该放的放不了。",
        "把通配符改成 \{correct}：\{direction} \{suggested_addr} \{correct}。\{addr_note}",
      ),
    )
  }
}

///|
/// 单个 router-id 的合法性：格式不对、0.0.0.0、组播/广播地址都当不了 ID。
fn check_one_router_id(
  id_text : String,
  line : Int32,
  where_used : String,
  diagnostics : Array[Diagnostic],
) -> Unit {
  match parse_ipv4(id_text) {
    None =>
      diagnostics.push(
        error_diag(
          line,
          "\{where_used}「\{id_text}」格式不对。router-id 长得像 IP 地址，要写四段 0-255 的数字，如 1.1.1.1。",
          "改成 router-id 1.1.1.1 这种写法（每台设备写不同的，如 2.2.2.2）",
        ),
      )
    Some(value) => {
      let first_octet = value / 16777216
      if value == 0 ||
        value == 4294967295 ||
        (first_octet >= 224 && first_octet <= 239) {
        diagnostics.push(
          error_diag(
            line,
            "\{where_used} \{id_text} 是 0.0.0.0、组播或广播地址，这类地址不能当 router-id，OSPF 进程起不来或邻居建不起来。",
            "改成 router-id 1.1.1.1 这种普通单播地址（每台设备写不同的，如 2.2.2.2）",
          ),
        )
      }
    }
  }
}

///|
/// 检查 x：OSPF router-id。
/// - 配了 ospf 进程却没写 router-id（进程内和全局 router id 都没有）：
///   设备会自己挑一个接口 IP 当 ID，接口 down 或重启后 ID 可能变，
///   邻居跟着震荡，实验里也对不上拓扑要求，只提醒。
/// - router-id 格式非法 / 0.0.0.0 / 组播段：错误。
/// ospf 1 router-id X、ospf 视图内 router-id X、全局 router id X
/// 三种写法都认；BGP 视图的 router-id 不算 OSPF 的。
fn check_ospf_router_id(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for (id_text, line) in config.global_router_ids {
    check_one_router_id(id_text, line, "全局 router id", diagnostics)
  }
  for process in config.ospf_processes {
    if process.router_id_text != "" {
      check_one_router_id(
        process.router_id_text,
        process.router_id_line,
        "OSPF 进程 \{process.process_id} 的 router-id",
        diagnostics,
      )
    } else if config.global_router_ids.length() == 0 {
      diagnostics.push(
        warning_diag(
          process.line,
          "配了 OSPF 进程 \{process.process_id}，但没写 router-id（全局 router id 也没有）。设备会自己挑一个接口 IP 当 ID，接口 down 或设备重启后 ID 可能变，邻居关系跟着震荡，实验拓扑里要求的 ID 也对不上。",
          "进 ospf \{process.process_id} 敲 router-id 1.1.1.1（每台设备写不同的，如 2.2.2.2），或在 system-view 敲 router id 1.1.1.1",
        ),
      )
    }
  }
}

///|
/// 检查 y：DHCP 地址池 excluded-ip-address 排除范围。
/// - 起止写反（起始比结束大）
/// - 排除范围不在地址池网段内（整段在外面或一部分探出去都不行，
///   这条不生效，该排除的网关/服务器地址照样可能被分给终端撞车）
/// 地址池网段没解析出来时不猜、不报。
fn check_dhcp_excluded(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for pool in config.dhcp_pools {
    if pool.network_value < 0 || pool.prefix < 0 || pool.prefix > 32 {
      continue
    }
    let pool_net = network_of(pool.network_value, pool.prefix)
    let pool_end = pool_net + subnet_size(pool.prefix) - 1
    for (start_text, end_text, line) in pool.excluded_ranges {
      match (parse_ipv4(start_text), parse_ipv4(end_text)) {
        (Some(start_v), Some(end_v)) => {
          let range_text = if start_text == end_text {
            start_text
          } else {
            "\{start_text} - \{end_text}"
          }
          if start_v > end_v {
            diagnostics.push(
              error_diag(
                line,
                "地址池 \{pool.name} 的 excluded-ip-address 起始地址 \{start_text} 比结束地址 \{end_text} 还大，起止写反了，这条排除不生效，网关这类该留出来的地址可能被分给终端撞车。",
                "改成 excluded-ip-address \{end_text} \{start_text}",
              ),
            )
          } else if start_v < pool_net || end_v > pool_end {
            let fix = if pool.prefix <= 30 {
              let example_lo = pool_net + 1
              let mut example_hi = pool_net + 10
              if example_hi > pool_end - 1 {
                example_hi = pool_end - 1
              }
              if example_hi < example_lo {
                example_hi = example_lo
              }
              "把排除范围改到地址池网段 \{ipv4_text(pool_net)}/\{pool.prefix} 里面，如 excluded-ip-address \{ipv4_text(example_lo)} \{ipv4_text(example_hi)}（一般排除网关和服务器占用的那一段）"
            } else {
              "把排除范围改到地址池网段 \{ipv4_text(pool_net)}/\{pool.prefix} 里面"
            }
            diagnostics.push(
              error_diag(
                line,
                "地址池 \{pool.name} 的 excluded-ip-address \{range_text} 不在地址池网段 \{ipv4_text(pool_net)}/\{pool.prefix} 里面。这条排除不生效，该留出来的地址（网关、服务器）照样可能被分给终端，地址撞车就上不了网。",
                fix,
              ),
            )
          }
        }
        _ =>
          diagnostics.push(
            error_diag(
              line,
              "地址池 \{pool.name} 的 excluded-ip-address \{start_text} \{end_text} 里有不是合法 IPv4 的地址，这条排除不生效。",
              "改成 excluded-ip-address 起始IP 结束IP，如 excluded-ip-address \{ipv4_text(pool_net + 1)} \{ipv4_text(pool_net + 10)}",
            ),
          )
      }
    }
  }
}

///|
/// 检查 z：trunk 的 PVID 没在 allow-pass 里放行。
/// pvid 是不带标签帧进 trunk 时归属的 VLAN；allow-pass 里没它，
/// 这类帧到 trunk 口就被丢。只在 allow-pass 非空时判：一条都没有时
/// 检查 e 已提醒；pvid 为默认 VLAN 1 时默认放行，不报；allow all 不报。
fn check_trunk_pvid_allowed(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    if iface.link_type != "trunk" ||
      iface.allow_all ||
      iface.pvid_vlan <= 1 ||
      iface.allow_pass.length() == 0 ||
      contains_int(iface.allow_pass, iface.pvid_vlan) {
      continue
    }
    diagnostics.push(
      error_diag(
        iface.pvid_line,
        "接口 \{iface.name} 的 port trunk pvid 是 VLAN \{iface.pvid_vlan}，但 port trunk allow-pass 里没放行这个 VLAN。不带标签的帧进这个 trunk 口会被归到 VLAN \{iface.pvid_vlan}，然后因为没放行被丢掉，终端网关 ping 不通很可能卡在这。",
        "二选一：进 interface \{iface.name} 敲 port trunk allow-pass vlan \{iface.pvid_vlan} 把它放行，或把 pvid 改成 allow-pass 里已有的 VLAN",
      ),
    )
  }
}

///|
/// 检查 aa：二层/三层端口模式矛盾。
/// - 明确配了 port link-type access/trunk/hybrid 的二层口又配了 ip address：
///   二层口不能直接配 IP，IP 要配在 Vlanif 上，或先 undo portswitch 切三层。
/// - undo portswitch 的三层口又配了 port default vlan / allow-pass / pvid /
///   hybrid VLAN：三层口不认二层 VLAN 命令。
/// 没写 link-type 的口不猜（路由器物理口配 IP 是正常写法）。
fn check_port_mode_conflicts(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    let is_l2 = iface.link_type == "access" ||
      iface.link_type == "trunk" ||
      iface.link_type == "hybrid"
    if is_l2 && iface.ip_text != "" && iface.vlanif_id < 0 {
      diagnostics.push(
        error_diag(
          iface.ip_line,
          "接口 \{iface.name} 是二层口（port link-type \{iface.link_type}），却直接配了 ip address \{iface.ip_text}。二层口不能直接配 IP，这条命令设备会拒绝或不生效，这个地址 ping 不通。",
          "二选一：IP 配到三层接口上（vlan batch 建 VLAN 后进 interface VlanifN 配 ip address）；这个口要当路由器口用就先敲 undo portswitch 再配 IP，并删掉 port link-type",
        ),
      )
    }
    if iface.portswitch_off &&
      (
        iface.default_vlan > 0 ||
        iface.pvid_vlan > 0 ||
        iface.allow_all ||
        iface.allow_pass.length() > 0 ||
        iface.hybrid_vlans.length() > 0
      ) {
      diagnostics.push(
        error_diag(
          iface.portswitch_off_line,
          "接口 \{iface.name} 已经 undo portswitch 切成了三层口，却还配了 port default vlan / allow-pass / pvid 这类二层 VLAN 命令。三层口不认这些命令，VLAN 划分不会生效。",
          "二选一：这个口当三层口就删掉 VLAN 命令、只配 ip address；要接终端/交换机就敲 portswitch 切回二层，再配 port link-type 和 VLAN",
        ),
      )
    }
  }
}

///|
/// 检查 ab：Vlanif 配了 IP，但整段配置里没有任何成员口属于这个 VLAN。
/// Vlanif 要 up 至少得有一个成员口（access 划入、trunk 放行、hybrid 带上）；
/// 一个都没有时 Vlanif 是 down 的，网关 ping 不通。
/// 只提醒：只贴了部分配置时成员口可能没贴进来。配置里连一个二层口
/// 都没有时不报（多半是片段）；VLAN 1 默认所有 access 口都是成员，不报。
fn check_vlanif_members(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  let mut has_l2_port = false
  for iface in config.interfaces {
    if iface.link_type == "access" ||
      iface.link_type == "trunk" ||
      iface.link_type == "hybrid" ||
      iface.default_vlan > 0 ||
      iface.allow_pass.length() > 0 ||
      iface.hybrid_vlans.length() > 0 {
      has_l2_port = true
    }
  }
  if !has_l2_port {
    return
  }
  for iface in config.interfaces {
    if iface.vlanif_id <= 1 || iface.ip_text == "" {
      continue
    }
    let mut has_member = false
    for other in config.interfaces {
      if other.default_vlan == iface.vlanif_id ||
        contains_int(other.allow_pass, iface.vlanif_id) ||
        contains_int(other.hybrid_vlans, iface.vlanif_id) ||
        (other.link_type == "trunk" && other.allow_all) {
        has_member = true
      }
    }
    if !has_member {
      diagnostics.push(
        warning_diag(
          iface.line,
          "三层接口 \{iface.name} 配了 IP \{iface.ip_text}，但整段配置里没有任何接口属于 VLAN \{iface.vlanif_id}（没有 access 口划进来、trunk 口也没放行）。Vlanif 没有成员口时是 down 状态，终端把网关指到 \{iface.ip_text} 也 ping 不通。只贴了部分配置的话请忽略这条。",
          "把接终端的口划进来：进接口敲 port link-type access 和 port default vlan \{iface.vlanif_id}；或在 trunk 口敲 port trunk allow-pass vlan \{iface.vlanif_id}",
        ),
      )
    }
  }
}

///|
/// 检查 ac：VLAN 编号越界与范围写反。
/// VLAN 编号只能是 1-4094；vlan batch 5000、port default vlan 0、
/// vlan batch 20 to 10 这类写法设备会拒绝，整条命令不生效。
/// 越界编号只在这里报，检查 a 不再重复报「没建」。
fn check_vlan_id_range(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  let reported : Array[String] = []
  let refs : Array[(Int32, Int32, String)] = []
  for vlan_ref in config.vlan_id_refs {
    refs.push(vlan_ref)
  }
  for iface in config.interfaces {
    if iface.default_vlan >= 0 {
      refs.push(
        (
          iface.default_vlan,
          iface.default_vlan_line,
          "接口 \{iface.name} 的 port default vlan",
        ),
      )
    }
    if iface.pvid_vlan >= 0 {
      refs.push(
        (
          iface.pvid_vlan,
          iface.pvid_line,
          "接口 \{iface.name} 的 port trunk pvid vlan",
        ),
      )
    }
    if iface.vlanif_id >= 0 {
      refs.push((iface.vlanif_id, iface.line, "三层接口 \{iface.name}"))
    }
  }
  for (vlan, line, where_used) in refs {
    if vlan >= 1 && vlan <= 4094 {
      continue
    }
    let key = "\{line}:\{vlan}"
    if contains_str(reported, key) {
      continue
    }
    reported.push(key)
    diagnostics.push(
      error_diag(
        line,
        "\{where_used} 用的 VLAN 编号 \{vlan} 超出范围。VLAN 编号只能是 1-4094，写成 \{vlan} 设备会直接拒绝这条命令，后面的划分和放行全都不生效。",
        "把编号改成实验拓扑里的 VLAN 号（1-4094），如 vlan batch 10 20",
      ),
    )
  }
  for (begin_vlan, end_vlan, line) in config.vlan_range_reversed {
    diagnostics.push(
      error_diag(
        line,
        "VLAN 范围 \{begin_vlan} to \{end_vlan} 写反了：to 后面要写比前面大的编号。这样写范围里的 VLAN 一个都建不出来/放行不了，后面引用它们全会出问题。",
        "改成 \{end_vlan} to \{begin_vlan}，如 vlan batch \{end_vlan} to \{begin_vlan}",
      ),
    )
  }
}

///|
/// 检查 ad：Eth-Trunk 成员口一致性（与检查 j 的成员数量/描述互补）。
/// - 成员口（及 Eth-Trunk 本身）明确写了不同的 port link-type：
///   聚合成员模式不一致，成员加不进聚合或流量只走一边。
///   没写 link-type 的成员不猜。
/// - 成员口全部 shutdown：聚合口实际是 down 的。
fn check_eth_trunk_members(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    let trunk_id = eth_trunk_id_of(iface.name)
    if trunk_id < 0 {
      continue
    }
    let members : Array[InterfaceConfig] = []
    for other in config.interfaces {
      let mut is_member = other.eth_trunk_id == trunk_id
      for member_name in iface.trunk_members {
        if lower_ascii(other.name) == lower_ascii(member_name) {
          is_member = true
        }
      }
      if is_member && other.name != iface.name {
        members.push(other)
      }
    }
    if members.length() == 0 {
      continue
    }
    let types : Array[String] = []
    if iface.link_type != "" {
      types.push(iface.link_type)
    }
    for member_iface in members {
      if member_iface.link_type != "" &&
        !contains_str(types, member_iface.link_type) {
        types.push(member_iface.link_type)
      }
    }
    if types.length() > 1 {
      let parts = StringBuilder()
      for i in 0..<types.length() {
        if i > 0 {
          parts.write_string("、")
        }
        parts.write_string(types[i])
      }
      diagnostics.push(
        error_diag(
          iface.line,
          "Eth-Trunk\{trunk_id} 的成员口 link-type 不一致（出现了 \{parts.to_string()}）。聚合成员口模式必须和 Eth-Trunk 本身一致，模式对不上的成员加不进聚合，链路聚合等于没做，带宽和冗余都达不到实验要求。",
          "把成员口和 Eth-Trunk 的 port link-type 改成一样，如都敲 port link-type trunk，VLAN 放行只在 Eth-Trunk 口上配",
        ),
      )
    }
    let mut all_shutdown = true
    for member_iface in members {
      if !member_iface.shutdown {
        all_shutdown = false
      }
    }
    if all_shutdown && !iface.shutdown {
      diagnostics.push(
        warning_diag(
          iface.line,
          "Eth-Trunk\{trunk_id} 的成员口全部处于 shutdown 状态。成员全关着，聚合口实际是 down 的，这条链路通不了。",
          "进每个成员接口敲 undo shutdown，再用 display eth-trunk \{trunk_id} 确认成员都 up",
        ),
      )
    }
  }
}

///|
/// 检查 ae：OSPF 接口参数写错。
/// - ospf dr-priority 超出 0-255（0 表示不参加 DR 选举，是合法写法）
/// - ospf cost 为 0 或超出 1-65535
/// - ospf timer hello/dead 写 0，或 dead 小于等于 hello：
///   邻居还没来得及发 hello 就被判超时，邻居关系反复震荡。
/// hello/dead 只写一个时不和默认值比（不同网络类型默认值不同），不猜。
fn check_ospf_interface_params(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    if iface.ospf_dr_priority > 255 {
      diagnostics.push(
        error_diag(
          iface.ospf_dr_priority_line,
          "接口 \{iface.name} 的 ospf dr-priority \{iface.ospf_dr_priority} 超出范围 0-255。DR 优先级越大越优先当 DR，0 表示不参加选举；写成 \{iface.ospf_dr_priority} 设备会拒绝这条命令，DR 选举结果和实验预期对不上。",
          "改成 ospf dr-priority 10 这种 0-255 的值，想当 DR 的设备写大一点",
        ),
      )
    }
    if iface.ospf_cost == 0 || iface.ospf_cost > 65535 {
      diagnostics.push(
        error_diag(
          iface.ospf_cost_line,
          "接口 \{iface.name} 的 ospf cost \{iface.ospf_cost} 写得不对，cost 只能是 1-65535。cost 是选路的代价，写 0 或超大值设备会拒绝，OSPF 选的路径会和实验预期不一样。",
          "改成 ospf cost 10 这种 1-65535 的值，带宽越大 cost 越小",
        ),
      )
    }
    if iface.ospf_hello == 0 || iface.ospf_dead == 0 {
      diagnostics.push(
        error_diag(
          iface.ospf_dead_line,
          "接口 \{iface.name} 的 OSPF hello/dead 定时器写了 0。hello 是发问候包的间隔、dead 是判邻居失效的超时，都必须是正数，写 0 邻居关系建不起来。",
          "改回默认值：ospf timer hello 10 和 ospf timer dead 40（两端要一致）",
        ),
      )
    } else if iface.ospf_hello > 0 &&
      iface.ospf_dead > 0 &&
      iface.ospf_dead <= iface.ospf_hello {
      diagnostics.push(
        error_diag(
          iface.ospf_dead_line,
          "接口 \{iface.name} 的 ospf timer dead \{iface.ospf_dead} 小于等于 hello \{iface.ospf_hello}。dead 是「多久没收到 hello 就判邻居失效」，必须比 hello 大，不然邻居的问候包还没到就被判死，邻居关系反复建立又断开。",
          "改成 ospf timer hello 10、ospf timer dead 40 这种 dead 约为 hello 4 倍的写法，两端一致",
        ),
      )
    }
  }
}

///|
/// 检查 af：RIP 宣告网段与接口对不上。
/// rip 视图的 network 只写主类网段（192.168.10.0 这类），宣告的网段里
/// 没有任何接口 IP，这个接口就不会参与 RIP，路由学不到。
/// 配了 rip 进程却既没 network、也没有接口 rip enable，只提醒。
fn check_rip(config : ParsedConfig, diagnostics : Array[Diagnostic]) -> Unit {
  for (net_text, net_value, line) in config.rip_networks {
    if net_value < 0 {
      diagnostics.push(
        error_diag(
          line,
          "RIP 宣告的 network \{net_text} 不是合法的 IPv4 地址，这条宣告不生效，对应接口不会参与 RIP。",
          "改成接口所在的主类网段，如接口是 192.168.10.1/24 就敲 network 192.168.10.0",
        ),
      )
      continue
    }
    let first_octet = net_value / 16777216
    let prefix = if first_octet >= 1 && first_octet <= 126 {
      8
    } else if first_octet >= 128 && first_octet <= 191 {
      16
    } else if first_octet >= 192 && first_octet <= 223 {
      24
    } else {
      -1
    }
    if prefix < 0 {
      diagnostics.push(
        error_diag(
          line,
          "RIP 宣告的 network \{net_text} 是组播、广播或保留段地址，不能当宣告网段，这条宣告不生效。",
          "改成接口所在的主类网段，如 network 192.168.10.0",
        ),
      )
      continue
    }
    let announced = network_of(net_value, prefix)
    let mut covered = false
    for iface in config.interfaces {
      if iface.ip_value >= 0 && network_of(iface.ip_value, prefix) == announced {
        covered = true
      }
    }
    if !covered {
      diagnostics.push(
        error_diag(
          line,
          "RIP 宣告的网段 \{net_text} 里没有任何接口的 IP。RIP 的 network 要写接口所在的主类网段，写错了这个接口不会参与 RIP，对端学不到这边的路由。",
          "对照接口 IP 改，如接口是 192.168.10.1/24 就敲 network 192.168.10.0（RIP 只写主类网段，不写掩码）",
        ),
      )
    }
  }
  if config.rip_line > 0 && config.rip_networks.length() == 0 {
    let mut any_enabled = false
    for iface in config.interfaces {
      if iface.rip_enabled {
        any_enabled = true
      }
    }
    if !any_enabled {
      diagnostics.push(
        warning_diag(
          config.rip_line,
          "配了 RIP 进程，但既没写 network 宣告网段，也没有接口配 rip enable。RIP 不知道要在哪些接口上工作，路由一条都学不到、也发不出去。",
          "在 rip 视图敲 network 接口所在主类网段，如 network 192.168.10.0；或进接口敲 rip enable",
        ),
      )
    }
  }
}

///|
/// 检查 ag：GRE 隧道完整性。
/// Tunnel 口配了 IP/协议却漏 source 或 destination，隧道起不来；
/// destination 写成本机自己的 IP，隧道往自己身上打；
/// source 写了不在本机的地址/不存在的接口，只提醒（可能是片段）。
/// tunnel-protocol 明确写了非 gre 时不按 GRE 判。
fn check_gre_tunnel(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for iface in config.interfaces {
    let lower_name = lower_ascii(iface.name)
    let is_tunnel = lower_name.length() > 6 &&
      chars_of(lower_name)[0] == 't' &&
      chars_of(lower_name)[1] == 'u' &&
      chars_of(lower_name)[2] == 'n' &&
      chars_of(lower_name)[3] == 'n' &&
      chars_of(lower_name)[4] == 'e' &&
      chars_of(lower_name)[5] == 'l'
    if !is_tunnel {
      continue
    }
    if iface.tunnel_protocol != "" && iface.tunnel_protocol != "gre" {
      continue
    }
    let configured = iface.ip_text != "" ||
      iface.tunnel_source_text != "" ||
      iface.tunnel_destination_text != "" ||
      iface.tunnel_protocol != ""
    if !configured {
      continue
    }
    if iface.tunnel_source_text == "" || iface.tunnel_destination_text == "" {
      let missing = if iface.tunnel_source_text == "" &&
        iface.tunnel_destination_text == "" {
        "source 和 destination 都没写"
      } else if iface.tunnel_source_text == "" {
        "没写 source（隧道源地址）"
      } else {
        "没写 destination（对端隧道目的地址）"
      }
      diagnostics.push(
        error_diag(
          iface.line,
          "隧道接口 \{iface.name} \{missing}。GRE 隧道靠 source/destination 这对公网地址把包封装送到对端，漏写一个隧道就起不来，隧道里配的私网路由全都不通。",
          "进 interface \{iface.name} 补齐：tunnel-protocol gre、source 本机出口接口或其 IP、destination 对端出口 IP",
        ),
      )
    }
    if iface.tunnel_destination_text != "" {
      match parse_ipv4(iface.tunnel_destination_text) {
        None =>
          diagnostics.push(
            error_diag(
              iface.tunnel_destination_line,
              "隧道接口 \{iface.name} 的 destination \{iface.tunnel_destination_text} 不是合法的 IPv4 地址，隧道包不知道往哪发。",
              "把 destination 改成对端出口接口的公网 IP，如 destination 202.1.1.2",
            ),
          )
        Some(dest) =>
          for other in config.interfaces {
            if other.ip_value == dest {
              diagnostics.push(
                error_diag(
                  iface.tunnel_destination_line,
                  "隧道接口 \{iface.name} 的 destination \{iface.tunnel_destination_text} 是本机接口 \{other.name} 自己的 IP。destination 要写对端设备的出口 IP，写成本机地址隧道只会往自己身上打，永远通不了对端。",
                  "把 destination 改成对端出口 IP，source 写本机出口，两台设备正好互换",
                ),
              )
            }
          }
      }
    }
    if iface.tunnel_source_text != "" {
      match parse_ipv4(iface.tunnel_source_text) {
        Some(source) => {
          let mut is_local = false
          for other in config.interfaces {
            if other.ip_value == source {
              is_local = true
            }
          }
          if !is_local {
            diagnostics.push(
              warning_diag(
                iface.tunnel_source_line,
                "隧道接口 \{iface.name} 的 source \{iface.tunnel_source_text} 不是本机任何接口的 IP。source 一般写本机出口接口的 IP，写错了隧道封装的源地址对端回不来。只贴了部分配置的话请忽略这条。",
                "把 source 改成本机出口接口 IP，或直接写接口名如 source GigabitEthernet0/0/0",
              ),
            )
          }
        }
        None => {
          let mut found = false
          for other in config.interfaces {
            if lower_ascii(other.name) == lower_ascii(iface.tunnel_source_text) {
              found = true
            }
          }
          if !found {
            diagnostics.push(
              warning_diag(
                iface.tunnel_source_line,
                "隧道接口 \{iface.name} 的 source 接口 \{iface.tunnel_source_text} 在整段配置里不存在，接口名是不是抄错了？source 接口不存在隧道起不来。只贴了部分配置的话请忽略这条。",
                "对照 display interface brief 把 source 改成真实存在的出口接口名",
              ),
            )
          }
        }
      }
    }
  }
}

///|
/// 检查 ah：VRRP 组号、虚拟 IP 重复与 track 接口（与检查 l 的虚拟 IP
/// 网段/优先级互补）。
/// - vrid 超出 1-255
/// - 两个 VRRP 组用了同一个虚拟 IP（终端网关指过去分不清谁应答）
/// - track 的接口在配置里不存在（只提醒，可能是片段）
fn check_vrrp_groups(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for i in 0..<config.vrrp_entries.length() {
    let entry = config.vrrp_entries[i]
    if entry.vrid < 1 || entry.vrid > 255 {
      diagnostics.push(
        error_diag(
          entry.line,
          "接口 \{entry.iface_name} 的 VRRP 组号 vrid \{entry.vrid} 超出范围 1-255，设备会拒绝这条命令，虚拟网关建不起来，终端网关无处可指。",
          "把 vrid 改成 1-255，如 vrrp vrid 1 virtual-ip 192.168.10.254，两台设备同一组写同一个 vrid",
        ),
      )
    }
    if entry.virtual_ip_value >= 0 {
      for j in 0..<i {
        let other = config.vrrp_entries[j]
        if other.virtual_ip_value == entry.virtual_ip_value {
          diagnostics.push(
            error_diag(
              entry.virtual_ip_line,
              "接口 \{entry.iface_name} 的 VRRP 虚拟 IP \{entry.virtual_ip_text} 和接口 \{other.iface_name} 的 VRRP 组（第 \{other.virtual_ip_line} 行）一模一样。同一台设备两个组共用一个虚拟 IP，终端 ARP 问网关时分不清谁应答，网关会时通时断。",
              "给每个 VRRP 组一个独一无二的虚拟 IP，如一个用 .254、另一个用 .253",
            ),
          )
        }
      }
    }
    for (track_name, track_line) in entry.track_ifaces {
      let mut found = false
      for iface in config.interfaces {
        if lower_ascii(iface.name) == lower_ascii(track_name) {
          found = true
        }
      }
      if !found {
        diagnostics.push(
          warning_diag(
            track_line,
            "接口 \{entry.iface_name} 的 VRRP track 盯的是接口 \{track_name}，但整段配置里没有这个接口，接口名是不是抄错了？track 盯错接口，上行链路断了主备也不会切换。只贴了部分配置的话请忽略这条。",
            "把 track interface 改成真实存在的上行接口名，如 vrrp vrid \{entry.vrid} track interface GigabitEthernet0/0/1 reduced 20",
          ),
        )
      }
    }
  }
}

///|
/// 检查 ai：BGP 邻居引用与本机地址（与检查 k 的 AS 缺失/eBGP 直连互补）。
/// - peer 的 connect-interface / update-source 接口在配置里不存在
/// - peer 地址写成了本机接口 IP（和自己建邻居）
/// - as-number 写 0（AS 号从 1 起）
fn check_bgp_peer_refs(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for (peer_text, kind, iface_name, line) in config.bgp_peer_iface_refs {
    let mut found = false
    for iface in config.interfaces {
      if lower_ascii(iface.name) == lower_ascii(iface_name) {
        found = true
      }
    }
    if !found {
      diagnostics.push(
        error_diag(
          line,
          "BGP 邻居 \{peer_text} 的 \{kind} 写的是接口 \{iface_name}，但整段配置里没有这个接口，接口名是不是抄错了？更新源接口不存在，邻居关系建不起来。",
          "对照 display interface brief 把 \{kind} 改成真实存在的接口名，iBGP 常用 LoopBack 接口",
        ),
      )
    }
  }
  for peer in config.bgp_peers {
    if peer.as_number == 0 {
      diagnostics.push(
        error_diag(
          peer.as_line,
          "BGP 邻居 \{peer.peer_text} 的 as-number 写成了 0。AS 号从 1 开始，0 是保留的，写 0 邻居关系建不起来。",
          "把 as-number 改成对端真实的 AS 号，如 peer \{peer.peer_text} as-number 200",
        ),
      )
    }
    for iface in config.interfaces {
      if iface.ip_value >= 0 && iface.ip_value == peer.peer_value {
        diagnostics.push(
          error_diag(
            peer.line,
            "BGP 邻居 \{peer.peer_text} 是本机接口 \{iface.name} 自己的 IP。peer 要写对端设备的地址，写成本机地址等于和自己建邻居，永远建不起来。",
            "把 peer 改成对端接口的 IP（iBGP 常用对端 LoopBack 地址）",
          ),
        )
      }
    }
  }
}

///|
/// 检查 aj：ACL 规则被前面的全匹配规则遮蔽。
/// ACL 从上往下匹配、命中即停：前面有一条 permit/deny ip source any
/// destination any，后面动作相反的规则永远轮不到，等于没写。
/// 动作相同的后续规则只是冗余、不报。规则编号有写有没写时
/// 生效顺序拿不准，整组跳过不猜。只提醒：也可能是故意留的兜底顺序。
fn check_acl_shadowing(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  let acl_ids : Array[String] = []
  for rule in config.acl_rules {
    if !contains_str(acl_ids, rule.acl_id) {
      acl_ids.push(rule.acl_id)
    }
  }
  for acl_id in acl_ids {
    let rules : Array[AclRule] = []
    for rule in config.acl_rules {
      if rule.acl_id == acl_id {
        rules.push(rule)
      }
    }
    let mut all_numbered = true
    let mut any_numbered = false
    for rule in rules {
      if rule.rule_id >= 0 {
        any_numbered = true
      } else {
        all_numbered = false
      }
    }
    if any_numbered && !all_numbered {
      continue
    }
    if all_numbered {
      // 按规则编号排序（编号才是生效顺序），插入排序够用
      for i in 1..<rules.length() {
        let mut j = i
        while j > 0 && rules[j].rule_id < rules[j - 1].rule_id {
          let tmp = rules[j]
          rules[j] = rules[j - 1]
          rules[j - 1] = tmp
          j -= 1
        }
      }
    }
    let mut shadow_action = ""
    let mut shadow_line = 0
    for rule in rules {
      if shadow_action != "" && rule.action != shadow_action {
        let acl_text = if acl_id == "" { "" } else { "ACL \{acl_id} 的" }
        diagnostics.push(
          warning_diag(
            rule.line,
            "\{acl_text}这条 \{rule.action} 规则被第 \{shadow_line} 行的全匹配 \{shadow_action} 规则遮蔽了。ACL 从上往下匹配、命中第一条就停，前面已经 \{shadow_action} 了所有地址，这条规则永远轮不到，等于没写。",
            "把这条规则挪到全匹配规则前面（编号写小一点），或删掉/收窄前面那条全匹配规则",
          ),
        )
      }
      if rule.match_all && shadow_action == "" {
        shadow_action = rule.action
        shadow_line = rule.line
      }
    }
  }
}

///|
/// 检查 ak：NAT server 端口映射（与检查 n 的 outbound 互补）。
/// - global/inside 端口超出 1-65535
/// - inside 地址格式不对
/// - inside 地址不在本机任何直连网段、也没有静态路由指过去（只提醒：
///   服务器在更远的网段时靠路由也可达，确认路由存在即可）
fn check_nat_server(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  for server in config.nat_servers {
    if server.global_port == 0 || server.global_port > 65535 {
      diagnostics.push(
        error_diag(
          server.line,
          "接口 \{server.iface_name} 的 nat server 全局端口 \{server.global_port} 超出范围 1-65535，外网用户连这个端口映射不到内网服务器。",
          "把 global 后面的端口改成 1-65535，如 nat server protocol tcp global current-interface 8080 inside \{server.inside_text} 80",
        ),
      )
    }
    if server.inside_port == 0 || server.inside_port > 65535 {
      diagnostics.push(
        error_diag(
          server.line,
          "接口 \{server.iface_name} 的 nat server 内网端口 \{server.inside_port} 超出范围 1-65535，映射过去服务器也接不住。",
          "把 inside 后面的端口改成服务器真实监听的端口，如 inside \{server.inside_text} 80",
        ),
      )
    }
    match parse_ipv4(server.inside_text) {
      None =>
        diagnostics.push(
          error_diag(
            server.line,
            "接口 \{server.iface_name} 的 nat server 内网地址 \{server.inside_text} 不是合法的 IPv4 地址，映射指向了一个不存在的服务器。",
            "把 inside 改成内网服务器的真实 IP，如 inside 192.168.10.10 80",
          ),
        )
      Some(inside) => {
        let mut reachable = false
        for iface in config.interfaces {
          if iface.ip_value >= 0 && iface.prefix >= 0 && iface.mask_valid {
            let net = network_of(iface.ip_value, iface.prefix)
            if inside >= net && inside < net + subnet_size(iface.prefix) {
              reachable = true
            }
          }
        }
        for route in config.static_routes {
          let net = network_of(route.dest_value, route.prefix)
          if inside >= net && inside < net + subnet_size(route.prefix) {
            reachable = true
          }
        }
        if !reachable {
          diagnostics.push(
            warning_diag(
              server.line,
              "接口 \{server.iface_name} 的 nat server 映射到内网地址 \{server.inside_text}，但这个地址不在本机任何直连网段里，也没有静态路由指过去。映射建好了包也送不到服务器，外网访问还是不通，内网地址是不是写错了？",
              "确认服务器 IP：改成内网网段里的地址，或先加一条到服务器网段的静态路由",
            ),
          )
        }
      }
    }
  }
}

///|
/// 检查 al：STP 模式与边缘端口矛盾（与检查 m 的优先级步长互补）。
/// - 明确 stp mode stp/rstp 却配了 stp instance：实例只在 MSTP 下生效。
///   没写 mode 时默认 MSTP，配 instance 是正常写法，不报。
/// - trunk 口配 stp edged-port enable：边缘端口是给接终端的口用的，
///   配在交换机互联 trunk 上，收到 BPDU 时行为和实验预期相反。只提醒。
fn check_stp_mode(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
  if config.stp_mode == "stp" || config.stp_mode == "rstp" {
    let reported : Array[String] = []
    for (instance_id, line) in config.stp_instance_lines {
      if contains_str(reported, instance_id) {
        continue
      }
      reported.push(instance_id)
      diagnostics.push(
        error_diag(
          line,
          "STP 模式是 \{config.stp_mode}，却配了 stp instance \{instance_id}。instance（多实例）是 MSTP 模式才有的，当前模式下这条配置不生效，根桥和路径不会按实例走，实验结果和预期对不上。",
          "二选一：要多实例就敲 stp mode mstp 并配 stp region-configuration；只要单生成树就删掉 stp instance 配置，改用 stp priority 指定根桥",
        ),
      )
    }
  }
  for iface in config.interfaces {
    if iface.stp_edged && iface.link_type == "trunk" {
      diagnostics.push(
        warning_diag(
          iface.stp_edged_line,
          "接口 \{iface.name} 是 trunk 口，却配了 stp edged-port enable（边缘端口）。边缘端口是给直接接终端的口用的，配在交换机互联的 trunk 上，生成树收敛行为会和实验预期相反，环路风险也变大。",
          "删掉 trunk 口的 stp edged-port enable，只在接终端的 access 口上配边缘端口",
        ),
      )
    }
  }
}

///|
/// 对整段配置做全部检查，结果按行号排序（同行错误排在提醒前面）。
pub fn check_config(text : String) -> Array[Diagnostic] {
  let config = parse_config(text)
  let diagnostics : Array[Diagnostic] = []
  check_uncreated_vlans(config, diagnostics)
  check_shutdown(config, diagnostics)
  check_duplicate_ip(config, diagnostics)
  check_subnets(config, diagnostics)
  check_trunk_allow_pass(config, diagnostics)
  check_ospf(config, diagnostics)
  check_static_routes(config, diagnostics)
  check_acl_refs(config, diagnostics)
  check_dhcp(config, diagnostics)
  check_eth_trunk_and_description(config, diagnostics)
  check_bgp(config, diagnostics)
  check_vrrp(config, diagnostics)
  check_stp(config, diagnostics)
  check_nat(config, diagnostics)
  check_subinterfaces(config, diagnostics)
  check_management_security(config, diagnostics)
  check_mtu(config, diagnostics)
  check_dhcp_relay(config, diagnostics)
  check_route_policy(config, diagnostics)
  check_snooping_port_security(config, diagnostics)
  check_ssh_login(config, diagnostics)
  check_link_type_conflicts(config, diagnostics)
  check_acl_wildcards(config, diagnostics)
  check_ospf_router_id(config, diagnostics)
  check_dhcp_excluded(config, diagnostics)
  check_trunk_pvid_allowed(config, diagnostics)
  check_port_mode_conflicts(config, diagnostics)
  check_vlanif_members(config, diagnostics)
  check_vlan_id_range(config, diagnostics)
  check_eth_trunk_members(config, diagnostics)
  check_ospf_interface_params(config, diagnostics)
  check_rip(config, diagnostics)
  check_gre_tunnel(config, diagnostics)
  check_vrrp_groups(config, diagnostics)
  check_bgp_peer_refs(config, diagnostics)
  check_acl_shadowing(config, diagnostics)
  check_nat_server(config, diagnostics)
  check_stp_mode(config, diagnostics)
  sort_diagnostics(diagnostics)
  diagnostics
}

///|
fn sort_diagnostics(diagnostics : Array[Diagnostic]) -> Unit {
  // 归并排序（稳定）：诊断可能成千上万条（大量接口同网段时按对报），
  // 插入排序 O(n^2) 会把网页卡死；归并 O(n log n) 且同行顺序不变。
  let n = diagnostics.length()
  if n < 2 {
    return
  }
  let buffer : Array[Diagnostic] = []
  for diag in diagnostics {
    buffer.push(diag)
  }
  let mut width = 1
  while width < n {
    let mut start = 0
    while start < n {
      let mid = if start + width < n { start + width } else { n }
      let end = if start + 2 * width < n { start + 2 * width } else { n }
      let mut i = start
      let mut j = mid
      let mut k = start
      while i < mid && j < end {
        if comes_before(diagnostics[j], diagnostics[i]) {
          buffer[k] = diagnostics[j]
          j += 1
        } else {
          buffer[k] = diagnostics[i]
          i += 1
        }
        k += 1
      }
      while i < mid {
        buffer[k] = diagnostics[i]
        i += 1
        k += 1
      }
      while j < end {
        buffer[k] = diagnostics[j]
        j += 1
        k += 1
      }
      for t in start..<end {
        diagnostics[t] = buffer[t]
      }
      start += 2 * width
    }
    width *= 2
  }
}

///|
fn comes_before(a : Diagnostic, b : Diagnostic) -> Bool {
  if a.line != b.line {
    a.line < b.line
  } else {
    a.severity == Error && b.severity == Warning
  }
}
