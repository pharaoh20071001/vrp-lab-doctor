///|
/// 华为实验配置体检 (vrp-lab-doctor)
///
/// 把 eNSP / 华为设备里 `display current-configuration` 的配置文本贴进来，
/// 逐行体检，用中文大白话报：第几行错了、为什么错、敲哪条命令改。
/// 纯 MoonBit 实现，无第三方依赖，配置不出本机。

///|
/// 诊断级别：错误 = 这样配大概率 ping 不通；提醒 = 不一定错，但值得回头看一眼。
#derive(Eq, Debug)
pub(all) enum Severity {
  Error
  Warning
}

///|
/// 一条诊断：行号 + 级别 + 中文说明 + 修复命令建议。
#derive(Eq, Debug)
pub(all) struct Diagnostic {
  line : Int32
  severity : Severity
  message : String
  fix : String
}

///|
/// 一个接口视图块里解析出来的配置。没配的项用空字符串 / -1 表示。
#derive(Debug)
pub(all) struct InterfaceConfig {
  name : String
  line : Int32
  mut link_type : String
  mut default_vlan : Int32
  mut default_vlan_line : Int32
  mut pvid_vlan : Int32
  mut pvid_line : Int32
  mut allow_pass : Array[Int32]
  mut allow_pass_line : Int32
  mut allow_all : Bool
  mut ip_text : String
  mut ip_value : Int64
  mut prefix : Int32
  mut mask_valid : Bool
  mut ip_line : Int32
  mut shutdown : Bool
  mut shutdown_line : Int32
  vlanif_id : Int32
  mut description : String
  mut description_line : Int32
  mut eth_trunk_id : Int32
  mut trunk_members : Array[String]
  mut dot1q_vid : Int32
  mut dot1q_line : Int32
  mut arp_broadcast : Bool
  mut mtu : Int32
  mut mtu_line : Int32
  mut tcp_mss : Int32
  mut tcp_mss_line : Int32
  mut dhcp_select_relay : Bool
  mut dhcp_select_relay_line : Int32
  mut dhcp_relay_servers : Array[(String, Int32)]
  mut dhcp_snooping_enable : Bool
  mut dhcp_snooping_line : Int32
  mut dhcp_snooping_trust : Bool
  mut port_security_enable : Bool
  mut port_security_line : Int32
  mut port_security_max_mac : Int32
  mut port_security_max_mac_line : Int32
  mut port_security_sticky : Bool
  mut port_security_sticky_line : Int32
}

///|
/// 一条 OSPF `network` 宣告：网段 + 反掩码 + 所属区域。
#derive(Debug)
pub(all) struct OspfNetwork {
  network_text : String
  network_value : Int64
  wildcard_value : Int64
  area_text : String
  line : Int32
}

///|
/// 一条静态路由：目标网段 + 下一跳。
#derive(Debug)
pub(all) struct StaticRoute {
  dest_text : String
  dest_value : Int64
  prefix : Int32
  nexthop_text : String
  nexthop_value : Int64
  line : Int32
}

///|
/// 一个 DHCP 地址池（ip pool 视图）。
#derive(Debug)
pub(all) struct DhcpPool {
  name : String
  line : Int32
  mut network_value : Int64
  mut prefix : Int32
  mut gateway_text : String
  mut gateway_value : Int64
  mut gateway_line : Int32
}

///|
/// 一个 BGP 邻居（peer 行聚合）。
#derive(Debug)
pub(all) struct BgpPeer {
  peer_text : String
  peer_value : Int64
  line : Int32
  mut as_number : Int32
  mut as_line : Int32
  mut multihop : Bool
}

///|
/// 一条 BGP network 宣告。
#derive(Debug)
pub(all) struct BgpNetwork {
  network_text : String
  network_value : Int64
  prefix : Int32
  line : Int32
}

