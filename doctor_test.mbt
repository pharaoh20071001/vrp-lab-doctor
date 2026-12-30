///|
fn errors_of(text : String) -> Array[@vrp-lab-doctor.Diagnostic] {
  let result : Array[@vrp-lab-doctor.Diagnostic] = []
  for diag in @vrp-lab-doctor.check_config(text) {
    if diag.severity == Error {
      result.push(diag)
    }
  }
  result
}

///|
fn warnings_of(text : String) -> Array[@vrp-lab-doctor.Diagnostic] {
  let result : Array[@vrp-lab-doctor.Diagnostic] = []
  for diag in @vrp-lab-doctor.check_config(text) {
    if diag.severity == Warning {
      result.push(diag)
    }
  }
  result
}

///|
test "parse_config reads vlans, interfaces, ip and shutdown" {
  let config = @vrp-lab-doctor.parse_config(
    (
      #|vlan batch 10 20 to 22
      #|#
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port default vlan 10
      #|#
      #|interface Vlanif10
      #| ip address 192.168.10.1 255.255.255.0
      #| shutdown
      #|
    ),
  )
  assert_eq(config.vlans.length(), 4)
  assert_eq(config.interfaces.length(), 2)
  assert_eq(config.interfaces[0].default_vlan, 10)
  assert_eq(config.interfaces[1].vlanif_id, 10)
  assert_eq(config.interfaces[1].prefix, 24)
  assert_true(config.interfaces[1].shutdown)
}

///|
test "check a: port default vlan that was never created" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port default vlan 30
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 4)
  assert_true(errors[0].message.contains("VLAN 30"))
  assert_true(errors[0].fix.contains("vlan batch 30"))
}

///|
test "check a: vlanif and allow-pass referencing uncreated vlan" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/24
      #| port link-type trunk
      #| port trunk allow-pass vlan 10 20
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #|
    ),
  )
  // allow-pass 的 10、20 没建 + Vlanif10 没建，共 3 条
  assert_eq(errors.length(), 3)
}

///|
test "check a: created vlans and default vlan 1 are fine" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port default vlan 10
      #|interface GigabitEthernet0/0/2
      #| port link-type access
      #| port default vlan 1
      #|
    ),
  )
  assert_eq(errors.length(), 0)
}

///|
test "check b: configured interface still shutdown" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| shutdown
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 4)
  assert_true(errors[0].fix.contains("undo shutdown"))
}

///|
test "check b: undo shutdown clears it, unconfigured shutdown is fine" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| shutdown
      #| undo shutdown
      #|interface GigabitEthernet0/0/9
      #| shutdown
      #|
    ),
  )
  assert_eq(errors.length(), 0)
}

///|
test "check c: duplicate ip on two interfaces" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 10.0.0.1 24
      #|interface GigabitEthernet0/0/1
      #| ip address 10.0.0.1 255.255.255.0
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 4)
  assert_true(errors[0].message.contains("10.0.0.1"))
}

///|
test "check c: different ips in different subnets are fine" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 10.0.0.1 24
      #|interface GigabitEthernet0/0/1
      #| ip address 10.0.1.1 24
      #|
    ),
  )
  assert_eq(errors.length(), 0)
}

///|
test "check d: overlapping subnets on one device" {
  let errors = errors_of(
    (
      #|vlan batch 10 20
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #|interface Vlanif20
      #| ip address 192.168.10.2 24
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("网段重叠"))
}

///|
test "check d: network and broadcast address cannot be interface ip" {
  let net_errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 192.168.10.0 24
      #|
    ),
  )
  assert_eq(net_errors.length(), 1)
  assert_true(net_errors[0].message.contains("网络地址"))
  let bcast_errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 192.168.10.255/24
      #|
    ),
  )
  assert_eq(bcast_errors.length(), 1)
  assert_true(bcast_errors[0].message.contains("广播地址"))
}

///|
test "check d: bad mask and bad ip are reported" {
  let mask_errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 192.168.10.1 255.0.255.0
      #|
    ),
  )
  assert_eq(mask_errors.length(), 1)
  assert_true(mask_errors[0].message.contains("掩码"))
  let ip_errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 192.168.10.999 24
      #|
    ),
  )
  assert_eq(ip_errors.length(), 1)
}

///|
test "check d: /31 point-to-point link is not flagged" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 10.0.0.0 31
      #|
    ),
  )
  assert_eq(errors.length(), 0)
}

///|
test "check e: trunk without allow-pass warns" {
  let warnings = warnings_of(
    (
      #|vlan batch 10
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port default vlan 10
      #|interface GigabitEthernet0/0/24
      #| port link-type trunk
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].fix.contains("port trunk allow-pass vlan 10"))
}

