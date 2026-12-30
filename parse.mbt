// ---------- 配置解析 ----------

///|
/// `Vlanif10` / `vlanif10` 取出 10，普通接口返回 -1。
fn vlanif_id_of(name : String) -> Int32 {
  let lower = lower_ascii(name)
  let prefix = "vlanif"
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
fn new_interface(name : String, line : Int32) -> InterfaceConfig {
  {
    name,
    line,
    link_type: "",
    default_vlan: -1,
    default_vlan_line: 0,
    pvid_vlan: -1,
    pvid_line: 0,
    allow_pass: [],
    allow_pass_line: 0,
    allow_all: false,
    ip_text: "",
    ip_value: -1,
    prefix: -1,
    mask_valid: true,
    ip_line: 0,
    shutdown: false,
    shutdown_line: 0,
    vlanif_id: vlanif_id_of(name),
    description: "",
    description_line: 0,
    eth_trunk_id: -1,
    trunk_members: [],
    dot1q_vid: -1,
    dot1q_line: 0,
    arp_broadcast: false,
    mtu: -1,
    mtu_line: 0,
    tcp_mss: -1,
    tcp_mss_line: 0,
    dhcp_select_relay: false,
    dhcp_select_relay_line: 0,
    dhcp_relay_servers: [],
    dhcp_snooping_enable: false,
    dhcp_snooping_line: 0,
    dhcp_snooping_trust: false,
    port_security_enable: false,
    port_security_line: 0,
    port_security_max_mac: -1,
    port_security_max_mac_line: 0,
    port_security_sticky: false,
    port_security_sticky_line: 0,
    portswitch_off: false,
    portswitch_off_line: 0,
    hybrid_vlans: [],
    hybrid_vlans_line: 0,
    ospf_dr_priority: -1,
    ospf_dr_priority_line: 0,
    ospf_cost: -1,
    ospf_cost_line: 0,
    ospf_hello: -1,
    ospf_dead: -1,
    ospf_dead_line: 0,
    rip_enabled: false,
    tunnel_source_text: "",
    tunnel_source_line: 0,
    tunnel_destination_text: "",
    tunnel_destination_line: 0,
    tunnel_protocol: "",
    stp_edged: false,
    stp_edged_line: 0,
  }
}

///|
/// 解析 `ip address` 一行，支持三种写法：
/// `ip address 192.168.10.1 255.255.255.0`、`ip address 192.168.10.1 24`、
/// `ip address 192.168.10.1/24`。
fn parse_ip_address(
  iface : InterfaceConfig,
  tokens : Array[String],
  line_number : Int32,
) -> Unit {
  if tokens.length() < 3 {
    return
  }
  let mut ip_text = tokens[2]
  let mut prefix = -1
  let mut mask_valid = true
  // 192.168.10.1/24 写法
  let slash_parts : Array[String] = []
  let mut current = StringBuilder()
  for c in tokens[2] {
    if c == '/' {
      slash_parts.push(current.to_string())
      current = StringBuilder()
    } else {
      current.write_char(c)
    }
  }
  slash_parts.push(current.to_string())
  if slash_parts.length() == 2 {
    ip_text = slash_parts[0]
    match parse_int(slash_parts[1]) {
      Some(p) => if p >= 0 && p <= 32 { prefix = p } else { mask_valid = false }
      None => mask_valid = false
    }
  } else if tokens.length() >= 4 {
    let mask_token = tokens[3]
    if mask_token.contains(".") {
      match mask_to_prefix(mask_token) {
        Some(p) => prefix = p
        None => mask_valid = false
      }
    } else {
      match parse_int(mask_token) {
        Some(p) =>
          if p >= 0 && p <= 32 {
            prefix = p
          } else {
            mask_valid = false
          }
        None => mask_valid = false
      }
    }
  } else {
    mask_valid = false
  }
  match parse_ipv4(ip_text) {
    Some(value) => {
      iface.ip_text = ip_text
      iface.ip_value = value
      iface.prefix = prefix
      iface.mask_valid = mask_valid
      iface.ip_line = line_number
    }
    None => {
      // IP 本身写错也记下来，检查时报出来
      iface.ip_text = ip_text
      iface.ip_value = -1
      iface.prefix = prefix
      iface.mask_valid = false
      iface.ip_line = line_number
    }
  }
}

///|
/// 扫一串 VLAN 列表 token，把原始编号（含 0 和大于 4094 的越界编号）记进
/// refs，把写反的范围（20 to 10）记进 reversed。parse_vlan_list 只保留
/// 合法编号，越界/写反的要靠这里留给检查时报。
fn scan_vlan_tokens(
  tokens : Array[String],
  start : Int32,
  line_number : Int32,
  where_used : String,
  refs : Array[(Int32, Int32, String)],
  reversed : Array[(Int32, Int32, Int32)],
) -> Unit {
  let mut previous = -1
  let mut i = start
  while i < tokens.length() {
    if lower_ascii(tokens[i]) == "to" && i + 1 < tokens.length() {
      match parse_int(tokens[i + 1]) {
        Some(end_vlan) => {
          refs.push((end_vlan, line_number, where_used))
          if previous >= 0 && end_vlan < previous {
            reversed.push((previous, end_vlan, line_number))
          }
          previous = end_vlan
          i += 2
        }
        None => i += 1
      }
    } else {
      match parse_int(tokens[i]) {
        Some(vlan) => {
          refs.push((vlan, line_number, where_used))
          previous = vlan
        }
        None => ()
      }
      i += 1
    }
  }
}

///|
/// 解析整段 VRP 配置文本。认不出的行直接跳过，不报错、不中断。
pub fn parse_config(text : String) -> ParsedConfig {
  let vlans : Array[Int32] = []
  let interfaces : Array[InterfaceConfig] = []
  let ospf_networks : Array[OspfNetwork] = []
  let ospf_interface_areas : Array[(String, String, Int32)] = []
  let ospf_processes : Array[OspfProcess] = []
  let global_router_ids : Array[(String, Int32)] = []
  let acl_rule_wildcards : Array[(String, String, String, Int32)] = []
  let static_routes : Array[StaticRoute] = []
  let acls_defined : Array[String] = []
  let acl_refs : Array[(String, String, Int32)] = []
  let mut dhcp_enabled = false
  let dhcp_pools : Array[DhcpPool] = []
  let dhcp_global_ifaces : Array[(String, Int32)] = []
  let mut current_pool = -1
  let mut bgp_local_as = -1
  let mut bgp_line = 0
  let bgp_peers : Array[BgpPeer] = []
  let bgp_networks : Array[BgpNetwork] = []
  let mut in_bgp = false
  let vrrp_entries : Array[VrrpEntry] = []
  let stp_priorities : Array[(String, Int32, Int32)] = []
  let nat_groups : Array[NatGroup] = []
  let nat_outbounds : Array[(String, String, String, Int32)] = []
  let snmp_default_communities : Array[(String, Int32)] = []
  let mut telnet_line = 0
  let vty_auth_modes : Array[(String, Int32)] = []
  let mut local_user_count = 0
  let route_policies_defined : Array[(String, Int32)] = []
  let route_policies_with_node : Array[String] = []
  let ip_prefixes_defined : Array[(String, Int32)] = []
  let route_policy_refs : Array[(String, Int32)] = []
  let ip_prefix_refs : Array[(String, Int32)] = []
  let mut dhcp_snooping_global = false
  let mut dhcp_snooping_global_line = 0
  let mut stelnet_line = 0
  let ssh_users : Array[(String, Int32)] = []
  let mut rsa_key_line = 0
  let vty_protocols : Array[(String, Int32)] = []
  let vlan_id_refs : Array[(Int32, Int32, String)] = []
  let vlan_range_reversed : Array[(Int32, Int32, Int32)] = []
  let mut rip_line = 0
  let rip_networks : Array[(String, Int64, Int32)] = []
  let acl_rules : Array[AclRule] = []
  let mut current_acl = ""
  let mut stp_mode = ""
  let stp_instance_lines : Array[(String, Int32)] = []
  let bgp_peer_iface_refs : Array[(String, String, String, Int32)] = []
  let nat_servers : Array[NatServer] = []
  let mut in_rip = false
  let mut in_vty = false
  // 接口名二分查找索引（按小写名排序）：大配置几千行时避免逐个线性扫接口表
  let sorted_iface_names : Array[String] = []
  let sorted_iface_index : Array[Int32] = []
  let lines = split_lines(text)
  let mut current = -1
  let mut in_ospf = false
  let mut current_area = ""
  for index in 0..<lines.length() {
    let line_number = index + 1
    let tokens = split_tokens(lines[index])
    if tokens.length() == 0 {
      continue
    }
    let head = lower_ascii(tokens[0])
    // VRP 子命令带缩进；顶格的 bgp/ospf/vlan/acl/stp/sysname 是新视图，
    // 即使学生漏写 # 分隔也要认出来，不能被上一个接口块吞掉。
    let mut indented = false
    for c in lines[index] {
      indented = c == ' ' || c == '\t'
      break
    }
    if !indented &&
      (
        head == "bgp" ||
        head == "ospf" ||
        head == "vlan" ||
        head == "acl" ||
        head == "stp" ||
        head == "sysname" ||
        head == "aaa" ||
        head == "rip" ||
        head == "user-interface"
      ) {
      current = -1
      current_pool = -1
      if head != "bgp" {
        in_bgp = false
      }
      if head != "ospf" {
        in_ospf = false
        current_area = ""
      }
      if head != "rip" {
        in_rip = false
      }
    }
    if head == "#" && tokens.length() > 1 {
      // 「# 备注」是注释行：跳过即可，不能把当前接口块冲掉
      // （裸「#」才是 VRP 的视图分隔符，见下一条）。
      continue
    }
    if head == "#" || head == "return" || head == "quit" {
      current = -1
      in_vty = false
      in_ospf = false
      current_area = ""
      current_pool = -1
      in_bgp = false
      in_rip = false
      current_acl = ""
      continue
    }
    // 路由策略定义行本身不是引用，先认定义再扫引用，
    // 免得把 route-policy 名字 permit node 10 误当成引用了自己。
    // 定义是新视图，顶格出现时不能被上一个接口块吞掉。
    if head == "route-policy" && tokens.length() >= 2 {
      let name = tokens[1]
      let mut known = false
      for (defined_name, _) in route_policies_defined {
        if defined_name == name {
          known = true
        }
      }
      if !known {
        route_policies_defined.push((name, line_number))
      }
      for i in 0..<(tokens.length() - 1) {
        if lower_ascii(tokens[i]) == "node" &&
          !contains_str(route_policies_with_node, name) {
          route_policies_with_node.push(name)
        }
      }
      current = -1
      current_pool = -1
      in_vty = false
      in_bgp = false
      in_ospf = false
      current_area = ""
      continue
    }
    if head == "ip" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "ip-prefix" {
      let name = tokens[2]
      let mut known = false
      for (defined_name, _) in ip_prefixes_defined {
        if defined_name == name {
          known = true
        }
      }
      if !known {
        ip_prefixes_defined.push((name, line_number))
      }
      current = -1
      current_pool = -1
      in_vty = false
      in_bgp = false
      in_ospf = false
      current_area = ""
      continue
    }
    // 路由策略引用：import-route ... route-policy 名字、
    // peer X route-policy 名字 import/export、
    // filter-policy ip-prefix 名字 import/export、
    // route-policy 节点内 if-match ip-prefix 名字，形式都是
    // 「关键字 + 名字」，宽容扫一遍即可；描述、undo、display 行不算引用。
    // 只记录不 continue，后面的 peer 等解析还要继续处理这一行。
    if head != "description" &&
      head != "undo" &&
      head != "display" &&
      head != "sysname" {
      for i in 0..<(tokens.length() - 1) {
        let key = lower_ascii(tokens[i])
        if key == "route-policy" || key == "ip-prefix" {
          let ref_name = tokens[i + 1]
          let ref_lower = lower_ascii(ref_name)
          if ref_lower != "import" &&
            ref_lower != "export" &&
            ref_lower != "permit" &&
            ref_lower != "deny" &&
            ref_lower != "node" {
            if key == "route-policy" {
              route_policy_refs.push((ref_name, line_number))
            } else {
              ip_prefix_refs.push((ref_name, line_number))
            }
          }
        }
      }
    }
    if head == "bgp" && current < 0 {
      in_bgp = true
      bgp_line = line_number
      if tokens.length() >= 2 {
        match parse_int(tokens[1]) {
          Some(v) => bgp_local_as = v
          None => ()
        }
      }
      continue
    }
    if in_bgp && head == "peer" && tokens.length() >= 2 {
      match parse_ipv4(tokens[1]) {
        Some(peer_value) => {
          let mut found = -1
          for i in 0..<bgp_peers.length() {
            if bgp_peers[i].peer_value == peer_value {
              found = i
            }
          }
          if found < 0 {
            bgp_peers.push({
              peer_text: tokens[1],
              peer_value,
              line: line_number,
              as_number: -1,
              as_line: 0,
              multihop: false,
            })
            found = bgp_peers.length() - 1
          }
          let peer = bgp_peers[found]
          for i in 0..<(tokens.length() - 1) {
            let key = lower_ascii(tokens[i])
            if key == "as-number" {
              match parse_int(tokens[i + 1]) {
                Some(v) => {
                  peer.as_number = v
                  peer.as_line = line_number
                }
                None => ()
              }
            } else if key == "ebgp-max-hop" || key == "connect-interface" {
              peer.multihop = true
              if key == "connect-interface" {
                bgp_peer_iface_refs.push(
                  (tokens[1], key, tokens[i + 1], line_number),
                )
              }
            } else if key == "update-source" {
              bgp_peer_iface_refs.push(
                (tokens[1], key, tokens[i + 1], line_number),
              )
            }
          }
        }
        None => ()
      }
      continue
    }
    if in_bgp && head == "network" && tokens.length() >= 2 {
      // network 192.168.10.0 255.255.255.0 / network 192.168.10.0/24
      let mut net_text = tokens[1]
      let mut prefix = -1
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
          net_text = parts[0]
          match parse_int(parts[1]) {
            Some(v) => prefix = v
            None => ()
          }
        }
      } else if tokens.length() >= 3 {
        if tokens[2].contains(".") {
          match mask_to_prefix(tokens[2]) {
            Some(v) => prefix = v
            None => ()
          }
        } else {
          match parse_int(tokens[2]) {
            Some(v) => prefix = v
            None => ()
          }
        }
      }
      match parse_ipv4(net_text) {
        Some(v) =>
          if prefix >= 0 && prefix <= 32 {
            bgp_networks.push({
              network_text: net_text,
              network_value: v,
              prefix,
              line: line_number,
            })
          }
        None => ()
      }
      continue
    }
    if head == "rip" && current < 0 && !indented {
      in_rip = true
      if rip_line == 0 {
        rip_line = line_number
      }
      continue
    }
    if in_rip && head == "network" && tokens.length() >= 2 {
      // rip network 只写主类网段地址，如 network 192.168.10.0
      match parse_ipv4(tokens[1]) {
        Some(v) => rip_networks.push((tokens[1], v, line_number))
        None => rip_networks.push((tokens[1], -1, line_number))
      }
      continue
    }
    if head == "ospf" && current < 0 {
      in_ospf = true
      current_area = ""
      // ospf [进程号] [router-id X]：进程号缺省为 1，同一进程多次进入合并，
      // 后进入时补的 router-id 也算数。
      let process_id = if tokens.length() >= 2 &&
        lower_ascii(tokens[1]) != "router-id" {
        tokens[1]
      } else {
        "1"
      }
      let mut found = -1
      for i in 0..<ospf_processes.length() {
        if ospf_processes[i].process_id == process_id {
          found = i
        }
      }
      if found < 0 {
        ospf_processes.push({
          process_id,
          line: line_number,
          router_id_text: "",
          router_id_line: 0,
        })
        found = ospf_processes.length() - 1
      }
      for i in 0..<(tokens.length() - 1) {
        if lower_ascii(tokens[i]) == "router-id" {
          ospf_processes[found].router_id_text = tokens[i + 1]
          ospf_processes[found].router_id_line = line_number
        }
      }
      continue
    }
    if in_ospf &&
      head == "router-id" &&
      tokens.length() >= 2 &&
      ospf_processes.length() > 0 {
      // ospf 视图内的 router-id X，记到当前（最近进入的）进程上；
      // 原文保留，格式写错的留给检查时报。
      let process = ospf_processes[ospf_processes.length() - 1]
      process.router_id_text = tokens[1]
      process.router_id_line = line_number
      continue
    }
    if current < 0 &&
      !in_bgp &&
      (
        (
          head == "router" &&
          tokens.length() >= 3 &&
          lower_ascii(tokens[1]) == "id"
        ) ||
        (head == "router-id" && tokens.length() >= 2)
      ) {
      // 全局 router id（system-view），对所有 OSPF 进程生效；
      // BGP 视图里的 router-id 是 BGP 自己的，不算 OSPF 的。
      let id_text = if head == "router" { tokens[2] } else { tokens[1] }
      if in_ospf && ospf_processes.length() > 0 {
        let process = ospf_processes[ospf_processes.length() - 1]
        process.router_id_text = id_text
        process.router_id_line = line_number
      } else {
        global_router_ids.push((id_text, line_number))
      }
      continue
    }
    if in_ospf && head == "area" && tokens.length() >= 2 {
      current_area = tokens[1]
      continue
    }
    if in_ospf && head == "network" && tokens.length() >= 3 {
      match (parse_ipv4(tokens[1]), parse_ipv4(tokens[2])) {
        (Some(network), Some(wildcard)) =>
          ospf_networks.push({
            network_text: tokens[1],
            network_value: network,
            wildcard_value: wildcard,
            area_text: current_area,
            line: line_number,
          })
        _ => ()
      }
      continue
    }
    if head == "ip" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "route-static" {
      // ip route-static 目标 掩码 下一跳 [优先级]，也认 目标/前缀 下一跳
      let mut dest_text = tokens[2]
      let mut prefix = -1
      let mut nexthop_index = 4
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
          dest_text = parts[0]
          match parse_int(parts[1]) {
            Some(v) => prefix = v
            None => ()
          }
          nexthop_index = 3
        }
      } else if tokens[3].contains(".") {
        match mask_to_prefix(tokens[3]) {
          Some(v) => prefix = v
          None => ()
        }
      } else {
        match parse_int(tokens[3]) {
          Some(v) => prefix = v
          None => ()
        }
      }
      if nexthop_index < tokens.length() {
        match (parse_ipv4(dest_text), parse_ipv4(tokens[nexthop_index])) {
          (Some(dest), Some(nexthop)) =>
            if prefix >= 0 && prefix <= 32 {
              static_routes.push({
                dest_text,
                dest_value: dest,
                prefix,
                nexthop_text: tokens[nexthop_index],
                nexthop_value: nexthop,
                line: line_number,
              })
            }
          _ => ()
        }
      }
      current = -1
      in_ospf = false
      continue
    }
    if head == "dhcp" &&
      tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "enable" {
      dhcp_enabled = true
      continue
    }
    if current < 0 &&
      head == "dhcp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "snooping" &&
      lower_ascii(tokens[2]) == "enable" {
      dhcp_snooping_global = true
      dhcp_snooping_global_line = line_number
      continue
    }
    if current < 0 &&
      head == "undo" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "dhcp" &&
      lower_ascii(tokens[2]) == "snooping" &&
      lower_ascii(tokens[3]) == "enable" {
      dhcp_snooping_global = false
      dhcp_snooping_global_line = 0
      continue
    }
    if !indented &&
      head == "stelnet" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "server" &&
      lower_ascii(tokens[2]) == "enable" {
      stelnet_line = line_number
      current = -1
      in_vty = false
      continue
    }
    if !indented &&
      head == "undo" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "stelnet" &&
      lower_ascii(tokens[2]) == "server" &&
      lower_ascii(tokens[3]) == "enable" {
      stelnet_line = 0
      continue
    }
    if !indented &&
      head == "ssh" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "user" {
      // 只记用户名与行号（报告里用），认证细节不保存
      ssh_users.push((tokens[2], line_number))
      current = -1
      in_vty = false
      continue
    }
    if !indented &&
      head == "rsa" &&
      tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "local-key-pair" {
      rsa_key_line = line_number
      current = -1
      in_vty = false
      continue
    }
    if head == "ip" && tokens.length() >= 3 && lower_ascii(tokens[1]) == "pool" {
      dhcp_pools.push({
        name: tokens[2],
        line: line_number,
        network_value: -1,
        prefix: -1,
        gateway_text: "",
        gateway_value: -1,
        gateway_line: 0,
        excluded_ranges: [],
      })
      current_pool = dhcp_pools.length() - 1
      current = -1
      in_ospf = false
      in_rip = false
      continue
    }
    if current_pool >= 0 && head == "network" && tokens.length() >= 3 {
      let pool = dhcp_pools[current_pool]
      match parse_ipv4(tokens[1]) {
        Some(v) => pool.network_value = v
        None => ()
      }
      // network 192.168.10.0 mask 255.255.255.0 / network 192.168.10.0 mask 24
      let mask_index = if tokens.length() >= 4 &&
        lower_ascii(tokens[2]) == "mask" {
        3
      } else {
        2
      }
      if mask_index < tokens.length() {
        if tokens[mask_index].contains(".") {
          match mask_to_prefix(tokens[mask_index]) {
            Some(v) => pool.prefix = v
            None => ()
          }
        } else {
          match parse_int(tokens[mask_index]) {
            Some(v) => pool.prefix = v
            None => ()
          }
        }
      }
      continue
    }
    if current_pool >= 0 && head == "gateway-list" && tokens.length() >= 2 {
      let pool = dhcp_pools[current_pool]
      pool.gateway_text = tokens[1]
      pool.gateway_line = line_number
      match parse_ipv4(tokens[1]) {
        Some(v) => pool.gateway_value = v
        None => ()
      }
      continue
    }
    if current_pool >= 0 &&
      head == "excluded-ip-address" &&
      tokens.length() >= 2 {
      // excluded-ip-address 起始 [结束]，只写一个就是排除单个地址。
      // 原文保留，范围写反/不在网段内的留给检查时报。
      let pool = dhcp_pools[current_pool]
      let end_text = if tokens.length() >= 3 { tokens[2] } else { tokens[1] }
      pool.excluded_ranges.push((tokens[1], end_text, line_number))
      continue
    }
    if head == "acl" && tokens.length() >= 2 {
      // acl number 2000 / acl 2000 / acl name XXX
      let second = lower_ascii(tokens[1])
      if (second == "number" || second == "name") && tokens.length() >= 3 {
        if !contains_str(acls_defined, tokens[2]) {
          acls_defined.push(tokens[2])
        }
        current_acl = tokens[2]
      } else if second != "number" && second != "name" {
        if !contains_str(acls_defined, tokens[1]) {
          acls_defined.push(tokens[1])
        }
        current_acl = tokens[1]
      }
      current = -1
      in_ospf = false
      in_rip = false
      continue
    }
    if head == "rule" {
      // ACL 规则：rule [编号] permit|deny [ip|tcp|...] source 地址 通配符
      // [destination 地址 通配符] ...，基本 ACL 没有协议关键字。
      // 只记 source/destination 后面带点分通配符的；any、通配符写 0 的
      // 主机规则不记。原文保留，通配符写反的留给检查时报。
      let mut has_action = false
      for token in tokens {
        let lower = lower_ascii(token)
        if lower == "permit" || lower == "deny" {
          has_action = true
        }
      }
      if has_action {
        // 遮蔽判断用：编号、动作、是不是「全匹配」规则。
        // 高级 ACL 全匹配 = ip + source any + destination any（或没写目的），
        // 基本 ACL 全匹配 = source any；带端口/时间段的不是全匹配。
        let mut action_index = -1
        for i in 0..<tokens.length() {
          let lower = lower_ascii(tokens[i])
          if (lower == "permit" || lower == "deny") && action_index < 0 {
            action_index = i
          }
        }
        if action_index >= 0 {
          let mut rule_id = -1
          if action_index == 2 {
            match parse_int(tokens[1]) {
              Some(v) => rule_id = v
              None => ()
            }
          }
          let mut source_any = false
          let mut destination_any = true
          let mut has_source = false
          let mut narrowed = false
          for i in 0..<(tokens.length() - 1) {
            let key = lower_ascii(tokens[i])
            if key == "source" {
              has_source = true
              source_any = lower_ascii(tokens[i + 1]) == "any" ||
                (
                  tokens[i + 1] == "0.0.0.0" &&
                  i + 2 < tokens.length() &&
                  tokens[i + 2] == "255.255.255.255"
                )
            } else if key == "destination" {
              destination_any = lower_ascii(tokens[i + 1]) == "any" ||
                (
                  tokens[i + 1] == "0.0.0.0" &&
                  i + 2 < tokens.length() &&
                  tokens[i + 2] == "255.255.255.255"
                )
            } else if key == "destination-port" ||
              key == "source-port" ||
              key == "time-range" ||
              key == "icmp-type" {
              narrowed = true
            }
          }
          let proto = if action_index + 1 < tokens.length() {
            lower_ascii(tokens[action_index + 1])
          } else {
            ""
          }
          let match_all = !narrowed &&
            destination_any &&
            (
              (proto == "ip" && (!has_source || source_any)) ||
              (proto == "source" && source_any)
            )
          acl_rules.push({
            acl_id: current_acl,
            rule_id,
            action: lower_ascii(tokens[action_index]),
            match_all,
            line: line_number,
          })
        }
        for i in 0..<(tokens.length() - 2) {
          let key = lower_ascii(tokens[i])
          if (key == "source" || key == "destination") &&
            lower_ascii(tokens[i + 1]) != "any" &&
            tokens[i + 2].contains(".") {
            acl_rule_wildcards.push(
              (key, tokens[i + 1], tokens[i + 2], line_number),
            )
          }
        }
      }
      continue
    }
    if head == "vlan" && tokens.length() >= 2 {
      if lower_ascii(tokens[1]) == "batch" {
        scan_vlan_tokens(
          tokens, 2, line_number, "vlan batch", vlan_id_refs, vlan_range_reversed,
        )
        for vlan in parse_vlan_list(tokens, 2) {
          if !contains_int(vlans, vlan) {
            vlans.push(vlan)
          }
        }
      } else {
        match parse_int(tokens[1]) {
          Some(vlan) => {
            vlan_id_refs.push((vlan, line_number, "vlan"))
            if vlan >= 1 && vlan <= 4094 && !contains_int(vlans, vlan) {
              vlans.push(vlan)
            }
          }
          None => ()
        }
      }
      current = -1
      in_ospf = false
      continue
    }
    if head == "stp" && current < 0 && tokens.length() >= 3 {
      // stp mode rstp / stp priority 4096 / stp instance 1 priority 8192
      if lower_ascii(tokens[1]) == "mode" {
        stp_mode = lower_ascii(tokens[2])
      } else if lower_ascii(tokens[1]) == "instance" {
        stp_instance_lines.push((tokens[2], line_number))
        if tokens.length() >= 5 && lower_ascii(tokens[3]) == "priority" {
          match parse_int(tokens[4]) {
            Some(v) =>
              stp_priorities.push(("实例 \{tokens[2]}", v, line_number))
            None => ()
          }
        }
      } else if lower_ascii(tokens[1]) == "priority" {
        match parse_int(tokens[2]) {
          Some(v) => stp_priorities.push(("根桥", v, line_number))
          None => ()
        }
      }
      continue
    }
    if head == "nat" &&
      current < 0 &&
      tokens.length() >= 5 &&
      lower_ascii(tokens[1]) == "address-group" {
      // nat address-group 1 202.1.1.10 202.1.1.20
      match (parse_ipv4(tokens[3]), parse_ipv4(tokens[4])) {
        (Some(start_v), Some(end_v)) =>
          nat_groups.push({
            id: tokens[2],
            start_text: tokens[3],
            start_value: start_v,
            end_text: tokens[4],
            end_value: end_v,
            line: line_number,
          })
        _ => ()
      }
      continue
    }
    if !indented && head == "snmp-agent" {
      // snmp-agent community read public：只记是不是默认 community，
      // 非默认的 community 值是口令，不保存、不出现在报告里。
      for i in 0..<(tokens.length() - 2) {
        if lower_ascii(tokens[i]) == "community" {
          let kind = lower_ascii(tokens[i + 1])
          let value = lower_ascii(tokens[i + 2])
          if (kind == "read" || kind == "write") &&
            (value == "public" || value == "private") {
            snmp_default_communities.push((kind, line_number))
          }
        }
      }
      current = -1
      in_vty = false
      continue
    }
    if !indented &&
      head == "telnet" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "server" &&
      lower_ascii(tokens[2]) == "enable" {
      telnet_line = line_number
      current = -1
      in_vty = false
      continue
    }
    if !indented &&
      head == "undo" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "telnet" &&
      lower_ascii(tokens[2]) == "server" &&
      lower_ascii(tokens[3]) == "enable" {
      telnet_line = 0
      continue
    }
    if !indented && head == "user-interface" && tokens.length() >= 2 {
      // 只盯 VTY（远程登录），console 口免认证是常见实验写法，不报。
      in_vty = lower_ascii(tokens[1]) == "vty"
      current = -1
      continue
    }
    if in_vty && head == "authentication-mode" && tokens.length() >= 2 {
      vty_auth_modes.push((lower_ascii(tokens[1]), line_number))
      continue
    }
    if in_vty &&
      head == "protocol" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "inbound" {
      vty_protocols.push((lower_ascii(tokens[2]), line_number))
      continue
    }
    if head == "local-user" && tokens.length() >= 2 {
      // 只数个数：用户名和密码都不保存、不出现在报告里。
      local_user_count += 1
      continue
    }
    if head == "interface" && tokens.length() >= 2 {
      in_vty = false
      in_ospf = false
      in_bgp = false
      in_rip = false
      current_acl = ""
      current_pool = -1
      let name = tokens[1]
      let lower_name = lower_ascii(name)
      let mut lo = 0
      let mut hi = sorted_iface_names.length()
      while lo < hi {
        let mid = (lo + hi) / 2
        if sorted_iface_names[mid] < lower_name {
          lo = mid + 1
        } else {
          hi = mid
        }
      }
      if lo < sorted_iface_names.length() &&
        sorted_iface_names[lo] == lower_name {
        current = sorted_iface_index[lo]
      } else {
        interfaces.push(new_interface(name, line_number))
        current = interfaces.length() - 1
        sorted_iface_names.insert(lo, lower_name)
        sorted_iface_index.insert(lo, current)
      }
      continue
    }
    if current < 0 {
      continue
    }
    let iface = interfaces[current]
    if head == "port" && tokens.length() >= 3 {
      let second = lower_ascii(tokens[1])
      if second == "link-type" {
        iface.link_type = lower_ascii(tokens[2])
      } else if second == "hybrid" && tokens.length() >= 4 {
        let third = lower_ascii(tokens[2])
        if (third == "tagged" || third == "untagged") &&
          lower_ascii(tokens[3]) == "vlan" {
          scan_vlan_tokens(
            tokens,
            4,
            line_number,
            "接口 \{iface.name} 的 port hybrid \{third} vlan",
            vlan_id_refs,
            vlan_range_reversed,
          )
          iface.hybrid_vlans_line = line_number
          for vlan in parse_vlan_list(tokens, 4) {
            if !contains_int(iface.hybrid_vlans, vlan) {
              iface.hybrid_vlans.push(vlan)
            }
          }
        } else if third == "pvid" &&
          lower_ascii(tokens[3]) == "vlan" &&
          tokens.length() >= 5 {
          match parse_int(tokens[4]) {
            Some(vlan) => {
              vlan_id_refs.push(
                (
                  vlan,
                  line_number,
                  "接口 \{iface.name} 的 port hybrid pvid vlan",
                ),
              )
              if vlan >= 1 &&
                vlan <= 4094 &&
                !contains_int(iface.hybrid_vlans, vlan) {
                iface.hybrid_vlans.push(vlan)
              }
            }
            None => ()
          }
        }
      } else if second == "default" &&
        lower_ascii(tokens[2]) == "vlan" &&
        tokens.length() >= 4 {
        match parse_int(tokens[3]) {
          Some(vlan) => {
            iface.default_vlan = vlan
            iface.default_vlan_line = line_number
          }
          None => ()
        }
      } else if second == "trunk" && tokens.length() >= 4 {
        let third = lower_ascii(tokens[2])
        if third == "allow-pass" && lower_ascii(tokens[3]) == "vlan" {
          if tokens.length() >= 5 && lower_ascii(tokens[4]) == "all" {
            iface.allow_all = true
          } else {
            scan_vlan_tokens(
              tokens,
              4,
              line_number,
              "接口 \{iface.name} 的 port trunk allow-pass vlan",
              vlan_id_refs,
              vlan_range_reversed,
            )
            for vlan in parse_vlan_list(tokens, 4) {
              if !contains_int(iface.allow_pass, vlan) {
                iface.allow_pass.push(vlan)
              }
            }
          }
          iface.allow_pass_line = line_number
        } else if third == "pvid" &&
          lower_ascii(tokens[3]) == "vlan" &&
          tokens.length() >= 5 {
          match parse_int(tokens[4]) {
            Some(vlan) => {
              iface.pvid_vlan = vlan
              iface.pvid_line = line_number
            }
            None => ()
          }
        }
      }
    } else if head == "ip" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "address" {
      parse_ip_address(iface, tokens, line_number)
    } else if head == "ospf" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "dr-priority" {
      match parse_int(tokens[2]) {
        Some(v) => {
          iface.ospf_dr_priority = v
          iface.ospf_dr_priority_line = line_number
        }
        None => ()
      }
    } else if head == "ospf" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "cost" {
      match parse_int(tokens[2]) {
        Some(v) => {
          iface.ospf_cost = v
          iface.ospf_cost_line = line_number
        }
        None => ()
      }
    } else if head == "ospf" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "timer" &&
      lower_ascii(tokens[2]) == "hello" {
      match parse_int(tokens[3]) {
        Some(v) => iface.ospf_hello = v
        None => ()
      }
    } else if head == "ospf" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "timer" &&
      lower_ascii(tokens[2]) == "dead" {
      match parse_int(tokens[3]) {
        Some(v) => {
          iface.ospf_dead = v
          iface.ospf_dead_line = line_number
        }
        None => ()
      }
    } else if head == "rip" &&
      (
        (tokens.length() >= 2 && lower_ascii(tokens[1]) == "enable") ||
        (tokens.length() >= 3 && lower_ascii(tokens[2]) == "enable")
      ) {
      iface.rip_enabled = true
    } else if head == "tunnel-protocol" && tokens.length() >= 2 {
      iface.tunnel_protocol = lower_ascii(tokens[1])
    } else if head == "source" && tokens.length() >= 2 {
      iface.tunnel_source_text = tokens[1]
      iface.tunnel_source_line = line_number
    } else if head == "destination" && tokens.length() >= 2 {
      iface.tunnel_destination_text = tokens[1]
      iface.tunnel_destination_line = line_number
    } else if head == "nat" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "server" {
      // nat server [id] protocol tcp global 公网IP 端口 inside 内网IP 端口
      // global 也可以写 current-interface 端口 / interface 接口名 端口
      let mut global_text = ""
      let mut global_port = -1
      let mut inside_text = ""
      let mut inside_port = -1
      for i in 0..<(tokens.length() - 1) {
        let key = lower_ascii(tokens[i])
        if key == "global" {
          let next = lower_ascii(tokens[i + 1])
          if next == "current-interface" {
            if i + 2 < tokens.length() {
              match parse_int(tokens[i + 2]) {
                Some(v) => global_port = v
                None => ()
              }
            }
          } else if next == "interface" {
            if i + 2 < tokens.length() {
              global_text = tokens[i + 2]
            }
            if i + 3 < tokens.length() {
              match parse_int(tokens[i + 3]) {
                Some(v) => global_port = v
                None => ()
              }
            }
          } else {
            global_text = tokens[i + 1]
            if i + 2 < tokens.length() {
              match parse_int(tokens[i + 2]) {
                Some(v) => global_port = v
                None => ()
              }
            }
          }
        } else if key == "inside" {
          inside_text = tokens[i + 1]
          if i + 2 < tokens.length() {
            match parse_int(tokens[i + 2]) {
              Some(v) => inside_port = v
              None => ()
            }
          }
        }
      }
      if inside_text != "" {
        nat_servers.push({
          iface_name: iface.name,
          global_text,
          global_port,
          inside_text,
          inside_port,
          line: line_number,
        })
      }
    } else if head == "ospf" &&
      tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "enable" {
      for i in 0..<(tokens.length() - 1) {
        if lower_ascii(tokens[i]) == "area" {
          ospf_interface_areas.push((iface.name, tokens[i + 1], line_number))
        }
      }
    } else if head == "traffic-filter" {
      // traffic-filter inbound acl 2000 / traffic-filter inbound acl name XXX
      for i in 0..<(tokens.length() - 1) {
        if lower_ascii(tokens[i]) == "acl" {
          let mut ref_index = i + 1
          if lower_ascii(tokens[ref_index]) == "name" &&
            ref_index + 1 < tokens.length() {
            ref_index += 1
          }
          acl_refs.push((iface.name, tokens[ref_index], line_number))
        }
      }
    } else if head == "dhcp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "select" &&
      lower_ascii(tokens[2]) == "global" {
      dhcp_global_ifaces.push((iface.name, line_number))
    } else if head == "dhcp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "select" &&
      lower_ascii(tokens[2]) == "relay" {
      iface.dhcp_select_relay = true
      iface.dhcp_select_relay_line = line_number
    } else if head == "dhcp" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "relay" &&
      lower_ascii(tokens[2]) == "server-ip" {
      // 服务器 IP 原样记下，写错的也要留给检查时报出来
      iface.dhcp_relay_servers.push((tokens[3], line_number))
    } else if head == "description" && tokens.length() >= 2 {
      let parts = StringBuilder()
      for i in 1..<tokens.length() {
        if i > 1 {
          parts.write_string(" ")
        }
        parts.write_string(tokens[i])
      }
      iface.description = parts.to_string()
      iface.description_line = line_number
    } else if head == "eth-trunk" && tokens.length() >= 2 {
      match parse_int(tokens[1]) {
        Some(id) => iface.eth_trunk_id = id
        None => ()
      }
    } else if head == "trunkport" && tokens.length() >= 2 {
      if !contains_str(iface.trunk_members, tokens[1]) {
        iface.trunk_members.push(tokens[1])
      }
    } else if head == "vrrp" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "vrid" {
      match parse_int(tokens[2]) {
        Some(vrid) => {
          let mut found = -1
          for i in 0..<vrrp_entries.length() {
            if vrrp_entries[i].iface_name == iface.name &&
              vrrp_entries[i].vrid == vrid {
              found = i
            }
          }
          if found < 0 {
            vrrp_entries.push({
              iface_name: iface.name,
              vrid,
              line: line_number,
              virtual_ip_text: "",
              virtual_ip_value: -1,
              virtual_ip_line: 0,
              priority: -1,
              priority_line: 0,
              track_ifaces: [],
            })
            found = vrrp_entries.length() - 1
          }
          let entry = vrrp_entries[found]
          let key = lower_ascii(tokens[3])
          if key == "virtual-ip" && tokens.length() >= 5 {
            entry.virtual_ip_text = tokens[4]
            entry.virtual_ip_line = line_number
            match parse_ipv4(tokens[4]) {
              Some(v) => entry.virtual_ip_value = v
              None => entry.virtual_ip_value = -1
            }
          } else if key == "track" {
            // vrrp vrid 1 track interface GigabitEthernet0/0/1 reduced 20
            for i in 0..<(tokens.length() - 1) {
              if lower_ascii(tokens[i]) == "interface" {
                entry.track_ifaces.push((tokens[i + 1], line_number))
              }
            }
          } else if key == "priority" && tokens.length() >= 5 {
            match parse_int(tokens[4]) {
              Some(v) => {
                entry.priority = v
                entry.priority_line = line_number
              }
              None => ()
            }
          }
        }
        None => ()
      }
    } else if head == "stp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "edged-port" &&
      lower_ascii(tokens[2]) == "enable" {
      iface.stp_edged = true
      iface.stp_edged_line = line_number
    } else if head == "stp" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "port" &&
      lower_ascii(tokens[2]) == "priority" {
      match parse_int(tokens[3]) {
        Some(v) =>
          stp_priorities.push(("接口 \{iface.name} 端口", v, line_number))
        None => ()
      }
    } else if head == "nat" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "outbound" {
      // nat outbound 2000 [address-group 1]
      let mut group_id = ""
      for i in 0..<(tokens.length() - 1) {
        if lower_ascii(tokens[i]) == "address-group" {
          group_id = tokens[i + 1]
        }
      }
      nat_outbounds.push((iface.name, tokens[2], group_id, line_number))
    } else if head == "dot1q" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "termination" &&
      (lower_ascii(tokens[2]) == "vid" || lower_ascii(tokens[2]) == "vlan") {
      // dot1q termination vid 10（单臂路由子接口终结的 VLAN）
      match parse_int(tokens[3]) {
        Some(vid) => {
          iface.dot1q_vid = vid
          iface.dot1q_line = line_number
        }
        None => ()
      }
    } else if head == "arp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "broadcast" &&
      lower_ascii(tokens[2]) == "enable" {
      iface.arp_broadcast = true
    } else if head == "mtu" && tokens.length() >= 2 {
      match parse_int(tokens[1]) {
        Some(v) => {
          iface.mtu = v
          iface.mtu_line = line_number
        }
        None => ()
      }
    } else if head == "tcp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "adjust-mss" {
      match parse_int(tokens[2]) {
        Some(v) => {
          iface.tcp_mss = v
          iface.tcp_mss_line = line_number
        }
        None => ()
      }
    } else if head == "dhcp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "snooping" &&
      lower_ascii(tokens[2]) == "enable" {
      iface.dhcp_snooping_enable = true
      iface.dhcp_snooping_line = line_number
    } else if head == "dhcp" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "snooping" &&
      lower_ascii(tokens[2]) == "trust" {
      iface.dhcp_snooping_trust = true
    } else if head == "undo" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "dhcp" &&
      lower_ascii(tokens[2]) == "snooping" &&
      lower_ascii(tokens[3]) == "enable" {
      iface.dhcp_snooping_enable = false
      iface.dhcp_snooping_line = 0
    } else if head == "port-security" &&
      tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "enable" {
      iface.port_security_enable = true
      iface.port_security_line = line_number
    } else if head == "port-security" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "max-mac-num" {
      match parse_int(tokens[2]) {
        Some(v) => {
          iface.port_security_max_mac = v
          iface.port_security_max_mac_line = line_number
        }
        None => {
          iface.port_security_max_mac = 0
          iface.port_security_max_mac_line = line_number
        }
      }
    } else if head == "port-security" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "mac-address" &&
      lower_ascii(tokens[2]) == "sticky" {
      iface.port_security_sticky = true
      iface.port_security_sticky_line = line_number
    } else if head == "shutdown" {
      iface.shutdown = true
      iface.shutdown_line = line_number
    } else if head == "undo" &&
      tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "portswitch" {
      iface.portswitch_off = true
      iface.portswitch_off_line = line_number
    } else if head == "portswitch" {
      iface.portswitch_off = false
      iface.portswitch_off_line = 0
    } else if head == "undo" &&
      tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "shutdown" {
      iface.shutdown = false
      iface.shutdown_line = 0
    } else if head == "undo" &&
      tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "dhcp" &&
      lower_ascii(tokens[2]) == "select" &&
      lower_ascii(tokens[3]) == "relay" {
      iface.dhcp_select_relay = false
      iface.dhcp_select_relay_line = 0
    } else if head == "undo" &&
      tokens.length() >= 5 &&
      lower_ascii(tokens[1]) == "dhcp" &&
      lower_ascii(tokens[2]) == "relay" &&
      lower_ascii(tokens[3]) == "server-ip" {
      let kept : Array[(String, Int32)] = []
      for (server_text, server_line) in iface.dhcp_relay_servers {
        if server_text != tokens[4] {
          kept.push((server_text, server_line))
        }
      }
      iface.dhcp_relay_servers = kept
    }
  }
  {
    vlans,
    interfaces,
    ospf_networks,
    ospf_interface_areas,
    ospf_processes,
    global_router_ids,
    acl_rule_wildcards,
    static_routes,
    acls_defined,
    acl_refs,
    dhcp_enabled,
    dhcp_pools,
    dhcp_global_ifaces,
    bgp_local_as,
    bgp_line,
    bgp_peers,
    bgp_networks,
    vrrp_entries,
    stp_priorities,
    nat_groups,
    nat_outbounds,
    snmp_default_communities,
    telnet_line,
    vty_auth_modes,
    local_user_count,
    route_policies_defined,
    route_policies_with_node,
    ip_prefixes_defined,
    route_policy_refs,
    ip_prefix_refs,
    dhcp_snooping_global,
    dhcp_snooping_global_line,
    stelnet_line,
    ssh_users,
    rsa_key_line,
    vty_protocols,
    vlan_id_refs,
    vlan_range_reversed,
    rip_line,
    rip_networks,
    acl_rules,
    stp_mode,
    stp_instance_lines,
    bgp_peer_iface_refs,
    nat_servers,
  }
}