///|
/// 一条 VRRP 配置（接口视图内，按 vrid 聚合）。
#derive(Debug)
pub(all) struct VrrpEntry {
  iface_name : String
  vrid : Int32
  line : Int32
  mut virtual_ip_text : String
  mut virtual_ip_value : Int64
  mut virtual_ip_line : Int32
  mut priority : Int32
  mut priority_line : Int32
}

///|
/// 一个 NAT 地址池（nat address-group）。
#derive(Debug)
pub(all) struct NatGroup {
  id : String
  start_text : String
  start_value : Int64
  end_text : String
  end_value : Int64
  line : Int32
}

///|
/// 整段配置解析结果：建过的 VLAN + 所有接口块 + OSPF 宣告。
#derive(Debug)
pub(all) struct ParsedConfig {
  vlans : Array[Int32]
  interfaces : Array[InterfaceConfig]
  ospf_networks : Array[OspfNetwork]
  ospf_interface_areas : Array[(String, String, Int32)]
  static_routes : Array[StaticRoute]
  acls_defined : Array[String]
  acl_refs : Array[(String, String, Int32)]
  dhcp_enabled : Bool
  dhcp_pools : Array[DhcpPool]
  dhcp_global_ifaces : Array[(String, Int32)]
  bgp_local_as : Int32
  bgp_line : Int32
  bgp_peers : Array[BgpPeer]
  bgp_networks : Array[BgpNetwork]
  vrrp_entries : Array[VrrpEntry]
  stp_priorities : Array[(String, Int32, Int32)]
  nat_groups : Array[NatGroup]
  nat_outbounds : Array[(String, String, String, Int32)]
  snmp_default_communities : Array[(String, Int32)]
  telnet_line : Int32
  vty_auth_modes : Array[(String, Int32)]
  local_user_count : Int32
  route_policies_defined : Array[(String, Int32)]
  route_policies_with_node : Array[String]
  ip_prefixes_defined : Array[(String, Int32)]
  route_policy_refs : Array[(String, Int32)]
  ip_prefix_refs : Array[(String, Int32)]
  dhcp_snooping_global : Bool
  dhcp_snooping_global_line : Int32
  stelnet_line : Int32
  ssh_users : Array[(String, Int32)]
  rsa_key_line : Int32
  vty_protocols : Array[(String, Int32)]
}

// ---------- 基础字符串工具 ----------

///|
fn chars_of(text : String) -> Array[Char] {
  let chars : Array[Char] = []
  for c in text {
    chars.push(c)
  }
  chars
}

///|
fn trim(text : String) -> String {
  let chars = chars_of(text)
  let mut start = 0
  let mut finish = chars.length()
  while start < finish &&
        (chars[start] == ' ' || chars[start] == '\t' || chars[start] == '\r') {
    start += 1
  }
  while finish > start &&
        (
          chars[finish - 1] == ' ' ||
          chars[finish - 1] == '\t' ||
          chars[finish - 1] == '\r'
        ) {
    finish -= 1
  }
  let out = StringBuilder()
  for i in start..<finish {
    out.write_char(chars[i])
  }
  out.to_string()
}

///|
/// ASCII 转小写，命令匹配用（接口名本身保留原样展示）。
fn lower_ascii(text : String) -> String {
  let upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
  let lower = "abcdefghijklmnopqrstuvwxyz"
  let out = StringBuilder()
  for c in text {
    let mut replaced = c
    let mut i = 0
    for u in upper {
      if c == u {
        replaced = chars_of(lower)[i]
      }
      i += 1
    }
    out.write_char(replaced)
  }
  out.to_string()
}

///|
fn split_lines(text : String) -> Array[String] {
  let lines : Array[String] = []
  let mut current = StringBuilder()
  for c in text {
    if c == '\n' {
      lines.push(current.to_string())
      current = StringBuilder()
    } else {
      current.write_char(c)
    }
  }
  lines.push(current.to_string())
  lines
}