///|
test "check e: trunk allowing only vlan 1 warns, proper trunk is fine" {
  let warnings = warnings_of(
    (
      #|interface GigabitEthernet0/0/24
      #| port link-type trunk
      #| port trunk allow-pass vlan 1
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
  let ok_warnings = warnings_of(
    (
      #|vlan batch 10 20
      #|interface GigabitEthernet0/0/24
      #| port link-type trunk
      #| port trunk allow-pass vlan 10 20
      #|
    ),
  )
  assert_eq(ok_warnings.length(), 0)
  let all_warnings = warnings_of(
    (
      #|interface GigabitEthernet0/0/24
      #| port link-type trunk
      #| port trunk allow-pass vlan all
      #|
    ),
  )
  assert_eq(all_warnings.length(), 0)
}

///|
test "clean config passes and report says so" {
  let text =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/1
    #| port link-type access
    #| port default vlan 10
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10 20
    #|interface Vlanif10
    #| ip address 192.168.10.1 255.255.255.0
    #|interface Vlanif20
    #| ip address 192.168.20.1 24
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
  assert_true(@vrp-lab-doctor.report(text).contains("体检通过"))
}

///|
test "diagnostics are sorted by line number" {
  let diagnostics = @vrp-lab-doctor.check_config(
    @vrp-lab-doctor.example_config(),
  )
  assert_true(diagnostics.length() >= 4)
  for i in 1..<diagnostics.length() {
    assert_true(diagnostics[i - 1].line <= diagnostics[i].line)
  }
  let text = @vrp-lab-doctor.example_report()
  assert_true(text.contains("VLAN 30"))
  assert_true(text.contains("undo shutdown"))
  assert_true(text.contains("网段重叠"))
}

///|
test "ospf: network covering an interface ip passes" {
  let text =
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 255.255.255.0
    #|#
    #|ospf 1 router-id 1.1.1.1
    #| area 0.0.0.0
    #|  network 192.168.10.0 0.0.0.255
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "ospf: network with no interface ip is an error" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 255.255.255.0
      #|#
      #|ospf 1
      #| area 0.0.0.0
      #|  network 192.168.99.0 0.0.0.255
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("OSPF"))
}

///|
test "ospf: multiple areas warn, interface area mismatch warns" {
  let warnings = warnings_of(
    (
      #|vlan batch 10 20
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #|interface Vlanif20
      #| ip address 192.168.20.1 24
      #| ospf enable 1 area 0.0.0.9
      #|#
      #|ospf 1 router-id 1.1.1.1
      #| area 0.0.0.0
      #|  network 192.168.10.0 0.0.0.255
      #| area 0.0.0.1
      #|  network 192.168.20.0 0.0.0.255
      #|
    ),
  )
  assert_eq(warnings.length(), 2)
}

///|
test "static route: reachable nexthop to remote network passes" {
  let text =
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #|#
    #|ip route-static 192.168.30.0 255.255.255.0 192.168.10.2
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "static route: nexthop outside connected subnets is an error" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #|#
      #|ip route-static 192.168.30.0 24 10.0.0.2
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("下一跳"))
}

///|
test "static route: destination overlapping connected subnet warns" {
  let warnings = warnings_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #|#
      #|ip route-static 192.168.10.0/24 192.168.10.2
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
}

///|
test "examples: correct config shape passes, typical errors are caught" {
  let correct =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10 20
    #|interface Vlanif10
    #| ip address 192.168.10.1 255.255.255.0
    #|interface Vlanif20
    #| ip address 192.168.20.1 24
    #|ospf 1 router-id 1.1.1.1
    #| area 0.0.0.0
    #|  network 192.168.10.0 0.0.0.255
    #|ip route-static 192.168.30.0 255.255.255.0 192.168.10.2
    #|
  assert_eq(@vrp-lab-doctor.check_config(correct).length(), 0)
  let errors = errors_of(
    (
      #|vlan batch 10 20
      #|interface GigabitEthernet0/0/2
      #| port link-type access
      #| port default vlan 30
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| shutdown
      #|interface Vlanif20
      #| ip address 192.168.10.2 24
      #|
    ),
  )
  assert_eq(errors.length(), 3)
}

///|
test "report_json: counts, fields and escaping" {
  let json = @vrp-lab-doctor.report_json(
    (
      #|vlan batch 10
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port default vlan 30
      #|
    ),
  )
  assert_true(json.contains("\"errors\":1"))
  assert_true(json.contains("\"warnings\":0"))
  assert_true(json.contains("\"line\":4"))
  assert_true(json.contains("\"severity\":\"error\""))
  assert_true(json.contains("VLAN 30"))
  let clean = @vrp-lab-doctor.report_json("vlan batch 10\n")
  assert_eq(clean, "{\"errors\":0,\"warnings\":0,\"diagnostics\":[]}")
}

///|
test "acl: defined acl referenced by traffic-filter passes" {
  let text =
    #|acl number 2000
    #| rule 5 deny source 192.168.10.5 0
    #|#
    #|interface GigabitEthernet0/0/1
    #| traffic-filter inbound acl 2000
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "acl: traffic-filter referencing undefined acl is an error" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/1
      #| traffic-filter inbound acl 3000
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("ACL 3000"))
}

///|
test "dhcp: pool matching vlanif with gateway passes" {
  let text =
    #|dhcp enable
    #|#
    #|ip pool vlan10
    #| network 192.168.10.0 mask 255.255.255.0
    #| gateway-list 192.168.10.1
    #|#
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #| dhcp select global
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "dhcp: select global without any pool is an error" {
  let errors = errors_of(
    (
      #|dhcp enable
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select global
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("ip pool"))
}

///|
test "dhcp: gateway outside pool and pool subnet mismatch" {
  let diags = @vrp-lab-doctor.check_config(
    (
      #|dhcp enable
      #|ip pool wrong
      #| network 192.168.99.0 mask 24
      #| gateway-list 192.168.10.1
      #|#
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #|
    ),
  )
  assert_eq(diags.length(), 2)
}

///|
test "eth-trunk: two members and ip on trunk passes" {
  let text =
    #|interface Eth-Trunk1
    #| description To-SW2
    #| ip address 10.0.0.1 30
    #|interface GigabitEthernet0/0/1
    #| eth-trunk 1
    #|interface GigabitEthernet0/0/2
    #| eth-trunk 1
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "eth-trunk: single member and member ip warn" {
  let warnings = warnings_of(
    (
      #|interface Eth-Trunk1
      #| trunkport GigabitEthernet0/0/9
      #|interface GigabitEthernet0/0/1
      #| eth-trunk 2
      #| ip address 10.0.0.1 30
      #|
    ),
  )
  // Eth-Trunk1 单成员 + 成员口不存在 + 成员口配 IP = 3 条提醒
  assert_eq(warnings.length(), 3)
}

///|
test "description: meaningless or duplicated description warns" {
  let warnings = warnings_of(
    (
      #|interface GigabitEthernet0/0/1
      #| description GigabitEthernet0/0/1
      #|interface GigabitEthernet0/0/2
      #| description To-SW2
      #|interface GigabitEthernet0/0/3
      #| description To-SW2
      #|
    ),
  )
  assert_eq(warnings.length(), 2)
}

///|
test "bgp: ebgp peer on connected subnet and announced network passes" {
  let text =
    #|interface GigabitEthernet0/0/0
    #| ip address 10.0.0.1 30
    #|#
    #|bgp 65001
    #| peer 10.0.0.2 as-number 65002
    #| network 10.0.0.0 255.255.255.252
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "bgp: peer without as-number is an error" {
  let errors = errors_of(
    (
      #|bgp 65001
      #| peer 10.0.0.2
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("as-number"))
}

///|
test "bgp: ebgp peer not connected is an error, multihop clears it" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 10.0.0.1 30
      #|bgp 65001
      #| peer 10.0.0.9 as-number 65002
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  let ok =
    #|interface GigabitEthernet0/0/0
    #| ip address 10.0.0.1 30
    #|bgp 65001
    #| peer 10.0.0.9 as-number 65002
    #| peer 10.0.0.9 ebgp-max-hop 2
    #|
  assert_eq(@vrp-lab-doctor.check_config(ok).length(), 0)
}

///|
test "bgp: announced network missing from routing table warns" {
  let warnings = warnings_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 10.0.0.1 30
      #|bgp 65001
      #| peer 10.0.0.2 as-number 65002
      #| network 192.168.99.0 24
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].message.contains("宣告"))
}

///|
test "vrrp: virtual ip in subnet with valid priority passes" {
  let text =
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.2 24
    #| vrrp vrid 1 virtual-ip 192.168.10.254
    #| vrrp vrid 1 priority 120
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "vrrp: virtual ip outside interface subnet is an error" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.2 24
      #| vrrp vrid 1 virtual-ip 192.168.99.254
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("同一网段"))
}

///|
test "vrrp: virtual ip equals real ip and bad priority are errors" {
  let errors = errors_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.2 24
      #| vrrp vrid 1 virtual-ip 192.168.10.2
      #| vrrp vrid 1 priority 255
      #|
    ),
  )
  assert_eq(errors.length(), 2)
}

