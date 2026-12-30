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
  mut portswitch_off : Bool
  mut portswitch_off_line : Int32
  mut hybrid_vlans : Array[Int32]
  mut hybrid_vlans_line : Int32
  mut ospf_dr_priority : Int32
  mut ospf_dr_priority_line : Int32
  mut ospf_cost : Int32
  mut ospf_cost_line : Int32
  mut ospf_hello : Int32
  mut ospf_dead : Int32
  mut ospf_dead_line : Int32
  mut rip_enabled : Bool
  mut tunnel_source_text : String
  mut tunnel_source_line : Int32
  mut tunnel_destination_text : String
  mut tunnel_destination_line : Int32
  mut tunnel_protocol : String
  mut stp_edged : Bool
  mut stp_edged_line : Int32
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
/// 一个 OSPF 进程（ospf 视图，按进程号聚合；同一进程多次进入合并）。
/// router_id_text 为空表示这个进程没配 router-id（全局 router id 另记）。
#derive(Debug)
pub(all) struct OspfProcess {
  process_id : String
  line : Int32
  mut router_id_text : String
  mut router_id_line : Int32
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
  // excluded-ip-address 排除范围：(起始地址原文, 结束地址原文, 行号)，
  // 只写一个地址时起止相同。原文保留，写错的留给检查时报。
  mut excluded_ranges : Array[(String, String, Int32)]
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
  mut track_ifaces : Array[(String, Int32)]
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
/// 一条 ACL 规则（只记遮蔽判断需要的：所属 ACL、规则编号、动作、是否全匹配）。
/// rule_id 为 -1 表示没写编号（按书写顺序生效）。
#derive(Debug)
pub(all) struct AclRule {
  acl_id : String
  rule_id : Int32
  action : String
  match_all : Bool
  line : Int32
}

///|
/// 一条 NAT server 端口映射（nat server ... global ... inside ...）。
/// 端口没写记 -1，global 写 current-interface 时 global_text 为空。
#derive(Debug)
pub(all) struct NatServer {
  iface_name : String
  global_text : String
  global_port : Int32
  inside_text : String
  inside_port : Int32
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
  ospf_processes : Array[OspfProcess]
  // 全局 router id（system-view 的 router id / router-id）：(地址原文, 行号)
  global_router_ids : Array[(String, Int32)]
  // ACL rule 里的源/目的通配符：(source 或 destination, 地址原文, 通配符原文, 行号)；
  // any 和通配符写 0 的主机规则不记（没有写反的可能）。
  acl_rule_wildcards : Array[(String, String, String, Int32)]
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
  // VLAN 编号引用（batch/单个 vlan/allow-pass/hybrid 列表里的原始编号，
  // 含越界的）：(编号, 行号, 用在哪)。default/pvid/Vlanif 由接口字段另查。
  vlan_id_refs : Array[(Int32, Int32, String)]
  // 写反的 VLAN 范围：(起始, 结束, 行号)，如 vlan batch 20 to 10。
  vlan_range_reversed : Array[(Int32, Int32, Int32)]
  rip_line : Int32
  rip_networks : Array[(String, Int64, Int32)]
  acl_rules : Array[AclRule]
  stp_mode : String
  stp_instance_lines : Array[(String, Int32)]
  // BGP peer 引用的接口：(peer 地址, connect-interface/update-source, 接口名, 行号)
  bgp_peer_iface_refs : Array[(String, String, String, Int32)]
  nat_servers : Array[NatServer]
}