///|
/// 按空白切词。
fn split_tokens(line : String) -> Array[String] {
  let tokens : Array[String] = []
  let mut current = StringBuilder()
  let mut in_token = false
  for c in line {
    if c == ' ' || c == '\t' || c == '\r' {
      if in_token {
        tokens.push(current.to_string())
        current = StringBuilder()
        in_token = false
      }
    } else {
      current.write_char(c)
      in_token = true
    }
  }
  if in_token {
    tokens.push(current.to_string())
  }
  tokens
}

///|
fn digit_value(c : Char) -> Int32? {
  match c {
    '0' => Some(0)
    '1' => Some(1)
    '2' => Some(2)
    '3' => Some(3)
    '4' => Some(4)
    '5' => Some(5)
    '6' => Some(6)
    '7' => Some(7)
    '8' => Some(8)
    '9' => Some(9)
    _ => None
  }
}

///|
fn parse_int(text : String) -> Int32? {
  let mut value = 0
  let mut seen_digit = false
  for c in trim(text) {
    match digit_value(c) {
      Some(digit) => {
        value = value * 10 + digit
        seen_digit = true
      }
      None => return None
    }
  }
  if seen_digit {
    Some(value)
  } else {
    None
  }
}

///|
fn contains_int(values : Array[Int32], target : Int32) -> Bool {
  for value in values {
    if value == target {
      return true
    }
  }
  false
}

///|
/// 解析 VLAN 列表：`10 20`、`10 to 20` 都认，`all` 返回空数组并由调用方处理。
fn parse_vlan_list(tokens : Array[String], start : Int32) -> Array[Int32] {
  let result : Array[Int32] = []
  let mut i = start
  while i < tokens.length() {
    let token = lower_ascii(tokens[i])
    if token == "to" && i + 1 < tokens.length() && result.length() > 0 {
      match parse_int(tokens[i + 1]) {
        Some(end_vlan) => {
          let begin_vlan = result[result.length() - 1]
          let mut v = begin_vlan + 1
          while v <= end_vlan && v <= 4094 {
            if !contains_int(result, v) {
              result.push(v)
            }
            v += 1
          }
          i += 2
        }
        None => i += 1
      }
    } else {
      match parse_int(tokens[i]) {
        Some(vlan) =>
          if vlan >= 1 && vlan <= 4094 && !contains_int(result, vlan) {
            result.push(vlan)
          }
        None => ()
      }
      i += 1
    }
  }
  result
}

// ---------- IP / 掩码 ----------

///|
/// 解析点分十进制 IP，返回 32 位数值；格式不对返回 None。
fn parse_ipv4(text : String) -> Int64? {
  let parts : Array[String] = []
  let mut current = StringBuilder()
  for c in text {
    if c == '.' {
      parts.push(current.to_string())
      current = StringBuilder()
    } else {
      current.write_char(c)
    }
  }
  parts.push(current.to_string())
  if parts.length() != 4 {
    return None
  }
  let mut value : Int64 = 0
  for part in parts {
    match parse_int(part) {
      Some(octet) =>
        if octet < 0 || octet > 255 {
          return None
        } else {
          value = value * 256 + octet.to_int64()
        }
      None => return None
    }
  }
  Some(value)
}

///|
/// 点分掩码转前缀长度，掩码不连续（如 255.0.255.0）返回 None。
fn mask_to_prefix(mask_text : String) -> Int32? {
  match parse_ipv4(mask_text) {
    None => None
    Some(mask) => {
      let mut prefix = 0
      let mut seen_zero = false
      let mut bit = 31
      while bit >= 0 {
        let is_one = ((mask >> bit.to_int()) & 1L) == 1L
        if is_one {
          if seen_zero {
            return None
          }
          prefix += 1
        } else {
          seen_zero = true
        }
        bit -= 1
      }
      Some(prefix)
    }
  }
}

///|
/// 网段大小（地址个数），prefix 为 0..32。
fn subnet_size(prefix : Int32) -> Int64 {
  1L << (32 - prefix).to_int()
}