///|
test "stp: root priority must be multiple of 4096" {
  let ok =
    #|stp mode rstp
    #|stp priority 4096
    #|
  assert_eq(@vrp-lab-doctor.check_config(ok).length(), 0)
  let errors = errors_of(
    (
      #|stp priority 1000
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("4096"))
}

///|
test "stp: instance and port priority steps" {
  let errors = errors_of(
    (
      #|stp instance 1 priority 8192
      #|interface GigabitEthernet0/0/1
      #| stp port priority 20
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("16"))
}

///|
test "nat: pool plus acl plus outbound on wan interface passes" {
  let text =
    #|acl number 2000
    #| rule 5 permit source 192.168.10.0 0.0.0.255
    #|#
    #|nat address-group 1 202.1.1.10 202.1.1.20
    #|#
    #|interface GigabitEthernet0/0/0
    #| ip address 202.1.1.1 24
    #| nat outbound 2000 address-group 1
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "nat: reversed pool range is an error" {
  let errors = errors_of(
    (
      #|nat address-group 1 202.1.1.20 202.1.1.10
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("写反"))
}

///|
test "nat: outbound referencing undefined acl and group are errors" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/0
      #| ip address 202.1.1.1 24
      #| nat outbound 2000 address-group 9
      #|
    ),
  )
  assert_eq(errors.length(), 2)
}

///|
test "nat: pool containing interface ip warns" {
  let warnings = warnings_of(
    (
      #|nat address-group 1 202.1.1.1 202.1.1.20
      #|interface GigabitEthernet0/0/0
      #| ip address 202.1.1.1 24
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
}

///|
test "topology: matching switches pass" {
  let a =
    #|vlan batch 10 20
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #|
  let b =
    #|vlan batch 10 20
    #|interface Vlanif10
    #| ip address 192.168.10.2 24
    #|
  assert_eq(@vrp-lab-doctor.check_topology(a, b).length(), 0)
  assert_true(@vrp-lab-doctor.topology_report(a, b).contains("对比通过"))
}

///|
test "topology: vlan asymmetry and gateway subnet mismatch" {
  let a =
    #|vlan batch 10 20
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #|
  let b =
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.99.1 24
    #|
  let diags = @vrp-lab-doctor.check_topology(a, b)
  assert_eq(diags.length(), 2)
}

///|
test "topology: duplicate ip across devices is an error" {
  let a =
    #|interface GigabitEthernet0/0/0
    #| ip address 10.0.0.1 30
    #|
  let b =
    #|interface GigabitEthernet0/0/0
    #| ip address 10.0.0.1 30
    #|
  let diags = @vrp-lab-doctor.check_topology(a, b)
  assert_eq(diags.length(), 1)
  assert_true(diags[0].severity == Error)
}

///|
test "link pair: symmetric trunk passes" {
  let a =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10 20
    #|
  let b =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10 20
    #|
  assert_eq(
    @vrp-lab-doctor.check_link_pair(
      a, "GigabitEthernet0/0/24", b, "GigabitEthernet0/0/24",
    ).length(),
    0,
  )
}

///|
test "link pair: asymmetric trunk allow-pass is an error" {
  let a =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10 20
    #|
  let b =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10
    #|
  let diags = @vrp-lab-doctor.check_link_pair(
    a, "GigabitEthernet0/0/24", b, "GigabitEthernet0/0/24",
  )
  assert_eq(diags.length(), 1)
  assert_true(diags[0].message.contains("不对称"))
}

///|
test "link pair: access/trunk mismatch and different subnets" {
  let a =
    #|vlan batch 10
    #|interface GigabitEthernet0/0/1
    #| port link-type access
    #| port default vlan 10
    #|interface GigabitEthernet0/0/0
    #| ip address 10.0.0.1 30
    #|
  let b =
    #|vlan batch 10
    #|interface GigabitEthernet0/0/1
    #| port link-type trunk
    #| port trunk allow-pass vlan 10
    #|interface GigabitEthernet0/0/0
    #| ip address 10.0.0.5 30
    #|
  assert_eq(
    @vrp-lab-doctor.check_link_pair(
      a, "GigabitEthernet0/0/1", b, "GigabitEthernet0/0/1",
    ).length(),
    1,
  )
  let diags = @vrp-lab-doctor.check_link_pair(
    a, "GigabitEthernet0/0/0", b, "GigabitEthernet0/0/0",
  )
  assert_eq(diags.length(), 1)
  assert_true(diags[0].message.contains("同一网段"))
}

///|
test "intent: config matching lab requirements passes" {
  let config =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/1
    #| port link-type access
    #| port default vlan 10
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10 20
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #|interface Vlanif20
    #| ip address 192.168.20.1 24
    #|
  let intent =
    #|vlan 10 20
    #|gateway 10 192.168.10.1/24
    #|gateway 20 192.168.20.1/24
    #|subnet 192.168.20.0/24
    #|trunk-allow 10 20
    #|access GigabitEthernet0/0/1 vlan 10
    #|
  assert_eq(
    @vrp-lab-doctor.check_intent(config, @vrp-lab-doctor.parse_intent(intent)).length(),
    0,
  )
  assert_true(
    @vrp-lab-doctor.intent_report(config, intent).contains("全部对上"),
  )
}

///|
test "intent: missing vlan and wrong gateway are reported" {
  let config =
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.9 24
    #|
  let intent =
    #|vlan 10 20
    #|gateway 10 192.168.10.1/24
    #|gateway 20 192.168.20.1/24
    #|
  let diags = @vrp-lab-doctor.check_intent(
    config,
    @vrp-lab-doctor.parse_intent(intent),
  )
  // VLAN20 没建 + 网关10 配错 + Vlanif20 不存在 = 3
  assert_eq(diags.length(), 3)
}

///|
test "intent: trunk allow and access assignment mismatch" {
  let config =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/1
    #| port link-type access
    #| port default vlan 20
    #|interface GigabitEthernet0/0/24
    #| port link-type trunk
    #| port trunk allow-pass vlan 10
    #|
  let intent =
    #|trunk-allow 10 20
    #|access GigabitEthernet0/0/1 vlan 10
    #|
  let diags = @vrp-lab-doctor.check_intent(
    config,
    @vrp-lab-doctor.parse_intent(intent),
  )
  assert_eq(diags.length(), 2)
}

///|
test "cli helpers: exit code, colored report, version, usage" {
  assert_eq(@vrp-lab-doctor.exit_code_of("vlan batch 10\n"), 0)
  assert_eq(@vrp-lab-doctor.exit_code_of(@vrp-lab-doctor.example_config()), 1)
  // 只有提醒时退出码为 0
  assert_eq(
    @vrp-lab-doctor.exit_code_of(
      "interface GigabitEthernet0/0/24\n port link-type trunk\n",
    ),
    0,
  )
  let colored = @vrp-lab-doctor.report_colored(@vrp-lab-doctor.example_config())
  assert_true(colored.contains("\u{1b}[31m"))
  assert_true(colored.contains("【错误】"))
  assert_true(
    @vrp-lab-doctor.report_colored("vlan batch 10\n").contains("体检通过"),
  )
  assert_eq(@vrp-lab-doctor.version(), "0.7.0")
  assert_true(@vrp-lab-doctor.cli_usage().contains("--demo"))
}

///|
test "robustness: empty and whitespace input does not crash" {
  assert_eq(@vrp-lab-doctor.check_config("").length(), 0)
  assert_eq(@vrp-lab-doctor.check_config("   \n\t\n  ").length(), 0)
  assert_true(@vrp-lab-doctor.report("").contains("体检通过"))
  assert_eq(
    @vrp-lab-doctor.report_json(""),
    "{\"errors\":0,\"warnings\":0,\"diagnostics\":[]}",
  )
}

///|
test "robustness: garbage and truncated commands do not crash" {
  let text =
    #|!!! @@@ ###
    #|interface
    #|vlan batch
    #|vlan batch abc to xyz 99999 -5
    #|interface GigabitEthernet0/0/1
    #| port default vlan
    #| ip address
    #| ip address 1.2.3
    #| ip address 999.999.999.999 999
    #|bgp
    #| peer
    #| peer not-an-ip as-number xyz
    #|ospf
    #| network
    #|nat address-group
    #|stp priority abc
    #|
  let diags = @vrp-lab-doctor.check_config(text)
  // 只要求不崩溃且能出报告/JSON
  assert_true(@vrp-lab-doctor.report(text).length() > 0)
  assert_true(@vrp-lab-doctor.report_json(text).contains("diagnostics"))
  assert_true(diags.length() >= 0)
}

///|
test "robustness: huge vlan range is capped, not exploded" {
  let config = @vrp-lab-doctor.parse_config("vlan batch 1 to 99999\n")
  assert_true(config.vlans.length() <= 4094)
  let config2 = @vrp-lab-doctor.parse_config("vlan batch 4000 to 10\n")
  assert_true(config2.vlans.length() <= 2)
}

///|
test "robustness: CRLF line endings and tabs parse fine" {
  let text = "vlan batch 10\r\ninterface Vlanif10\r\n\tip address 192.168.10.1 24\r\n"
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "robustness: repeated interface blocks merge, last shutdown wins" {
  let text =
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #| shutdown
    #|#
    #|interface Vlanif10
    #| undo shutdown
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
  let config = @vrp-lab-doctor.parse_config(text)
  assert_eq(config.interfaces.length(), 1)
}

///|
test "robustness: chinese comments and unknown vendor lines are skipped" {
  let text =
    #|# 这是注释，学生自己写的备注
    #|sysname 实验室SW1
    #|undo info-center enable
    #|vlan batch 10
    #|interface Vlanif10
    #| description 教学楼三层网关
    #| ip address 192.168.10.1 24
    #| some-unknown-command foo bar baz
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "robustness: intent and topology with garbage do not crash" {
  assert_eq(
    @vrp-lab-doctor.check_intent(
      "garbage!!!",
      @vrp-lab-doctor.parse_intent("???\nvlan abc\ngateway x y\n"),
    ).length(),
    0,
  )
  assert_true(@vrp-lab-doctor.check_topology("", "").length() == 0)
  assert_eq(@vrp-lab-doctor.check_link_pair("", "X", "", "Y").length(), 2)
}

///|
test "robustness: very long single line does not crash" {
  let builder = StringBuilder()
  for _ in 0..<5000 {
    builder.write_string("word ")
  }
  let text = builder.to_string()
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check o: subinterface with ip but no dot1q termination" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/1.10
      #| ip address 192.168.10.1 24
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 2)
  assert_true(errors[0].message.contains("dot1q termination vid"))
  assert_true(errors[0].fix.contains("dot1q termination vid 10"))
}

///|
test "check o: correct router-on-a-stick subinterfaces pass" {
  let text =
    #|interface GigabitEthernet0/0/1.10
    #| dot1q termination vid 10
    #| ip address 192.168.10.1 24
    #| arp broadcast enable
    #|#
    #|interface GigabitEthernet0/0/1.20
    #| dot1q termination vid 20
    #| ip address 192.168.20.1 24
    #| arp broadcast enable
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check o: two subinterfaces terminating the same vid" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/1.10
      #| dot1q termination vid 10
      #| ip address 192.168.10.1 24
      #| arp broadcast enable
      #|interface GigabitEthernet0/0/1.20
      #| dot1q termination vid 10
      #| ip address 192.168.20.1 24
      #| arp broadcast enable
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 6)
  assert_true(errors[0].message.contains("都终结 VLAN 10"))
}

///|
test "check o: vid mismatch with subinterface id warns, missing arp warns" {
  let warnings = warnings_of(
    (
      #|interface GigabitEthernet0/0/1.10
      #| dot1q termination vid 20
      #| ip address 192.168.20.1 24
      #|
    ),
  )
  assert_eq(warnings.length(), 2)
  assert_true(warnings[0].message.contains("不一致"))
  assert_true(warnings[1].fix.contains("arp broadcast enable"))
}

///|
test "check o: vid out of range is an error" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/1.10
      #| dot1q termination vid 5000
      #| ip address 192.168.10.1 24
      #| arp broadcast enable
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("超出 VLAN 范围"))
}

///|
test "check p: snmp default community and telnet warn" {
  let warnings = warnings_of(
    (
      #|snmp-agent community read public
      #|snmp-agent community write private
      #|telnet server enable
      #|
    ),
  )
  assert_eq(warnings.length(), 3)
  assert_true(warnings[0].message.contains("SNMP"))
  assert_true(warnings[2].fix.contains("stelnet server enable"))
}

///|
test "check p: custom community and undo telnet pass" {
  let text =
    #|snmp-agent community read not-the-default
    #|telnet server enable
    #|undo telnet server enable
    #|rsa local-key-pair create
    #|stelnet server enable
    #|ssh user labadmin authentication-type password
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check p: vty authentication-mode none is an error" {
  let errors = errors_of(
    (
      #|user-interface vty 0 4
      #| authentication-mode none
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 2)
  assert_true(errors[0].fix.contains("authentication-mode aaa"))
}

///|
test "check p: vty aaa without any local-user locks you out" {
  let errors = errors_of(
    (
      #|user-interface vty 0 4
      #| authentication-mode aaa
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("local-user"))
}

///|
test "check p: vty aaa with local-user passes, console none not reported" {
  let text =
    #|aaa
    #| local-user labadmin privilege level 15
    #| local-user labadmin service-type ssh
    #|#
    #|user-interface con 0
    #| authentication-mode none
    #|#
    #|user-interface vty 0 4
    #| authentication-mode aaa
    #| protocol inbound ssh
    #|rsa local-key-pair create
    #|stelnet server enable
    #|ssh user labadmin authentication-type password
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check q: mtu out of range is an error" {
  let errors = errors_of(
    (
      #|interface GigabitEthernet0/0/1
      #| mtu 15000
      #| ip address 10.0.0.1 30
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 2)
  assert_true(errors[0].fix.contains("mtu 1500"))
}

///|
test "check q: tiny mtu warns but pppoe 1492 passes" {
  let warnings = warnings_of(
    (
      #|interface GigabitEthernet0/0/1
      #| mtu 200
      #| ip address 10.0.0.1 30
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
  let ok =
    #|interface Dialer1
    #| mtu 1492
    #| tcp adjust-mss 1452
    #| ip address 10.0.0.1 30
    #|
  assert_eq(@vrp-lab-doctor.check_config(ok).length(), 0)
}

///|
test "check q: tcp adjust-mss larger than mtu minus header warns" {
  let warnings = warnings_of(
    (
      #|interface GigabitEthernet0/0/1
      #| mtu 1400
      #| tcp adjust-mss 1460
      #| ip address 10.0.0.1 30
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].fix.contains("1360"))
}

///|
test "check q: jumbo mtu 9000 with matching mss passes" {
  let text =
    #|interface GigabitEthernet0/0/1
    #| mtu 9000
    #| tcp adjust-mss 8960
    #| ip address 10.0.0.1 30
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check r: correct dhcp relay passes" {
  let text =
    #|dhcp enable
    #|#
    #|vlan batch 10
    #|#
    #|interface Vlanif10
    #| ip address 192.168.10.1 255.255.255.0
    #| dhcp select relay
    #| dhcp relay server-ip 192.168.100.10
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check r: select relay without any server-ip is an error" {
  let errors = errors_of(
    (
      #|dhcp enable
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select relay
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 5)
  assert_true(errors[0].fix.contains("dhcp relay server-ip"))
}

///|
test "check r: server-ip that is not a valid ipv4 is an error" {
  let errors = errors_of(
    (
      #|dhcp enable
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select relay
      #| dhcp relay server-ip 192.168.100.300
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 6)
  assert_true(errors[0].message.contains("不是合法的 IPv4"))
}

///|
test "check r: broadcast, multicast and 0.0.0.0 server-ip are errors" {
  let errors = errors_of(
    (
      #|dhcp enable
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select relay
      #| dhcp relay server-ip 255.255.255.255
      #| dhcp relay server-ip 224.0.0.1
      #| dhcp relay server-ip 0.0.0.0
      #|
    ),
  )
  assert_eq(errors.length(), 3)
}

///|
test "check r: server-ip inside own subnet warns" {
  let text =
    #|dhcp enable
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #| dhcp select relay
    #| dhcp relay server-ip 192.168.10.10
    #|
  assert_eq(errors_of(text).length(), 0)
  let warnings = warnings_of(text)
  assert_eq(warnings.length(), 1)
  assert_eq(warnings[0].line, 6)
  assert_true(warnings[0].message.contains("本接口网段"))
}

///|
test "check r: server-ip without select relay warns" {
  let text =
    #|dhcp enable
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #| dhcp relay server-ip 192.168.100.10
    #|
  assert_eq(errors_of(text).length(), 0)
  let warnings = warnings_of(text)
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].fix.contains("dhcp select relay"))
}

///|
test "check r: relay without dhcp enable warns" {
  let warnings = warnings_of(
    (
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select relay
      #| dhcp relay server-ip 192.168.100.10
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].fix.contains("dhcp enable"))
}

///|
test "check r: dhcp enable warning is not duplicated with select global" {
  // 同一接口又 global 又 relay 且没 dhcp enable：只报一次
  let warnings = warnings_of(
    (
      #|vlan batch 10
      #|ip pool POOL10
      #| network 192.168.10.0 mask 255.255.255.0
      #| gateway-list 192.168.10.1
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select global
      #| dhcp select relay
      #| dhcp relay server-ip 192.168.100.10
      #|
    ),
  )
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].fix.contains("dhcp enable"))
}

///|
test "check r: multiple servers, only the bad one is reported" {
  let errors = errors_of(
    (
      #|dhcp enable
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select relay
      #| dhcp relay server-ip 192.168.100.10
      #| dhcp relay server-ip 192.168.100.11
      #| dhcp relay server-ip not-an-ip
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 8)
}

///|
test "check r: undo relay commands clear the relay config" {
  let text =
    #|dhcp enable
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #| dhcp select relay
    #| dhcp relay server-ip 192.168.100.10
    #| undo dhcp relay server-ip 192.168.100.10
    #| undo dhcp select relay
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check s: ospf import-route referencing undefined route-policy" {
  let errors = errors_of(
    (
      #|ospf 1
      #| area 0.0.0.0
      #| import-route direct route-policy RP-IN
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 3)
  assert_true(errors[0].message.contains("RP-IN"))
  assert_true(errors[0].fix.contains("route-policy RP-IN permit node 10"))
}

///|
test "check s: filter-policy referencing undefined ip-prefix" {
  let errors = errors_of(
    (
      #|ospf 1
      #| area 0.0.0.0
      #| filter-policy ip-prefix PL-IN import
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 3)
  assert_true(errors[0].fix.contains("ip ip-prefix PL-IN"))
}

///|
test "check s: defined route-policy and ip-prefix pass" {
  let text =
    #|ip ip-prefix PL-IN index 10 permit 192.168.10.0 24
    #|#
    #|route-policy RP-IN permit node 10
    #| if-match ip-prefix PL-IN
    #|#
    #|ospf 1 router-id 1.1.1.1
    #| area 0.0.0.0
    #| import-route direct route-policy RP-IN
    #| filter-policy ip-prefix PL-IN import
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check s: bgp peer referencing undefined route-policy" {
  let errors = errors_of(
    (
      #|bgp 65001
      #| peer 10.0.0.2 as-number 65001
      #| peer 10.0.0.2 route-policy RP-OUT export
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 3)
  assert_true(errors[0].message.contains("RP-OUT"))
}

///|
test "check s: if-match referencing undefined ip-prefix" {
  let errors = errors_of(
    (
      #|route-policy RP-IN permit node 10
      #| if-match ip-prefix PL-MISSING
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 2)
  assert_true(errors[0].message.contains("PL-MISSING"))
}

///|
test "check s: route-policy without any node warns" {
  let text =
    #|route-policy RP-EMPTY
    #|#
    #|ospf 1 router-id 1.1.1.1
    #| import-route direct route-policy RP-EMPTY
    #|
  assert_eq(errors_of(text).length(), 0)
  let warnings = warnings_of(text)
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].message.contains("node"))
}

///|
test "check s: ip-prefix defined but never referenced warns" {
  let text =
    #|ip ip-prefix PL-UNUSED index 10 permit 10.0.0.0 8
    #|
  assert_eq(errors_of(text).length(), 0)
  let warnings = warnings_of(text)
  assert_eq(warnings.length(), 1)
  assert_true(warnings[0].message.contains("PL-UNUSED"))
}

///|
test "check s: definition after interface block and forward reference pass" {
  // 引用在前、定义在后；route-policy 顶格出现不被接口块吞掉
  let text =
    #|interface GigabitEthernet0/0/1
    #| ip address 10.0.0.1 24
    #|ospf 1 router-id 1.1.1.1
    #| import-route direct route-policy RP-LATE
    #|#
    #|route-policy RP-LATE permit node 10
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check s: description, display and undo lines are not references" {
  let text =
    #|interface GigabitEthernet0/0/1
    #| description route-policy RP-X uplink
    #| ip address 10.0.0.1 24
    #|display route-policy RP-Y
    #|undo route-policy RP-Z
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "topology_json: shape, counts and clean pair" {
  let json = @vrp-lab-doctor.topology_json(
    "vlan batch 10 20\n", "vlan batch 10\n",
  )
  assert_true(json.contains("\"errors\":0"))
  assert_true(json.contains("\"warnings\":1"))
  assert_true(json.contains("\"diagnostics\":["))
  assert_true(json.contains("\"severity\":\"warning\""))
  assert_true(json.contains("VLAN 20"))
  let clean = @vrp-lab-doctor.topology_json(
    "vlan batch 10\n", "vlan batch 10\n",
  )
  assert_eq(clean, "{\"errors\":0,\"warnings\":0,\"diagnostics\":[]}")
}

///|
test "intent_json: shape, counts and clean match" {
  let config =
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #|
  let clean = @vrp-lab-doctor.intent_json(
    config, "vlan 10\ngateway 10 192.168.10.1/24",
  )
  assert_eq(clean, "{\"errors\":0,\"warnings\":0,\"diagnostics\":[]}")
  let json = @vrp-lab-doctor.intent_json(
    config, "vlan 10\ngateway 10 192.168.10.254/24",
  )
  assert_true(json.contains("\"errors\":1"))
  assert_true(json.contains("\"warnings\":0"))
  assert_true(json.contains("\"severity\":\"error\""))
  assert_true(json.contains("192.168.10.254"))
}

///|
test "version is 0.7.0" {
  assert_eq(@vrp-lab-doctor.version(), "0.7.0")
}

///|
test "check t: interface snooping without global enable is error" {
  let text =
    #|interface GigabitEthernet0/0/1
    #| port link-type access
    #| dhcp snooping enable
    #|
  assert_eq(errors_of(text).length(), 1)
  assert_true(errors_of(text)[0].message.contains("全局"))
}

///|
test "check t: global snooping without trust port warns, with trust clean" {
  let no_trust =
    #|dhcp snooping enable
    #|interface GigabitEthernet0/0/1
    #| dhcp snooping enable
    #|
  assert_eq(warnings_of(no_trust).length(), 1)
  let clean =
    #|dhcp snooping enable
    #|interface GigabitEthernet0/0/1
    #| dhcp snooping enable
    #|interface GigabitEthernet0/0/24
    #| dhcp snooping trust
    #|
  assert_eq(@vrp-lab-doctor.check_config(clean).length(), 0)
}

///|
test "check t: port-security max-mac and sticky without enable warn" {
  let text =
    #|interface GigabitEthernet0/0/1
    #| port-security max-mac-num 2
    #| port-security mac-address sticky
    #|
  assert_eq(warnings_of(text).length(), 2)
  let clean =
    #|interface GigabitEthernet0/0/1
    #| port-security enable
    #| port-security max-mac-num 2
    #| port-security mac-address sticky
    #|
  assert_eq(@vrp-lab-doctor.check_config(clean).length(), 0)
}

///|
test "check t: port-security max-mac-num zero is error" {
  let text =
    #|interface GigabitEthernet0/0/1
    #| port-security enable
    #| port-security max-mac-num 0
    #|
  assert_eq(errors_of(text).length(), 1)
}

///|
test "check u: vty ssh only without stelnet server is error" {
  let text =
    #|user-interface vty 0 4
    #| authentication-mode aaa
    #| protocol inbound ssh
    #|aaa
    #| local-user labadmin password cipher labpass
    #| local-user labadmin service-type ssh
    #|
  assert_eq(errors_of(text).length(), 1)
  assert_true(errors_of(text)[0].message.contains("stelnet"))
}

///|
test "check u: complete ssh login config is clean" {
  let text =
    #|rsa local-key-pair create
    #|stelnet server enable
    #|ssh user labadmin authentication-type password
    #|user-interface vty 0 4
    #| authentication-mode aaa
    #| protocol inbound ssh
    #|aaa
    #| local-user labadmin password cipher labpass
    #| local-user labadmin service-type ssh
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check u: stelnet without ssh user and rsa key warns twice" {
  let text = "stelnet server enable\n"
  assert_eq(warnings_of(text).length(), 2)
}

///|
test "robustness: empty, comments only and garbage do not crash" {
  assert_eq(@vrp-lab-doctor.check_config("").length(), 0)
  assert_eq(
    @vrp-lab-doctor.check_config("#\n# 只有注释\nreturn\n").length(),
    0,
  )
  let garbage = "!!!@@@###\n这不是配置 abc def\ninterface\nip address\nvlan batch\n\u{0}\u{1} binary-ish\n"
  let _ = @vrp-lab-doctor.check_config(garbage)
  assert_true(@vrp-lab-doctor.report(garbage).contains("体检报告"))
  assert_true(@vrp-lab-doctor.report("").contains("体检通过"))
}

///|
test "robustness: truncated and mutated configs never crash" {
  // 确定性伪随机截断/改字符，模拟学生贴一半、贴乱码
  let base = @vrp-lab-doctor.example_config()
  let chars : Array[Char] = []
  for c in base {
    chars.push(c)
  }
  let mut seed = 12345
  for _round in 0..<60 {
    seed = (seed * 1103515245 + 12345) % 1000003
    let cut = seed % (chars.length() + 1)
    let out = StringBuilder()
    for i in 0..<cut {
      if i % 37 == 13 {
        out.write_char('X')
      } else {
        out.write_char(chars[i])
      }
    }
    let _ = @vrp-lab-doctor.check_config(out.to_string())
    let _ = @vrp-lab-doctor.report_json(out.to_string())
  }
}

///|
test "robustness: overlong line and many blank lines" {
  let out = StringBuilder()
  for _i in 0..<20000 {
    out.write_char('a')
  }
  out.write_string("\n")
  for _i in 0..<3000 {
    out.write_string("\n")
  }
  out.write_string("vlan batch 10\n")
  assert_eq(@vrp-lab-doctor.check_config(out.to_string()).length(), 0)
}

///|
test "performance shape: 5000-line config completes with right result" {
  let out = StringBuilder()
  out.write_string("vlan batch 10\n")
  for i in 0..<1250 {
    out.write_string("interface GigabitEthernet0/0/\{i % 48 + 1}\n")
    out.write_string(" port link-type access\n")
    out.write_string(" port default vlan 10\n")
    out.write_string("#\n")
  }
  // 1 + 1250*4 = 5001 行；接口名重复聚合，配置本身无错
  assert_eq(@vrp-lab-doctor.check_config(out.to_string()).length(), 0)
  assert_eq(@vrp-lab-doctor.exit_code_of(out.to_string()), 0)
}

///|
test "check v: access port with trunk allow-pass and pvid is an error" {
  let errors = errors_of(
    (
      #|vlan batch 10 20
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port trunk allow-pass vlan 10 20
      #|interface GigabitEthernet0/0/2
      #| port link-type access
      #| port trunk pvid vlan 10
      #|
    ),
  )
  assert_eq(errors.length(), 2)
  assert_eq(errors[0].line, 4)
  assert_true(errors[0].message.contains("access"))
  assert_true(errors[0].fix.contains("port default vlan 10"))
  assert_eq(errors[1].line, 7)
  assert_true(errors[1].message.contains("pvid"))
}

///|
test "check v: trunk port with port default vlan is an error" {
  let errors = errors_of(
    (
      #|vlan batch 10 20
      #|interface GigabitEthernet0/0/24
      #| port link-type trunk
      #| port trunk allow-pass vlan 10 20
      #| port default vlan 10
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 5)
  assert_true(errors[0].message.contains("trunk"))
  assert_true(errors[0].fix.contains("port trunk allow-pass vlan 10"))
}

///|
test "check v: hybrid port and missing link-type are not flagged" {
  let hybrid =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/1
    #| port link-type hybrid
    #| port hybrid tagged vlan 10 20
    #| port hybrid pvid vlan 10
    #|
  assert_eq(@vrp-lab-doctor.check_config(hybrid).length(), 0)
  // 没写 link-type 不猜模式：allow-pass 和 default vlan 都不报矛盾
  let no_link_type =
    #|vlan batch 10 20
    #|interface GigabitEthernet0/0/1
    #| port trunk allow-pass vlan 10 20
    #|interface GigabitEthernet0/0/2
    #| port default vlan 10
    #|
  assert_eq(@vrp-lab-doctor.check_config(no_link_type).length(), 0)
}

///|
test "check w: acl wildcard written as subnet mask is an error" {
  let errors = errors_of(
    (
      #|acl number 2000
      #| rule 5 permit source 192.168.10.0 255.255.255.0
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 2)
  assert_true(errors[0].message.contains("通配符"))
  assert_true(errors[0].fix.contains("source 192.168.10.0 0.0.0.255"))
}

///|
test "check w: advanced acl destination mask is an error with network addr" {
  let errors = errors_of(
    (
      #|acl number 3000
      #| rule 5 deny ip source 192.168.10.0 0.0.0.255 destination 192.168.20.5 255.255.255.0
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("目的"))
  // 地址写的是主机地址，修复建议顺带给出网段地址
  assert_true(errors[0].fix.contains("destination 192.168.20.0 0.0.0.255"))
}

///|
test "check w: correct wildcard, any and host rule pass" {
  let text =
    #|acl number 3000
    #| rule 5 deny ip source 192.168.10.0 0.0.0.255 destination 192.168.20.0 0.0.0.255
    #| rule 10 permit ip source any destination any
    #| rule 15 permit ip source 192.168.10.5 0 destination 10.0.0.0 0.255.255.255
    #| rule 20 permit ip source 192.168.10.0 255.255.255.255
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}

///|
test "check x: ospf without router-id warns" {
  let text =
    #|ospf 1
    #| area 0.0.0.0
    #|
  let warnings = warnings_of(text)
  assert_eq(warnings.length(), 1)
  assert_eq(warnings[0].line, 1)
  assert_true(warnings[0].message.contains("router-id"))
  assert_true(warnings[0].fix.contains("router-id 1.1.1.1"))
  assert_eq(errors_of(text).length(), 0)
}

///|
test "check x: bad router-id values are errors" {
  let zero = errors_of("ospf 1 router-id 0.0.0.0\n")
  assert_eq(zero.length(), 1)
  assert_true(zero[0].message.contains("0.0.0.0"))
  let multicast =
    #|ospf 1
    #| router-id 224.0.0.1
    #|
  assert_eq(errors_of(multicast).length(), 1)
  assert_eq(warnings_of(multicast).length(), 0)
  let malformed = errors_of("router id 1.1.1\nospf 1\n")
  assert_eq(malformed.length(), 1)
  assert_true(malformed[0].message.contains("格式不对"))
}

///|
test "check x: router-id in process, inline and global all pass" {
  let inline = "ospf 1 router-id 1.1.1.1\n area 0.0.0.0\n"
  assert_eq(@vrp-lab-doctor.check_config(inline).length(), 0)
  let in_view =
    #|ospf 1
    #| router-id 1.1.1.1
    #| area 0.0.0.0
    #|
  assert_eq(@vrp-lab-doctor.check_config(in_view).length(), 0)
  let global =
    #|router id 1.1.1.1
    #|ospf 1
    #| area 0.0.0.0
    #|ospf 2
    #| area 0.0.0.1
    #|
  assert_eq(@vrp-lab-doctor.check_config(global).length(), 0)
}

///|
test "check y: excluded range outside pool subnet is an error" {
  let errors = errors_of(
    (
      #|dhcp enable
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select global
      #|ip pool vlan10
      #| network 192.168.10.0 mask 255.255.255.0
      #| gateway-list 192.168.10.1
      #| excluded-ip-address 192.168.20.1 192.168.20.10
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_eq(errors[0].line, 9)
  assert_true(errors[0].message.contains("不在地址池网段"))
  assert_true(errors[0].fix.contains("excluded-ip-address 192.168.10.1"))
}

///|
test "check y: excluded range reversed is an error" {
  let errors = errors_of(
    (
      #|dhcp enable
      #|vlan batch 10
      #|interface Vlanif10
      #| ip address 192.168.10.1 24
      #| dhcp select global
      #|ip pool vlan10
      #| network 192.168.10.0 mask 255.255.255.0
      #| gateway-list 192.168.10.1
      #| excluded-ip-address 192.168.10.10 192.168.10.1
      #|
    ),
  )
  assert_eq(errors.length(), 1)
  assert_true(errors[0].message.contains("写反"))
  assert_true(
    errors[0].fix.contains("excluded-ip-address 192.168.10.1 192.168.10.10"),
  )
}

///|
test "check y: excluded range inside pool subnet passes" {
  let text =
    #|dhcp enable
    #|vlan batch 10
    #|interface Vlanif10
    #| ip address 192.168.10.1 24
    #| dhcp select global
    #|ip pool vlan10
    #| network 192.168.10.0 mask 255.255.255.0
    #| gateway-list 192.168.10.1
    #| excluded-ip-address 192.168.10.1 192.168.10.10
    #| excluded-ip-address 192.168.10.254
    #|
  assert_eq(@vrp-lab-doctor.check_config(text).length(), 0)
}