///|
fn network_of(ip : Int64, prefix : Int32) -> Int64 {
  let size = subnet_size(prefix)
  ip - ip % size
}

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
/// 解析整段 VRP 配置文本。认不出的行直接跳过，不报错、不中断。
pub fn parse_config(text : String) -> ParsedConfig {
  let vlans : Array[Int32] = []
  let interfaces : Array[InterfaceConfig] = []
  let ospf_networks : Array[OspfNetwork] = []
  let ospf_interface_areas : Array[(String, String, Int32)] = []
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
    let raw_chars = chars_of(lines[index])
    let indented = raw_chars.length() > 0 &&
      (raw_chars[0] == ' ' || raw_chars[0] == '\t')
    if !indented &&
      (head == "bgp" || head == "ospf" || head == "vlan" || head == "acl" ||
        head == "stp" || head == "sysname" || head == "aaa" ||
        head == "user-interface") {
      current = -1
      current_pool = -1
      if head != "bgp" {
        in_bgp = false
      }
      if head != "ospf" {
        in_ospf = false
        current_area = ""
      }
    }
    if head == "#" || head == "return" || head == "quit" {
      current = -1
      in_vty = false
      in_ospf = false
      current_area = ""
      current_pool = -1
      in_bgp = false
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
    if head == "ip" && tokens.length() >= 3 &&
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
    if head != "description" && head != "undo" && head != "display" &&
      head != "sysname" {
      for i in 0..<(tokens.length() - 1) {
        let key = lower_ascii(tokens[i])
        if key == "route-policy" || key == "ip-prefix" {
          let ref_name = tokens[i + 1]
          let ref_lower = lower_ascii(ref_name)
          if ref_lower != "import" && ref_lower != "export" &&
            ref_lower != "permit" && ref_lower != "deny" &&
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
    if head == "ospf" && current < 0 {
      in_ospf = true
      current_area = ""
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
    if current < 0 && head == "dhcp" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "snooping" &&
      lower_ascii(tokens[2]) == "enable" {
      dhcp_snooping_global = true
      dhcp_snooping_global_line = line_number
      continue
    }
    if current < 0 && head == "undo" && tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "dhcp" &&
      lower_ascii(tokens[2]) == "snooping" &&
      lower_ascii(tokens[3]) == "enable" {
      dhcp_snooping_global = false
      dhcp_snooping_global_line = 0
      continue
    }
    if !indented && head == "stelnet" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "server" &&
      lower_ascii(tokens[2]) == "enable" {
      stelnet_line = line_number
      current = -1
      in_vty = false
      continue
    }
    if !indented && head == "undo" && tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "stelnet" &&
      lower_ascii(tokens[2]) == "server" &&
      lower_ascii(tokens[3]) == "enable" {
      stelnet_line = 0
      continue
    }
    if !indented && head == "ssh" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "user" {
      // 只记用户名与行号（报告里用），认证细节不保存
      ssh_users.push((tokens[2], line_number))
      current = -1
      in_vty = false
      continue
    }
    if !indented && head == "rsa" && tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "local-key-pair" {
      rsa_key_line = line_number
      current = -1
      in_vty = false
      continue
    }
    if head == "ip" &&
      tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "pool" {
      dhcp_pools.push({
        name: tokens[2],
        line: line_number,
        network_value: -1,
        prefix: -1,
        gateway_text: "",
        gateway_value: -1,
        gateway_line: 0,
      })
      current_pool = dhcp_pools.length() - 1
      current = -1
      in_ospf = false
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
    if current_pool >= 0 &&
      head == "gateway-list" &&
      tokens.length() >= 2 {
      let pool = dhcp_pools[current_pool]
      pool.gateway_text = tokens[1]
      pool.gateway_line = line_number
      match parse_ipv4(tokens[1]) {
        Some(v) => pool.gateway_value = v
        None => ()
      }
      continue
    }
    if head == "acl" && tokens.length() >= 2 {
      // acl number 2000 / acl 2000 / acl name XXX
      let second = lower_ascii(tokens[1])
      if (second == "number" || second == "name") && tokens.length() >= 3 {
        if !contains_str(acls_defined, tokens[2]) {
          acls_defined.push(tokens[2])
        }
      } else if second != "number" && second != "name" {
        if !contains_str(acls_defined, tokens[1]) {
          acls_defined.push(tokens[1])
        }
      }
      current = -1
      in_ospf = false
      continue
    }
    if head == "vlan" && tokens.length() >= 2 {
      if lower_ascii(tokens[1]) == "batch" {
        for vlan in parse_vlan_list(tokens, 2) {
          if !contains_int(vlans, vlan) {
            vlans.push(vlan)
          }
        }
      } else {
        match parse_int(tokens[1]) {
          Some(vlan) =>
            if vlan >= 1 && vlan <= 4094 && !contains_int(vlans, vlan) {
              vlans.push(vlan)
            }
          None => ()
        }
      }
      current = -1
      in_ospf = false
      continue
    }
    if head == "stp" && current < 0 && tokens.length() >= 3 {
      // stp priority 4096 / stp instance 1 priority 8192 / stp root primary
      if lower_ascii(tokens[1]) == "priority" {
        match parse_int(tokens[2]) {
          Some(v) => stp_priorities.push(("根桥", v, line_number))
          None => ()
        }
      } else if lower_ascii(tokens[1]) == "instance" &&
        tokens.length() >= 5 &&
        lower_ascii(tokens[3]) == "priority" {
        match parse_int(tokens[4]) {
          Some(v) =>
            stp_priorities.push(("实例 \{tokens[2]}", v, line_number))
          None => ()
        }
      }
      continue
    }
    if head == "nat" && current < 0 && tokens.length() >= 5 &&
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
    if !indented && head == "telnet" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "server" &&
      lower_ascii(tokens[2]) == "enable" {
      telnet_line = line_number
      current = -1
      in_vty = false
      continue
    }
    if !indented && head == "undo" && tokens.length() >= 4 &&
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
    if in_vty && head == "protocol" && tokens.length() >= 3 &&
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
    } else if head == "vrrp" && tokens.length() >= 4 &&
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
    } else if head == "stp" && tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "port" &&
      lower_ascii(tokens[2]) == "priority" {
      match parse_int(tokens[3]) {
        Some(v) =>
          stp_priorities.push(("接口 \{iface.name} 端口", v, line_number))
        None => ()
      }
    } else if head == "nat" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "outbound" {
      // nat outbound 2000 [address-group 1]
      let mut group_id = ""
      for i in 0..<(tokens.length() - 1) {
        if lower_ascii(tokens[i]) == "address-group" {
          group_id = tokens[i + 1]
        }
      }
      nat_outbounds.push((iface.name, tokens[2], group_id, line_number))
    } else if head == "dot1q" && tokens.length() >= 4 &&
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
    } else if head == "arp" && tokens.length() >= 3 &&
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
    } else if head == "tcp" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "adjust-mss" {
      match parse_int(tokens[2]) {
        Some(v) => {
          iface.tcp_mss = v
          iface.tcp_mss_line = line_number
        }
        None => ()
      }
    } else if head == "dhcp" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "snooping" &&
      lower_ascii(tokens[2]) == "enable" {
      iface.dhcp_snooping_enable = true
      iface.dhcp_snooping_line = line_number
    } else if head == "dhcp" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "snooping" &&
      lower_ascii(tokens[2]) == "trust" {
      iface.dhcp_snooping_trust = true
    } else if head == "undo" && tokens.length() >= 4 &&
      lower_ascii(tokens[1]) == "dhcp" &&
      lower_ascii(tokens[2]) == "snooping" &&
      lower_ascii(tokens[3]) == "enable" {
      iface.dhcp_snooping_enable = false
      iface.dhcp_snooping_line = 0
    } else if head == "port-security" && tokens.length() >= 2 &&
      lower_ascii(tokens[1]) == "enable" {
      iface.port_security_enable = true
      iface.port_security_line = line_number
    } else if head == "port-security" && tokens.length() >= 3 &&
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
    } else if head == "port-security" && tokens.length() >= 3 &&
      lower_ascii(tokens[1]) == "mac-address" &&
      lower_ascii(tokens[2]) == "sticky" {
      iface.port_security_sticky = true
      iface.port_security_sticky_line = line_number
    } else if head == "shutdown" {
      iface.shutdown = true
      iface.shutdown_line = line_number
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
  { vlans, interfaces, ospf_networks, ospf_interface_areas, static_routes, acls_defined, acl_refs, dhcp_enabled, dhcp_pools, dhcp_global_ifaces, bgp_local_as, bgp_line, bgp_peers, bgp_networks, vrrp_entries, stp_priorities, nat_groups, nat_outbounds, snmp_default_communities, telnet_line, vty_auth_modes, local_user_count, route_policies_defined, route_policies_with_node, ip_prefixes_defined, route_policy_refs, ip_prefix_refs, dhcp_snooping_global, dhcp_snooping_global_line, stelnet_line, ssh_users, rsa_key_line, vty_protocols, }
}

// ---------- 五类检查 ----------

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
    for (vlan, line, where_used) in refs {
      if vlan == 1 || contains_int(config.vlans, vlan) {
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
  for i in 0..<ifaces.length() {
    if ifaces[i].ip_value < 0 {
      continue
    }
    for j in 0..<i {
      if ifaces[j].ip_value == ifaces[i].ip_value {
        diagnostics.push(
          error_diag(
            ifaces[i].ip_line,
            "接口 \{ifaces[i].name} 的 IP \{ifaces[i].ip_text} 和接口 \{ifaces[j].name}（第 \{ifaces[j].ip_line} 行）一模一样。同一台设备两个接口不能用同一个 IP，设备会冲突、路由会乱。",
            "把其中一个改成网段里没人用的地址，例如把 \{ifaces[i].name} 的 IP 改掉",
          ),
        )
      }
    }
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
  for i in 0..<ifaces.length() {
    let a = ifaces[i]
    if a.ip_value < 0 || a.prefix < 0 || !a.mask_valid {
      continue
    }
    for j in 0..<i {
      let b = ifaces[j]
      if b.ip_value < 0 || b.prefix < 0 || !b.mask_valid {
        continue
      }
      if a.ip_value == b.ip_value {
        continue // 重复 IP 已经在检查 c 报过，不重复报
      }
      let a_net = network_of(a.ip_value, a.prefix)
      let a_bcast = a_net + subnet_size(a.prefix) - 1
      let b_net = network_of(b.ip_value, b.prefix)
      let b_bcast = b_net + subnet_size(b.prefix) - 1
      if a_net <= b_bcast && b_net <= a_bcast {
        diagnostics.push(
          error_diag(
            a.ip_line,
            "接口 \{a.name}（\{a.ip_text}/\{a.prefix}）和接口 \{b.name}（\{b.ip_text}/\{b.prefix}，第 \{b.ip_line} 行）的网段重叠了。同一台设备两个三层接口不能落在同一个网段，设备不知道包该往哪个口发，Vlanif 网关最容易栽在这。",
            "把两个接口划到不同网段，如一个用 192.168.10.1/24、另一个用 192.168.20.1/24",
          ),
        )
      }
    }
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
fn check_ospf(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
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
fn check_dhcp(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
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
      (lower_ascii(iface.description) == lower_ascii(iface.name) ||
        iface.description.length() < 3) {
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
fn check_bgp(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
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
      if iface.ip_value >= 0 && iface.prefix == net.prefix && iface.mask_valid &&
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
fn check_vrrp(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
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
        if entry.virtual_ip_value >= 0 && iface.ip_value >= 0 &&
          iface.prefix >= 0 && iface.mask_valid {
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
    if entry.priority >= 0 &&
      (entry.priority < 1 || entry.priority > 254) {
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
fn check_stp(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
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
fn check_nat(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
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
    if iface.dot1q_vid >= 1 && iface.dot1q_vid <= 4094 &&
      iface.dot1q_vid != sub_id {
      diagnostics.push(
        warning_diag(
          iface.dot1q_line,
          "子接口 \{iface.name} 终结的是 VLAN \{iface.dot1q_vid}，和子接口编号 \{sub_id} 不一致。实验里约定俗成子接口 .10 对 VLAN 10，不一致多半是抄错了一边，排错时很容易看花眼。",
          "确认实验要求：要么把 vid 改成 \{sub_id}，要么把子接口改成 \{parent}.\{iface.dot1q_vid}",
        ),
      )
    }
    if iface.ip_text != "" && iface.dot1q_vid >= 1 &&
      !iface.arp_broadcast {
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
      if other_id >= 0 && other_parent == parent &&
        other.name != iface.name && iface.dot1q_vid >= 1 &&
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
          line,
          "VTY 远程登录设成了免认证（authentication-mode none）。只要网络通，任何人 telnet/ssh 过来不用密码就能进设备，这一步实验里最容易被老师抓。",
          "改成 authentication-mode aaa 并在 aaa 视图建 local-user，或至少 authentication-mode password",
        ),
      )
    } else if mode == "aaa" && config.local_user_count == 0 {
      diagnostics.push(
        error_diag(
          line,
          "VTY 远程登录用 AAA 认证，但整段配置里一个 local-user 都没建。认证时没有账号可比对，结果是连你自己都登不进去，只能跑去接 console 线。",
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
fn check_mtu(
  config : ParsedConfig,
  diagnostics : Array[Diagnostic],
) -> Unit {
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
    if iface.tcp_mss >= 0 && iface.mtu >= 68 &&
      iface.tcp_mss > iface.mtu - 40 {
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
          if server == 0 || server == 4294967295 ||
            (first_octet >= 224 && first_octet <= 239) {
            diagnostics.push(
              error_diag(
                server_line,
                "接口 \{iface.name} 的 dhcp relay server-ip \{server_text} 是广播、组播或 0.0.0.0 这类地址，不能当 DHCP 服务器，中继请求转过去也没人应答。",
                "把 server-ip 改成 DHCP 服务器的真实单播 IP，如 dhcp relay server-ip 192.168.100.10",
              ),
            )
          } else if iface.ip_value >= 0 && iface.prefix > 0 &&
            iface.prefix <= 32 && iface.mask_valid &&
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
    } else if iface.port_security_max_mac >= 1 &&
      !iface.port_security_enable {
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
          line,
          "VTY 设成了只允许 SSH 登录（protocol inbound ssh），但整段配置里没敲 stelnet server enable，SSH 服务根本没开，远程谁都连不进来，只能接 console 线。",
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
  sort_diagnostics(diagnostics)
  diagnostics
}

///|
fn sort_diagnostics(diagnostics : Array[Diagnostic]) -> Unit {
  let n = diagnostics.length()
  for i in 1..<n {
    let mut j = i
    while j > 0 && comes_before(diagnostics[j], diagnostics[j - 1]) {
      let tmp = diagnostics[j]
      diagnostics[j] = diagnostics[j - 1]
      diagnostics[j - 1] = tmp
      j -= 1
    }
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

// ---------- 多设备拓扑对比 ----------

///|
fn find_interface(
  config : ParsedConfig,
  name : String,
) -> InterfaceConfig? {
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
            if a.shutdown { a.shutdown_line } else { b.shutdown_line },
            "\{who}处于 shutdown 状态。互联链路一端关着，另一端配得再对也通不了。",
            "两端都进接口敲 undo shutdown",
          ),
        )
      }
      if a.link_type != "" && b.link_type != "" &&
        a.link_type != b.link_type {
        diagnostics.push(
          error_diag(
            b.line,
            "互联两端模式对不上：设备A \{a.name} 是 \{a.link_type}，设备B \{b.name} 是 \{b.link_type}。一端 access 一端 trunk，带标签的帧过不去。",
            "两端改成同一种模式，交换机互联一般两端都 trunk",
          ),
        )
      }
      if a.link_type == "access" && b.link_type == "access" &&
        a.default_vlan > 0 && b.default_vlan > 0 &&
        a.default_vlan != b.default_vlan {
        diagnostics.push(
          error_diag(
            b.default_vlan_line,
            "互联两端 access VLAN 不一致：设备A 在 VLAN \{a.default_vlan}，设备B 在 VLAN \{b.default_vlan}。两端不在同一个 VLAN，帧过去就被丢了。",
            "把两端 port default vlan 改成同一个",
          ),
        )
      }
      if a.link_type == "trunk" && b.link_type == "trunk" &&
        !a.allow_all && !b.allow_all {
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
        if a.pvid_vlan > 0 && b.pvid_vlan > 0 &&
          a.pvid_vlan != b.pvid_vlan {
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
        } else if a.prefix >= 0 && b.prefix >= 0 && a.mask_valid &&
          b.mask_valid {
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
pub fn check_topology(
  a_text : String,
  b_text : String,
) -> Array[Diagnostic] {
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
      if a.vlanif_id > 0 && a.vlanif_id == b.vlanif_id &&
        a.ip_value >= 0 && b.ip_value >= 0 && a.prefix >= 0 &&
        b.prefix >= 0 && a.mask_valid && b.mask_valid &&
        a.ip_value != b.ip_value &&
        network_of(a.ip_value, a.prefix) !=
        network_of(b.ip_value, b.prefix) {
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
  out.write_string("发现 \{diagnostics.length()} 个对不上的地方：\n\n")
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
    } else if head == "access" && tokens.length() >= 4 &&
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
        } else if prefix >= 0 && iface.prefix >= 0 &&
          iface.prefix != prefix {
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
      if iface.ip_value >= 0 && iface.prefix == prefix && iface.mask_valid &&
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
/// 诊断列表的 JSON 输出，方便接编辑器、教学平台或脚本：
/// {"errors":1,"warnings":0,"diagnostics":[{"line":4,"severity":"error",
/// "message":"...","fix":"..."}]}
/// 单机体检、拓扑对比、意图对照共用同一形状。
fn diagnostics_json(diagnostics : Array[Diagnostic]) -> String {
  let mut errors = 0
  let mut warnings = 0
  for diag in diagnostics {
    match diag.severity {
      Error => errors += 1
      Warning => warnings += 1
    }
  }
  let out = StringBuilder()
  out.write_string("{\"errors\":\{errors},\"warnings\":\{warnings},")
  out.write_string("\"diagnostics\":[")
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
  out.write_string("]}")
  out.to_string()
}

///|
/// 单机体检的 JSON 输出，形状见 diagnostics_json。
pub fn report_json(text : String) -> String {
  diagnostics_json(check_config(text))
}

///|
/// 两台设备拓扑对比的 JSON 输出，形状与 report_json 相同。
pub fn topology_json(a_text : String, b_text : String) -> String {
  diagnostics_json(check_topology(a_text, b_text))
}

///|
/// 实验意图对照的 JSON 输出，形状与 report_json 相同。
pub fn intent_json(config_text : String, intent_text : String) -> String {
  diagnostics_json(check_intent(config_text, parse_intent(intent_text)))
}

///|
/// 工具版本号。
pub fn version() -> String {
  "0.6.0"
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
    out.write_string("\u{1b}[32m✅ 体检通过，没发现问题。\u{1b}[0m\n")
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
    #|  moon run cmd/cli -- --demo            跑内置示例配置
    #|  moon run cmd/cli -- "配置文本"        体检一段配置（多行用引号包住）
    #|  moon run cmd/cli -- --json "配置"     输出 JSON 诊断
    #|  moon run cmd/cli -- --color "配置"    彩色报告
    #|  moon run cmd/cli -- --help            本帮助
    #|  moon run cmd/cli -- --version         版本号
    #|
    #|退出码：0 没错误，1 有错误，2 参数不对。
    #|说明：MoonBit 同步标准库没有文件/stdin 读取 API，配置文本走参数传入；
    #|      作为库使用时直接把文件内容读成 String 调 report/check_config。
    #|
  text
}
