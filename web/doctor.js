function _M0TPC16string10StringView(param0, param1, param2) {
  this.str = param0;
  this.start = param1;
  this.end = param2;
}
function $oob() {
  throw new Error("Index out of bounds");
}
class $PanicError extends Error {}
function $panic(message) {
  throw new $PanicError(message);
}
function _M0TPB13StringBuilder(param0) {
  this.val = param0;
}
var _M0FPB19int__to__string__js = (x, radix) => {
  return x.toString(radix);
};
var _M0FPB21int64__to__string__js = (num, radix) => BigInt.asIntN(64, num).toString(radix);
function $make_array_len_and_init(a, b) {
  const arr = new Array(a);
  arr.fill(b);
  return arr;
}
var _M0FPB13js__index__of = (s, start, end, p) => {
  if (end - start < p.length) return -1;
  if (end === s.length) return s.indexOf(p, start);
  const i = s.substring(start, end).indexOf(p);
  return i < 0 ? i : start + i;
};
var _M0FPB13js__substring = (s, start, end) => start === 0 && end === s.length ? s : s.substring(start, end);
var _M0FPB22js__code__unit__string = (c) => String.fromCharCode(c);
function $compare_int(a, b) {
  return (a >= b) - (a <= b);
}
function _M0TPB5ArrayGcE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGsE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGiE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor15InterfaceConfig(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19, param20, param21, param22, param23, param24, param25, param26, param27, param28, param29, param30, param31, param32, param33, param34, param35, param36, param37, param38, param39, param40) {
  this.name = param0;
  this.line = param1;
  this.link_type = param2;
  this.default_vlan = param3;
  this.default_vlan_line = param4;
  this.pvid_vlan = param5;
  this.pvid_line = param6;
  this.allow_pass = param7;
  this.allow_pass_line = param8;
  this.allow_all = param9;
  this.ip_text = param10;
  this.ip_value = param11;
  this.prefix = param12;
  this.mask_valid = param13;
  this.ip_line = param14;
  this.shutdown = param15;
  this.shutdown_line = param16;
  this.vlanif_id = param17;
  this.description = param18;
  this.description_line = param19;
  this.eth_trunk_id = param20;
  this.trunk_members = param21;
  this.dot1q_vid = param22;
  this.dot1q_line = param23;
  this.arp_broadcast = param24;
  this.mtu = param25;
  this.mtu_line = param26;
  this.tcp_mss = param27;
  this.tcp_mss_line = param28;
  this.dhcp_select_relay = param29;
  this.dhcp_select_relay_line = param30;
  this.dhcp_relay_servers = param31;
  this.dhcp_snooping_enable = param32;
  this.dhcp_snooping_line = param33;
  this.dhcp_snooping_trust = param34;
  this.port_security_enable = param35;
  this.port_security_line = param36;
  this.port_security_max_mac = param37;
  this.port_security_max_mac_line = param38;
  this.port_security_sticky = param39;
  this.port_security_sticky_line = param40;
}
function _M0TPB5ArrayGUsiEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor15InterfaceConfigE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor11OspfNetworkE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGUssiEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor11StaticRouteE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor8DhcpPoolE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor7BgpPeerE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor10BgpNetworkE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor9VrrpEntryE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGUsiiEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor8NatGroupE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGUsssiEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor7BgpPeer(param0, param1, param2, param3, param4, param5) {
  this.peer_text = param0;
  this.peer_value = param1;
  this.line = param2;
  this.as_number = param3;
  this.as_line = param4;
  this.multihop = param5;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor10BgpNetwork(param0, param1, param2, param3) {
  this.network_text = param0;
  this.network_value = param1;
  this.prefix = param2;
  this.line = param3;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor11OspfNetwork(param0, param1, param2, param3, param4) {
  this.network_text = param0;
  this.network_value = param1;
  this.wildcard_value = param2;
  this.area_text = param3;
  this.line = param4;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor11StaticRoute(param0, param1, param2, param3, param4, param5) {
  this.dest_text = param0;
  this.dest_value = param1;
  this.prefix = param2;
  this.nexthop_text = param3;
  this.nexthop_value = param4;
  this.line = param5;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor8DhcpPool(param0, param1, param2, param3, param4, param5, param6) {
  this.name = param0;
  this.line = param1;
  this.network_value = param2;
  this.prefix = param3;
  this.gateway_text = param4;
  this.gateway_value = param5;
  this.gateway_line = param6;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor8NatGroup(param0, param1, param2, param3, param4, param5) {
  this.id = param0;
  this.start_text = param1;
  this.start_value = param2;
  this.end_text = param3;
  this.end_value = param4;
  this.line = param5;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor9VrrpEntry(param0, param1, param2, param3, param4, param5, param6, param7) {
  this.iface_name = param0;
  this.vrid = param1;
  this.line = param2;
  this.virtual_ip_text = param3;
  this.virtual_ip_value = param4;
  this.virtual_ip_line = param5;
  this.priority = param6;
  this.priority_line = param7;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor12ParsedConfig(param0, param1, param2, param3, param4, param5, param6, param7, param8, param9, param10, param11, param12, param13, param14, param15, param16, param17, param18, param19, param20, param21, param22, param23, param24, param25, param26, param27, param28, param29, param30, param31, param32) {
  this.vlans = param0;
  this.interfaces = param1;
  this.ospf_networks = param2;
  this.ospf_interface_areas = param3;
  this.static_routes = param4;
  this.acls_defined = param5;
  this.acl_refs = param6;
  this.dhcp_enabled = param7;
  this.dhcp_pools = param8;
  this.dhcp_global_ifaces = param9;
  this.bgp_local_as = param10;
  this.bgp_line = param11;
  this.bgp_peers = param12;
  this.bgp_networks = param13;
  this.vrrp_entries = param14;
  this.stp_priorities = param15;
  this.nat_groups = param16;
  this.nat_outbounds = param17;
  this.snmp_default_communities = param18;
  this.telnet_line = param19;
  this.vty_auth_modes = param20;
  this.local_user_count = param21;
  this.route_policies_defined = param22;
  this.route_policies_with_node = param23;
  this.ip_prefixes_defined = param24;
  this.route_policy_refs = param25;
  this.ip_prefix_refs = param26;
  this.dhcp_snooping_global = param27;
  this.dhcp_snooping_global_line = param28;
  this.stelnet_line = param29;
  this.ssh_users = param30;
  this.rsa_key_line = param31;
  this.vty_protocols = param32;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor10Diagnostic(param0, param1, param2, param3) {
  this.line = param0;
  this.severity = param1;
  this.message = param2;
  this.fix = param3;
}
function _M0TPB5ArrayGUiisEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGUisiEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TPB5ArrayGUsliEE(param0, param1) {
  this.buf = param0;
  this.len = param1;
}
function _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor9LabIntent(param0, param1, param2, param3, param4) {
  this.vlans = param0;
  this.gateways = param1;
  this.subnets = param2;
  this.trunk_allow = param3;
  this.access_assignments = param4;
}
var _M0FP415pharaoh2007100118vrp_2dlab_2ddoctor3cmd3web13register__api = (checkJson, reportText, example, version, topologyReport, intentReport, topologyJson, intentJson) => {
   globalThis.vrpLabDoctor = {
     checkJson: checkJson,
     report: reportText,
     exampleConfig: example,
     version: version,
     topologyReport: topologyReport,
     intentReport: intentReport,
     topologyJson: topologyJson,
     intentJson: intentJson,
   };
 };
var _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger = { method_0: _M0IPB13StringBuilderPB6Logger13write__string, method_1: _M0IP016_24default__implPB6Logger16write__substringGRPB13StringBuilderE, method_2: _M0IPB13StringBuilderPB6Logger11write__view, method_3: _M0IPB13StringBuilderPB6Logger11write__char, method_4: _M0IP016_24default__implPB6Logger28write__string__interpolationGRPB13StringBuilderE, method_5: _M0IP016_24default__implPB6Logger5writeGRPB13StringBuilderE };
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1116 = 0;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1117 = 1;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1118 = 2;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1119 = 3;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1120 = 4;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1121 = 5;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1122 = 6;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1123 = 7;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1124 = 8;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1125 = 9;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__asciiN5upperS1069 = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__asciiN5lowerS1070 = "abcdefghijklmnopqrstuvwxyz";
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14vlanif__id__ofN6prefixS1201 = "vlanif";
var _M0MPC16string10StringView4findN6constrS724 = 0;
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18parse__ip__addressN6recordS1218 = new _M0TPC16string10StringView(".", 0, 1);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1256 = new _M0TPC16string10StringView("/", 0, 1);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1257 = new _M0TPC16string10StringView(".", 0, 1);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1258 = new _M0TPC16string10StringView("/", 0, 1);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1259 = new _M0TPC16string10StringView(".", 0, 1);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1260 = new _M0TPC16string10StringView(".", 0, 1);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18eth__trunk__id__ofN6prefixS1799 = "eth-trunk";
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor19subinterface__partsN5tupleS1990 = { _0: "", _1: -1 };
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor19subinterface__partsN5tupleS1991 = { _0: "", _1: -1 };
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__stpN6recordS1928 = new _M0TPC16string10StringView("端口", 0, 2);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__intentN6recordS2291 = new _M0TPC16string10StringView("/", 0, 1);
var _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__intentN6recordS2292 = new _M0TPC16string10StringView("/", 0, 1);
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGUsssiEEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGcEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGiEE(dst, dst_offset, src, src_offset, len) {
  if (dst === src && dst_offset < src_offset) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const _tmp$2 = dst_offset + i | 0;
        const _tmp$3 = src_offset + i | 0;
        if (_tmp$2 >>> 0 < dst.length) {
          dst[_tmp$2] = _tmp$3 >>> 0 < src.length ? src[_tmp$3] : $oob();
        } else {
          $oob();
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        return;
      }
    }
  } else {
    let _tmp = len - 1 | 0;
    let _tmp$2 = len > 0;
    while (true) {
      const i = _tmp;
      const _more = _tmp$2;
      if (_more) {
        const _tmp$3 = dst_offset + i | 0;
        const _tmp$4 = src_offset + i | 0;
        if (_tmp$3 >>> 0 < dst.length) {
          dst[_tmp$3] = _tmp$4 >>> 0 < src.length ? src[_tmp$4] : $oob();
        } else {
          $oob();
        }
        _tmp = i - 1 | 0;
        _tmp$2 = i > 0;
        continue;
      } else {
        return;
      }
    }
  }
}
function _M0MPB18UninitializedArray12unsafe__blitGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGUsssiEEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray12unsafe__blitGcE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGcEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray12unsafe__blitGiE(dst, dst_offset, src, src_offset, len) {
  _M0MPC15array10FixedArray12unsafe__blitGRPB17UnsafeMaybeUninitGiEE(dst, dst_offset, src, src_offset, len);
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGcE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGcE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB18UninitializedArray23unsafe__make__and__blitGiE(src, allocate_len, src_offset, dst_offset, blit_len) {
  const dst = new Array(allocate_len);
  _M0MPB18UninitializedArray12unsafe__blitGiE(dst, dst_offset, src, src_offset, blit_len);
  return dst;
}
function _M0MPB13StringBuilder13write__objectGlE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGlE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGsE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGsE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB13StringBuilder13write__objectGiE(self, obj) {
  _M0IP016_24default__implPB4Show6outputGiE(obj, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0MPB18UninitializedArray23make__and__blit_2einnerGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(src, allocate_len, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPB18UninitializedArray23unsafe__make__and__blitGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(src, allocate_len, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0MPB18UninitializedArray23make__and__blit_2einnerGcE(src, allocate_len, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPB18UninitializedArray23unsafe__make__and__blitGcE(src, allocate_len, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0MPB18UninitializedArray23make__and__blit_2einnerGiE(src, allocate_len, len, src_offset, dst_offset) {
  let _tmp;
  if (allocate_len >= 0) {
    let _tmp$2;
    if (len >= 0) {
      let _tmp$3;
      const _p = src.length;
      if (src_offset >= 0 && src_offset <= (_p - len | 0)) {
        _tmp$3 = dst_offset >= 0 && dst_offset <= (allocate_len - len | 0);
      } else {
        _tmp$3 = false;
      }
      _tmp$2 = _tmp$3;
    } else {
      _tmp$2 = false;
    }
    _tmp = _tmp$2;
  } else {
    _tmp = false;
  }
  if (_tmp) {
    return _M0MPB18UninitializedArray23unsafe__make__and__blitGiE(src, allocate_len, src_offset, dst_offset, len);
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "bounds check failed: allocate_len = ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, allocate_len);
    const _p$2 = ", src_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src_offset);
    const _p$3 = ", dst_offset = ";
    _string_builder.val = `${_string_builder.val}${_p$3}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, dst_offset);
    const _p$4 = ", len = ";
    _string_builder.val = `${_string_builder.val}${_p$4}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, len);
    const _p$5 = ", src.length = ";
    _string_builder.val = `${_string_builder.val}${_p$5}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, src.length);
    return $panic(_string_builder.val);
  }
}
function _M0MPB13StringBuilder21StringBuilder_2einner(capacity) {
  return capacity >= 0 ? new _M0TPB13StringBuilder("") : $panic("capacity must be non-negative");
}
function _M0IPB13StringBuilderPB6Logger11write__char(self, ch) {
  self.val = `${self.val}${String.fromCodePoint(ch)}`;
}
function _M0IPB13StringBuilderPB6Logger13write__string(self, str) {
  self.val = `${self.val}${str}`;
}
function _M0MPC16string6String26unsafe__clamp__end__offset(self, base, lo, end_bound, end) {
  const rel_lo = lo - base | 0;
  const len = end_bound - base | 0;
  if (end <= rel_lo) {
    return lo;
  } else {
    if (end >= len) {
      return end_bound;
    } else {
      const pos = base + end | 0;
      let _tmp;
      const _p = self.charCodeAt(pos);
      if (_p >= 56320 && _p <= 57343) {
        const _p$2 = self.charCodeAt(pos - 1 | 0);
        _tmp = _p$2 >= 55296 && _p$2 <= 56319;
      } else {
        _tmp = false;
      }
      if (_tmp) {
        return pos - 1 | 0;
      } else {
        return pos;
      }
    }
  }
}
function _M0MPC16string6String28unsafe__clamp__start__offset(self, base, end_bound, start) {
  const len = end_bound - base | 0;
  if (start <= 0) {
    return base;
  } else {
    if (start >= len) {
      return end_bound;
    } else {
      const pos = base + start | 0;
      let _tmp;
      const _p = self.charCodeAt(pos);
      if (_p >= 56320 && _p <= 57343) {
        const _p$2 = self.charCodeAt(pos - 1 | 0);
        _tmp = _p$2 >= 55296 && _p$2 <= 56319;
      } else {
        _tmp = false;
      }
      if (_tmp) {
        return pos + 1 | 0;
      } else {
        return pos;
      }
    }
  }
}
function _M0IP016_24default__implPB7Compare2ltGsE(x, y) {
  return _M0IPC16string6StringPB7Compare7compare(x, y) < 0;
}
function _M0IP016_24default__implPB6Logger28write__string__interpolationGRPB13StringBuilderE(self, show) {
  show.method_table.method_0(show.self, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0IP016_24default__implPB6Logger5writeGRPB13StringBuilderE(self, show) {
  show.method_table.method_0(show.self, { self: self, method_table: _M0FP092moonbitlang_2fcore_2fbuiltin_2fStringBuilder_24as_24_40moonbitlang_2fcore_2fbuiltin_2eLogger });
}
function _M0IP016_24default__implPB6Logger16write__substringGRPB13StringBuilderE(self, value, start, len) {
  const _bind = start + len | 0;
  const _bind$2 = value.length;
  const _bind$3 = _M0MPC16string6String28unsafe__clamp__start__offset(value, 0, _bind$2, start);
  const _bind$4 = _M0MPC16string6String26unsafe__clamp__end__offset(value, 0, _bind$3, _bind$2, _bind);
  _M0IPB13StringBuilderPB6Logger11write__view(self, new _M0TPC16string10StringView(value, _bind$3, _bind$4));
}
function _M0IP016_24default__implPB4Show6outputGlE(self, logger) {
  logger.method_table.method_0(logger.self, _M0IPC15int645Int64PB4Show10to__string(self));
}
function _M0IP016_24default__implPB4Show6outputGsE(self, logger) {
  logger.method_table.method_0(logger.self, self);
}
function _M0IP016_24default__implPB4Show6outputGiE(self, logger) {
  logger.method_table.method_0(logger.self, _M0IPC13int3IntPB4Show10to__string(self));
}
function _M0MPC13int3Int18to__string_2einner(self, radix) {
  return _M0FPB19int__to__string__js(self, radix);
}
function _M0MPC15int645Int6418to__string_2einner(self, radix) {
  return _M0FPB21int64__to__string__js(self, radix);
}
function _M0MPC16string10StringView9to__owned(self) {
  return self.str.substring(self.start, self.end);
}
function _M0IPB13StringBuilderPB6Logger11write__view(self, str) {
  self.val = `${self.val}${_M0MPC16string10StringView9to__owned(str)}`;
}
function _M0FPB19kmp__failure__table(pattern) {
  const m = pattern.end - pattern.start | 0;
  const table = $make_array_len_and_init(m, 0);
  let k = 0;
  let _tmp = 1;
  while (true) {
    const i = _tmp;
    if (i < m) {
      const c = pattern.str.charCodeAt(pattern.start + i | 0);
      while (true) {
        if (k > 0 && c !== pattern.str.charCodeAt(pattern.start + k | 0)) {
          const _tmp$2 = k - 1 | 0;
          k = _tmp$2 >>> 0 < table.length ? table[_tmp$2] : $oob();
          continue;
        } else {
          break;
        }
      }
      if (c === pattern.str.charCodeAt(pattern.start + k | 0)) {
        k = k + 1 | 0;
      }
      if (i >>> 0 < table.length) {
        table[i] = k;
      } else {
        $oob();
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return table;
}
function _M0FPB24find__pattern__kmp__from(target, pattern, start) {
  const n = target.end - target.start | 0;
  const m = pattern.end - pattern.start | 0;
  const table = _M0FPB19kmp__failure__table(pattern);
  let k = 0;
  let _tmp = start;
  while (true) {
    const i = _tmp;
    if (i < n) {
      const c = target.str.charCodeAt(target.start + i | 0);
      while (true) {
        if (k > 0 && c !== pattern.str.charCodeAt(pattern.start + k | 0)) {
          const _tmp$2 = k - 1 | 0;
          k = _tmp$2 >>> 0 < table.length ? table[_tmp$2] : $oob();
          continue;
        } else {
          break;
        }
      }
      if (c === pattern.str.charCodeAt(pattern.start + k | 0)) {
        k = k + 1 | 0;
      }
      if (k === m) {
        return (i - m | 0) + 1 | 0;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return undefined;
}
function _M0FPB36find__two__anchor__candidate__scalar(data, start, candidate_end, first, last_offset, last) {
  let _tmp = start;
  while (true) {
    const pos = _tmp;
    if (pos < candidate_end) {
      if (data.charCodeAt(pos) === first && data.charCodeAt(pos + last_offset | 0) === last) {
        return pos;
      }
      _tmp = pos + 1 | 0;
      continue;
    } else {
      return -1;
    }
  }
}
function _M0FPB42find__two__anchor__candidate__from__string(data, start, candidate_end, first, last_offset, last) {
  return _M0FPB36find__two__anchor__candidate__scalar(data, start, candidate_end, first, last_offset, last);
}
function _M0FPB21string__ranges__equal(left, left_start, right, right_start, length) {
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < length) {
      if (left.charCodeAt(left_start + i | 0) !== right.charCodeAt(right_start + i | 0)) {
        return false;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return true;
}
function _M0FPB22find__by__two__anchors(target, pattern) {
  const target_len = target.end - target.start | 0;
  const pattern_len = pattern.end - pattern.start | 0;
  const target_start = target.start;
  const pattern_start = pattern.start;
  const last_offset = pattern_len - 1 | 0;
  const candidate_end = ((target_start + target_len | 0) - pattern_len | 0) + 1 | 0;
  const first = pattern.str.charCodeAt(pattern.start);
  const last = pattern.str.charCodeAt(pattern.start + last_offset | 0);
  const middle_len = last_offset - 1 | 0;
  let _tmp = target_start;
  let _tmp$2 = 0;
  while (true) {
    const pos = _tmp;
    const failures = _tmp$2;
    if (pos < candidate_end) {
      const found = _M0FPB42find__two__anchor__candidate__from__string(target.str, pos, candidate_end, first, last_offset, last);
      if (found < 0) {
        return undefined;
      }
      if (_M0FPB21string__ranges__equal(target.str, found + 1 | 0, pattern.str, pattern_start + 1 | 0, middle_len)) {
        return found - target_start | 0;
      }
      const failures$2 = failures + 1 | 0;
      const scanned = found - target_start | 0;
      if (failures$2 > 64 || failures$2 > (4 + (scanned / 8 | 0) | 0)) {
        return _M0FPB24find__pattern__kmp__from(target, pattern, scanned + 1 | 0);
      }
      _tmp = found + 1 | 0;
      _tmp$2 = failures$2;
      continue;
    } else {
      return undefined;
    }
  }
}
function _M0FPB13find__pattern(target, pattern) {
  if ((pattern.end - pattern.start | 0) <= 250) {
    const target_start = target.start;
    const pattern_start = pattern.start;
    const found = _M0FPB13js__index__of(target.str, target_start, target_start + (target.end - target.start | 0) | 0, _M0FPB13js__substring(pattern.str, pattern_start, pattern_start + (pattern.end - pattern.start | 0) | 0));
    return found < 0 ? undefined : found - target_start | 0;
  } else {
    return _M0FPB22find__by__two__anchors(target, pattern);
  }
}
function _M0FPB24find__code__unit__scalar(data, start, end, code) {
  let _tmp = start;
  while (true) {
    const pos = _tmp;
    if (pos < end) {
      if (data.charCodeAt(pos) === code) {
        return pos;
      }
      _tmp = pos + 1 | 0;
      continue;
    } else {
      return -1;
    }
  }
}
function _M0FPB30find__code__unit__from__string(data, start, end, code) {
  return (end - start | 0) <= 8 ? _M0FPB24find__code__unit__scalar(data, start, end, code) : _M0FPB13js__index__of(data, start, end, _M0FPB22js__code__unit__string(code));
}
function _M0FPB28find__code__unit__from__view(target, start, end, code) {
  const target_start = target.start;
  const found = _M0FPB30find__code__unit__from__string(target.str, target_start + start | 0, target_start + end | 0, code);
  return found < 0 ? -1 : found - target_start | 0;
}
function _M0MPC16string10StringView16find__code__unit(self, code) {
  const found = _M0FPB28find__code__unit__from__view(self, 0, self.end - self.start | 0, code);
  return found < 0 ? undefined : found;
}
function _M0MPC16string10StringView4find(self, str) {
  const pattern_len = str.end - str.start | 0;
  switch (pattern_len) {
    case 0: {
      return _M0MPC16string10StringView4findN6constrS724;
    }
    case 1: {
      return _M0MPC16string10StringView16find__code__unit(self, str.str.charCodeAt(str.start));
    }
    default: {
      return pattern_len > (self.end - self.start | 0) ? undefined : _M0FPB13find__pattern(self, str);
    }
  }
}
function _M0FPB23array__growth__capacity(current, len, required) {
  if (required < len) {
    $panic("Array capacity overflow");
  }
  const start = current === 0 ? 8 : current;
  let _tmp = start;
  while (true) {
    const space = _tmp;
    if (space < required) {
      const next = Math.imul(space, 2) | 0;
      if (next <= space) {
        return required;
      }
      _tmp = next;
      continue;
    } else {
      return space;
    }
  }
}
function _M0MPC15array5Array8capacityGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self) {
  return self.buf.length;
}
function _M0MPC15array5Array8capacityGcE(self) {
  return self.buf.length;
}
function _M0MPC15array5Array8capacityGiE(self) {
  return self.buf.length;
}
function _M0MPC15array5Array14resize__bufferGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self, new_capacity) {
  const old_buf = self.buf;
  self.buf = [];
  const len = self.len;
  const copy_len = len < new_capacity ? len : new_capacity;
  const new_buf = _M0MPB18UninitializedArray23make__and__blit_2einnerGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(old_buf, new_capacity, copy_len, 0, 0);
  self.buf = new_buf;
}
function _M0MPC15array5Array14resize__bufferGcE(self, new_capacity) {
  const old_buf = self.buf;
  self.buf = [];
  const len = self.len;
  const copy_len = len < new_capacity ? len : new_capacity;
  const new_buf = _M0MPB18UninitializedArray23make__and__blit_2einnerGcE(old_buf, new_capacity, copy_len, 0, 0);
  self.buf = new_buf;
}
function _M0MPC15array5Array14resize__bufferGiE(self, new_capacity) {
  const old_buf = self.buf;
  self.buf = [];
  const len = self.len;
  const copy_len = len < new_capacity ? len : new_capacity;
  const new_buf = _M0MPB18UninitializedArray23make__and__blit_2einnerGiE(old_buf, new_capacity, copy_len, 0, 0);
  self.buf = new_buf;
}
function _M0MPC15array5Array7reallocGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self, required) {
  const old_cap = _M0MPC15array5Array8capacityGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self);
  const new_cap = _M0FPB23array__growth__capacity(old_cap, self.len, required);
  _M0MPC15array5Array14resize__bufferGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self, new_cap);
}
function _M0MPC15array5Array7reallocGcE(self, required) {
  const old_cap = _M0MPC15array5Array8capacityGcE(self);
  const new_cap = _M0FPB23array__growth__capacity(old_cap, self.len, required);
  _M0MPC15array5Array14resize__bufferGcE(self, new_cap);
}
function _M0MPC15array5Array7reallocGiE(self, required) {
  const old_cap = _M0MPC15array5Array8capacityGiE(self);
  const new_cap = _M0FPB23array__growth__capacity(old_cap, self.len, required);
  _M0MPC15array5Array14resize__bufferGiE(self, new_cap);
}
function _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self, value) {
  if (self.len === self.buf.length) {
    _M0MPC15array5Array7reallocGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self, self.len + 1 | 0);
  }
  const length = self.len;
  self.buf[length] = value;
  self.len = length + 1 | 0;
}
function _M0MPC15array5Array4pushGcE(self, value) {
  if (self.len === self.buf.length) {
    _M0MPC15array5Array7reallocGcE(self, self.len + 1 | 0);
  }
  const length = self.len;
  self.buf[length] = value;
  self.len = length + 1 | 0;
}
function _M0MPC15array5Array4pushGiE(self, value) {
  if (self.len === self.buf.length) {
    _M0MPC15array5Array7reallocGiE(self, self.len + 1 | 0);
  }
  const length = self.len;
  self.buf[length] = value;
  self.len = length + 1 | 0;
}
function _M0FPB36string__contains__code__unit__scalar(str, start, end, code) {
  let _tmp = start;
  while (true) {
    const i = _tmp;
    if (i < end) {
      if (str.charCodeAt(i) === code) {
        return true;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return false;
}
function _M0FPB28string__contains__code__unit(str, start, end, code) {
  return _M0FPB36string__contains__code__unit__scalar(str, start, end, code);
}
function _M0MPC16string10StringView20contains__code__unit(self, code) {
  return _M0FPB28string__contains__code__unit(self.str, self.start, self.end, code);
}
function _M0MPC16string10StringView8contains(self, str) {
  const _bind = str.end - str.start | 0;
  switch (_bind) {
    case 0: {
      return true;
    }
    case 1: {
      return _M0MPC16string10StringView20contains__code__unit(self, str.str.charCodeAt(str.start));
    }
    default: {
      const _bind$2 = _M0MPC16string10StringView4find(self, str);
      return !(_bind$2 === undefined);
    }
  }
}
function _M0MPC16string6String8contains(self, str) {
  return _M0MPC16string10StringView8contains(new _M0TPC16string10StringView(self, 0, self.length), str);
}
function _M0IPC16string6StringPB7Compare7compare(self, other) {
  const len = self.length;
  const _bind = $compare_int(len, other.length);
  if (_bind === 0) {
    let _tmp = 0;
    while (true) {
      const i = _tmp;
      if (i < len) {
        const x = self.charCodeAt(i);
        const y = other.charCodeAt(i);
        if (x !== y) {
          return x < y ? -1 : 1;
        }
        _tmp = i + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    return 0;
  } else {
    return _bind;
  }
}
function _M0IPC13int3IntPB4Show10to__string(self) {
  return _M0MPC13int3Int18to__string_2einner(self, 10);
}
function _M0IPC15int645Int64PB4Show10to__string(self) {
  return _M0MPC15int645Int6418to__string_2einner(self, 10);
}
function _M0MPC15array5Array6insertGiE(self, index, value) {
  if (index >= 0 && index <= self.len) {
    if (self.len === self.buf.length) {
      _M0MPC15array5Array7reallocGiE(self, self.len + 1 | 0);
    }
    _M0MPB18UninitializedArray12unsafe__blitGiE(self.buf, index + 1 | 0, self.buf, index, self.len - index | 0);
    const length = self.len;
    self.buf[index] = value;
    self.len = length + 1 | 0;
    return;
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "index out of bounds: the len is from 0 to ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.len);
    const _p$2 = " but the index is ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, index);
    $panic(_string_builder.val);
    return;
  }
}
function _M0MPC15array5Array6insertGsE(self, index, value) {
  if (index >= 0 && index <= self.len) {
    if (self.len === self.buf.length) {
      _M0MPC15array5Array7reallocGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self, self.len + 1 | 0);
    }
    _M0MPB18UninitializedArray12unsafe__blitGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(self.buf, index + 1 | 0, self.buf, index, self.len - index | 0);
    const length = self.len;
    self.buf[index] = value;
    self.len = length + 1 | 0;
    return;
  } else {
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "index out of bounds: the len is from 0 to ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, self.len);
    const _p$2 = " but the index is ";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, index);
    $panic(_string_builder.val);
    return;
  }
}
function _M0IP215pharaoh2007100118vrp_2dlab_2ddoctor8SeverityPB2Eq5equal(_x_615, _x_616) {
  if (_x_615 === 0) {
    if (_x_616 === 0) {
      return true;
    } else {
      return false;
    }
  } else {
    if (_x_616 === 1) {
      return true;
    } else {
      return false;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(text) {
  const chars = new _M0TPB5ArrayGcE([], 0);
  const _bind = text.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = text.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = text.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      _M0MPC15array5Array4pushGcE(chars, _decoded_char);
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return chars;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor4trim(text) {
  const chars = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(text);
  let start = 0;
  let finish = chars.len;
  while (true) {
    let _tmp;
    if (start < finish) {
      let _tmp$2;
      const _bind = start;
      if (_bind < 0 || _bind >= chars.len) {
        $panic();
      }
      if (chars.buf[_bind] === 32) {
        _tmp$2 = true;
      } else {
        let _tmp$3;
        const _bind$2 = start;
        if (_bind$2 < 0 || _bind$2 >= chars.len) {
          $panic();
        }
        if (chars.buf[_bind$2] === 9) {
          _tmp$3 = true;
        } else {
          const _bind$3 = start;
          if (_bind$3 < 0 || _bind$3 >= chars.len) {
            $panic();
          }
          _tmp$3 = chars.buf[_bind$3] === 13;
        }
        _tmp$2 = _tmp$3;
      }
      _tmp = _tmp$2;
    } else {
      _tmp = false;
    }
    if (_tmp) {
      start = start + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  while (true) {
    let _tmp;
    if (finish > start) {
      let _tmp$2;
      const _bind = finish - 1 | 0;
      if (_bind < 0 || _bind >= chars.len) {
        $panic();
      }
      if (chars.buf[_bind] === 32) {
        _tmp$2 = true;
      } else {
        let _tmp$3;
        const _bind$2 = finish - 1 | 0;
        if (_bind$2 < 0 || _bind$2 >= chars.len) {
          $panic();
        }
        if (chars.buf[_bind$2] === 9) {
          _tmp$3 = true;
        } else {
          const _bind$3 = finish - 1 | 0;
          if (_bind$3 < 0 || _bind$3 >= chars.len) {
            $panic();
          }
          _tmp$3 = chars.buf[_bind$3] === 13;
        }
        _tmp$2 = _tmp$3;
      }
      _tmp = _tmp$2;
    } else {
      _tmp = false;
    }
    if (_tmp) {
      finish = finish - 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const out = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = start;
  const _bind$2 = finish;
  let _tmp = _bind;
  while (true) {
    const i = _tmp;
    if (i < _bind$2) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      _M0IPB13StringBuilderPB6Logger11write__char(out, chars.buf[i]);
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return out.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(text) {
  const out = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = text.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = text.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = text.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      let replaced = _decoded_char;
      let i = 0;
      const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__asciiN5upperS1069.length;
      let _tmp$2 = 0;
      while (true) {
        const _string_index$2 = _tmp$2;
        if (_string_index$2 < _bind$2) {
          let _decoded_next_string_index$2;
          let _decoded_char$2;
          _L$2: {
            const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__asciiN5upperS1069.charCodeAt(_string_index$2);
            if (_bind$3 >= 55296 && _bind$3 <= 56319 && (_string_index$2 + 1 | 0) < _bind$2) {
              const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__asciiN5upperS1069.charCodeAt(_string_index$2 + 1 | 0);
              if (_bind$4 >= 56320 && _bind$4 <= 57343) {
                const _tmp$3 = _string_index$2 + 2 | 0;
                const _p = (((Math.imul(_bind$3 - 55296 | 0, 1024) | 0) + _bind$4 | 0) - 56320 | 0) + 65536 | 0;
                _decoded_next_string_index$2 = _tmp$3;
                _decoded_char$2 = _p;
                break _L$2;
              } else {
                const _tmp$3 = _string_index$2 + 1 | 0;
                const _p = _bind$3;
                _decoded_next_string_index$2 = _tmp$3;
                _decoded_char$2 = _p;
                break _L$2;
              }
            } else {
              const _tmp$3 = _string_index$2 + 1 | 0;
              const _p = _bind$3;
              _decoded_next_string_index$2 = _tmp$3;
              _decoded_char$2 = _p;
              break _L$2;
            }
          }
          if (_decoded_char === _decoded_char$2) {
            const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__asciiN5lowerS1070);
            const _bind$4 = i;
            if (_bind$4 < 0 || _bind$4 >= _bind$3.len) {
              $panic();
            }
            replaced = _bind$3.buf[_bind$4];
          }
          i = i + 1 | 0;
          _tmp$2 = _decoded_next_string_index$2;
          continue;
        } else {
          break;
        }
      }
      _M0IPB13StringBuilderPB6Logger11write__char(out, replaced);
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return out.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12split__lines(text) {
  const lines = new _M0TPB5ArrayGsE([], 0);
  let current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = text.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = text.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = text.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char === 10) {
        const _p = current;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(lines, _p.val);
        current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(current, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  const _p = current;
  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(lines, _p.val);
  return lines;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13split__tokens(line) {
  const tokens = new _M0TPB5ArrayGsE([], 0);
  let current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  let in_token = false;
  const _bind = line.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = line.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = line.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char === 32 || (_decoded_char === 9 || _decoded_char === 13)) {
        if (in_token) {
          const _p = current;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(tokens, _p.val);
          current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          in_token = false;
        }
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(current, _decoded_char);
        in_token = true;
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  if (in_token) {
    const _p = current;
    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(tokens, _p.val);
  }
  return tokens;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__value(c) {
  switch (c) {
    case 48: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1116;
    }
    case 49: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1117;
    }
    case 50: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1118;
    }
    case 51: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1119;
    }
    case 52: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1120;
    }
    case 53: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1121;
    }
    case 54: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1122;
    }
    case 55: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1123;
    }
    case 56: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1124;
    }
    case 57: {
      return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__valueN6constrS1125;
    }
    default: {
      return undefined;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(text) {
  let value = 0;
  let seen_digit = false;
  const _bind = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor4trim(text);
  const _bind$2 = _bind.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind$2) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$3 = _bind.charCodeAt(_string_index);
        if (_bind$3 >= 55296 && _bind$3 <= 56319 && (_string_index + 1 | 0) < _bind$2) {
          const _bind$4 = _bind.charCodeAt(_string_index + 1 | 0);
          if (_bind$4 >= 56320 && _bind$4 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$3 - 55296 | 0, 1024) | 0) + _bind$4 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$3;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$3;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12digit__value(_decoded_char);
      if (_bind$3 === undefined) {
        return undefined;
      } else {
        const _Some = _bind$3;
        const _digit = _Some;
        value = (Math.imul(value, 10) | 0) + _digit | 0;
        seen_digit = true;
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return seen_digit ? value : undefined;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(values, target) {
  const _bind = values.len;
  const _bind$2 = values.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const value = _bind$2[_];
      if (value === target) {
        return true;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return false;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17parse__vlan__list(tokens, start) {
  const result = new _M0TPB5ArrayGiE([], 0);
  let i = start;
  while (true) {
    if (i < tokens.len) {
      const _bind = i;
      if (_bind < 0 || _bind >= tokens.len) {
        $panic();
      }
      const token = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[_bind]);
      if (token === "to" && ((i + 1 | 0) < tokens.len && result.len > 0)) {
        const _bind$2 = i + 1 | 0;
        if (_bind$2 < 0 || _bind$2 >= tokens.len) {
          $panic();
        }
        const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[_bind$2]);
        if (_bind$3 === undefined) {
          i = i + 1 | 0;
        } else {
          const _Some = _bind$3;
          const _end_vlan = _Some;
          const _bind$4 = result.len - 1 | 0;
          if (_bind$4 < 0 || _bind$4 >= result.len) {
            $panic();
          }
          const begin_vlan = result.buf[_bind$4];
          let v = begin_vlan + 1 | 0;
          while (true) {
            if (v <= _end_vlan && v <= 4094) {
              if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(result, v)) {
                _M0MPC15array5Array4pushGiE(result, v);
              }
              v = v + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          i = i + 2 | 0;
        }
      } else {
        const _bind$2 = i;
        if (_bind$2 < 0 || _bind$2 >= tokens.len) {
          $panic();
        }
        const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[_bind$2]);
        if (_bind$3 === undefined) {
        } else {
          const _Some = _bind$3;
          const _vlan = _Some;
          if (_vlan >= 1 && (_vlan <= 4094 && !_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(result, _vlan))) {
            _M0MPC15array5Array4pushGiE(result, _vlan);
          }
        }
        i = i + 1 | 0;
      }
      continue;
    } else {
      break;
    }
  }
  return result;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(text) {
  const parts = new _M0TPB5ArrayGsE([], 0);
  let current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = text.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = text.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = text.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char === 46) {
        const _p = current;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p.val);
        current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(current, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  const _p = current;
  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p.val);
  if (parts.len !== 4) {
    return undefined;
  }
  let value = 0n;
  const _bind$2 = parts.len;
  const _bind$3 = parts.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$2) {
      const part = _bind$3[_];
      const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(part);
      if (_bind$4 === undefined) {
        return undefined;
      } else {
        const _Some = _bind$4;
        const _octet = _Some;
        if (_octet < 0 || _octet > 255) {
          return undefined;
        } else {
          value = BigInt.asUintN(64, BigInt.asUintN(64, value * 256n) + BigInt.asUintN(64, BigInt(_octet)));
        }
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return value;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16mask__to__prefix(mask_text) {
  const _bind = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(mask_text);
  if (_bind === undefined) {
    return undefined;
  } else {
    const _Some = _bind;
    const _mask = _Some;
    let prefix = 0;
    let seen_zero = false;
    let bit = 31;
    while (true) {
      if (bit >= 0) {
        const is_one = BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asIntN(64, _mask) >> BigInt(bit & 63)) & 1n)) === BigInt.asUintN(64, 1n);
        if (is_one) {
          if (seen_zero) {
            return undefined;
          }
          prefix = prefix + 1 | 0;
        } else {
          seen_zero = true;
        }
        bit = bit - 1 | 0;
        continue;
      } else {
        break;
      }
    }
    return prefix;
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(ip, prefix) {
  const size = BigInt.asUintN(64, 1n << BigInt(32 - prefix & 63));
  if (size === 0n) {
    $panic();
  }
  return BigInt.asUintN(64, ip - BigInt.asUintN(64, BigInt.asIntN(64, ip) % BigInt.asIntN(64, size)));
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14vlanif__id__of(name) {
  const lower = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(name);
  if (lower.length <= _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14vlanif__id__ofN6prefixS1201.length) {
    return -1;
  }
  const chars = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(lower);
  const prefix_chars = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14vlanif__id__ofN6prefixS1201);
  const _bind = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14vlanif__id__ofN6prefixS1201.length;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < _bind) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      const _tmp$2 = chars.buf[i];
      if (i < 0 || i >= prefix_chars.len) {
        $panic();
      }
      if (_tmp$2 !== prefix_chars.buf[i]) {
        return -1;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const rest = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14vlanif__id__ofN6prefixS1201.length;
  const _bind$3 = chars.len;
  let _tmp$2 = _bind$2;
  while (true) {
    const i = _tmp$2;
    if (i < _bind$3) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      _M0IPB13StringBuilderPB6Logger11write__char(rest, chars.buf[i]);
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(rest.val);
  if (_bind$4 === undefined) {
    return -1;
  } else {
    const _Some = _bind$4;
    return _Some;
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14new__interface(name, line) {
  return new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor15InterfaceConfig(name, line, "", -1, 0, -1, 0, new _M0TPB5ArrayGiE([], 0), 0, false, "", 18446744073709551615n, -1, true, 0, false, 0, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14vlanif__id__of(name), "", 0, -1, new _M0TPB5ArrayGsE([], 0), -1, 0, false, -1, 0, -1, 0, false, 0, new _M0TPB5ArrayGUsiEE([], 0), false, 0, false, false, 0, -1, 0, false, 0);
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18parse__ip__address(iface, tokens, line_number) {
  if (tokens.len < 3) {
    return undefined;
  }
  if (2 >= tokens.len) {
    $panic();
  }
  let ip_text = tokens.buf[2];
  let prefix = -1;
  let mask_valid = true;
  const slash_parts = new _M0TPB5ArrayGsE([], 0);
  let current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  if (2 >= tokens.len) {
    $panic();
  }
  const _bind = tokens.buf[2];
  const _bind$2 = _bind.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind$2) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$3 = _bind.charCodeAt(_string_index);
        if (_bind$3 >= 55296 && _bind$3 <= 56319 && (_string_index + 1 | 0) < _bind$2) {
          const _bind$4 = _bind.charCodeAt(_string_index + 1 | 0);
          if (_bind$4 >= 56320 && _bind$4 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$3 - 55296 | 0, 1024) | 0) + _bind$4 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$3;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$3;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      if (_decoded_char === 47) {
        const _p = current;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(slash_parts, _p.val);
        current = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      } else {
        _M0IPB13StringBuilderPB6Logger11write__char(current, _decoded_char);
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  const _p = current;
  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(slash_parts, _p.val);
  if (slash_parts.len === 2) {
    if (0 >= slash_parts.len) {
      $panic();
    }
    ip_text = slash_parts.buf[0];
    if (1 >= slash_parts.len) {
      $panic();
    }
    const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(slash_parts.buf[1]);
    if (_bind$3 === undefined) {
      mask_valid = false;
    } else {
      const _Some = _bind$3;
      const _p$2 = _Some;
      if (_p$2 >= 0 && _p$2 <= 32) {
        prefix = _p$2;
      } else {
        mask_valid = false;
      }
    }
  } else {
    if (tokens.len >= 4) {
      if (3 >= tokens.len) {
        $panic();
      }
      const mask_token = tokens.buf[3];
      if (_M0MPC16string6String8contains(mask_token, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18parse__ip__addressN6recordS1218)) {
        const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16mask__to__prefix(mask_token);
        if (_bind$3 === undefined) {
          mask_valid = false;
        } else {
          const _Some = _bind$3;
          const _p$2 = _Some;
          prefix = _p$2;
        }
      } else {
        const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(mask_token);
        if (_bind$3 === undefined) {
          mask_valid = false;
        } else {
          const _Some = _bind$3;
          const _p$2 = _Some;
          if (_p$2 >= 0 && _p$2 <= 32) {
            prefix = _p$2;
          } else {
            mask_valid = false;
          }
        }
      }
    } else {
      mask_valid = false;
    }
  }
  const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(ip_text);
  if (_bind$3 === undefined) {
    iface.ip_text = ip_text;
    iface.ip_value = 18446744073709551615n;
    iface.prefix = prefix;
    iface.mask_valid = false;
    iface.ip_line = line_number;
    return;
  } else {
    const _Some = _bind$3;
    const _value = _Some;
    iface.ip_text = ip_text;
    iface.ip_value = _value;
    iface.prefix = prefix;
    iface.mask_valid = mask_valid;
    iface.ip_line = line_number;
    return;
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(values, target) {
  const _bind = values.len;
  const _bind$2 = values.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const value = _bind$2[_];
      if (value === target) {
        return true;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return false;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__config(text) {
  const vlans = new _M0TPB5ArrayGiE([], 0);
  const interfaces = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor15InterfaceConfigE([], 0);
  const ospf_networks = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor11OspfNetworkE([], 0);
  const ospf_interface_areas = new _M0TPB5ArrayGUssiEE([], 0);
  const static_routes = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor11StaticRouteE([], 0);
  const acls_defined = new _M0TPB5ArrayGsE([], 0);
  const acl_refs = new _M0TPB5ArrayGUssiEE([], 0);
  let dhcp_enabled = false;
  const dhcp_pools = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor8DhcpPoolE([], 0);
  const dhcp_global_ifaces = new _M0TPB5ArrayGUsiEE([], 0);
  let current_pool = -1;
  let bgp_local_as = -1;
  let bgp_line = 0;
  const bgp_peers = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor7BgpPeerE([], 0);
  const bgp_networks = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor10BgpNetworkE([], 0);
  let in_bgp = false;
  const vrrp_entries = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor9VrrpEntryE([], 0);
  const stp_priorities = new _M0TPB5ArrayGUsiiEE([], 0);
  const nat_groups = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor8NatGroupE([], 0);
  const nat_outbounds = new _M0TPB5ArrayGUsssiEE([], 0);
  const snmp_default_communities = new _M0TPB5ArrayGUsiEE([], 0);
  let telnet_line = 0;
  const vty_auth_modes = new _M0TPB5ArrayGUsiEE([], 0);
  let local_user_count = 0;
  const route_policies_defined = new _M0TPB5ArrayGUsiEE([], 0);
  const route_policies_with_node = new _M0TPB5ArrayGsE([], 0);
  const ip_prefixes_defined = new _M0TPB5ArrayGUsiEE([], 0);
  const route_policy_refs = new _M0TPB5ArrayGUsiEE([], 0);
  const ip_prefix_refs = new _M0TPB5ArrayGUsiEE([], 0);
  let dhcp_snooping_global = false;
  let dhcp_snooping_global_line = 0;
  let stelnet_line = 0;
  const ssh_users = new _M0TPB5ArrayGUsiEE([], 0);
  let rsa_key_line = 0;
  const vty_protocols = new _M0TPB5ArrayGUsiEE([], 0);
  let in_vty = false;
  const sorted_iface_names = new _M0TPB5ArrayGsE([], 0);
  const sorted_iface_index = new _M0TPB5ArrayGiE([], 0);
  const lines = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12split__lines(text);
  let current = -1;
  let in_ospf = false;
  let current_area = "";
  const _bind = lines.len;
  let _tmp = 0;
  while (true) {
    const index = _tmp;
    if (index < _bind) {
      _L: {
        const line_number = index + 1 | 0;
        if (index < 0 || index >= lines.len) {
          $panic();
        }
        const tokens = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13split__tokens(lines.buf[index]);
        if (tokens.len === 0) {
          break _L;
        }
        if (0 >= tokens.len) {
          $panic();
        }
        const head = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[0]);
        if (index < 0 || index >= lines.len) {
          $panic();
        }
        const raw_chars = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(lines.buf[index]);
        let indented;
        if (raw_chars.len > 0) {
          let _tmp$2;
          if (0 >= raw_chars.len) {
            $panic();
          }
          if (raw_chars.buf[0] === 32) {
            _tmp$2 = true;
          } else {
            if (0 >= raw_chars.len) {
              $panic();
            }
            _tmp$2 = raw_chars.buf[0] === 9;
          }
          indented = _tmp$2;
        } else {
          indented = false;
        }
        if (!indented && (head === "bgp" || (head === "ospf" || (head === "vlan" || (head === "acl" || (head === "stp" || (head === "sysname" || (head === "aaa" || head === "user-interface")))))))) {
          current = -1;
          current_pool = -1;
          const _p = "bgp";
          if (!(head === _p)) {
            in_bgp = false;
          }
          const _p$2 = "ospf";
          if (!(head === _p$2)) {
            in_ospf = false;
            current_area = "";
          }
        }
        if (head === "#" || (head === "return" || head === "quit")) {
          current = -1;
          in_vty = false;
          in_ospf = false;
          current_area = "";
          current_pool = -1;
          in_bgp = false;
          break _L;
        }
        if (head === "route-policy" && tokens.len >= 2) {
          if (1 >= tokens.len) {
            $panic();
          }
          const name = tokens.buf[1];
          let known = false;
          const _bind$2 = route_policies_defined.len;
          const _bind$3 = route_policies_defined.buf;
          let _tmp$2 = 0;
          while (true) {
            const _ = _tmp$2;
            if (_ < _bind$2) {
              const _foreach_element = _bind$3[_];
              const _defined_name = _foreach_element._0;
              if (_defined_name === name) {
                known = true;
              }
              _tmp$2 = _ + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          if (!known) {
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(route_policies_defined, { _0: name, _1: line_number });
          }
          const _bind$4 = tokens.len - 1 | 0;
          let _tmp$3 = 0;
          while (true) {
            const i = _tmp$3;
            if (i < _bind$4) {
              let _tmp$4;
              if (i < 0 || i >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[i]) === "node") {
                _tmp$4 = !_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(route_policies_with_node, name);
              } else {
                _tmp$4 = false;
              }
              if (_tmp$4) {
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(route_policies_with_node, name);
              }
              _tmp$3 = i + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          current = -1;
          current_pool = -1;
          in_vty = false;
          in_bgp = false;
          in_ospf = false;
          current_area = "";
          break _L;
        }
        let _tmp$2;
        if (head === "ip") {
          let _tmp$3;
          if (tokens.len >= 3) {
            if (1 >= tokens.len) {
              $panic();
            }
            _tmp$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "ip-prefix";
          } else {
            _tmp$3 = false;
          }
          _tmp$2 = _tmp$3;
        } else {
          _tmp$2 = false;
        }
        if (_tmp$2) {
          if (2 >= tokens.len) {
            $panic();
          }
          const name = tokens.buf[2];
          let known = false;
          const _bind$2 = ip_prefixes_defined.len;
          const _bind$3 = ip_prefixes_defined.buf;
          let _tmp$3 = 0;
          while (true) {
            const _ = _tmp$3;
            if (_ < _bind$2) {
              const _foreach_element = _bind$3[_];
              const _defined_name = _foreach_element._0;
              if (_defined_name === name) {
                known = true;
              }
              _tmp$3 = _ + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          if (!known) {
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(ip_prefixes_defined, { _0: name, _1: line_number });
          }
          current = -1;
          current_pool = -1;
          in_vty = false;
          in_bgp = false;
          in_ospf = false;
          current_area = "";
          break _L;
        }
        let _tmp$3;
        const _p = "description";
        if (!(head === _p)) {
          let _tmp$4;
          const _p$2 = "undo";
          if (!(head === _p$2)) {
            let _tmp$5;
            const _p$3 = "display";
            if (!(head === _p$3)) {
              const _p$4 = "sysname";
              _tmp$5 = !(head === _p$4);
            } else {
              _tmp$5 = false;
            }
            _tmp$4 = _tmp$5;
          } else {
            _tmp$4 = false;
          }
          _tmp$3 = _tmp$4;
        } else {
          _tmp$3 = false;
        }
        if (_tmp$3) {
          const _bind$2 = tokens.len - 1 | 0;
          let _tmp$4 = 0;
          while (true) {
            const i = _tmp$4;
            if (i < _bind$2) {
              if (i < 0 || i >= tokens.len) {
                $panic();
              }
              const key = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[i]);
              if (key === "route-policy" || key === "ip-prefix") {
                const _bind$3 = i + 1 | 0;
                if (_bind$3 < 0 || _bind$3 >= tokens.len) {
                  $panic();
                }
                const ref_name = tokens.buf[_bind$3];
                const ref_lower = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(ref_name);
                let _tmp$5;
                const _p$2 = "import";
                if (!(ref_lower === _p$2)) {
                  let _tmp$6;
                  const _p$3 = "export";
                  if (!(ref_lower === _p$3)) {
                    let _tmp$7;
                    const _p$4 = "permit";
                    if (!(ref_lower === _p$4)) {
                      let _tmp$8;
                      const _p$5 = "deny";
                      if (!(ref_lower === _p$5)) {
                        const _p$6 = "node";
                        _tmp$8 = !(ref_lower === _p$6);
                      } else {
                        _tmp$8 = false;
                      }
                      _tmp$7 = _tmp$8;
                    } else {
                      _tmp$7 = false;
                    }
                    _tmp$6 = _tmp$7;
                  } else {
                    _tmp$6 = false;
                  }
                  _tmp$5 = _tmp$6;
                } else {
                  _tmp$5 = false;
                }
                if (_tmp$5) {
                  if (key === "route-policy") {
                    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(route_policy_refs, { _0: ref_name, _1: line_number });
                  } else {
                    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(ip_prefix_refs, { _0: ref_name, _1: line_number });
                  }
                }
              }
              _tmp$4 = i + 1 | 0;
              continue;
            } else {
              break;
            }
          }
        }
        if (head === "bgp" && current < 0) {
          in_bgp = true;
          bgp_line = line_number;
          if (tokens.len >= 2) {
            if (1 >= tokens.len) {
              $panic();
            }
            const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[1]);
            if (_bind$2 === undefined) {
            } else {
              const _Some = _bind$2;
              const _v = _Some;
              bgp_local_as = _v;
            }
          }
          break _L;
        }
        if (in_bgp && (head === "peer" && tokens.len >= 2)) {
          if (1 >= tokens.len) {
            $panic();
          }
          const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[1]);
          if (_bind$2 === undefined) {
          } else {
            const _Some = _bind$2;
            const _peer_value = _Some;
            let found = -1;
            const _bind$3 = bgp_peers.len;
            let _tmp$4 = 0;
            while (true) {
              const i = _tmp$4;
              if (i < _bind$3) {
                if (i < 0 || i >= bgp_peers.len) {
                  $panic();
                }
                if (BigInt.asUintN(64, bgp_peers.buf[i].peer_value) === BigInt.asUintN(64, _peer_value)) {
                  found = i;
                }
                _tmp$4 = i + 1 | 0;
                continue;
              } else {
                break;
              }
            }
            if (found < 0) {
              if (1 >= tokens.len) {
                $panic();
              }
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(bgp_peers, new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor7BgpPeer(tokens.buf[1], _peer_value, line_number, -1, 0, false));
              found = bgp_peers.len - 1 | 0;
            }
            const _bind$4 = found;
            if (_bind$4 < 0 || _bind$4 >= bgp_peers.len) {
              $panic();
            }
            const peer = bgp_peers.buf[_bind$4];
            const _bind$5 = tokens.len - 1 | 0;
            let _tmp$5 = 0;
            while (true) {
              const i = _tmp$5;
              if (i < _bind$5) {
                if (i < 0 || i >= tokens.len) {
                  $panic();
                }
                const key = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[i]);
                if (key === "as-number") {
                  const _bind$6 = i + 1 | 0;
                  if (_bind$6 < 0 || _bind$6 >= tokens.len) {
                    $panic();
                  }
                  const _bind$7 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[_bind$6]);
                  if (_bind$7 === undefined) {
                  } else {
                    const _Some$2 = _bind$7;
                    const _v = _Some$2;
                    peer.as_number = _v;
                    peer.as_line = line_number;
                  }
                } else {
                  if (key === "ebgp-max-hop" || key === "connect-interface") {
                    peer.multihop = true;
                  }
                }
                _tmp$5 = i + 1 | 0;
                continue;
              } else {
                break;
              }
            }
          }
          break _L;
        }
        if (in_bgp && (head === "network" && tokens.len >= 2)) {
          if (1 >= tokens.len) {
            $panic();
          }
          let net_text = tokens.buf[1];
          let prefix = -1;
          if (1 >= tokens.len) {
            $panic();
          }
          if (_M0MPC16string6String8contains(tokens.buf[1], _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1256)) {
            const parts = new _M0TPB5ArrayGsE([], 0);
            let cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            if (1 >= tokens.len) {
              $panic();
            }
            const _bind$2 = tokens.buf[1];
            const _bind$3 = _bind$2.length;
            let _tmp$4 = 0;
            while (true) {
              const _string_index = _tmp$4;
              if (_string_index < _bind$3) {
                let _decoded_next_string_index;
                let _decoded_char;
                _L$2: {
                  const _bind$4 = _bind$2.charCodeAt(_string_index);
                  if (_bind$4 >= 55296 && _bind$4 <= 56319 && (_string_index + 1 | 0) < _bind$3) {
                    const _bind$5 = _bind$2.charCodeAt(_string_index + 1 | 0);
                    if (_bind$5 >= 56320 && _bind$5 <= 57343) {
                      const _tmp$5 = _string_index + 2 | 0;
                      const _p$2 = (((Math.imul(_bind$4 - 55296 | 0, 1024) | 0) + _bind$5 | 0) - 56320 | 0) + 65536 | 0;
                      _decoded_next_string_index = _tmp$5;
                      _decoded_char = _p$2;
                      break _L$2;
                    } else {
                      const _tmp$5 = _string_index + 1 | 0;
                      const _p$2 = _bind$4;
                      _decoded_next_string_index = _tmp$5;
                      _decoded_char = _p$2;
                      break _L$2;
                    }
                  } else {
                    const _tmp$5 = _string_index + 1 | 0;
                    const _p$2 = _bind$4;
                    _decoded_next_string_index = _tmp$5;
                    _decoded_char = _p$2;
                    break _L$2;
                  }
                }
                if (_decoded_char === 47) {
                  const _p$2 = cur;
                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p$2.val);
                  cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                } else {
                  _M0IPB13StringBuilderPB6Logger11write__char(cur, _decoded_char);
                }
                _tmp$4 = _decoded_next_string_index;
                continue;
              } else {
                break;
              }
            }
            const _p$2 = cur;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p$2.val);
            if (parts.len === 2) {
              if (0 >= parts.len) {
                $panic();
              }
              net_text = parts.buf[0];
              if (1 >= parts.len) {
                $panic();
              }
              const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(parts.buf[1]);
              if (_bind$4 === undefined) {
              } else {
                const _Some = _bind$4;
                const _v = _Some;
                prefix = _v;
              }
            }
          } else {
            if (tokens.len >= 3) {
              if (2 >= tokens.len) {
                $panic();
              }
              if (_M0MPC16string6String8contains(tokens.buf[2], _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1257)) {
                if (2 >= tokens.len) {
                  $panic();
                }
                const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16mask__to__prefix(tokens.buf[2]);
                if (_bind$2 === undefined) {
                } else {
                  const _Some = _bind$2;
                  const _v = _Some;
                  prefix = _v;
                }
              } else {
                if (2 >= tokens.len) {
                  $panic();
                }
                const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[2]);
                if (_bind$2 === undefined) {
                } else {
                  const _Some = _bind$2;
                  const _v = _Some;
                  prefix = _v;
                }
              }
            }
          }
          const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(net_text);
          if (_bind$2 === undefined) {
          } else {
            const _Some = _bind$2;
            const _v = _Some;
            if (prefix >= 0 && prefix <= 32) {
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(bgp_networks, new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor10BgpNetwork(net_text, _v, prefix, line_number));
            }
          }
          break _L;
        }
        if (head === "ospf" && current < 0) {
          in_ospf = true;
          current_area = "";
          break _L;
        }
        if (in_ospf && (head === "area" && tokens.len >= 2)) {
          if (1 >= tokens.len) {
            $panic();
          }
          current_area = tokens.buf[1];
          break _L;
        }
        if (in_ospf && (head === "network" && tokens.len >= 3)) {
          if (1 >= tokens.len) {
            $panic();
          }
          const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[1]);
          if (2 >= tokens.len) {
            $panic();
          }
          const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[2]);
          if (_bind$2 === undefined) {
          } else {
            const _Some = _bind$2;
            const _network = _Some;
            if (_bind$3 === undefined) {
            } else {
              const _Some$2 = _bind$3;
              const _wildcard = _Some$2;
              if (1 >= tokens.len) {
                $panic();
              }
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(ospf_networks, new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor11OspfNetwork(tokens.buf[1], _network, _wildcard, current_area, line_number));
            }
          }
          break _L;
        }
        let _tmp$4;
        if (head === "ip") {
          let _tmp$5;
          if (tokens.len >= 4) {
            if (1 >= tokens.len) {
              $panic();
            }
            _tmp$5 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "route-static";
          } else {
            _tmp$5 = false;
          }
          _tmp$4 = _tmp$5;
        } else {
          _tmp$4 = false;
        }
        if (_tmp$4) {
          if (2 >= tokens.len) {
            $panic();
          }
          let dest_text = tokens.buf[2];
          let prefix = -1;
          let nexthop_index = 4;
          if (2 >= tokens.len) {
            $panic();
          }
          if (_M0MPC16string6String8contains(tokens.buf[2], _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1258)) {
            const parts = new _M0TPB5ArrayGsE([], 0);
            let cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            if (2 >= tokens.len) {
              $panic();
            }
            const _bind$2 = tokens.buf[2];
            const _bind$3 = _bind$2.length;
            let _tmp$5 = 0;
            while (true) {
              const _string_index = _tmp$5;
              if (_string_index < _bind$3) {
                let _decoded_next_string_index;
                let _decoded_char;
                _L$2: {
                  const _bind$4 = _bind$2.charCodeAt(_string_index);
                  if (_bind$4 >= 55296 && _bind$4 <= 56319 && (_string_index + 1 | 0) < _bind$3) {
                    const _bind$5 = _bind$2.charCodeAt(_string_index + 1 | 0);
                    if (_bind$5 >= 56320 && _bind$5 <= 57343) {
                      const _tmp$6 = _string_index + 2 | 0;
                      const _p$2 = (((Math.imul(_bind$4 - 55296 | 0, 1024) | 0) + _bind$5 | 0) - 56320 | 0) + 65536 | 0;
                      _decoded_next_string_index = _tmp$6;
                      _decoded_char = _p$2;
                      break _L$2;
                    } else {
                      const _tmp$6 = _string_index + 1 | 0;
                      const _p$2 = _bind$4;
                      _decoded_next_string_index = _tmp$6;
                      _decoded_char = _p$2;
                      break _L$2;
                    }
                  } else {
                    const _tmp$6 = _string_index + 1 | 0;
                    const _p$2 = _bind$4;
                    _decoded_next_string_index = _tmp$6;
                    _decoded_char = _p$2;
                    break _L$2;
                  }
                }
                if (_decoded_char === 47) {
                  const _p$2 = cur;
                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p$2.val);
                  cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                } else {
                  _M0IPB13StringBuilderPB6Logger11write__char(cur, _decoded_char);
                }
                _tmp$5 = _decoded_next_string_index;
                continue;
              } else {
                break;
              }
            }
            const _p$2 = cur;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p$2.val);
            if (parts.len === 2) {
              if (0 >= parts.len) {
                $panic();
              }
              dest_text = parts.buf[0];
              if (1 >= parts.len) {
                $panic();
              }
              const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(parts.buf[1]);
              if (_bind$4 === undefined) {
              } else {
                const _Some = _bind$4;
                const _v = _Some;
                prefix = _v;
              }
              nexthop_index = 3;
            }
          } else {
            if (3 >= tokens.len) {
              $panic();
            }
            if (_M0MPC16string6String8contains(tokens.buf[3], _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1259)) {
              if (3 >= tokens.len) {
                $panic();
              }
              const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16mask__to__prefix(tokens.buf[3]);
              if (_bind$2 === undefined) {
              } else {
                const _Some = _bind$2;
                const _v = _Some;
                prefix = _v;
              }
            } else {
              if (3 >= tokens.len) {
                $panic();
              }
              const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[3]);
              if (_bind$2 === undefined) {
              } else {
                const _Some = _bind$2;
                const _v = _Some;
                prefix = _v;
              }
            }
          }
          if (nexthop_index < tokens.len) {
            const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(dest_text);
            const _bind$3 = nexthop_index;
            if (_bind$3 < 0 || _bind$3 >= tokens.len) {
              $panic();
            }
            const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[_bind$3]);
            if (_bind$2 === undefined) {
            } else {
              const _Some = _bind$2;
              const _dest = _Some;
              if (_bind$4 === undefined) {
              } else {
                const _Some$2 = _bind$4;
                const _nexthop = _Some$2;
                if (prefix >= 0 && prefix <= 32) {
                  const _tmp$5 = dest_text;
                  const _tmp$6 = prefix;
                  const _bind$5 = nexthop_index;
                  if (_bind$5 < 0 || _bind$5 >= tokens.len) {
                    $panic();
                  }
                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(static_routes, new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor11StaticRoute(_tmp$5, _dest, _tmp$6, tokens.buf[_bind$5], _nexthop, line_number));
                }
              }
            }
          }
          current = -1;
          in_ospf = false;
          break _L;
        }
        let _tmp$5;
        if (head === "dhcp") {
          let _tmp$6;
          if (tokens.len >= 2) {
            if (1 >= tokens.len) {
              $panic();
            }
            _tmp$6 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "enable";
          } else {
            _tmp$6 = false;
          }
          _tmp$5 = _tmp$6;
        } else {
          _tmp$5 = false;
        }
        if (_tmp$5) {
          dhcp_enabled = true;
          break _L;
        }
        let _tmp$6;
        if (current < 0) {
          let _tmp$7;
          if (head === "dhcp") {
            let _tmp$8;
            if (tokens.len >= 3) {
              let _tmp$9;
              if (1 >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "snooping") {
                if (2 >= tokens.len) {
                  $panic();
                }
                _tmp$9 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "enable";
              } else {
                _tmp$9 = false;
              }
              _tmp$8 = _tmp$9;
            } else {
              _tmp$8 = false;
            }
            _tmp$7 = _tmp$8;
          } else {
            _tmp$7 = false;
          }
          _tmp$6 = _tmp$7;
        } else {
          _tmp$6 = false;
        }
        if (_tmp$6) {
          dhcp_snooping_global = true;
          dhcp_snooping_global_line = line_number;
          break _L;
        }
        let _tmp$7;
        if (current < 0) {
          let _tmp$8;
          if (head === "undo") {
            let _tmp$9;
            if (tokens.len >= 4) {
              let _tmp$10;
              if (1 >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "dhcp") {
                let _tmp$11;
                if (2 >= tokens.len) {
                  $panic();
                }
                if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "snooping") {
                  if (3 >= tokens.len) {
                    $panic();
                  }
                  _tmp$11 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "enable";
                } else {
                  _tmp$11 = false;
                }
                _tmp$10 = _tmp$11;
              } else {
                _tmp$10 = false;
              }
              _tmp$9 = _tmp$10;
            } else {
              _tmp$9 = false;
            }
            _tmp$8 = _tmp$9;
          } else {
            _tmp$8 = false;
          }
          _tmp$7 = _tmp$8;
        } else {
          _tmp$7 = false;
        }
        if (_tmp$7) {
          dhcp_snooping_global = false;
          dhcp_snooping_global_line = 0;
          break _L;
        }
        let _tmp$8;
        if (!indented) {
          let _tmp$9;
          if (head === "stelnet") {
            let _tmp$10;
            if (tokens.len >= 3) {
              let _tmp$11;
              if (1 >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "server") {
                if (2 >= tokens.len) {
                  $panic();
                }
                _tmp$11 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "enable";
              } else {
                _tmp$11 = false;
              }
              _tmp$10 = _tmp$11;
            } else {
              _tmp$10 = false;
            }
            _tmp$9 = _tmp$10;
          } else {
            _tmp$9 = false;
          }
          _tmp$8 = _tmp$9;
        } else {
          _tmp$8 = false;
        }
        if (_tmp$8) {
          stelnet_line = line_number;
          current = -1;
          in_vty = false;
          break _L;
        }
        let _tmp$9;
        if (!indented) {
          let _tmp$10;
          if (head === "undo") {
            let _tmp$11;
            if (tokens.len >= 4) {
              let _tmp$12;
              if (1 >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "stelnet") {
                let _tmp$13;
                if (2 >= tokens.len) {
                  $panic();
                }
                if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "server") {
                  if (3 >= tokens.len) {
                    $panic();
                  }
                  _tmp$13 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "enable";
                } else {
                  _tmp$13 = false;
                }
                _tmp$12 = _tmp$13;
              } else {
                _tmp$12 = false;
              }
              _tmp$11 = _tmp$12;
            } else {
              _tmp$11 = false;
            }
            _tmp$10 = _tmp$11;
          } else {
            _tmp$10 = false;
          }
          _tmp$9 = _tmp$10;
        } else {
          _tmp$9 = false;
        }
        if (_tmp$9) {
          stelnet_line = 0;
          break _L;
        }
        let _tmp$10;
        if (!indented) {
          let _tmp$11;
          if (head === "ssh") {
            let _tmp$12;
            if (tokens.len >= 3) {
              if (1 >= tokens.len) {
                $panic();
              }
              _tmp$12 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "user";
            } else {
              _tmp$12 = false;
            }
            _tmp$11 = _tmp$12;
          } else {
            _tmp$11 = false;
          }
          _tmp$10 = _tmp$11;
        } else {
          _tmp$10 = false;
        }
        if (_tmp$10) {
          if (2 >= tokens.len) {
            $panic();
          }
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(ssh_users, { _0: tokens.buf[2], _1: line_number });
          current = -1;
          in_vty = false;
          break _L;
        }
        let _tmp$11;
        if (!indented) {
          let _tmp$12;
          if (head === "rsa") {
            let _tmp$13;
            if (tokens.len >= 2) {
              if (1 >= tokens.len) {
                $panic();
              }
              _tmp$13 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "local-key-pair";
            } else {
              _tmp$13 = false;
            }
            _tmp$12 = _tmp$13;
          } else {
            _tmp$12 = false;
          }
          _tmp$11 = _tmp$12;
        } else {
          _tmp$11 = false;
        }
        if (_tmp$11) {
          rsa_key_line = line_number;
          current = -1;
          in_vty = false;
          break _L;
        }
        let _tmp$12;
        if (head === "ip") {
          let _tmp$13;
          if (tokens.len >= 3) {
            if (1 >= tokens.len) {
              $panic();
            }
            _tmp$13 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "pool";
          } else {
            _tmp$13 = false;
          }
          _tmp$12 = _tmp$13;
        } else {
          _tmp$12 = false;
        }
        if (_tmp$12) {
          if (2 >= tokens.len) {
            $panic();
          }
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(dhcp_pools, new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor8DhcpPool(tokens.buf[2], line_number, 18446744073709551615n, -1, "", 18446744073709551615n, 0));
          current_pool = dhcp_pools.len - 1 | 0;
          current = -1;
          in_ospf = false;
          break _L;
        }
        if (current_pool >= 0 && (head === "network" && tokens.len >= 3)) {
          const _bind$2 = current_pool;
          if (_bind$2 < 0 || _bind$2 >= dhcp_pools.len) {
            $panic();
          }
          const pool = dhcp_pools.buf[_bind$2];
          if (1 >= tokens.len) {
            $panic();
          }
          const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[1]);
          if (_bind$3 === undefined) {
          } else {
            const _Some = _bind$3;
            const _v = _Some;
            pool.network_value = _v;
          }
          let mask_index;
          let _tmp$13;
          if (tokens.len >= 4) {
            if (2 >= tokens.len) {
              $panic();
            }
            _tmp$13 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "mask";
          } else {
            _tmp$13 = false;
          }
          if (_tmp$13) {
            mask_index = 3;
          } else {
            mask_index = 2;
          }
          if (mask_index < tokens.len) {
            if (mask_index < 0 || mask_index >= tokens.len) {
              $panic();
            }
            if (_M0MPC16string6String8contains(tokens.buf[mask_index], _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__configN6recordS1260)) {
              if (mask_index < 0 || mask_index >= tokens.len) {
                $panic();
              }
              const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16mask__to__prefix(tokens.buf[mask_index]);
              if (_bind$4 === undefined) {
              } else {
                const _Some = _bind$4;
                const _v = _Some;
                pool.prefix = _v;
              }
            } else {
              if (mask_index < 0 || mask_index >= tokens.len) {
                $panic();
              }
              const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[mask_index]);
              if (_bind$4 === undefined) {
              } else {
                const _Some = _bind$4;
                const _v = _Some;
                pool.prefix = _v;
              }
            }
          }
          break _L;
        }
        if (current_pool >= 0 && (head === "gateway-list" && tokens.len >= 2)) {
          const _bind$2 = current_pool;
          if (_bind$2 < 0 || _bind$2 >= dhcp_pools.len) {
            $panic();
          }
          const pool = dhcp_pools.buf[_bind$2];
          if (1 >= tokens.len) {
            $panic();
          }
          pool.gateway_text = tokens.buf[1];
          pool.gateway_line = line_number;
          if (1 >= tokens.len) {
            $panic();
          }
          const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[1]);
          if (_bind$3 === undefined) {
          } else {
            const _Some = _bind$3;
            const _v = _Some;
            pool.gateway_value = _v;
          }
          break _L;
        }
        if (head === "acl" && tokens.len >= 2) {
          if (1 >= tokens.len) {
            $panic();
          }
          const second = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]);
          if ((second === "number" || second === "name") && tokens.len >= 3) {
            if (2 >= tokens.len) {
              $panic();
            }
            if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(acls_defined, tokens.buf[2])) {
              if (2 >= tokens.len) {
                $panic();
              }
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(acls_defined, tokens.buf[2]);
            }
          } else {
            let _tmp$13;
            const _p$2 = "number";
            if (!(second === _p$2)) {
              const _p$3 = "name";
              _tmp$13 = !(second === _p$3);
            } else {
              _tmp$13 = false;
            }
            if (_tmp$13) {
              if (1 >= tokens.len) {
                $panic();
              }
              if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(acls_defined, tokens.buf[1])) {
                if (1 >= tokens.len) {
                  $panic();
                }
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(acls_defined, tokens.buf[1]);
              }
            }
          }
          current = -1;
          in_ospf = false;
          break _L;
        }
        if (head === "vlan" && tokens.len >= 2) {
          if (1 >= tokens.len) {
            $panic();
          }
          if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "batch") {
            const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17parse__vlan__list(tokens, 2);
            const _bind$3 = _bind$2.len;
            const _bind$4 = _bind$2.buf;
            let _tmp$13 = 0;
            while (true) {
              const _ = _tmp$13;
              if (_ < _bind$3) {
                const vlan = _bind$4[_];
                if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(vlans, vlan)) {
                  _M0MPC15array5Array4pushGiE(vlans, vlan);
                }
                _tmp$13 = _ + 1 | 0;
                continue;
              } else {
                break;
              }
            }
          } else {
            if (1 >= tokens.len) {
              $panic();
            }
            const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[1]);
            if (_bind$2 === undefined) {
            } else {
              const _Some = _bind$2;
              const _vlan = _Some;
              if (_vlan >= 1 && (_vlan <= 4094 && !_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(vlans, _vlan))) {
                _M0MPC15array5Array4pushGiE(vlans, _vlan);
              }
            }
          }
          current = -1;
          in_ospf = false;
          break _L;
        }
        if (head === "stp" && (current < 0 && tokens.len >= 3)) {
          if (1 >= tokens.len) {
            $panic();
          }
          if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "priority") {
            if (2 >= tokens.len) {
              $panic();
            }
            const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[2]);
            if (_bind$2 === undefined) {
            } else {
              const _Some = _bind$2;
              const _v = _Some;
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(stp_priorities, { _0: "根桥", _1: _v, _2: line_number });
            }
          } else {
            let _tmp$13;
            if (1 >= tokens.len) {
              $panic();
            }
            if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "instance") {
              let _tmp$14;
              if (tokens.len >= 5) {
                if (3 >= tokens.len) {
                  $panic();
                }
                _tmp$14 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "priority";
              } else {
                _tmp$14 = false;
              }
              _tmp$13 = _tmp$14;
            } else {
              _tmp$13 = false;
            }
            if (_tmp$13) {
              if (4 >= tokens.len) {
                $panic();
              }
              const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[4]);
              if (_bind$2 === undefined) {
              } else {
                const _Some = _bind$2;
                const _v = _Some;
                const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                const _p$2 = "实例 ";
                _string_builder.val = `${_string_builder.val}${_p$2}`;
                if (2 >= tokens.len) {
                  $panic();
                }
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, tokens.buf[2]);
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(stp_priorities, { _0: _string_builder.val, _1: _v, _2: line_number });
              }
            }
          }
          break _L;
        }
        let _tmp$13;
        if (head === "nat") {
          let _tmp$14;
          if (current < 0) {
            let _tmp$15;
            if (tokens.len >= 5) {
              if (1 >= tokens.len) {
                $panic();
              }
              _tmp$15 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "address-group";
            } else {
              _tmp$15 = false;
            }
            _tmp$14 = _tmp$15;
          } else {
            _tmp$14 = false;
          }
          _tmp$13 = _tmp$14;
        } else {
          _tmp$13 = false;
        }
        if (_tmp$13) {
          if (3 >= tokens.len) {
            $panic();
          }
          const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[3]);
          if (4 >= tokens.len) {
            $panic();
          }
          const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[4]);
          if (_bind$2 === undefined) {
          } else {
            const _Some = _bind$2;
            const _start_v = _Some;
            if (_bind$3 === undefined) {
            } else {
              const _Some$2 = _bind$3;
              const _end_v = _Some$2;
              if (2 >= tokens.len) {
                $panic();
              }
              const _tmp$14 = tokens.buf[2];
              if (3 >= tokens.len) {
                $panic();
              }
              const _tmp$15 = tokens.buf[3];
              if (4 >= tokens.len) {
                $panic();
              }
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(nat_groups, new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor8NatGroup(_tmp$14, _tmp$15, _start_v, tokens.buf[4], _end_v, line_number));
            }
          }
          break _L;
        }
        if (!indented && head === "snmp-agent") {
          const _bind$2 = tokens.len - 2 | 0;
          let _tmp$14 = 0;
          while (true) {
            const i = _tmp$14;
            if (i < _bind$2) {
              if (i < 0 || i >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[i]) === "community") {
                const _bind$3 = i + 1 | 0;
                if (_bind$3 < 0 || _bind$3 >= tokens.len) {
                  $panic();
                }
                const kind = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[_bind$3]);
                const _bind$4 = i + 2 | 0;
                if (_bind$4 < 0 || _bind$4 >= tokens.len) {
                  $panic();
                }
                const value = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[_bind$4]);
                if ((kind === "read" || kind === "write") && (value === "public" || value === "private")) {
                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(snmp_default_communities, { _0: kind, _1: line_number });
                }
              }
              _tmp$14 = i + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          current = -1;
          in_vty = false;
          break _L;
        }
        let _tmp$14;
        if (!indented) {
          let _tmp$15;
          if (head === "telnet") {
            let _tmp$16;
            if (tokens.len >= 3) {
              let _tmp$17;
              if (1 >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "server") {
                if (2 >= tokens.len) {
                  $panic();
                }
                _tmp$17 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "enable";
              } else {
                _tmp$17 = false;
              }
              _tmp$16 = _tmp$17;
            } else {
              _tmp$16 = false;
            }
            _tmp$15 = _tmp$16;
          } else {
            _tmp$15 = false;
          }
          _tmp$14 = _tmp$15;
        } else {
          _tmp$14 = false;
        }
        if (_tmp$14) {
          telnet_line = line_number;
          current = -1;
          in_vty = false;
          break _L;
        }
        let _tmp$15;
        if (!indented) {
          let _tmp$16;
          if (head === "undo") {
            let _tmp$17;
            if (tokens.len >= 4) {
              let _tmp$18;
              if (1 >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "telnet") {
                let _tmp$19;
                if (2 >= tokens.len) {
                  $panic();
                }
                if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "server") {
                  if (3 >= tokens.len) {
                    $panic();
                  }
                  _tmp$19 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "enable";
                } else {
                  _tmp$19 = false;
                }
                _tmp$18 = _tmp$19;
              } else {
                _tmp$18 = false;
              }
              _tmp$17 = _tmp$18;
            } else {
              _tmp$17 = false;
            }
            _tmp$16 = _tmp$17;
          } else {
            _tmp$16 = false;
          }
          _tmp$15 = _tmp$16;
        } else {
          _tmp$15 = false;
        }
        if (_tmp$15) {
          telnet_line = 0;
          break _L;
        }
        if (!indented && (head === "user-interface" && tokens.len >= 2)) {
          if (1 >= tokens.len) {
            $panic();
          }
          in_vty = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "vty";
          current = -1;
          break _L;
        }
        if (in_vty && (head === "authentication-mode" && tokens.len >= 2)) {
          if (1 >= tokens.len) {
            $panic();
          }
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(vty_auth_modes, { _0: _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]), _1: line_number });
          break _L;
        }
        let _tmp$16;
        if (in_vty) {
          let _tmp$17;
          if (head === "protocol") {
            let _tmp$18;
            if (tokens.len >= 3) {
              if (1 >= tokens.len) {
                $panic();
              }
              _tmp$18 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "inbound";
            } else {
              _tmp$18 = false;
            }
            _tmp$17 = _tmp$18;
          } else {
            _tmp$17 = false;
          }
          _tmp$16 = _tmp$17;
        } else {
          _tmp$16 = false;
        }
        if (_tmp$16) {
          if (2 >= tokens.len) {
            $panic();
          }
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(vty_protocols, { _0: _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]), _1: line_number });
          break _L;
        }
        if (head === "local-user" && tokens.len >= 2) {
          local_user_count = local_user_count + 1 | 0;
          break _L;
        }
        if (head === "interface" && tokens.len >= 2) {
          in_vty = false;
          in_ospf = false;
          in_bgp = false;
          if (1 >= tokens.len) {
            $panic();
          }
          const name = tokens.buf[1];
          const lower_name = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(name);
          let lo = 0;
          let hi = sorted_iface_names.len;
          while (true) {
            if (lo < hi) {
              const mid = (lo + hi | 0) / 2 | 0;
              if (mid < 0 || mid >= sorted_iface_names.len) {
                $panic();
              }
              if (_M0IP016_24default__implPB7Compare2ltGsE(sorted_iface_names.buf[mid], lower_name)) {
                lo = mid + 1 | 0;
              } else {
                hi = mid;
              }
              continue;
            } else {
              break;
            }
          }
          let _tmp$17;
          if (lo < sorted_iface_names.len) {
            const _bind$2 = lo;
            if (_bind$2 < 0 || _bind$2 >= sorted_iface_names.len) {
              $panic();
            }
            _tmp$17 = sorted_iface_names.buf[_bind$2] === lower_name;
          } else {
            _tmp$17 = false;
          }
          if (_tmp$17) {
            const _bind$2 = lo;
            if (_bind$2 < 0 || _bind$2 >= sorted_iface_index.len) {
              $panic();
            }
            current = sorted_iface_index.buf[_bind$2];
          } else {
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(interfaces, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14new__interface(name, line_number));
            current = interfaces.len - 1 | 0;
            _M0MPC15array5Array6insertGsE(sorted_iface_names, lo, lower_name);
            _M0MPC15array5Array6insertGiE(sorted_iface_index, lo, current);
          }
          break _L;
        }
        if (current < 0) {
          break _L;
        }
        const _bind$2 = current;
        if (_bind$2 < 0 || _bind$2 >= interfaces.len) {
          $panic();
        }
        const iface = interfaces.buf[_bind$2];
        if (head === "port" && tokens.len >= 3) {
          if (1 >= tokens.len) {
            $panic();
          }
          const second = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]);
          if (second === "link-type") {
            if (2 >= tokens.len) {
              $panic();
            }
            iface.link_type = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]);
          } else {
            let _tmp$17;
            if (second === "default") {
              let _tmp$18;
              if (2 >= tokens.len) {
                $panic();
              }
              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "vlan") {
                _tmp$18 = tokens.len >= 4;
              } else {
                _tmp$18 = false;
              }
              _tmp$17 = _tmp$18;
            } else {
              _tmp$17 = false;
            }
            if (_tmp$17) {
              if (3 >= tokens.len) {
                $panic();
              }
              const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[3]);
              if (_bind$3 === undefined) {
              } else {
                const _Some = _bind$3;
                const _vlan = _Some;
                iface.default_vlan = _vlan;
                iface.default_vlan_line = line_number;
              }
            } else {
              if (second === "trunk" && tokens.len >= 4) {
                if (2 >= tokens.len) {
                  $panic();
                }
                const third = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]);
                let _tmp$18;
                if (third === "allow-pass") {
                  if (3 >= tokens.len) {
                    $panic();
                  }
                  _tmp$18 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "vlan";
                } else {
                  _tmp$18 = false;
                }
                if (_tmp$18) {
                  let _tmp$19;
                  if (tokens.len >= 5) {
                    if (4 >= tokens.len) {
                      $panic();
                    }
                    _tmp$19 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[4]) === "all";
                  } else {
                    _tmp$19 = false;
                  }
                  if (_tmp$19) {
                    iface.allow_all = true;
                  } else {
                    const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17parse__vlan__list(tokens, 4);
                    const _bind$4 = _bind$3.len;
                    const _bind$5 = _bind$3.buf;
                    let _tmp$20 = 0;
                    while (true) {
                      const _ = _tmp$20;
                      if (_ < _bind$4) {
                        const vlan = _bind$5[_];
                        if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(iface.allow_pass, vlan)) {
                          _M0MPC15array5Array4pushGiE(iface.allow_pass, vlan);
                        }
                        _tmp$20 = _ + 1 | 0;
                        continue;
                      } else {
                        break;
                      }
                    }
                  }
                  iface.allow_pass_line = line_number;
                } else {
                  let _tmp$19;
                  if (third === "pvid") {
                    let _tmp$20;
                    if (3 >= tokens.len) {
                      $panic();
                    }
                    if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "vlan") {
                      _tmp$20 = tokens.len >= 5;
                    } else {
                      _tmp$20 = false;
                    }
                    _tmp$19 = _tmp$20;
                  } else {
                    _tmp$19 = false;
                  }
                  if (_tmp$19) {
                    if (4 >= tokens.len) {
                      $panic();
                    }
                    const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[4]);
                    if (_bind$3 === undefined) {
                    } else {
                      const _Some = _bind$3;
                      const _vlan = _Some;
                      iface.pvid_vlan = _vlan;
                      iface.pvid_line = line_number;
                    }
                  }
                }
              }
            }
          }
        } else {
          let _tmp$17;
          if (head === "ip") {
            let _tmp$18;
            if (tokens.len >= 3) {
              if (1 >= tokens.len) {
                $panic();
              }
              _tmp$18 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "address";
            } else {
              _tmp$18 = false;
            }
            _tmp$17 = _tmp$18;
          } else {
            _tmp$17 = false;
          }
          if (_tmp$17) {
            _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18parse__ip__address(iface, tokens, line_number);
          } else {
            let _tmp$18;
            if (head === "ospf") {
              let _tmp$19;
              if (tokens.len >= 2) {
                if (1 >= tokens.len) {
                  $panic();
                }
                _tmp$19 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "enable";
              } else {
                _tmp$19 = false;
              }
              _tmp$18 = _tmp$19;
            } else {
              _tmp$18 = false;
            }
            if (_tmp$18) {
              const _bind$3 = tokens.len - 1 | 0;
              let _tmp$19 = 0;
              while (true) {
                const i = _tmp$19;
                if (i < _bind$3) {
                  if (i < 0 || i >= tokens.len) {
                    $panic();
                  }
                  if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[i]) === "area") {
                    const _tmp$20 = iface.name;
                    const _bind$4 = i + 1 | 0;
                    if (_bind$4 < 0 || _bind$4 >= tokens.len) {
                      $panic();
                    }
                    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(ospf_interface_areas, { _0: _tmp$20, _1: tokens.buf[_bind$4], _2: line_number });
                  }
                  _tmp$19 = i + 1 | 0;
                  continue;
                } else {
                  break;
                }
              }
            } else {
              if (head === "traffic-filter") {
                const _bind$3 = tokens.len - 1 | 0;
                let _tmp$19 = 0;
                while (true) {
                  const i = _tmp$19;
                  if (i < _bind$3) {
                    if (i < 0 || i >= tokens.len) {
                      $panic();
                    }
                    if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[i]) === "acl") {
                      let ref_index = i + 1 | 0;
                      let _tmp$20;
                      const _bind$4 = ref_index;
                      if (_bind$4 < 0 || _bind$4 >= tokens.len) {
                        $panic();
                      }
                      if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[_bind$4]) === "name") {
                        _tmp$20 = (ref_index + 1 | 0) < tokens.len;
                      } else {
                        _tmp$20 = false;
                      }
                      if (_tmp$20) {
                        ref_index = ref_index + 1 | 0;
                      }
                      const _tmp$21 = iface.name;
                      const _bind$5 = ref_index;
                      if (_bind$5 < 0 || _bind$5 >= tokens.len) {
                        $panic();
                      }
                      _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(acl_refs, { _0: _tmp$21, _1: tokens.buf[_bind$5], _2: line_number });
                    }
                    _tmp$19 = i + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
              } else {
                let _tmp$19;
                if (head === "dhcp") {
                  let _tmp$20;
                  if (tokens.len >= 3) {
                    let _tmp$21;
                    if (1 >= tokens.len) {
                      $panic();
                    }
                    if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "select") {
                      if (2 >= tokens.len) {
                        $panic();
                      }
                      _tmp$21 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "global";
                    } else {
                      _tmp$21 = false;
                    }
                    _tmp$20 = _tmp$21;
                  } else {
                    _tmp$20 = false;
                  }
                  _tmp$19 = _tmp$20;
                } else {
                  _tmp$19 = false;
                }
                if (_tmp$19) {
                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(dhcp_global_ifaces, { _0: iface.name, _1: line_number });
                } else {
                  let _tmp$20;
                  if (head === "dhcp") {
                    let _tmp$21;
                    if (tokens.len >= 3) {
                      let _tmp$22;
                      if (1 >= tokens.len) {
                        $panic();
                      }
                      if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "select") {
                        if (2 >= tokens.len) {
                          $panic();
                        }
                        _tmp$22 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "relay";
                      } else {
                        _tmp$22 = false;
                      }
                      _tmp$21 = _tmp$22;
                    } else {
                      _tmp$21 = false;
                    }
                    _tmp$20 = _tmp$21;
                  } else {
                    _tmp$20 = false;
                  }
                  if (_tmp$20) {
                    iface.dhcp_select_relay = true;
                    iface.dhcp_select_relay_line = line_number;
                  } else {
                    let _tmp$21;
                    if (head === "dhcp") {
                      let _tmp$22;
                      if (tokens.len >= 4) {
                        let _tmp$23;
                        if (1 >= tokens.len) {
                          $panic();
                        }
                        if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "relay") {
                          if (2 >= tokens.len) {
                            $panic();
                          }
                          _tmp$23 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "server-ip";
                        } else {
                          _tmp$23 = false;
                        }
                        _tmp$22 = _tmp$23;
                      } else {
                        _tmp$22 = false;
                      }
                      _tmp$21 = _tmp$22;
                    } else {
                      _tmp$21 = false;
                    }
                    if (_tmp$21) {
                      const _tmp$22 = iface.dhcp_relay_servers;
                      if (3 >= tokens.len) {
                        $panic();
                      }
                      _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(_tmp$22, { _0: tokens.buf[3], _1: line_number });
                    } else {
                      if (head === "description" && tokens.len >= 2) {
                        const parts = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                        const _bind$3 = tokens.len;
                        let _tmp$22 = 1;
                        while (true) {
                          const i = _tmp$22;
                          if (i < _bind$3) {
                            if (i > 1) {
                              const _p$2 = " ";
                              parts.val = `${parts.val}${_p$2}`;
                            }
                            if (i < 0 || i >= tokens.len) {
                              $panic();
                            }
                            const _p$2 = tokens.buf[i];
                            parts.val = `${parts.val}${_p$2}`;
                            _tmp$22 = i + 1 | 0;
                            continue;
                          } else {
                            break;
                          }
                        }
                        iface.description = parts.val;
                        iface.description_line = line_number;
                      } else {
                        if (head === "eth-trunk" && tokens.len >= 2) {
                          if (1 >= tokens.len) {
                            $panic();
                          }
                          const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[1]);
                          if (_bind$3 === undefined) {
                          } else {
                            const _Some = _bind$3;
                            const _id = _Some;
                            iface.eth_trunk_id = _id;
                          }
                        } else {
                          if (head === "trunkport" && tokens.len >= 2) {
                            const _tmp$22 = iface.trunk_members;
                            if (1 >= tokens.len) {
                              $panic();
                            }
                            if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(_tmp$22, tokens.buf[1])) {
                              const _tmp$23 = iface.trunk_members;
                              if (1 >= tokens.len) {
                                $panic();
                              }
                              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(_tmp$23, tokens.buf[1]);
                            }
                          } else {
                            let _tmp$22;
                            if (head === "vrrp") {
                              let _tmp$23;
                              if (tokens.len >= 4) {
                                if (1 >= tokens.len) {
                                  $panic();
                                }
                                _tmp$23 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "vrid";
                              } else {
                                _tmp$23 = false;
                              }
                              _tmp$22 = _tmp$23;
                            } else {
                              _tmp$22 = false;
                            }
                            if (_tmp$22) {
                              if (2 >= tokens.len) {
                                $panic();
                              }
                              const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[2]);
                              if (_bind$3 === undefined) {
                              } else {
                                const _Some = _bind$3;
                                const _vrid = _Some;
                                let found = -1;
                                const _bind$4 = vrrp_entries.len;
                                let _tmp$23 = 0;
                                while (true) {
                                  const i = _tmp$23;
                                  if (i < _bind$4) {
                                    let _tmp$24;
                                    if (i < 0 || i >= vrrp_entries.len) {
                                      $panic();
                                    }
                                    if (vrrp_entries.buf[i].iface_name === iface.name) {
                                      if (i < 0 || i >= vrrp_entries.len) {
                                        $panic();
                                      }
                                      _tmp$24 = vrrp_entries.buf[i].vrid === _vrid;
                                    } else {
                                      _tmp$24 = false;
                                    }
                                    if (_tmp$24) {
                                      found = i;
                                    }
                                    _tmp$23 = i + 1 | 0;
                                    continue;
                                  } else {
                                    break;
                                  }
                                }
                                if (found < 0) {
                                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(vrrp_entries, new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor9VrrpEntry(iface.name, _vrid, line_number, "", 18446744073709551615n, 0, -1, 0));
                                  found = vrrp_entries.len - 1 | 0;
                                }
                                const _bind$5 = found;
                                if (_bind$5 < 0 || _bind$5 >= vrrp_entries.len) {
                                  $panic();
                                }
                                const entry = vrrp_entries.buf[_bind$5];
                                if (3 >= tokens.len) {
                                  $panic();
                                }
                                const key = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]);
                                if (key === "virtual-ip" && tokens.len >= 5) {
                                  if (4 >= tokens.len) {
                                    $panic();
                                  }
                                  entry.virtual_ip_text = tokens.buf[4];
                                  entry.virtual_ip_line = line_number;
                                  if (4 >= tokens.len) {
                                    $panic();
                                  }
                                  const _bind$6 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(tokens.buf[4]);
                                  if (_bind$6 === undefined) {
                                    entry.virtual_ip_value = 18446744073709551615n;
                                  } else {
                                    const _Some$2 = _bind$6;
                                    const _v = _Some$2;
                                    entry.virtual_ip_value = _v;
                                  }
                                } else {
                                  if (key === "priority" && tokens.len >= 5) {
                                    if (4 >= tokens.len) {
                                      $panic();
                                    }
                                    const _bind$6 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[4]);
                                    if (_bind$6 === undefined) {
                                    } else {
                                      const _Some$2 = _bind$6;
                                      const _v = _Some$2;
                                      entry.priority = _v;
                                      entry.priority_line = line_number;
                                    }
                                  }
                                }
                              }
                            } else {
                              let _tmp$23;
                              if (head === "stp") {
                                let _tmp$24;
                                if (tokens.len >= 4) {
                                  let _tmp$25;
                                  if (1 >= tokens.len) {
                                    $panic();
                                  }
                                  if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "port") {
                                    if (2 >= tokens.len) {
                                      $panic();
                                    }
                                    _tmp$25 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "priority";
                                  } else {
                                    _tmp$25 = false;
                                  }
                                  _tmp$24 = _tmp$25;
                                } else {
                                  _tmp$24 = false;
                                }
                                _tmp$23 = _tmp$24;
                              } else {
                                _tmp$23 = false;
                              }
                              if (_tmp$23) {
                                if (3 >= tokens.len) {
                                  $panic();
                                }
                                const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[3]);
                                if (_bind$3 === undefined) {
                                } else {
                                  const _Some = _bind$3;
                                  const _v = _Some;
                                  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                                  const _p$2 = "接口 ";
                                  _string_builder.val = `${_string_builder.val}${_p$2}`;
                                  _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
                                  const _p$3 = " 端口";
                                  _string_builder.val = `${_string_builder.val}${_p$3}`;
                                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(stp_priorities, { _0: _string_builder.val, _1: _v, _2: line_number });
                                }
                              } else {
                                let _tmp$24;
                                if (head === "nat") {
                                  let _tmp$25;
                                  if (tokens.len >= 3) {
                                    if (1 >= tokens.len) {
                                      $panic();
                                    }
                                    _tmp$25 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "outbound";
                                  } else {
                                    _tmp$25 = false;
                                  }
                                  _tmp$24 = _tmp$25;
                                } else {
                                  _tmp$24 = false;
                                }
                                if (_tmp$24) {
                                  let group_id = "";
                                  const _bind$3 = tokens.len - 1 | 0;
                                  let _tmp$25 = 0;
                                  while (true) {
                                    const i = _tmp$25;
                                    if (i < _bind$3) {
                                      if (i < 0 || i >= tokens.len) {
                                        $panic();
                                      }
                                      if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[i]) === "address-group") {
                                        const _bind$4 = i + 1 | 0;
                                        if (_bind$4 < 0 || _bind$4 >= tokens.len) {
                                          $panic();
                                        }
                                        group_id = tokens.buf[_bind$4];
                                      }
                                      _tmp$25 = i + 1 | 0;
                                      continue;
                                    } else {
                                      break;
                                    }
                                  }
                                  const _tmp$26 = iface.name;
                                  if (2 >= tokens.len) {
                                    $panic();
                                  }
                                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(nat_outbounds, { _0: _tmp$26, _1: tokens.buf[2], _2: group_id, _3: line_number });
                                } else {
                                  let _tmp$25;
                                  if (head === "dot1q") {
                                    let _tmp$26;
                                    if (tokens.len >= 4) {
                                      let _tmp$27;
                                      if (1 >= tokens.len) {
                                        $panic();
                                      }
                                      if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "termination") {
                                        let _tmp$28;
                                        if (2 >= tokens.len) {
                                          $panic();
                                        }
                                        if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "vid") {
                                          _tmp$28 = true;
                                        } else {
                                          if (2 >= tokens.len) {
                                            $panic();
                                          }
                                          _tmp$28 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "vlan";
                                        }
                                        _tmp$27 = _tmp$28;
                                      } else {
                                        _tmp$27 = false;
                                      }
                                      _tmp$26 = _tmp$27;
                                    } else {
                                      _tmp$26 = false;
                                    }
                                    _tmp$25 = _tmp$26;
                                  } else {
                                    _tmp$25 = false;
                                  }
                                  if (_tmp$25) {
                                    if (3 >= tokens.len) {
                                      $panic();
                                    }
                                    const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[3]);
                                    if (_bind$3 === undefined) {
                                    } else {
                                      const _Some = _bind$3;
                                      const _vid = _Some;
                                      iface.dot1q_vid = _vid;
                                      iface.dot1q_line = line_number;
                                    }
                                  } else {
                                    let _tmp$26;
                                    if (head === "arp") {
                                      let _tmp$27;
                                      if (tokens.len >= 3) {
                                        let _tmp$28;
                                        if (1 >= tokens.len) {
                                          $panic();
                                        }
                                        if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "broadcast") {
                                          if (2 >= tokens.len) {
                                            $panic();
                                          }
                                          _tmp$28 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "enable";
                                        } else {
                                          _tmp$28 = false;
                                        }
                                        _tmp$27 = _tmp$28;
                                      } else {
                                        _tmp$27 = false;
                                      }
                                      _tmp$26 = _tmp$27;
                                    } else {
                                      _tmp$26 = false;
                                    }
                                    if (_tmp$26) {
                                      iface.arp_broadcast = true;
                                    } else {
                                      if (head === "mtu" && tokens.len >= 2) {
                                        if (1 >= tokens.len) {
                                          $panic();
                                        }
                                        const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[1]);
                                        if (_bind$3 === undefined) {
                                        } else {
                                          const _Some = _bind$3;
                                          const _v = _Some;
                                          iface.mtu = _v;
                                          iface.mtu_line = line_number;
                                        }
                                      } else {
                                        let _tmp$27;
                                        if (head === "tcp") {
                                          let _tmp$28;
                                          if (tokens.len >= 3) {
                                            if (1 >= tokens.len) {
                                              $panic();
                                            }
                                            _tmp$28 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "adjust-mss";
                                          } else {
                                            _tmp$28 = false;
                                          }
                                          _tmp$27 = _tmp$28;
                                        } else {
                                          _tmp$27 = false;
                                        }
                                        if (_tmp$27) {
                                          if (2 >= tokens.len) {
                                            $panic();
                                          }
                                          const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[2]);
                                          if (_bind$3 === undefined) {
                                          } else {
                                            const _Some = _bind$3;
                                            const _v = _Some;
                                            iface.tcp_mss = _v;
                                            iface.tcp_mss_line = line_number;
                                          }
                                        } else {
                                          let _tmp$28;
                                          if (head === "dhcp") {
                                            let _tmp$29;
                                            if (tokens.len >= 3) {
                                              let _tmp$30;
                                              if (1 >= tokens.len) {
                                                $panic();
                                              }
                                              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "snooping") {
                                                if (2 >= tokens.len) {
                                                  $panic();
                                                }
                                                _tmp$30 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "enable";
                                              } else {
                                                _tmp$30 = false;
                                              }
                                              _tmp$29 = _tmp$30;
                                            } else {
                                              _tmp$29 = false;
                                            }
                                            _tmp$28 = _tmp$29;
                                          } else {
                                            _tmp$28 = false;
                                          }
                                          if (_tmp$28) {
                                            iface.dhcp_snooping_enable = true;
                                            iface.dhcp_snooping_line = line_number;
                                          } else {
                                            let _tmp$29;
                                            if (head === "dhcp") {
                                              let _tmp$30;
                                              if (tokens.len >= 3) {
                                                let _tmp$31;
                                                if (1 >= tokens.len) {
                                                  $panic();
                                                }
                                                if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "snooping") {
                                                  if (2 >= tokens.len) {
                                                    $panic();
                                                  }
                                                  _tmp$31 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "trust";
                                                } else {
                                                  _tmp$31 = false;
                                                }
                                                _tmp$30 = _tmp$31;
                                              } else {
                                                _tmp$30 = false;
                                              }
                                              _tmp$29 = _tmp$30;
                                            } else {
                                              _tmp$29 = false;
                                            }
                                            if (_tmp$29) {
                                              iface.dhcp_snooping_trust = true;
                                            } else {
                                              let _tmp$30;
                                              if (head === "undo") {
                                                let _tmp$31;
                                                if (tokens.len >= 4) {
                                                  let _tmp$32;
                                                  if (1 >= tokens.len) {
                                                    $panic();
                                                  }
                                                  if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "dhcp") {
                                                    let _tmp$33;
                                                    if (2 >= tokens.len) {
                                                      $panic();
                                                    }
                                                    if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "snooping") {
                                                      if (3 >= tokens.len) {
                                                        $panic();
                                                      }
                                                      _tmp$33 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "enable";
                                                    } else {
                                                      _tmp$33 = false;
                                                    }
                                                    _tmp$32 = _tmp$33;
                                                  } else {
                                                    _tmp$32 = false;
                                                  }
                                                  _tmp$31 = _tmp$32;
                                                } else {
                                                  _tmp$31 = false;
                                                }
                                                _tmp$30 = _tmp$31;
                                              } else {
                                                _tmp$30 = false;
                                              }
                                              if (_tmp$30) {
                                                iface.dhcp_snooping_enable = false;
                                                iface.dhcp_snooping_line = 0;
                                              } else {
                                                let _tmp$31;
                                                if (head === "port-security") {
                                                  let _tmp$32;
                                                  if (tokens.len >= 2) {
                                                    if (1 >= tokens.len) {
                                                      $panic();
                                                    }
                                                    _tmp$32 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "enable";
                                                  } else {
                                                    _tmp$32 = false;
                                                  }
                                                  _tmp$31 = _tmp$32;
                                                } else {
                                                  _tmp$31 = false;
                                                }
                                                if (_tmp$31) {
                                                  iface.port_security_enable = true;
                                                  iface.port_security_line = line_number;
                                                } else {
                                                  let _tmp$32;
                                                  if (head === "port-security") {
                                                    let _tmp$33;
                                                    if (tokens.len >= 3) {
                                                      if (1 >= tokens.len) {
                                                        $panic();
                                                      }
                                                      _tmp$33 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "max-mac-num";
                                                    } else {
                                                      _tmp$33 = false;
                                                    }
                                                    _tmp$32 = _tmp$33;
                                                  } else {
                                                    _tmp$32 = false;
                                                  }
                                                  if (_tmp$32) {
                                                    if (2 >= tokens.len) {
                                                      $panic();
                                                    }
                                                    const _bind$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[2]);
                                                    if (_bind$3 === undefined) {
                                                      iface.port_security_max_mac = 0;
                                                      iface.port_security_max_mac_line = line_number;
                                                    } else {
                                                      const _Some = _bind$3;
                                                      const _v = _Some;
                                                      iface.port_security_max_mac = _v;
                                                      iface.port_security_max_mac_line = line_number;
                                                    }
                                                  } else {
                                                    let _tmp$33;
                                                    if (head === "port-security") {
                                                      let _tmp$34;
                                                      if (tokens.len >= 3) {
                                                        let _tmp$35;
                                                        if (1 >= tokens.len) {
                                                          $panic();
                                                        }
                                                        if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "mac-address") {
                                                          if (2 >= tokens.len) {
                                                            $panic();
                                                          }
                                                          _tmp$35 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "sticky";
                                                        } else {
                                                          _tmp$35 = false;
                                                        }
                                                        _tmp$34 = _tmp$35;
                                                      } else {
                                                        _tmp$34 = false;
                                                      }
                                                      _tmp$33 = _tmp$34;
                                                    } else {
                                                      _tmp$33 = false;
                                                    }
                                                    if (_tmp$33) {
                                                      iface.port_security_sticky = true;
                                                      iface.port_security_sticky_line = line_number;
                                                    } else {
                                                      if (head === "shutdown") {
                                                        iface.shutdown = true;
                                                        iface.shutdown_line = line_number;
                                                      } else {
                                                        let _tmp$34;
                                                        if (head === "undo") {
                                                          let _tmp$35;
                                                          if (tokens.len >= 2) {
                                                            if (1 >= tokens.len) {
                                                              $panic();
                                                            }
                                                            _tmp$35 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "shutdown";
                                                          } else {
                                                            _tmp$35 = false;
                                                          }
                                                          _tmp$34 = _tmp$35;
                                                        } else {
                                                          _tmp$34 = false;
                                                        }
                                                        if (_tmp$34) {
                                                          iface.shutdown = false;
                                                          iface.shutdown_line = 0;
                                                        } else {
                                                          let _tmp$35;
                                                          if (head === "undo") {
                                                            let _tmp$36;
                                                            if (tokens.len >= 4) {
                                                              let _tmp$37;
                                                              if (1 >= tokens.len) {
                                                                $panic();
                                                              }
                                                              if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "dhcp") {
                                                                let _tmp$38;
                                                                if (2 >= tokens.len) {
                                                                  $panic();
                                                                }
                                                                if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "select") {
                                                                  if (3 >= tokens.len) {
                                                                    $panic();
                                                                  }
                                                                  _tmp$38 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "relay";
                                                                } else {
                                                                  _tmp$38 = false;
                                                                }
                                                                _tmp$37 = _tmp$38;
                                                              } else {
                                                                _tmp$37 = false;
                                                              }
                                                              _tmp$36 = _tmp$37;
                                                            } else {
                                                              _tmp$36 = false;
                                                            }
                                                            _tmp$35 = _tmp$36;
                                                          } else {
                                                            _tmp$35 = false;
                                                          }
                                                          if (_tmp$35) {
                                                            iface.dhcp_select_relay = false;
                                                            iface.dhcp_select_relay_line = 0;
                                                          } else {
                                                            let _tmp$36;
                                                            if (head === "undo") {
                                                              let _tmp$37;
                                                              if (tokens.len >= 5) {
                                                                let _tmp$38;
                                                                if (1 >= tokens.len) {
                                                                  $panic();
                                                                }
                                                                if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[1]) === "dhcp") {
                                                                  let _tmp$39;
                                                                  if (2 >= tokens.len) {
                                                                    $panic();
                                                                  }
                                                                  if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "relay") {
                                                                    if (3 >= tokens.len) {
                                                                      $panic();
                                                                    }
                                                                    _tmp$39 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[3]) === "server-ip";
                                                                  } else {
                                                                    _tmp$39 = false;
                                                                  }
                                                                  _tmp$38 = _tmp$39;
                                                                } else {
                                                                  _tmp$38 = false;
                                                                }
                                                                _tmp$37 = _tmp$38;
                                                              } else {
                                                                _tmp$37 = false;
                                                              }
                                                              _tmp$36 = _tmp$37;
                                                            } else {
                                                              _tmp$36 = false;
                                                            }
                                                            if (_tmp$36) {
                                                              const kept = new _M0TPB5ArrayGUsiEE([], 0);
                                                              const _bind$3 = iface.dhcp_relay_servers;
                                                              const _bind$4 = _bind$3.len;
                                                              const _bind$5 = _bind$3.buf;
                                                              let _tmp$37 = 0;
                                                              while (true) {
                                                                const _ = _tmp$37;
                                                                if (_ < _bind$4) {
                                                                  const _foreach_element = _bind$5[_];
                                                                  const _server_text = _foreach_element._0;
                                                                  const _server_line = _foreach_element._1;
                                                                  if (4 >= tokens.len) {
                                                                    $panic();
                                                                  }
                                                                  const _p$2 = tokens.buf[4];
                                                                  if (!(_server_text === _p$2)) {
                                                                    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(kept, { _0: _server_text, _1: _server_line });
                                                                  }
                                                                  _tmp$37 = _ + 1 | 0;
                                                                  continue;
                                                                } else {
                                                                  break;
                                                                }
                                                              }
                                                              iface.dhcp_relay_servers = kept;
                                                            }
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
        break _L;
      }
      _tmp = index + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor12ParsedConfig(vlans, interfaces, ospf_networks, ospf_interface_areas, static_routes, acls_defined, acl_refs, dhcp_enabled, dhcp_pools, dhcp_global_ifaces, bgp_local_as, bgp_line, bgp_peers, bgp_networks, vrrp_entries, stp_priorities, nat_groups, nat_outbounds, snmp_default_communities, telnet_line, vty_auth_modes, local_user_count, route_policies_defined, route_policies_with_node, ip_prefixes_defined, route_policy_refs, ip_prefix_refs, dhcp_snooping_global, dhcp_snooping_global_line, stelnet_line, ssh_users, rsa_key_line, vty_protocols);
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(line, message, fix) {
  return new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor10Diagnostic(line, 0, message, fix);
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(line, message, fix) {
  return new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor10Diagnostic(line, 1, message, fix);
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor23check__uncreated__vlans(config, diagnostics) {
  const reported = new _M0TPB5ArrayGsE([], 0);
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      const refs = new _M0TPB5ArrayGUiisEE([], 0);
      if (iface.default_vlan > 0) {
        const _tmp$2 = iface.default_vlan;
        const _tmp$3 = iface.default_vlan_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 的 port default vlan";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(refs, { _0: _tmp$2, _1: _tmp$3, _2: _string_builder.val });
      }
      if (iface.pvid_vlan > 0) {
        const _tmp$2 = iface.pvid_vlan;
        const _tmp$3 = iface.pvid_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 的 port trunk pvid vlan";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(refs, { _0: _tmp$2, _1: _tmp$3, _2: _string_builder.val });
      }
      const _bind$4 = iface.allow_pass;
      const _bind$5 = _bind$4.len;
      const _bind$6 = _bind$4.buf;
      let _tmp$2 = 0;
      while (true) {
        const _$2 = _tmp$2;
        if (_$2 < _bind$5) {
          const vlan = _bind$6[_$2];
          const _tmp$3 = iface.allow_pass_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 的 port trunk allow-pass vlan";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(refs, { _0: vlan, _1: _tmp$3, _2: _string_builder.val });
          _tmp$2 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (iface.vlanif_id > 0) {
        const _tmp$3 = iface.vlanif_id;
        const _tmp$4 = iface.line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "三层接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(refs, { _0: _tmp$3, _1: _tmp$4, _2: _string_builder.val });
      }
      const _bind$7 = refs.len;
      const _bind$8 = refs.buf;
      let _tmp$3 = 0;
      while (true) {
        const _$2 = _tmp$3;
        if (_$2 < _bind$7) {
          const _foreach_element = _bind$8[_$2];
          const _vlan = _foreach_element._0;
          const _line = _foreach_element._1;
          const _where_used = _foreach_element._2;
          _L: {
            if (_vlan === 1 || _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(config.vlans, _vlan)) {
              break _L;
            }
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, _line);
            const _p = ":";
            _string_builder.val = `${_string_builder.val}${_p}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
            const key = _string_builder.val;
            if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(reported, key)) {
              break _L;
            }
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(reported, key);
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _where_used);
            const _p$2 = " 用了 VLAN ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _vlan);
            const _p$3 = "，但整段配置里没建这个 VLAN。VLAN 没建，接口划进去也不生效，ping 不通很可能就卡在这。";
            _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
            const _tmp$4 = _string_builder$2.val;
            const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$4 = "system-view 后敲 vlan batch ";
            _string_builder$3.val = `${_string_builder$3.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, _vlan);
            const _p$5 = "，再回来配接口";
            _string_builder$3.val = `${_string_builder$3.val}${_p$5}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _tmp$4, _string_builder$3.val));
            break _L;
          }
          _tmp$3 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15check__shutdown(config, diagnostics) {
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      _L: {
        if (!iface.shutdown) {
          break _L;
        }
        let configured;
        const _p = iface.ip_text;
        const _p$2 = "";
        if (!(_p === _p$2)) {
          configured = true;
        } else {
          configured = iface.default_vlan > 0 || (iface.allow_pass.len > 0 || iface.vlanif_id > 0);
        }
        if (configured) {
          const line = iface.shutdown_line > 0 ? iface.shutdown_line : iface.line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$4 = " 已经配了 IP/VLAN，但还处于 shutdown（关闭）状态。接口关着，配置再对也通不了。";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          const _tmp$2 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$5 = "进 interface ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.name);
          const _p$6 = " 敲 undo shutdown";
          _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(line, _tmp$2, _string_builder$2.val));
        }
        break _L;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor20check__duplicate__ip(config, diagnostics) {
  const ifaces = config.interfaces;
  const _bind = ifaces.len;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < _bind) {
      _L: {
        if (i < 0 || i >= ifaces.len) {
          $panic();
        }
        if (BigInt.asIntN(64, ifaces.buf[i].ip_value) < BigInt.asIntN(64, 0n)) {
          break _L;
        }
        let _tmp$2 = 0;
        while (true) {
          const j = _tmp$2;
          if (j < i) {
            if (j < 0 || j >= ifaces.len) {
              $panic();
            }
            const _tmp$3 = ifaces.buf[j].ip_value;
            if (i < 0 || i >= ifaces.len) {
              $panic();
            }
            if (BigInt.asUintN(64, _tmp$3) === BigInt.asUintN(64, ifaces.buf[i].ip_value)) {
              if (i < 0 || i >= ifaces.len) {
                $panic();
              }
              const _tmp$4 = ifaces.buf[i].ip_line;
              const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p = "接口 ";
              _string_builder.val = `${_string_builder.val}${_p}`;
              if (i < 0 || i >= ifaces.len) {
                $panic();
              }
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, ifaces.buf[i].name);
              const _p$2 = " 的 IP ";
              _string_builder.val = `${_string_builder.val}${_p$2}`;
              if (i < 0 || i >= ifaces.len) {
                $panic();
              }
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, ifaces.buf[i].ip_text);
              const _p$3 = " 和接口 ";
              _string_builder.val = `${_string_builder.val}${_p$3}`;
              if (j < 0 || j >= ifaces.len) {
                $panic();
              }
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, ifaces.buf[j].name);
              const _p$4 = "（第 ";
              _string_builder.val = `${_string_builder.val}${_p$4}`;
              if (j < 0 || j >= ifaces.len) {
                $panic();
              }
              _M0MPB13StringBuilder13write__objectGiE(_string_builder, ifaces.buf[j].ip_line);
              const _p$5 = " 行）一模一样。同一台设备两个接口不能用同一个 IP，设备会冲突、路由会乱。";
              _string_builder.val = `${_string_builder.val}${_p$5}`;
              const _tmp$5 = _string_builder.val;
              const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p$6 = "把其中一个改成网段里没人用的地址，例如把 ";
              _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
              if (i < 0 || i >= ifaces.len) {
                $panic();
              }
              _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, ifaces.buf[i].name);
              const _p$7 = " 的 IP 改掉";
              _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$4, _tmp$5, _string_builder$2.val));
            }
            _tmp$2 = j + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        break _L;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17suggest__host__ip(iface) {
  const network = BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix) + 1n);
  if (16777216n === 0n) {
    $panic();
  }
  const a = BigInt.asUintN(64, BigInt.asIntN(64, network) / BigInt.asIntN(64, 16777216n));
  if (16777216n === 0n) {
    $panic();
  }
  const _tmp = BigInt.asUintN(64, BigInt.asIntN(64, network) % BigInt.asIntN(64, 16777216n));
  if (65536n === 0n) {
    $panic();
  }
  const b = BigInt.asUintN(64, BigInt.asIntN(64, _tmp) / BigInt.asIntN(64, 65536n));
  if (65536n === 0n) {
    $panic();
  }
  const _tmp$2 = BigInt.asUintN(64, BigInt.asIntN(64, network) % BigInt.asIntN(64, 65536n));
  if (256n === 0n) {
    $panic();
  }
  const c = BigInt.asUintN(64, BigInt.asIntN(64, _tmp$2) / BigInt.asIntN(64, 256n));
  if (256n === 0n) {
    $panic();
  }
  const d = BigInt.asUintN(64, BigInt.asIntN(64, network) % BigInt.asIntN(64, 256n));
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  _M0MPB13StringBuilder13write__objectGlE(_string_builder, a);
  const _p = ".";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGlE(_string_builder, b);
  const _p$2 = ".";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGlE(_string_builder, c);
  const _p$3 = ".";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGlE(_string_builder, d);
  return _string_builder.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14check__subnets(config, diagnostics) {
  const ifaces = config.interfaces;
  const _bind = ifaces.len;
  const _bind$2 = ifaces.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const iface = _bind$2[_];
      _L: {
        if (iface.ip_line === 0) {
          break _L;
        }
        if (BigInt.asIntN(64, iface.ip_value) < BigInt.asIntN(64, 0n)) {
          const _tmp$2 = iface.ip_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 的 IP「";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.ip_text);
          const _p$3 = "」格式不对，IP 应该是四段 0-255 的数字。";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _string_builder.val, "改成类似 ip address 192.168.10.1 255.255.255.0"));
          break _L;
        }
        if (!iface.mask_valid || iface.prefix < 0) {
          const _tmp$2 = iface.ip_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 的掩码写得不对。掩码要么写点分形式（如 255.255.255.0），要么写前缀长度（如 24），而且 1 必须是连着的。";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          const _tmp$3 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "改成 ip address ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.ip_text);
          const _p$4 = " 255.255.255.0 这种写法";
          _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _tmp$3, _string_builder$2.val));
          break _L;
        }
        if (iface.prefix <= 30) {
          const network = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix);
          const _p = iface.prefix;
          const broadcast = BigInt.asUintN(64, BigInt.asUintN(64, network + BigInt.asUintN(64, 1n << BigInt(32 - _p & 63))) - 1n);
          if (BigInt.asUintN(64, iface.ip_value) === BigInt.asUintN(64, network)) {
            const _tmp$2 = iface.ip_line;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$2 = "接口 ";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
            const _p$3 = " 的 IP ";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.ip_text);
            const _p$4 = "/";
            _string_builder.val = `${_string_builder.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.prefix);
            const _p$5 = " 是这个网段的网络地址，网络地址不能配给接口用。";
            _string_builder.val = `${_string_builder.val}${_p$5}`;
            const _tmp$3 = _string_builder.val;
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$6 = "把最后一位改成 1 这类可用地址，如 ip address ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17suggest__host__ip(iface));
            const _p$7 = " ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, iface.prefix);
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _tmp$3, _string_builder$2.val));
          } else {
            if (BigInt.asUintN(64, iface.ip_value) === BigInt.asUintN(64, broadcast)) {
              const _tmp$2 = iface.ip_line;
              const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p$2 = "接口 ";
              _string_builder.val = `${_string_builder.val}${_p$2}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
              const _p$3 = " 的 IP ";
              _string_builder.val = `${_string_builder.val}${_p$3}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.ip_text);
              const _p$4 = "/";
              _string_builder.val = `${_string_builder.val}${_p$4}`;
              _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.prefix);
              const _p$5 = " 是这个网段的广播地址，广播地址不能配给接口用。";
              _string_builder.val = `${_string_builder.val}${_p$5}`;
              const _tmp$3 = _string_builder.val;
              const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p$6 = "把最后一位改成 254 这类可用地址，如 ip address ";
              _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17suggest__host__ip(iface));
              const _p$7 = " ";
              _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
              _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, iface.prefix);
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _tmp$3, _string_builder$2.val));
            }
          }
        }
        break _L;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$3 = ifaces.len;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < _bind$3) {
      _L: {
        if (i < 0 || i >= ifaces.len) {
          $panic();
        }
        const a = ifaces.buf[i];
        if (BigInt.asIntN(64, a.ip_value) < BigInt.asIntN(64, 0n) || (a.prefix < 0 || !a.mask_valid)) {
          break _L;
        }
        let _tmp$3 = 0;
        while (true) {
          const j = _tmp$3;
          if (j < i) {
            _L$2: {
              if (j < 0 || j >= ifaces.len) {
                $panic();
              }
              const b = ifaces.buf[j];
              if (BigInt.asIntN(64, b.ip_value) < BigInt.asIntN(64, 0n) || (b.prefix < 0 || !b.mask_valid)) {
                break _L$2;
              }
              if (BigInt.asUintN(64, a.ip_value) === BigInt.asUintN(64, b.ip_value)) {
                break _L$2;
              }
              const a_net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(a.ip_value, a.prefix);
              const _p = a.prefix;
              const a_bcast = BigInt.asUintN(64, BigInt.asUintN(64, a_net + BigInt.asUintN(64, 1n << BigInt(32 - _p & 63))) - 1n);
              const b_net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(b.ip_value, b.prefix);
              const _p$2 = b.prefix;
              const b_bcast = BigInt.asUintN(64, BigInt.asUintN(64, b_net + BigInt.asUintN(64, 1n << BigInt(32 - _p$2 & 63))) - 1n);
              if (BigInt.asIntN(64, a_net) <= BigInt.asIntN(64, b_bcast) && BigInt.asIntN(64, b_net) <= BigInt.asIntN(64, a_bcast)) {
                const _tmp$4 = a.ip_line;
                const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                const _p$3 = "接口 ";
                _string_builder.val = `${_string_builder.val}${_p$3}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, a.name);
                const _p$4 = "（";
                _string_builder.val = `${_string_builder.val}${_p$4}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, a.ip_text);
                const _p$5 = "/";
                _string_builder.val = `${_string_builder.val}${_p$5}`;
                _M0MPB13StringBuilder13write__objectGiE(_string_builder, a.prefix);
                const _p$6 = "）和接口 ";
                _string_builder.val = `${_string_builder.val}${_p$6}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, b.name);
                const _p$7 = "（";
                _string_builder.val = `${_string_builder.val}${_p$7}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, b.ip_text);
                const _p$8 = "/";
                _string_builder.val = `${_string_builder.val}${_p$8}`;
                _M0MPB13StringBuilder13write__objectGiE(_string_builder, b.prefix);
                const _p$9 = "，第 ";
                _string_builder.val = `${_string_builder.val}${_p$9}`;
                _M0MPB13StringBuilder13write__objectGiE(_string_builder, b.ip_line);
                const _p$10 = " 行）的网段重叠了。同一台设备两个三层接口不能落在同一个网段，设备不知道包该往哪个口发，Vlanif 网关最容易栽在这。";
                _string_builder.val = `${_string_builder.val}${_p$10}`;
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$4, _string_builder.val, "把两个接口划到不同网段，如一个用 192.168.10.1/24、另一个用 192.168.20.1/24"));
              }
              break _L$2;
            }
            _tmp$3 = j + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        break _L;
      }
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor25check__trunk__allow__pass(config, diagnostics) {
  const used_vlans = new _M0TPB5ArrayGiE([], 0);
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      if (iface.default_vlan > 1 && !_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(used_vlans, iface.default_vlan)) {
        _M0MPC15array5Array4pushGiE(used_vlans, iface.default_vlan);
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  let suggestion;
  if (used_vlans.len > 0) {
    const parts = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _bind$4 = used_vlans.len;
    let _tmp$2 = 0;
    while (true) {
      const i = _tmp$2;
      if (i < _bind$4) {
        if (i > 0) {
          const _p = " ";
          parts.val = `${parts.val}${_p}`;
        }
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        if (i < 0 || i >= used_vlans.len) {
          $panic();
        }
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, used_vlans.buf[i]);
        const _p = _string_builder.val;
        parts.val = `${parts.val}${_p}`;
        _tmp$2 = i + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    suggestion = parts.val;
  } else {
    suggestion = "10 20";
  }
  const _bind$4 = config.interfaces;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const iface = _bind$6[_];
      _L: {
        let _tmp$3;
        const _p = iface.link_type;
        const _p$2 = "trunk";
        if (!(_p === _p$2)) {
          _tmp$3 = true;
        } else {
          _tmp$3 = iface.allow_all;
        }
        if (_tmp$3) {
          break _L;
        }
        let only_vlan1;
        if (iface.allow_pass.len === 1) {
          const _bind$7 = iface.allow_pass;
          if (0 >= _bind$7.len) {
            $panic();
          }
          only_vlan1 = _bind$7.buf[0] === 1;
        } else {
          only_vlan1 = false;
        }
        if (iface.allow_pass.len === 0 || only_vlan1) {
          const line = iface.allow_pass_line > 0 ? iface.allow_pass_line : iface.line;
          const detail = iface.allow_pass.len === 0 ? "一条 port trunk allow-pass 都没有" : "只放行了默认的 VLAN 1";
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$4 = " 配成了 trunk，但";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, detail);
          const _p$5 = "。trunk 口默认只放行 VLAN 1，实验里其他 VLAN 的流量到这里就被拦下了，对端再怎么配也通不了。";
          _string_builder.val = `${_string_builder.val}${_p$5}`;
          const _tmp$4 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$6 = "进 interface ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.name);
          const _p$7 = " 敲 port trunk allow-pass vlan ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, suggestion);
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(line, _tmp$4, _string_builder$2.val));
        }
        break _L;
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12ospf__covers(net, ip) {
  let bit = 0;
  while (true) {
    if (bit < 32) {
      const wildcard_bit = BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asIntN(64, net.wildcard_value) >> BigInt(bit & 63)) & 1n);
      if (BigInt.asUintN(64, wildcard_bit) === BigInt.asUintN(64, 0n)) {
        const net_bit = BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asIntN(64, net.network_value) >> BigInt(bit & 63)) & 1n);
        const ip_bit = BigInt.asUintN(64, BigInt.asUintN(64, BigInt.asIntN(64, ip) >> BigInt(bit & 63)) & 1n);
        if (BigInt.asUintN(64, net_bit) !== BigInt.asUintN(64, ip_bit)) {
          return false;
        }
      }
      bit = bit + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return true;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11check__ospf(config, diagnostics) {
  const _bind = config.ospf_networks;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const net = _bind$3[_];
      let covered = false;
      const _bind$4 = config.interfaces;
      const _bind$5 = _bind$4.len;
      const _bind$6 = _bind$4.buf;
      let _tmp$2 = 0;
      while (true) {
        const _$2 = _tmp$2;
        if (_$2 < _bind$5) {
          const iface = _bind$6[_$2];
          if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12ospf__covers(net, iface.ip_value)) {
            covered = true;
          }
          _tmp$2 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (!covered) {
        const _tmp$3 = net.line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "OSPF 宣告的网段 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, net.network_text);
        const _p$2 = "（区域 ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, net.area_text);
        const _p$3 = "）里没有任何接口的 IP。network 后面要写接口所在网段加反掩码，写错了这个接口就不会参与 OSPF，邻居建不起来。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$3, _string_builder.val, "对照接口 IP 改，如接口是 192.168.10.1/24 就敲 network 192.168.10.0 0.0.0.255"));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const areas = new _M0TPB5ArrayGsE([], 0);
  let second_area_line = 0;
  const _bind$4 = config.ospf_networks;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const net = _bind$6[_];
      let _tmp$3;
      const _p = net.area_text;
      const _p$2 = "";
      if (!(_p === _p$2)) {
        _tmp$3 = !_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(areas, net.area_text);
      } else {
        _tmp$3 = false;
      }
      if (_tmp$3) {
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(areas, net.area_text);
        if (areas.len === 2) {
          second_area_line = net.line;
        }
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (areas.len > 1) {
    const _tmp$3 = second_area_line;
    const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
    const _p = "这台设备 OSPF 宣告了 ";
    _string_builder.val = `${_string_builder.val}${_p}`;
    _M0MPB13StringBuilder13write__objectGiE(_string_builder, areas.len);
    const _p$2 = " 个区域。如果实验拓扑里它不是区域边界路由器（ABR），多半是区域号抄错了；两台设备相连接口的区域号必须一致才能建邻居。";
    _string_builder.val = `${_string_builder.val}${_p$2}`;
    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$3, _string_builder.val, "对照实验拓扑确认每个网段的区域号，和对端设备写成一样"));
  }
  const _bind$7 = config.ospf_interface_areas;
  const _bind$8 = _bind$7.len;
  const _bind$9 = _bind$7.buf;
  let _tmp$3 = 0;
  while (true) {
    const _ = _tmp$3;
    if (_ < _bind$8) {
      const _foreach_element = _bind$9[_];
      const _iface_name = _foreach_element._0;
      const _area = _foreach_element._1;
      const _line = _foreach_element._2;
      if (areas.len > 0 && !_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(areas, _area)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
        const _p$2 = " 用 ospf enable 启用的是区域 ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _area);
        const _p$3 = "，但 network 宣告里没有这个区域，两种启用方式混用容易对不上。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_line, _string_builder.val, "统一成一种：要么只用 network 宣告，要么接口区域号和拓扑一致"));
      }
      _tmp$3 = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor21check__static__routes(config, diagnostics) {
  const _bind = config.static_routes;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const route = _bind$3[_];
      let nexthop_connected = false;
      const _bind$4 = config.interfaces;
      const _bind$5 = _bind$4.len;
      const _bind$6 = _bind$4.buf;
      let _tmp$2 = 0;
      while (true) {
        const _$2 = _tmp$2;
        if (_$2 < _bind$5) {
          const iface = _bind$6[_$2];
          if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && (iface.prefix >= 0 && iface.mask_valid)) {
            const net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix);
            let _tmp$3;
            if (BigInt.asIntN(64, route.nexthop_value) >= BigInt.asIntN(64, net)) {
              const _tmp$4 = route.nexthop_value;
              const _p = iface.prefix;
              _tmp$3 = BigInt.asIntN(64, _tmp$4) < BigInt.asIntN(64, BigInt.asUintN(64, net + BigInt.asUintN(64, 1n << BigInt(32 - _p & 63))));
            } else {
              _tmp$3 = false;
            }
            if (_tmp$3) {
              nexthop_connected = true;
            }
          }
          _tmp$2 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (!nexthop_connected) {
        const _tmp$3 = route.line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "静态路由到 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, route.dest_text);
        const _p$2 = "/";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, route.prefix);
        const _p$3 = " 的下一跳 ";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, route.nexthop_text);
        const _p$4 = " 不在本机任何直连网段里。下一跳必须是直连网段里的对端地址，不然包发不出去。";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$3, _string_builder.val, "把下一跳改成对端接口的 IP，并确认本机接口和它在同一网段"));
      }
      if (route.prefix > 0) {
        const dest_net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(route.dest_value, route.prefix);
        const _p = route.prefix;
        const dest_end = BigInt.asUintN(64, BigInt.asUintN(64, dest_net + BigInt.asUintN(64, 1n << BigInt(32 - _p & 63))) - 1n);
        const _bind$7 = config.interfaces;
        const _bind$8 = _bind$7.len;
        const _bind$9 = _bind$7.buf;
        let _tmp$3 = 0;
        while (true) {
          const _$2 = _tmp$3;
          if (_$2 < _bind$8) {
            const iface = _bind$9[_$2];
            if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && (iface.prefix >= 0 && iface.mask_valid)) {
              const net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix);
              const _p$2 = iface.prefix;
              const end = BigInt.asUintN(64, BigInt.asUintN(64, net + BigInt.asUintN(64, 1n << BigInt(32 - _p$2 & 63))) - 1n);
              if (BigInt.asIntN(64, dest_net) <= BigInt.asIntN(64, end) && BigInt.asIntN(64, net) <= BigInt.asIntN(64, dest_end)) {
                const _tmp$4 = route.line;
                const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                const _p$3 = "静态路由的目标网段 ";
                _string_builder.val = `${_string_builder.val}${_p$3}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, route.dest_text);
                const _p$4 = "/";
                _string_builder.val = `${_string_builder.val}${_p$4}`;
                _M0MPB13StringBuilder13write__objectGiE(_string_builder, route.prefix);
                const _p$5 = " 和接口 ";
                _string_builder.val = `${_string_builder.val}${_p$5}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
                const _p$6 = " 的直连网段重叠。直连路由优先级更高，这条静态路由大概率不会生效，目标网段是不是写错了？";
                _string_builder.val = `${_string_builder.val}${_p$6}`;
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$4, _string_builder.val, "确认目标是不是远端网段，如 192.168.30.0/24 这种本机没有直连的网段"));
              }
            }
            _tmp$3 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16check__acl__refs(config, diagnostics) {
  const _bind = config.acl_refs;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const _foreach_element = _bind$3[_];
      const _iface_name = _foreach_element._0;
      const _acl_id = _foreach_element._1;
      const _line = _foreach_element._2;
      if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(config.acls_defined, _acl_id)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
        const _p$2 = " 的 traffic-filter 引用了 ACL ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _acl_id);
        const _p$3 = "，但整段配置里没定义这个 ACL。ACL 没建，过滤规则不会生效。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        const _tmp$2 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$4 = "先在 system-view 敲 acl number ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _acl_id);
        const _p$5 = " 并写 rule，再回来配 traffic-filter";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _tmp$2, _string_builder$2.val));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11check__dhcp(config, diagnostics) {
  const _bind = config.dhcp_global_ifaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const _foreach_element = _bind$3[_];
      const _iface_name = _foreach_element._0;
      const _line = _foreach_element._1;
      if (config.dhcp_pools.len === 0) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
        const _p$2 = " 配了 dhcp select global，但整段配置里一个 ip pool 地址池都没建。没有地址池，终端接进来也拿不到 IP。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _string_builder.val, "先敲 ip pool 名字，进去配 network 网段和 gateway-list 网关"));
      }
      if (!config.dhcp_enabled) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
        const _p$2 = " 配了 DHCP，但配置里没看到 dhcp enable，DHCP 服务没开的话地址发不出去。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_line, _string_builder.val, "在 system-view 敲 dhcp enable"));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = config.dhcp_pools;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const pool = _bind$6[_];
      _L: {
        if (BigInt.asIntN(64, pool.network_value) < BigInt.asIntN(64, 0n) || pool.prefix < 0) {
          break _L;
        }
        const pool_net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(pool.network_value, pool.prefix);
        const _p = pool.prefix;
        const pool_end = BigInt.asUintN(64, BigInt.asUintN(64, pool_net + BigInt.asUintN(64, 1n << BigInt(32 - _p & 63))) - 1n);
        if (BigInt.asIntN(64, pool.gateway_value) >= BigInt.asIntN(64, 0n) && (BigInt.asIntN(64, pool.gateway_value) < BigInt.asIntN(64, pool_net) || BigInt.asIntN(64, pool.gateway_value) > BigInt.asIntN(64, pool_end))) {
          const _tmp$3 = pool.gateway_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$2 = "地址池 ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, pool.name);
          const _p$3 = " 的网关 ";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, pool.gateway_text);
          const _p$4 = " 不在地址池网段里。网关一般就是对应 Vlanif 的 IP，写错了终端拿到地址也上不了网。";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$3, _string_builder.val, "把 gateway-list 改成这个网段里 Vlanif 的 IP"));
        }
        let matched = false;
        const _bind$7 = config.interfaces;
        const _bind$8 = _bind$7.len;
        const _bind$9 = _bind$7.buf;
        let _tmp$3 = 0;
        while (true) {
          const _$2 = _tmp$3;
          if (_$2 < _bind$8) {
            const iface = _bind$9[_$2];
            if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && (iface.prefix >= 0 && iface.mask_valid)) {
              const net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix);
              if (BigInt.asUintN(64, net) === BigInt.asUintN(64, pool_net) && iface.prefix === pool.prefix) {
                matched = true;
              }
            }
            _tmp$3 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        if (!matched) {
          const _tmp$4 = pool.line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$2 = "地址池 ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, pool.name);
          const _p$3 = " 的网段和本机任何 Vlanif/接口的网段都对不上。地址池要和终端所在 VLAN 的网关网段一致，不然发出去的地址用不了。";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$4, _string_builder.val, "对照 Vlanif 的 IP 改地址池 network，如 Vlanif10 是 192.168.10.1/24，地址池就写 network 192.168.10.0 mask 255.255.255.0"));
        }
        break _L;
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18eth__trunk__id__of(name) {
  const lower = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(name);
  if (lower.length <= _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18eth__trunk__id__ofN6prefixS1799.length) {
    return -1;
  }
  const chars = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(lower);
  const prefix_chars = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18eth__trunk__id__ofN6prefixS1799);
  const _bind = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18eth__trunk__id__ofN6prefixS1799.length;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < _bind) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      const _tmp$2 = chars.buf[i];
      if (i < 0 || i >= prefix_chars.len) {
        $panic();
      }
      if (_tmp$2 !== prefix_chars.buf[i]) {
        return -1;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const rest = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18eth__trunk__id__ofN6prefixS1799.length;
  const _bind$3 = chars.len;
  let _tmp$2 = _bind$2;
  while (true) {
    const i = _tmp$2;
    if (i < _bind$3) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      _M0IPB13StringBuilderPB6Logger11write__char(rest, chars.buf[i]);
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(rest.val);
  if (_bind$4 === undefined) {
    return -1;
  } else {
    const _Some = _bind$4;
    return _Some;
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor35check__eth__trunk__and__description(config, diagnostics) {
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      const trunk_id = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18eth__trunk__id__of(iface.name);
      if (trunk_id >= 0) {
        let members = iface.trunk_members.len;
        const _bind$4 = config.interfaces;
        const _bind$5 = _bind$4.len;
        const _bind$6 = _bind$4.buf;
        let _tmp$2 = 0;
        while (true) {
          const _$2 = _tmp$2;
          if (_$2 < _bind$5) {
            const other = _bind$6[_$2];
            if (other.eth_trunk_id === trunk_id) {
              members = members + 1 | 0;
            }
            _tmp$2 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        if (members === 1) {
          const _tmp$3 = iface.line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "Eth-Trunk";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, trunk_id);
          const _p$2 = " 只有一个成员口。链路聚合至少要两个成员才有意义，是不是漏加了成员接口？";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          const _tmp$4 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "把另一条链路的接口也加入，如进接口敲 eth-trunk ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, trunk_id);
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$3, _tmp$4, _string_builder$2.val));
        }
        const _bind$7 = iface.trunk_members;
        const _bind$8 = _bind$7.len;
        const _bind$9 = _bind$7.buf;
        let _tmp$3 = 0;
        while (true) {
          const _$2 = _tmp$3;
          if (_$2 < _bind$8) {
            const member_name = _bind$9[_$2];
            let found = false;
            const _bind$10 = config.interfaces;
            const _bind$11 = _bind$10.len;
            const _bind$12 = _bind$10.buf;
            let _tmp$4 = 0;
            while (true) {
              const _$3 = _tmp$4;
              if (_$3 < _bind$11) {
                const other = _bind$12[_$3];
                if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(other.name) === _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(member_name)) {
                  found = true;
                }
                _tmp$4 = _$3 + 1 | 0;
                continue;
              } else {
                break;
              }
            }
            if (!found) {
              const _tmp$5 = iface.line;
              const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p = "Eth-Trunk";
              _string_builder.val = `${_string_builder.val}${_p}`;
              _M0MPB13StringBuilder13write__objectGiE(_string_builder, trunk_id);
              const _p$2 = " 的成员口 ";
              _string_builder.val = `${_string_builder.val}${_p$2}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, member_name);
              const _p$3 = " 在配置里不存在，接口名是不是抄错了？";
              _string_builder.val = `${_string_builder.val}${_p$3}`;
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$5, _string_builder.val, "对照 display interface brief 确认成员口名字"));
            }
            _tmp$3 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
      }
      let _tmp$2;
      if (iface.eth_trunk_id >= 0) {
        const _p = iface.ip_text;
        const _p$2 = "";
        _tmp$2 = !(_p === _p$2);
      } else {
        _tmp$2 = false;
      }
      if (_tmp$2) {
        const _tmp$3 = iface.ip_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 已经加入 Eth-Trunk";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.eth_trunk_id);
        const _p$3 = "，但自己还配了 IP。聚合成员口不应该单独配 IP，IP 要配在 Eth-Trunk 口上。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        const _tmp$4 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$4 = "删掉成员口的 ip address，改配到 interface Eth-Trunk";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, iface.eth_trunk_id);
        const _p$5 = " 上";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$3, _tmp$4, _string_builder$2.val));
      }
      let _tmp$3;
      const _p = iface.description;
      const _p$2 = "";
      if (!(_p === _p$2)) {
        _tmp$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(iface.description) === _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(iface.name) || iface.description.length < 3;
      } else {
        _tmp$3 = false;
      }
      if (_tmp$3) {
        const _tmp$4 = iface.description_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$4 = " 的描述「";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.description);
        const _p$5 = "」写了等于没写。描述最好写清对端是谁、干什么用，排错时一眼能认出来。";
        _string_builder.val = `${_string_builder.val}${_p$5}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$4, _string_builder.val, "改成类似 description To-SW2-G0/0/24 这种写法"));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = config.interfaces.len;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < _bind$4) {
      _L: {
        const _bind$5 = config.interfaces;
        if (i < 0 || i >= _bind$5.len) {
          $panic();
        }
        const a = _bind$5.buf[i];
        if (a.description === "") {
          break _L;
        }
        let _tmp$3 = 0;
        while (true) {
          const j = _tmp$3;
          if (j < i) {
            const _bind$6 = config.interfaces;
            if (j < 0 || j >= _bind$6.len) {
              $panic();
            }
            const b = _bind$6.buf[j];
            if (b.description === a.description) {
              const _tmp$4 = a.description_line;
              const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p = "接口 ";
              _string_builder.val = `${_string_builder.val}${_p}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, a.name);
              const _p$2 = " 和接口 ";
              _string_builder.val = `${_string_builder.val}${_p$2}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, b.name);
              const _p$3 = " 的描述一模一样（「";
              _string_builder.val = `${_string_builder.val}${_p$3}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, a.description);
              const _p$4 = "」），排错时分不清谁是谁。";
              _string_builder.val = `${_string_builder.val}${_p$4}`;
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$4, _string_builder.val, "给每个接口写不同的描述，带上对端设备和端口"));
            }
            _tmp$3 = j + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        break _L;
      }
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__bgp(config, diagnostics) {
  const _bind = config.bgp_peers;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const peer = _bind$3[_];
      _L: {
        if (peer.as_number < 0) {
          const _tmp$2 = peer.line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "BGP 邻居 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, peer.peer_text);
          const _p$2 = " 没写 as-number。不知道对端在哪个 AS，邻居关系建不起来。";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          const _tmp$3 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "在 bgp 视图敲 peer ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, peer.peer_text);
          const _p$4 = " as-number 对端AS号";
          _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _tmp$3, _string_builder$2.val));
          break _L;
        }
        const is_ebgp = config.bgp_local_as > 0 && peer.as_number !== config.bgp_local_as;
        if (is_ebgp && !peer.multihop) {
          let connected = false;
          const _bind$4 = config.interfaces;
          const _bind$5 = _bind$4.len;
          const _bind$6 = _bind$4.buf;
          let _tmp$2 = 0;
          while (true) {
            const _$2 = _tmp$2;
            if (_$2 < _bind$5) {
              const iface = _bind$6[_$2];
              if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && (iface.prefix >= 0 && iface.mask_valid)) {
                const net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix);
                let _tmp$3;
                if (BigInt.asIntN(64, peer.peer_value) >= BigInt.asIntN(64, net)) {
                  const _tmp$4 = peer.peer_value;
                  const _p = iface.prefix;
                  _tmp$3 = BigInt.asIntN(64, _tmp$4) < BigInt.asIntN(64, BigInt.asUintN(64, net + BigInt.asUintN(64, 1n << BigInt(32 - _p & 63))));
                } else {
                  _tmp$3 = false;
                }
                if (_tmp$3) {
                  connected = true;
                }
              }
              _tmp$2 = _$2 + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          if (!connected) {
            const _tmp$3 = peer.line;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p = "eBGP 邻居 ";
            _string_builder.val = `${_string_builder.val}${_p}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, peer.peer_text);
            const _p$2 = "（AS ";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, peer.as_number);
            const _p$3 = "）不在本机任何直连网段里，也没配 ebgp-max-hop。eBGP 默认只和直连邻居建关系，这样配邻居起不来。";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            const _tmp$4 = _string_builder.val;
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$4 = "把 peer 改成直连对端接口 IP，或敲 peer ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, peer.peer_text);
            const _p$5 = " ebgp-max-hop 2 并保证路由可达";
            _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$3, _tmp$4, _string_builder$2.val));
          }
        }
        break _L;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = config.bgp_networks;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const net = _bind$6[_];
      const announced = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(net.network_value, net.prefix);
      let exists = false;
      const _bind$7 = config.interfaces;
      const _bind$8 = _bind$7.len;
      const _bind$9 = _bind$7.buf;
      let _tmp$3 = 0;
      while (true) {
        const _$2 = _tmp$3;
        if (_$2 < _bind$8) {
          const iface = _bind$9[_$2];
          if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && (iface.prefix === net.prefix && (iface.mask_valid && BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix)) === BigInt.asUintN(64, announced)))) {
            exists = true;
          }
          _tmp$3 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      const _bind$10 = config.static_routes;
      const _bind$11 = _bind$10.len;
      const _bind$12 = _bind$10.buf;
      let _tmp$4 = 0;
      while (true) {
        const _$2 = _tmp$4;
        if (_$2 < _bind$11) {
          const route = _bind$12[_$2];
          if (route.prefix === net.prefix && BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(route.dest_value, route.prefix)) === BigInt.asUintN(64, announced)) {
            exists = true;
          }
          _tmp$4 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (!exists) {
        const _tmp$5 = net.line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "BGP 宣告的网段 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, net.network_text);
        const _p$2 = "/";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, net.prefix);
        const _p$3 = " 在本机没有对应的直连或静态路由。BGP 的 network 要求路由表里先有这条路由，掩码写错一位都宣告不出去。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$5, _string_builder.val, "对照接口网段改 network，或先加一条指向该网段的静态路由再宣告"));
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11check__vrrp(config, diagnostics) {
  const _bind = config.vrrp_entries;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const entry = _bind$3[_];
      let owner = undefined;
      const _bind$4 = config.interfaces;
      const _bind$5 = _bind$4.len;
      const _bind$6 = _bind$4.buf;
      let _tmp$2 = 0;
      while (true) {
        const _$2 = _tmp$2;
        if (_$2 < _bind$5) {
          const iface = _bind$6[_$2];
          if (iface.name === entry.iface_name) {
            owner = iface;
          }
          _tmp$2 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      let _tmp$3;
      const _p = entry.virtual_ip_text;
      const _p$2 = "";
      if (!(_p === _p$2)) {
        _tmp$3 = BigInt.asIntN(64, entry.virtual_ip_value) < BigInt.asIntN(64, 0n);
      } else {
        _tmp$3 = false;
      }
      if (_tmp$3) {
        const _tmp$4 = entry.virtual_ip_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, entry.iface_name);
        const _p$4 = " 的 VRRP 虚拟 IP「";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, entry.virtual_ip_text);
        const _p$5 = "」格式不对。";
        _string_builder.val = `${_string_builder.val}${_p$5}`;
        const _tmp$5 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$6 = "改成网段里没人用的地址，如 vrrp vrid ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, entry.vrid);
        const _p$7 = " virtual-ip 192.168.10.254";
        _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$4, _tmp$5, _string_builder$2.val));
      }
      const _bind$7 = owner;
      if (_bind$7 === undefined) {
      } else {
        const _Some = _bind$7;
        const _iface = _Some;
        if (BigInt.asIntN(64, entry.virtual_ip_value) >= BigInt.asIntN(64, 0n) && (BigInt.asIntN(64, _iface.ip_value) >= BigInt.asIntN(64, 0n) && (_iface.prefix >= 0 && _iface.mask_valid))) {
          if (BigInt.asUintN(64, entry.virtual_ip_value) === BigInt.asUintN(64, _iface.ip_value)) {
            const _tmp$4 = entry.virtual_ip_line;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$3 = "接口 ";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, entry.iface_name);
            const _p$4 = " 的 VRRP 虚拟 IP ";
            _string_builder.val = `${_string_builder.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, entry.virtual_ip_text);
            const _p$5 = " 和接口真实 IP 一模一样。虚拟 IP 是给终端当网关的共享地址，要用网段里另一个没人占的地址。";
            _string_builder.val = `${_string_builder.val}${_p$5}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$4, _string_builder.val, "把 virtual-ip 改成网段里空闲的地址，如 .254"));
          } else {
            const net = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(_iface.ip_value, _iface.prefix);
            let _tmp$4;
            if (BigInt.asIntN(64, entry.virtual_ip_value) < BigInt.asIntN(64, net)) {
              _tmp$4 = true;
            } else {
              const _tmp$5 = entry.virtual_ip_value;
              const _p$3 = _iface.prefix;
              _tmp$4 = BigInt.asIntN(64, _tmp$5) >= BigInt.asIntN(64, BigInt.asUintN(64, net + BigInt.asUintN(64, 1n << BigInt(32 - _p$3 & 63))));
            }
            if (_tmp$4) {
              const _tmp$5 = entry.virtual_ip_line;
              const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p$3 = "接口 ";
              _string_builder.val = `${_string_builder.val}${_p$3}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, entry.iface_name);
              const _p$4 = " 的 VRRP 虚拟 IP ";
              _string_builder.val = `${_string_builder.val}${_p$4}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, entry.virtual_ip_text);
              const _p$5 = " 和接口 IP ";
              _string_builder.val = `${_string_builder.val}${_p$5}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface.ip_text);
              const _p$6 = "/";
              _string_builder.val = `${_string_builder.val}${_p$6}`;
              _M0MPB13StringBuilder13write__objectGiE(_string_builder, _iface.prefix);
              const _p$7 = " 不在同一网段。终端把网关指向虚拟 IP 后，包根本到不了这台设备。";
              _string_builder.val = `${_string_builder.val}${_p$7}`;
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$5, _string_builder.val, "把 virtual-ip 改到接口所在网段里，如网段里空闲的 .254"));
            }
          }
        }
      }
      if (entry.priority >= 0 && (entry.priority < 1 || entry.priority > 254)) {
        const _tmp$4 = entry.priority_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, entry.iface_name);
        const _p$4 = " 的 VRRP 优先级 ";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, entry.priority);
        const _p$5 = " 超出范围。优先级只能填 1-254（默认 100，越大越优先当主设备），255 是 IP 地址拥有者专用的。";
        _string_builder.val = `${_string_builder.val}${_p$5}`;
        const _tmp$5 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$6 = "改成 vrrp vrid ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, entry.vrid);
        const _p$7 = " priority 120 这种，主设备比备设备大";
        _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$4, _tmp$5, _string_builder$2.val));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__stp(config, diagnostics) {
  const _bind = config.stp_priorities;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const _foreach_element = _bind$3[_];
      const _where_used = _foreach_element._0;
      const _value = _foreach_element._1;
      const _line = _foreach_element._2;
      const is_port = _M0MPC16string6String8contains(_where_used, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__stpN6recordS1928);
      const step = is_port ? 16 : 4096;
      const max_value = is_port ? 240 : 61440;
      if (_value < 0 || (_value > max_value || (_value % step | 0) !== 0)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "STP ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _where_used);
        const _p$2 = "优先级 ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, _value);
        const _p$3 = " 写得不对。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, is_port ? "端口优先级必须是 16 的倍数，范围 0-240" : "根桥优先级必须是 4096 的倍数，范围 0-61440，越小越优先当根桥");
        const _p$4 = "。";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _string_builder.val, is_port ? "改成 stp port priority 32 这种 16 的倍数" : "想当根桥就敲 stp priority 4096，或直接 stp root primary"));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__nat(config, diagnostics) {
  const _bind = config.nat_groups;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const group = _bind$3[_];
      if (BigInt.asIntN(64, group.start_value) > BigInt.asIntN(64, group.end_value)) {
        const _tmp$2 = group.line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "NAT 地址池 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, group.id);
        const _p$2 = " 的起始地址 ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, group.start_text);
        const _p$3 = " 比结束地址 ";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, group.end_text);
        const _p$4 = " 还大，起止写反了，地址池建不起来。";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        const _tmp$3 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$5 = "改成 nat address-group ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, group.id);
        const _p$6 = " ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, group.end_text);
        const _p$7 = " ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, group.start_text);
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _tmp$3, _string_builder$2.val));
      }
      const _bind$4 = config.interfaces;
      const _bind$5 = _bind$4.len;
      const _bind$6 = _bind$4.buf;
      let _tmp$2 = 0;
      while (true) {
        const _$2 = _tmp$2;
        if (_$2 < _bind$5) {
          const iface = _bind$6[_$2];
          if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, group.start_value) && BigInt.asIntN(64, iface.ip_value) <= BigInt.asIntN(64, group.end_value)) {
            const _tmp$3 = group.line;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p = "NAT 地址池 ";
            _string_builder.val = `${_string_builder.val}${_p}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, group.id);
            const _p$2 = "（";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, group.start_text);
            const _p$3 = "-";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, group.end_text);
            const _p$4 = "）包含了接口 ";
            _string_builder.val = `${_string_builder.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
            const _p$5 = " 的 IP ";
            _string_builder.val = `${_string_builder.val}${_p$5}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.ip_text);
            const _p$6 = "。转换后的地址和接口地址撞车会冲突，地址池要用没人占的公网地址。";
            _string_builder.val = `${_string_builder.val}${_p$6}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$3, _string_builder.val, "把地址池挪到空闲地址段，避开接口 IP"));
          }
          _tmp$2 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = config.nat_outbounds;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const _foreach_element = _bind$6[_];
      const _iface_name = _foreach_element._0;
      const _acl_id = _foreach_element._1;
      const _group_id = _foreach_element._2;
      const _line = _foreach_element._3;
      if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(config.acls_defined, _acl_id)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
        const _p$2 = " 的 nat outbound 引用了 ACL ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _acl_id);
        const _p$3 = "，但整段配置里没定义这个 ACL。哪些内网地址能转换全靠 ACL 圈定，没定义 NAT 就不生效。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        const _tmp$3 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$4 = "先敲 acl number ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _acl_id);
        const _p$5 = " 并用 rule permit 圈定内网网段";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _tmp$3, _string_builder$2.val));
      }
      const _p = "";
      if (!(_group_id === _p)) {
        let found = false;
        const _bind$7 = config.nat_groups;
        const _bind$8 = _bind$7.len;
        const _bind$9 = _bind$7.buf;
        let _tmp$3 = 0;
        while (true) {
          const _$2 = _tmp$3;
          if (_$2 < _bind$8) {
            const group = _bind$9[_$2];
            if (group.id === _group_id) {
              found = true;
            }
            _tmp$3 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        if (!found) {
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$2 = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
          const _p$3 = " 的 nat outbound 引用了地址池 ";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _group_id);
          const _p$4 = "，但整段配置里没建这个 nat address-group。";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          const _tmp$4 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$5 = "先敲 nat address-group ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _group_id);
          const _p$6 = " 起始公网IP 结束公网IP";
          _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _tmp$4, _string_builder$2.val));
        }
      }
      const _bind$7 = config.interfaces;
      const _bind$8 = _bind$7.len;
      const _bind$9 = _bind$7.buf;
      let _tmp$3 = 0;
      while (true) {
        const _$2 = _tmp$3;
        if (_$2 < _bind$8) {
          const iface = _bind$9[_$2];
          if (iface.name === _iface_name && iface.ip_text === "") {
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$2 = "接口 ";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
            const _p$3 = " 配了 nat outbound，但这个接口还没配 IP。NAT 要配在连外网的出口接口上，先确认接口选对了。";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            const _tmp$4 = _string_builder.val;
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$4 = "给 ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _iface_name);
            const _p$5 = " 配上公网 IP，或把 nat outbound 挪到出口接口";
            _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_line, _tmp$4, _string_builder$2.val));
          }
          _tmp$3 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor19subinterface__parts(name) {
  const chars = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor9chars__of(name);
  let dot = -1;
  const _bind = chars.len;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < _bind) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      if (chars.buf[i] === 46) {
        dot = i;
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (dot <= 0 || dot >= (chars.len - 1 | 0)) {
    return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor19subinterface__partsN5tupleS1990;
  }
  const parent = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind$2 = dot;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < _bind$2) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      _M0IPB13StringBuilderPB6Logger11write__char(parent, chars.buf[i]);
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const suffix = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind$3 = dot + 1 | 0;
  const _bind$4 = chars.len;
  let _tmp$3 = _bind$3;
  while (true) {
    const i = _tmp$3;
    if (i < _bind$4) {
      if (i < 0 || i >= chars.len) {
        $panic();
      }
      _M0IPB13StringBuilderPB6Logger11write__char(suffix, chars.buf[i]);
      _tmp$3 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$5 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(suffix.val);
  if (_bind$5 === undefined) {
    return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor19subinterface__partsN5tupleS1991;
  } else {
    const _Some = _bind$5;
    const _id = _Some;
    return { _0: parent.val, _1: _id };
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor20check__subinterfaces(config, diagnostics) {
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      _L: {
        const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor19subinterface__parts(iface.name);
        const _parent = _bind$4._0;
        const _sub_id = _bind$4._1;
        if (_sub_id < 0) {
          break _L;
        }
        if (iface.dot1q_vid > 4094 || iface.dot1q_vid === 0) {
          const _tmp$2 = iface.dot1q_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "子接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 的 dot1q termination vid ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.dot1q_vid);
          const _p$3 = " 超出 VLAN 范围 1-4094，这个 vid 不存在，带标签的帧没人接。";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          const _tmp$3 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$4 = "进 interface ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.name);
          const _p$5 = " 把 vid 改成实验的 VLAN 号，如 dot1q termination vid ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _sub_id);
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _tmp$3, _string_builder$2.val));
        }
        let _tmp$2;
        const _p = iface.ip_text;
        const _p$2 = "";
        if (!(_p === _p$2)) {
          _tmp$2 = iface.dot1q_vid < 0;
        } else {
          _tmp$2 = false;
        }
        if (_tmp$2) {
          const _tmp$3 = iface.ip_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "子接口 ";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$4 = " 配了 IP ";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.ip_text);
          const _p$5 = "，但没写 dot1q termination vid。单臂路由靠这条命令认 VLAN 标签，没写的话交换机打了标签的帧到路由器就被丢掉，网关 ping 不通。";
          _string_builder.val = `${_string_builder.val}${_p$5}`;
          const _tmp$4 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$6 = "进 interface ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.name);
          const _p$7 = " 敲 dot1q termination vid ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _sub_id);
          const _p$8 = "，再敲 arp broadcast enable";
          _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$3, _tmp$4, _string_builder$2.val));
        }
        if (iface.dot1q_vid >= 1 && (iface.dot1q_vid <= 4094 && iface.dot1q_vid !== _sub_id)) {
          const _tmp$3 = iface.dot1q_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$3 = "子接口 ";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$4 = " 终结的是 VLAN ";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.dot1q_vid);
          const _p$5 = "，和子接口编号 ";
          _string_builder.val = `${_string_builder.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, _sub_id);
          const _p$6 = " 不一致。实验里约定俗成子接口 .10 对 VLAN 10，不一致多半是抄错了一边，排错时很容易看花眼。";
          _string_builder.val = `${_string_builder.val}${_p$6}`;
          const _tmp$4 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$7 = "确认实验要求：要么把 vid 改成 ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _sub_id);
          const _p$8 = "，要么把子接口改成 ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _parent);
          const _p$9 = ".";
          _string_builder$2.val = `${_string_builder$2.val}${_p$9}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, iface.dot1q_vid);
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$3, _tmp$4, _string_builder$2.val));
        }
        let _tmp$3;
        const _p$3 = iface.ip_text;
        const _p$4 = "";
        if (!(_p$3 === _p$4)) {
          _tmp$3 = iface.dot1q_vid >= 1 && !iface.arp_broadcast;
        } else {
          _tmp$3 = false;
        }
        if (_tmp$3) {
          const _tmp$4 = iface.ip_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$5 = "子接口 ";
          _string_builder.val = `${_string_builder.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$6 = " 配了 IP 和 dot1q 终结，但没敲 arp broadcast enable。子接口默认不转发 ARP 广播，终端找不到网关的 MAC，第一次 ping 就会卡住。";
          _string_builder.val = `${_string_builder.val}${_p$6}`;
          const _tmp$5 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$7 = "进 interface ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.name);
          const _p$8 = " 敲 arp broadcast enable";
          _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$4, _tmp$5, _string_builder$2.val));
        }
        const _bind$5 = config.interfaces;
        const _bind$6 = _bind$5.len;
        const _bind$7 = _bind$5.buf;
        let _tmp$4 = 0;
        while (true) {
          const _$2 = _tmp$4;
          if (_$2 < _bind$6) {
            const other = _bind$7[_$2];
            const _bind$8 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor19subinterface__parts(other.name);
            const _other_parent = _bind$8._0;
            const _other_id = _bind$8._1;
            let _tmp$5;
            if (_other_id >= 0) {
              let _tmp$6;
              if (_other_parent === _parent) {
                let _tmp$7;
                const _p$5 = other.name;
                const _p$6 = iface.name;
                if (!(_p$5 === _p$6)) {
                  _tmp$7 = iface.dot1q_vid >= 1 && (other.dot1q_vid === iface.dot1q_vid && other.dot1q_line < iface.dot1q_line);
                } else {
                  _tmp$7 = false;
                }
                _tmp$6 = _tmp$7;
              } else {
                _tmp$6 = false;
              }
              _tmp$5 = _tmp$6;
            } else {
              _tmp$5 = false;
            }
            if (_tmp$5) {
              const _tmp$6 = iface.dot1q_line;
              const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p$5 = "子接口 ";
              _string_builder.val = `${_string_builder.val}${_p$5}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
              const _p$6 = " 和 ";
              _string_builder.val = `${_string_builder.val}${_p$6}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, other.name);
              const _p$7 = "（第 ";
              _string_builder.val = `${_string_builder.val}${_p$7}`;
              _M0MPB13StringBuilder13write__objectGiE(_string_builder, other.dot1q_line);
              const _p$8 = " 行）都终结 VLAN ";
              _string_builder.val = `${_string_builder.val}${_p$8}`;
              _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.dot1q_vid);
              const _p$9 = "。同一个父接口下两个子接口认同一个标签，流量不知道该进哪个子接口。";
              _string_builder.val = `${_string_builder.val}${_p$9}`;
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$6, _string_builder.val, "把其中一个子接口的 vid 改成它自己的 VLAN 号"));
            }
            _tmp$4 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        break _L;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor27check__management__security(config, diagnostics) {
  const _bind = config.snmp_default_communities;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const _foreach_element = _bind$3[_];
      const _kind = _foreach_element._0;
      const _line = _foreach_element._1;
      const kind_text = _kind === "write" ? "读写" : "只读";
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "SNMP 的";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, kind_text);
      const _p$2 = " community 用的是全世界都知道的默认值。网管实验里图省事可以理解，但只要设备连上真实网络，任何人都能用这个默认值读配置甚至改配置。";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      const _tmp$2 = _string_builder.val;
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$3 = "改成自己定的 community：snmp-agent community ";
      _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _kind);
      const _p$4 = " 你自己定的口令";
      _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
      _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_line, _tmp$2, _string_builder$2.val));
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (config.telnet_line > 0) {
    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(config.telnet_line, "开了 Telnet 远程登录（telnet server enable）。Telnet 是明文协议，登录密码在网线上裸奔，抓包就能看到；实验要求用 Telnet 的话做完记得关。", "改用加密的 SSH：stelnet server enable，并 undo telnet server enable"));
  }
  const _bind$4 = config.vty_auth_modes;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const _foreach_element = _bind$6[_];
      const _mode = _foreach_element._0;
      const _line = _foreach_element._1;
      if (_mode === "none") {
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, "VTY 远程登录设成了免认证（authentication-mode none）。只要网络通，任何人 telnet/ssh 过来不用密码就能进设备，这一步实验里最容易被老师抓。", "改成 authentication-mode aaa 并在 aaa 视图建 local-user，或至少 authentication-mode password"));
      } else {
        if (_mode === "aaa" && config.local_user_count === 0) {
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, "VTY 远程登录用 AAA 认证，但整段配置里一个 local-user 都没建。认证时没有账号可比对，结果是连你自己都登不进去，只能跑去接 console 线。", "进 aaa 视图敲 local-user 你的用户名 password cipher 你的密码，再敲 local-user 你的用户名 service-type telnet ssh"));
        }
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__mtu(config, diagnostics) {
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      if (iface.mtu >= 0 && (iface.mtu < 68 || iface.mtu > 9600)) {
        const _tmp$2 = iface.mtu_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 的 mtu ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.mtu);
        const _p$3 = " 超出合理范围 68-9600，多半是多敲或少敲了一位数。MTU 写错时小包能通、大包黑洞，是实验里最难查的那种半通不通。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        const _tmp$3 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$4 = "进 interface ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.name);
        const _p$5 = " 改回 mtu 1500（巨帧实验才用 9000 一类大值，且两端要一致）";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _tmp$3, _string_builder$2.val));
      } else {
        if (iface.mtu >= 68 && iface.mtu < 576) {
          const _tmp$2 = iface.mtu_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 的 mtu 只有 ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.mtu);
          const _p$3 = "，远小于以太网默认 1500。能通是能通，但大包全被切碎分片，传文件慢得离谱；不是实验专门要求的话多半写错了。";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          const _tmp$3 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$4 = "确认实验要求，否则进 interface ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, iface.name);
          const _p$5 = " 改回 mtu 1500";
          _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$2, _tmp$3, _string_builder$2.val));
        }
      }
      if (iface.tcp_mss >= 0 && (iface.mtu >= 68 && iface.tcp_mss > (iface.mtu - 40 | 0))) {
        const _tmp$2 = iface.tcp_mss_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 的 tcp adjust-mss ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.tcp_mss);
        const _p$3 = " 比 mtu ";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.mtu);
        const _p$4 = " 减去 IP/TCP 头 40 字节还大。MSS 钳制就是为了让 TCP 段塞得进 MTU，钳得比 MTU 还大等于没钳，大包照样被丢。";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        const _tmp$3 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$5 = "把 tcp adjust-mss 改成 ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, iface.mtu - 40 | 0);
        const _p$6 = " 或更小";
        _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$2, _tmp$3, _string_builder$2.val));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18check__dhcp__relay(config, diagnostics) {
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      _L: {
        const servers = iface.dhcp_relay_servers;
        if (!iface.dhcp_select_relay && servers.len === 0) {
          break _L;
        }
        if (iface.dhcp_select_relay && servers.len === 0) {
          const _tmp$2 = iface.dhcp_select_relay_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 配了 dhcp select relay（DHCP 中继），但一条 dhcp relay server-ip 都没配。中继不知道把终端的请求转给哪台 DHCP 服务器，终端拿不到 IP。";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _string_builder.val, "在接口视图敲 dhcp relay server-ip 192.168.100.10（换成 DHCP 服务器的真实 IP）"));
        }
        if (!iface.dhcp_select_relay && servers.len > 0) {
          if (0 >= servers.len) {
            $panic();
          }
          const _tmp$2 = servers.buf[0]._1;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 配了 dhcp relay server-ip ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          if (0 >= servers.len) {
            $panic();
          }
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, servers.buf[0]._0);
          const _p$3 = "，但没配 dhcp select relay，中继没启用，这条 server-ip 不生效，终端的请求不会被转发。";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$2, _string_builder.val, "在接口视图补敲 dhcp select relay，或删掉不用的 dhcp relay server-ip"));
        }
        if (!config.dhcp_enabled) {
          let reported_by_global = false;
          const _bind$4 = config.dhcp_global_ifaces;
          const _bind$5 = _bind$4.len;
          const _bind$6 = _bind$4.buf;
          let _tmp$2 = 0;
          while (true) {
            const _$2 = _tmp$2;
            if (_$2 < _bind$5) {
              const _foreach_element = _bind$6[_$2];
              const _global_name = _foreach_element._0;
              if (_global_name === iface.name) {
                reported_by_global = true;
              }
              _tmp$2 = _$2 + 1 | 0;
              continue;
            } else {
              break;
            }
          }
          if (!reported_by_global) {
            let _tmp$3;
            if (iface.dhcp_select_relay) {
              _tmp$3 = iface.dhcp_select_relay_line;
            } else {
              if (0 >= servers.len) {
                $panic();
              }
              _tmp$3 = servers.buf[0]._1;
            }
            const _tmp$4 = _tmp$3;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p = "接口 ";
            _string_builder.val = `${_string_builder.val}${_p}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
            const _p$2 = " 配了 DHCP 中继，但配置里没看到 dhcp enable，DHCP 服务没开的话中继不会转发请求。";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$4, _string_builder.val, "在 system-view 敲 dhcp enable"));
          }
        }
        const _bind$4 = servers.len;
        const _bind$5 = servers.buf;
        let _tmp$2 = 0;
        while (true) {
          const _$2 = _tmp$2;
          if (_$2 < _bind$4) {
            const _foreach_element = _bind$5[_$2];
            const _server_text = _foreach_element._0;
            const _server_line = _foreach_element._1;
            const _bind$6 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(_server_text);
            if (_bind$6 === undefined) {
              const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
              const _p = "接口 ";
              _string_builder.val = `${_string_builder.val}${_p}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
              const _p$2 = " 的 dhcp relay server-ip ";
              _string_builder.val = `${_string_builder.val}${_p$2}`;
              _M0MPB13StringBuilder13write__objectGsE(_string_builder, _server_text);
              const _p$3 = " 不是合法的 IPv4 地址，中继请求发不出去，终端拿不到 IP。";
              _string_builder.val = `${_string_builder.val}${_p$3}`;
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_server_line, _string_builder.val, "把 server-ip 改成 DHCP 服务器的真实 IP，如 dhcp relay server-ip 192.168.100.10"));
            } else {
              const _Some = _bind$6;
              const _server = _Some;
              if (16777216n === 0n) {
                $panic();
              }
              const first_octet = BigInt.asUintN(64, BigInt.asIntN(64, _server) / BigInt.asIntN(64, 16777216n));
              if (BigInt.asUintN(64, _server) === BigInt.asUintN(64, 0n) || (BigInt.asUintN(64, _server) === BigInt.asUintN(64, 4294967295n) || BigInt.asIntN(64, first_octet) >= BigInt.asIntN(64, 224n) && BigInt.asIntN(64, first_octet) <= BigInt.asIntN(64, 239n))) {
                const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                const _p = "接口 ";
                _string_builder.val = `${_string_builder.val}${_p}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
                const _p$2 = " 的 dhcp relay server-ip ";
                _string_builder.val = `${_string_builder.val}${_p$2}`;
                _M0MPB13StringBuilder13write__objectGsE(_string_builder, _server_text);
                const _p$3 = " 是广播、组播或 0.0.0.0 这类地址，不能当 DHCP 服务器，中继请求转过去也没人应答。";
                _string_builder.val = `${_string_builder.val}${_p$3}`;
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_server_line, _string_builder.val, "把 server-ip 改成 DHCP 服务器的真实单播 IP，如 dhcp relay server-ip 192.168.100.10"));
              } else {
                if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && (iface.prefix > 0 && (iface.prefix <= 32 && (iface.mask_valid && BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(_server, iface.prefix)) === BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, iface.prefix)))))) {
                  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                  const _p = "接口 ";
                  _string_builder.val = `${_string_builder.val}${_p}`;
                  _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
                  const _p$2 = " 的中继服务器 ";
                  _string_builder.val = `${_string_builder.val}${_p$2}`;
                  _M0MPB13StringBuilder13write__objectGsE(_string_builder, _server_text);
                  const _p$3 = " 就在本接口网段（";
                  _string_builder.val = `${_string_builder.val}${_p$3}`;
                  _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.ip_text);
                  const _p$4 = "/";
                  _string_builder.val = `${_string_builder.val}${_p$4}`;
                  _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.prefix);
                  const _p$5 = "）里。中继一般是把请求转给另一网段的服务器，写在本网段多半是 IP 写错了；服务器真在本网段的话终端广播就能找到它，根本不用中继。";
                  _string_builder.val = `${_string_builder.val}${_p$5}`;
                  _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_server_line, _string_builder.val, "确认 DHCP 服务器 IP，改成另一网段服务器的地址；服务器就在本网段就删掉 dhcp select relay 和 dhcp relay server-ip"));
                }
              }
            }
            _tmp$2 = _$2 + 1 | 0;
            continue;
          } else {
            break;
          }
        }
        break _L;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor20check__route__policy(config, diagnostics) {
  const _bind = config.route_policy_refs;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const _foreach_element = _bind$3[_];
      const _name = _foreach_element._0;
      const _line = _foreach_element._1;
      let found = false;
      const _bind$4 = config.route_policies_defined;
      const _bind$5 = _bind$4.len;
      const _bind$6 = _bind$4.buf;
      let _tmp$2 = 0;
      while (true) {
        const _$2 = _tmp$2;
        if (_$2 < _bind$5) {
          const _foreach_element$2 = _bind$6[_$2];
          const _defined_name = _foreach_element$2._0;
          if (_defined_name === _name) {
            found = true;
          }
          _tmp$2 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (!found) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "这里引用了 route-policy ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _name);
        const _p$2 = "，但整段配置里没定义这个路由策略。策略不存在，这条引用不会生效，路由引入/过滤达不到预期。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$3 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "先在 system-view 敲 route-policy ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _name);
        const _p$4 = " permit node 10 建好策略，或把引用改成已定义的策略名";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _tmp$3, _string_builder$2.val));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = config.ip_prefix_refs;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const _foreach_element = _bind$6[_];
      const _name = _foreach_element._0;
      const _line = _foreach_element._1;
      let found = false;
      const _bind$7 = config.ip_prefixes_defined;
      const _bind$8 = _bind$7.len;
      const _bind$9 = _bind$7.buf;
      let _tmp$3 = 0;
      while (true) {
        const _$2 = _tmp$3;
        if (_$2 < _bind$8) {
          const _foreach_element$2 = _bind$9[_$2];
          const _defined_name = _foreach_element$2._0;
          if (_defined_name === _name) {
            found = true;
          }
          _tmp$3 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (!found) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "这里引用了 ip-prefix ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _name);
        const _p$2 = "，但整段配置里没定义这个前缀列表。列表不存在，过滤规则不会生效，该拦的路由拦不住、该放的也放不了。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$4 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "先在 system-view 敲 ip ip-prefix ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _name);
        const _p$4 = " index 10 permit 目标网段 前缀长度 建好，或把引用改成已定义的前缀列表名";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, _tmp$4, _string_builder$2.val));
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$7 = config.route_policies_defined;
  const _bind$8 = _bind$7.len;
  const _bind$9 = _bind$7.buf;
  let _tmp$3 = 0;
  while (true) {
    const _ = _tmp$3;
    if (_ < _bind$8) {
      const _foreach_element = _bind$9[_];
      const _name = _foreach_element._0;
      const _line = _foreach_element._1;
      if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__str(config.route_policies_with_node, _name)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "route-policy ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _name);
        const _p$2 = " 定义了但一个 node 节点都没有，空策略匹配不到任何路由，引用它的地方等于没做过滤。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$4 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "敲 route-policy ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _name);
        const _p$4 = " permit node 10 补一个节点并写 if-match/apply，或删掉这个空策略";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_line, _tmp$4, _string_builder$2.val));
      }
      _tmp$3 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$10 = config.ip_prefixes_defined;
  const _bind$11 = _bind$10.len;
  const _bind$12 = _bind$10.buf;
  let _tmp$4 = 0;
  while (true) {
    const _ = _tmp$4;
    if (_ < _bind$11) {
      const _foreach_element = _bind$12[_];
      const _name = _foreach_element._0;
      const _line = _foreach_element._1;
      let referenced = false;
      const _bind$13 = config.ip_prefix_refs;
      const _bind$14 = _bind$13.len;
      const _bind$15 = _bind$13.buf;
      let _tmp$5 = 0;
      while (true) {
        const _$2 = _tmp$5;
        if (_$2 < _bind$14) {
          const _foreach_element$2 = _bind$15[_$2];
          const _ref_name = _foreach_element$2._0;
          if (_ref_name === _name) {
            referenced = true;
          }
          _tmp$5 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (!referenced) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "ip ip-prefix ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _name);
        const _p$2 = " 定义了但整段配置里从没被引用（filter-policy、if-match 都没用到它），多半是引用处名字写错了，或者这条定义是抄剩下的。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$6 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "检查引用处的名字拼写，或删掉没用的 ip ip-prefix ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _name);
        const _p$4 = " 定义";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_line, _tmp$6, _string_builder$2.val));
      }
      _tmp$4 = _ + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor31check__snooping__port__security(config, diagnostics) {
  let any_trust = false;
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      if (iface.dhcp_snooping_trust) {
        any_trust = true;
      }
      if (iface.dhcp_snooping_enable && !config.dhcp_snooping_global) {
        const _tmp$2 = iface.dhcp_snooping_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 配了 dhcp snooping enable，但 system-view 里没敲全局 dhcp snooping enable，接口上的 snooping 不生效，私接的假 DHCP 服务器照样能给终端发错 IP。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _string_builder.val, "在 system-view 补敲 dhcp snooping enable，再回接口确认 dhcp snooping enable"));
      }
      if (iface.port_security_max_mac >= 0 && iface.port_security_max_mac < 1) {
        const _tmp$2 = iface.port_security_max_mac_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 的 port-security max-mac-num 是 ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.port_security_max_mac);
        const _p$3 = "，小于 1 等于不许学任何 MAC，正常终端接上也通不了，多半是数字写错了。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$2, _string_builder.val, "把 port-security max-mac-num 改成实验要求的正整数，如 port-security max-mac-num 2"));
      } else {
        if (iface.port_security_max_mac >= 1 && !iface.port_security_enable) {
          const _tmp$2 = iface.port_security_max_mac_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
          const _p$2 = " 配了 port-security max-mac-num ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, iface.port_security_max_mac);
          const _p$3 = "，但没配 port-security enable，端口安全没启用，MAC 数量限制不生效，私接小交换机也拦不住。";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$2, _string_builder.val, "在接口视图补敲 port-security enable，或删掉不用的 max-mac-num"));
        }
      }
      if (iface.port_security_sticky && !iface.port_security_enable) {
        const _tmp$2 = iface.port_security_sticky_line;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, iface.name);
        const _p$2 = " 配了 port-security mac-address sticky（粘性 MAC），但没配 port-security enable，粘性学习不生效，重启后学到的 MAC 全丢。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$2, _string_builder.val, "在接口视图补敲 port-security enable，或删掉不用的 sticky 配置"));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (config.dhcp_snooping_global && !any_trust) {
    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(config.dhcp_snooping_global_line, "全局开了 dhcp snooping enable，但没有一个接口配 dhcp snooping trust。连 DHCP 服务器的上行口不设信任，合法服务器的应答报文也会被当成伪造的丢掉，终端全都拿不到 IP。", "在连 DHCP 服务器/上行方向的接口视图敲 dhcp snooping trust，用户口不要配 trust"));
    return;
  } else {
    return;
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17check__ssh__login(config, diagnostics) {
  const _bind = config.vty_protocols;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const _foreach_element = _bind$3[_];
      const _protocol = _foreach_element._0;
      const _line = _foreach_element._1;
      if (_protocol === "ssh" && config.stelnet_line === 0) {
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_line, "VTY 设成了只允许 SSH 登录（protocol inbound ssh），但整段配置里没敲 stelnet server enable，SSH 服务根本没开，远程谁都连不进来，只能接 console 线。", "在 system-view 敲 stelnet server enable，并确认已建 ssh user 和 RSA 密钥对"));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (config.stelnet_line > 0 && config.ssh_users.len === 0) {
    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(config.stelnet_line, "开了 SSH 服务（stelnet server enable），但没看到 ssh user 配置。SSH 登录要先有 ssh user 指定认证方式，只开服务没建用户，远程登录会卡在认证这一步。", "敲 ssh user 你的用户名 authentication-type password，并在 aaa 视图建同名 local-user（service-type ssh）"));
  }
  if (config.stelnet_line === 0) {
    const _bind$4 = config.ssh_users;
    const _bind$5 = _bind$4.len;
    const _bind$6 = _bind$4.buf;
    let _tmp$2 = 0;
    while (true) {
      const _ = _tmp$2;
      if (_ < _bind$5) {
        const _foreach_element = _bind$6[_];
        const _name = _foreach_element._0;
        const _line = _foreach_element._1;
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "建了 ssh user ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _name);
        const _p$2 = "，但没敲 stelnet server enable，SSH 服务没开，这个用户配置暂时不生效，远程还是连不进来。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_line, _string_builder.val, "在 system-view 补敲 stelnet server enable，或删掉不用的 ssh user"));
        _tmp$2 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
  }
  if (config.stelnet_line > 0 && config.rsa_key_line === 0) {
    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(config.stelnet_line, "开了 SSH 服务，但配置里没看到 rsa local-key-pair create。SSH 服务端需要 RSA 密钥对，没生成密钥时服务可能起不来或首次登录异常。", "在 system-view 敲 rsa local-key-pair create 生成密钥对（按提示选密钥长度）"));
    return;
  } else {
    return;
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13comes__before(a, b) {
  return a.line !== b.line ? a.line < b.line : _M0IP215pharaoh2007100118vrp_2dlab_2ddoctor8SeverityPB2Eq5equal(a.severity, 0) && _M0IP215pharaoh2007100118vrp_2dlab_2ddoctor8SeverityPB2Eq5equal(b.severity, 1);
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17sort__diagnostics(diagnostics) {
  const n = diagnostics.len;
  let _tmp = 1;
  while (true) {
    const i = _tmp;
    if (i < n) {
      let j = i;
      while (true) {
        let _tmp$2;
        if (j > 0) {
          const _bind = j;
          if (_bind < 0 || _bind >= diagnostics.len) {
            $panic();
          }
          const _tmp$3 = diagnostics.buf[_bind];
          const _bind$2 = j - 1 | 0;
          if (_bind$2 < 0 || _bind$2 >= diagnostics.len) {
            $panic();
          }
          _tmp$2 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13comes__before(_tmp$3, diagnostics.buf[_bind$2]);
        } else {
          _tmp$2 = false;
        }
        if (_tmp$2) {
          const _bind = j;
          if (_bind < 0 || _bind >= diagnostics.len) {
            $panic();
          }
          const tmp = diagnostics.buf[_bind];
          const _bind$2 = j;
          const _bind$3 = j - 1 | 0;
          if (_bind$3 < 0 || _bind$3 >= diagnostics.len) {
            $panic();
          }
          const _bind$4 = diagnostics.buf[_bind$3];
          if (_bind$2 < 0 || _bind$2 >= diagnostics.len) {
            $panic();
          }
          diagnostics.buf[_bind$2] = _bind$4;
          const _bind$5 = j - 1 | 0;
          if (_bind$5 < 0 || _bind$5 >= diagnostics.len) {
            $panic();
          }
          diagnostics.buf[_bind$5] = tmp;
          j = j - 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _tmp = i + 1 | 0;
      continue;
    } else {
      return;
    }
  }
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13check__config(text) {
  const config = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__config(text);
  const diagnostics = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE([], 0);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor23check__uncreated__vlans(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15check__shutdown(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor20check__duplicate__ip(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14check__subnets(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor25check__trunk__allow__pass(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11check__ospf(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor21check__static__routes(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16check__acl__refs(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11check__dhcp(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor35check__eth__trunk__and__description(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__bgp(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11check__vrrp(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__stp(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__nat(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor20check__subinterfaces(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor27check__management__security(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10check__mtu(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor18check__dhcp__relay(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor20check__route__policy(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor31check__snooping__port__security(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17check__ssh__login(config, diagnostics);
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17sort__diagnostics(diagnostics);
  return diagnostics;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15find__interface(config, name) {
  const _bind = config.interfaces;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const iface = _bind$3[_];
      if (_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(iface.name) === _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(name)) {
        return iface;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return undefined;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15vlan__set__text(vlans) {
  if (vlans.len === 0) {
    return "（无）";
  }
  const parts = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = vlans.len;
  let _tmp = 0;
  while (true) {
    const i = _tmp;
    if (i < _bind) {
      if (i > 0) {
        const _p = " ";
        parts.val = `${parts.val}${_p}`;
      }
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      if (i < 0 || i >= vlans.len) {
        $panic();
      }
      _M0MPB13StringBuilder13write__objectGiE(_string_builder, vlans.buf[i]);
      const _p = _string_builder.val;
      parts.val = `${parts.val}${_p}`;
      _tmp = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return parts.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15check__topology(a_text, b_text) {
  const diagnostics = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE([], 0);
  const a_config = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__config(a_text);
  const b_config = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__config(b_text);
  const _bind = a_config.vlans;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const vlan = _bind$3[_];
      if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(b_config.vlans, vlan)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "VLAN ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, vlan);
        const _p$2 = " 只在设备A 建了，设备B 没建。如果这个 VLAN 的终端要跨设备通信，设备B 上也要建。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$2 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "在设备B 敲 vlan batch ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, vlan);
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(1, _tmp$2, _string_builder$2.val));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = b_config.vlans;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const vlan = _bind$6[_];
      if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(a_config.vlans, vlan)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "VLAN ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, vlan);
        const _p$2 = " 只在设备B 建了，设备A 没建。如果这个 VLAN 的终端要跨设备通信，设备A 上也要建。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$3 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "在设备A 敲 vlan batch ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, vlan);
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(1, _tmp$3, _string_builder$2.val));
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$7 = a_config.interfaces;
  const _bind$8 = _bind$7.len;
  const _bind$9 = _bind$7.buf;
  let _tmp$3 = 0;
  while (true) {
    const _ = _tmp$3;
    if (_ < _bind$8) {
      const a = _bind$9[_];
      const _bind$10 = b_config.interfaces;
      const _bind$11 = _bind$10.len;
      const _bind$12 = _bind$10.buf;
      let _tmp$4 = 0;
      while (true) {
        const _$2 = _tmp$4;
        if (_$2 < _bind$11) {
          const b = _bind$12[_$2];
          if (BigInt.asIntN(64, a.ip_value) >= BigInt.asIntN(64, 0n) && BigInt.asUintN(64, a.ip_value) === BigInt.asUintN(64, b.ip_value)) {
            const _tmp$5 = b.ip_line;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p = "设备A 接口 ";
            _string_builder.val = `${_string_builder.val}${_p}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, a.name);
            const _p$2 = " 和设备B 接口 ";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, b.name);
            const _p$3 = " 用了同一个 IP ";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, a.ip_text);
            const _p$4 = "。跨设备 IP 冲突，ARP 会乱、时通时不通。";
            _string_builder.val = `${_string_builder.val}${_p$4}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$5, _string_builder.val, "把其中一台的 IP 改成网段里空闲的地址"));
          }
          if (a.vlanif_id > 0 && (a.vlanif_id === b.vlanif_id && (BigInt.asIntN(64, a.ip_value) >= BigInt.asIntN(64, 0n) && (BigInt.asIntN(64, b.ip_value) >= BigInt.asIntN(64, 0n) && (a.prefix >= 0 && (b.prefix >= 0 && (a.mask_valid && (b.mask_valid && (BigInt.asUintN(64, a.ip_value) !== BigInt.asUintN(64, b.ip_value) && BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(a.ip_value, a.prefix)) !== BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(b.ip_value, b.prefix))))))))))) {
            const _tmp$5 = b.ip_line;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p = "两台设备的 Vlanif";
            _string_builder.val = `${_string_builder.val}${_p}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, a.vlanif_id);
            const _p$2 = " 网关不在同一网段：设备A 是 ";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, a.ip_text);
            const _p$3 = "/";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, a.prefix);
            const _p$4 = "，设备B 是 ";
            _string_builder.val = `${_string_builder.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGsE(_string_builder, b.ip_text);
            const _p$5 = "/";
            _string_builder.val = `${_string_builder.val}${_p$5}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, b.prefix);
            const _p$6 = "。同一个 VLAN 的网关网段必须一致，终端不知道该听谁的。";
            _string_builder.val = `${_string_builder.val}${_p$6}`;
            const _tmp$6 = _string_builder.val;
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$7 = "对照实验拓扑，把两台 Vlanif";
            _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, a.vlanif_id);
            const _p$8 = " 改到同一网段（做 VRRP 时真实 IP 不同、虚拟 IP 相同）";
            _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$5, _tmp$6, _string_builder$2.val));
          }
          _tmp$4 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      _tmp$3 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17sort__diagnostics(diagnostics);
  return diagnostics;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16topology__report(a_text, b_text) {
  const diagnostics = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15check__topology(a_text, b_text);
  const out = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "# 两台设备拓扑对比报告\n\n";
  out.val = `${out.val}${_p}`;
  if (diagnostics.len === 0) {
    const _p$2 = "✅ 对比通过：两台设备 VLAN 集合一致、网关网段一致、没有跨设备 IP 冲突。互联口再用 check_link_pair 逐条链路对一遍。\n";
    out.val = `${out.val}${_p$2}`;
    return out.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$2 = "发现 ";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, diagnostics.len);
  const _p$3 = " 个对不上的地方：\n\n";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  const _p$4 = _string_builder.val;
  out.val = `${out.val}${_p$4}`;
  const _bind = diagnostics.len;
  const _bind$2 = diagnostics.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const diag = _bind$2[_];
      const _bind$3 = diag.severity;
      let label;
      if (_bind$3 === 0) {
        label = "错误";
      } else {
        label = "提醒";
      }
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$5 = "- 【";
      _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, label);
      const _p$6 = "】";
      _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, diag.message);
      const _p$7 = "\n";
      _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
      const _p$8 = _string_builder$2.val;
      out.val = `${out.val}${_p$8}`;
      const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$9 = "  改法：`";
      _string_builder$3.val = `${_string_builder$3.val}${_p$9}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, diag.fix);
      const _p$10 = "`\n";
      _string_builder$3.val = `${_string_builder$3.val}${_p$10}`;
      const _p$11 = _string_builder$3.val;
      out.val = `${out.val}${_p$11}`;
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return out.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__intent(text) {
  const vlans = new _M0TPB5ArrayGiE([], 0);
  const gateways = new _M0TPB5ArrayGUisiEE([], 0);
  const subnets = new _M0TPB5ArrayGUsliEE([], 0);
  const trunk_allow = new _M0TPB5ArrayGiE([], 0);
  const access_assignments = new _M0TPB5ArrayGUsiEE([], 0);
  const _bind = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12split__lines(text);
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const line = _bind$3[_];
      _L: {
        const tokens = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13split__tokens(line);
        if (tokens.len === 0) {
          break _L;
        }
        if (0 >= tokens.len) {
          $panic();
        }
        const head = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[0]);
        if (head === "vlan" && tokens.len >= 2) {
          const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17parse__vlan__list(tokens, 1);
          const _bind$5 = _bind$4.len;
          const _bind$6 = _bind$4.buf;
          let _tmp$2 = 0;
          while (true) {
            const _$2 = _tmp$2;
            if (_$2 < _bind$5) {
              const vlan = _bind$6[_$2];
              if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(vlans, vlan)) {
                _M0MPC15array5Array4pushGiE(vlans, vlan);
              }
              _tmp$2 = _$2 + 1 | 0;
              continue;
            } else {
              break;
            }
          }
        } else {
          if (head === "gateway" && tokens.len >= 3) {
            if (1 >= tokens.len) {
              $panic();
            }
            const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[1]);
            if (_bind$4 === undefined) {
            } else {
              const _Some = _bind$4;
              const _vlan = _Some;
              if (2 >= tokens.len) {
                $panic();
              }
              let ip_text = tokens.buf[2];
              let prefix = -1;
              if (2 >= tokens.len) {
                $panic();
              }
              if (_M0MPC16string6String8contains(tokens.buf[2], _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__intentN6recordS2291)) {
                const parts = new _M0TPB5ArrayGsE([], 0);
                let cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                if (2 >= tokens.len) {
                  $panic();
                }
                const _bind$5 = tokens.buf[2];
                const _bind$6 = _bind$5.length;
                let _tmp$2 = 0;
                while (true) {
                  const _string_index = _tmp$2;
                  if (_string_index < _bind$6) {
                    let _decoded_next_string_index;
                    let _decoded_char;
                    _L$2: {
                      const _bind$7 = _bind$5.charCodeAt(_string_index);
                      if (_bind$7 >= 55296 && _bind$7 <= 56319 && (_string_index + 1 | 0) < _bind$6) {
                        const _bind$8 = _bind$5.charCodeAt(_string_index + 1 | 0);
                        if (_bind$8 >= 56320 && _bind$8 <= 57343) {
                          const _tmp$3 = _string_index + 2 | 0;
                          const _p = (((Math.imul(_bind$7 - 55296 | 0, 1024) | 0) + _bind$8 | 0) - 56320 | 0) + 65536 | 0;
                          _decoded_next_string_index = _tmp$3;
                          _decoded_char = _p;
                          break _L$2;
                        } else {
                          const _tmp$3 = _string_index + 1 | 0;
                          const _p = _bind$7;
                          _decoded_next_string_index = _tmp$3;
                          _decoded_char = _p;
                          break _L$2;
                        }
                      } else {
                        const _tmp$3 = _string_index + 1 | 0;
                        const _p = _bind$7;
                        _decoded_next_string_index = _tmp$3;
                        _decoded_char = _p;
                        break _L$2;
                      }
                    }
                    if (_decoded_char === 47) {
                      const _p = cur;
                      _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p.val);
                      cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                    } else {
                      _M0IPB13StringBuilderPB6Logger11write__char(cur, _decoded_char);
                    }
                    _tmp$2 = _decoded_next_string_index;
                    continue;
                  } else {
                    break;
                  }
                }
                const _p = cur;
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p.val);
                if (parts.len === 2) {
                  if (0 >= parts.len) {
                    $panic();
                  }
                  ip_text = parts.buf[0];
                  if (1 >= parts.len) {
                    $panic();
                  }
                  const _bind$7 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(parts.buf[1]);
                  if (_bind$7 === undefined) {
                  } else {
                    const _Some$2 = _bind$7;
                    const _v = _Some$2;
                    prefix = _v;
                  }
                }
              }
              _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(gateways, { _0: _vlan, _1: ip_text, _2: prefix });
            }
          } else {
            if (head === "subnet" && tokens.len >= 2) {
              if (1 >= tokens.len) {
                $panic();
              }
              if (_M0MPC16string6String8contains(tokens.buf[1], _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__intentN6recordS2292)) {
                const parts = new _M0TPB5ArrayGsE([], 0);
                let cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                if (1 >= tokens.len) {
                  $panic();
                }
                const _bind$4 = tokens.buf[1];
                const _bind$5 = _bind$4.length;
                let _tmp$2 = 0;
                while (true) {
                  const _string_index = _tmp$2;
                  if (_string_index < _bind$5) {
                    let _decoded_next_string_index;
                    let _decoded_char;
                    _L$2: {
                      const _bind$6 = _bind$4.charCodeAt(_string_index);
                      if (_bind$6 >= 55296 && _bind$6 <= 56319 && (_string_index + 1 | 0) < _bind$5) {
                        const _bind$7 = _bind$4.charCodeAt(_string_index + 1 | 0);
                        if (_bind$7 >= 56320 && _bind$7 <= 57343) {
                          const _tmp$3 = _string_index + 2 | 0;
                          const _p = (((Math.imul(_bind$6 - 55296 | 0, 1024) | 0) + _bind$7 | 0) - 56320 | 0) + 65536 | 0;
                          _decoded_next_string_index = _tmp$3;
                          _decoded_char = _p;
                          break _L$2;
                        } else {
                          const _tmp$3 = _string_index + 1 | 0;
                          const _p = _bind$6;
                          _decoded_next_string_index = _tmp$3;
                          _decoded_char = _p;
                          break _L$2;
                        }
                      } else {
                        const _tmp$3 = _string_index + 1 | 0;
                        const _p = _bind$6;
                        _decoded_next_string_index = _tmp$3;
                        _decoded_char = _p;
                        break _L$2;
                      }
                    }
                    if (_decoded_char === 47) {
                      const _p = cur;
                      _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p.val);
                      cur = _M0MPB13StringBuilder21StringBuilder_2einner(8);
                    } else {
                      _M0IPB13StringBuilderPB6Logger11write__char(cur, _decoded_char);
                    }
                    _tmp$2 = _decoded_next_string_index;
                    continue;
                  } else {
                    break;
                  }
                }
                const _p = cur;
                _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(parts, _p.val);
                if (parts.len === 2) {
                  if (0 >= parts.len) {
                    $panic();
                  }
                  const _bind$6 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11parse__ipv4(parts.buf[0]);
                  if (1 >= parts.len) {
                    $panic();
                  }
                  const _bind$7 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(parts.buf[1]);
                  if (_bind$6 === undefined) {
                  } else {
                    const _Some = _bind$6;
                    const _v = _Some;
                    if (_bind$7 === undefined) {
                    } else {
                      const _Some$2 = _bind$7;
                      const _prefix = _Some$2;
                      if (1 >= tokens.len) {
                        $panic();
                      }
                      _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(subnets, { _0: tokens.buf[1], _1: _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(_v, _prefix), _2: _prefix });
                    }
                  }
                }
              }
            } else {
              if (head === "trunk-allow") {
                const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17parse__vlan__list(tokens, 1);
                const _bind$5 = _bind$4.len;
                const _bind$6 = _bind$4.buf;
                let _tmp$2 = 0;
                while (true) {
                  const _$2 = _tmp$2;
                  if (_$2 < _bind$5) {
                    const vlan = _bind$6[_$2];
                    if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(trunk_allow, vlan)) {
                      _M0MPC15array5Array4pushGiE(trunk_allow, vlan);
                    }
                    _tmp$2 = _$2 + 1 | 0;
                    continue;
                  } else {
                    break;
                  }
                }
              } else {
                let _tmp$2;
                if (head === "access") {
                  let _tmp$3;
                  if (tokens.len >= 4) {
                    if (2 >= tokens.len) {
                      $panic();
                    }
                    _tmp$3 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12lower__ascii(tokens.buf[2]) === "vlan";
                  } else {
                    _tmp$3 = false;
                  }
                  _tmp$2 = _tmp$3;
                } else {
                  _tmp$2 = false;
                }
                if (_tmp$2) {
                  if (3 >= tokens.len) {
                    $panic();
                  }
                  const _bind$4 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor10parse__int(tokens.buf[3]);
                  if (_bind$4 === undefined) {
                  } else {
                    const _Some = _bind$4;
                    const _vlan = _Some;
                    if (1 >= tokens.len) {
                      $panic();
                    }
                    _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(access_assignments, { _0: tokens.buf[1], _1: _vlan });
                  }
                }
              }
            }
          }
        }
        break _L;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return new _M0TP215pharaoh2007100118vrp_2dlab_2ddoctor9LabIntent(vlans, gateways, subnets, trunk_allow, access_assignments);
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13check__intent(config_text, intent) {
  const diagnostics = new _M0TPB5ArrayGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE([], 0);
  const config = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__config(config_text);
  const _bind = intent.vlans;
  const _bind$2 = _bind.len;
  const _bind$3 = _bind.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind$2) {
      const vlan = _bind$3[_];
      if (vlan !== 1 && !_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(config.vlans, vlan)) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "实验要求建 VLAN ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, vlan);
        const _p$2 = "，但配置里没建。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$2 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "敲 vlan batch ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, vlan);
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(1, _tmp$2, _string_builder$2.val));
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$4 = intent.gateways;
  const _bind$5 = _bind$4.len;
  const _bind$6 = _bind$4.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$5) {
      const _foreach_element = _bind$6[_];
      const _vlan = _foreach_element._0;
      const _ip_text = _foreach_element._1;
      const _prefix = _foreach_element._2;
      let found = undefined;
      const _bind$7 = config.interfaces;
      const _bind$8 = _bind$7.len;
      const _bind$9 = _bind$7.buf;
      let _tmp$3 = 0;
      while (true) {
        const _$2 = _tmp$3;
        if (_$2 < _bind$8) {
          const iface = _bind$9[_$2];
          if (iface.vlanif_id === _vlan) {
            found = iface;
          }
          _tmp$3 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      const _bind$10 = found;
      if (_bind$10 === undefined) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "实验要求 VLAN ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
        const _p$2 = " 的网关是 ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _ip_text);
        const _p$3 = "，但配置里没有 Vlanif";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
        const _p$4 = " 接口。";
        _string_builder.val = `${_string_builder.val}${_p$4}`;
        const _tmp$4 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$5 = "敲 interface Vlanif";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _vlan);
        const _p$6 = "，进去配 ip address ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _ip_text);
        const _p$7 = " ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
        let _tmp$5;
        if (_prefix >= 0) {
          const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, _prefix);
          _tmp$5 = _string_builder$3.val;
        } else {
          _tmp$5 = "255.255.255.0";
        }
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _tmp$5);
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(1, _tmp$4, _string_builder$2.val));
      } else {
        const _Some = _bind$10;
        const _iface = _Some;
        const _p = _iface.ip_text;
        if (!(_p === _ip_text)) {
          const _tmp$4 = _iface.ip_line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$2 = "VLAN ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
          const _p$3 = " 网关配错了：实验要求 ";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _ip_text);
          const _p$4 = "，实际 Vlanif";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
          const _p$5 = " 配的是 ";
          _string_builder.val = `${_string_builder.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface.ip_text === "" ? "（没配 IP）" : _iface.ip_text);
          const _p$6 = "。终端网关指 ";
          _string_builder.val = `${_string_builder.val}${_p$6}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _ip_text);
          const _p$7 = " 会找不到出口。";
          _string_builder.val = `${_string_builder.val}${_p$7}`;
          const _tmp$5 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$8 = "进 interface Vlanif";
          _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _vlan);
          const _p$9 = " 把 ip address 改成 ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$9}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _ip_text);
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$4, _tmp$5, _string_builder$2.val));
        } else {
          if (_prefix >= 0 && (_iface.prefix >= 0 && _iface.prefix !== _prefix)) {
            const _tmp$4 = _iface.ip_line;
            const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$2 = "VLAN ";
            _string_builder.val = `${_string_builder.val}${_p$2}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
            const _p$3 = " 网关 IP 对了，但掩码和实验要求不一致：要求 /";
            _string_builder.val = `${_string_builder.val}${_p$3}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, _prefix);
            const _p$4 = "，实际 /";
            _string_builder.val = `${_string_builder.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder, _iface.prefix);
            const _p$5 = "。";
            _string_builder.val = `${_string_builder.val}${_p$5}`;
            const _tmp$5 = _string_builder.val;
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$6 = "把 Vlanif";
            _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _vlan);
            const _p$7 = " 的掩码改成 /";
            _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _prefix);
            _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13warning__diag(_tmp$4, _tmp$5, _string_builder$2.val));
          }
        }
      }
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _bind$7 = intent.subnets;
  const _bind$8 = _bind$7.len;
  const _bind$9 = _bind$7.buf;
  let _tmp$3 = 0;
  while (true) {
    const _ = _tmp$3;
    if (_ < _bind$8) {
      const _foreach_element = _bind$9[_];
      const _subnet_text = _foreach_element._0;
      const _subnet_net = _foreach_element._1;
      const _prefix = _foreach_element._2;
      let exists = false;
      const _bind$10 = config.interfaces;
      const _bind$11 = _bind$10.len;
      const _bind$12 = _bind$10.buf;
      let _tmp$4 = 0;
      while (true) {
        const _$2 = _tmp$4;
        if (_$2 < _bind$11) {
          const iface = _bind$12[_$2];
          if (BigInt.asIntN(64, iface.ip_value) >= BigInt.asIntN(64, 0n) && (iface.prefix === _prefix && (iface.mask_valid && BigInt.asUintN(64, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11network__of(iface.ip_value, _prefix)) === BigInt.asUintN(64, _subnet_net)))) {
            exists = true;
          }
          _tmp$4 = _$2 + 1 | 0;
          continue;
        } else {
          break;
        }
      }
      if (!exists) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "实验要求有网段 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _subnet_text);
        const _p$2 = "，但配置里没有任何接口落在这个网段。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(1, _string_builder.val, "对照拓扑给对应接口/Vlanif 配上这个网段的 IP"));
      }
      _tmp$3 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  if (intent.trunk_allow.len > 0) {
    let any_trunk = false;
    let satisfied = false;
    const _bind$10 = config.interfaces;
    const _bind$11 = _bind$10.len;
    const _bind$12 = _bind$10.buf;
    let _tmp$4 = 0;
    while (true) {
      const _ = _tmp$4;
      if (_ < _bind$11) {
        const iface = _bind$12[_];
        if (iface.link_type === "trunk") {
          any_trunk = true;
          if (iface.allow_all) {
            satisfied = true;
          } else {
            let all_allowed = true;
            const _bind$13 = intent.trunk_allow;
            const _bind$14 = _bind$13.len;
            const _bind$15 = _bind$13.buf;
            let _tmp$5 = 0;
            while (true) {
              const _$2 = _tmp$5;
              if (_$2 < _bind$14) {
                const vlan = _bind$15[_$2];
                if (!_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13contains__int(iface.allow_pass, vlan)) {
                  all_allowed = false;
                }
                _tmp$5 = _$2 + 1 | 0;
                continue;
              } else {
                break;
              }
            }
            if (all_allowed) {
              satisfied = true;
            }
          }
        }
        _tmp$4 = _ + 1 | 0;
        continue;
      } else {
        break;
      }
    }
    if (!any_trunk) {
      const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p = "实验要求 trunk 放行 VLAN ";
      _string_builder.val = `${_string_builder.val}${_p}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15vlan__set__text(intent.trunk_allow));
      const _p$2 = "，但配置里一个 trunk 接口都没有。";
      _string_builder.val = `${_string_builder.val}${_p$2}`;
      _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(1, _string_builder.val, "把互联口配成 port link-type trunk 并放行这些 VLAN"));
    } else {
      if (!satisfied) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "实验要求 trunk 放行 VLAN ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15vlan__set__text(intent.trunk_allow));
        const _p$2 = "，但没有一个 trunk 接口把这些 VLAN 全放行。";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        const _tmp$5 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$3 = "在 trunk 口敲 port trunk allow-pass vlan ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$3}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15vlan__set__text(intent.trunk_allow));
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(1, _tmp$5, _string_builder$2.val));
      }
    }
  }
  const _bind$10 = intent.access_assignments;
  const _bind$11 = _bind$10.len;
  const _bind$12 = _bind$10.buf;
  let _tmp$4 = 0;
  while (true) {
    const _ = _tmp$4;
    if (_ < _bind$11) {
      const _foreach_element = _bind$12[_];
      const _iface_name = _foreach_element._0;
      const _vlan = _foreach_element._1;
      const _bind$13 = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15find__interface(config, _iface_name);
      if (_bind$13 === undefined) {
        const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p = "实验要求接口 ";
        _string_builder.val = `${_string_builder.val}${_p}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
        const _p$2 = " 划入 VLAN ";
        _string_builder.val = `${_string_builder.val}${_p$2}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
        const _p$3 = "，但配置里找不到这个接口。";
        _string_builder.val = `${_string_builder.val}${_p$3}`;
        const _tmp$5 = _string_builder.val;
        const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
        const _p$4 = "确认接口名，或进 interface ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
        _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _iface_name);
        const _p$5 = " 配 port link-type access 和 port default vlan ";
        _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
        _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _vlan);
        _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(1, _tmp$5, _string_builder$2.val));
      } else {
        const _Some = _bind$13;
        const _iface = _Some;
        if (_iface.default_vlan !== _vlan) {
          const _tmp$5 = _iface.default_vlan_line > 0 ? _iface.default_vlan_line : _iface.line;
          const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p = "接口 ";
          _string_builder.val = `${_string_builder.val}${_p}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _iface_name);
          const _p$2 = " 应该划入 VLAN ";
          _string_builder.val = `${_string_builder.val}${_p$2}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder, _vlan);
          const _p$3 = "，实际";
          _string_builder.val = `${_string_builder.val}${_p$3}`;
          let _tmp$6;
          if (_iface.default_vlan > 0) {
            const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
            const _p$4 = "在 VLAN ";
            _string_builder$2.val = `${_string_builder$2.val}${_p$4}`;
            _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _iface.default_vlan);
            _tmp$6 = _string_builder$2.val;
          } else {
            _tmp$6 = "没配 port default vlan";
          }
          _M0MPB13StringBuilder13write__objectGsE(_string_builder, _tmp$6);
          const _p$4 = "。接这个口的终端会进错 VLAN。";
          _string_builder.val = `${_string_builder.val}${_p$4}`;
          const _tmp$7 = _string_builder.val;
          const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
          const _p$5 = "进 interface ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
          _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _iface_name);
          const _p$6 = " 敲 port link-type access 和 port default vlan ";
          _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
          _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, _vlan);
          _M0MPC15array5Array4pushGRP215pharaoh2007100118vrp_2dlab_2ddoctor10DiagnosticE(diagnostics, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor11error__diag(_tmp$5, _tmp$7, _string_builder$2.val));
        }
      }
      _tmp$4 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17sort__diagnostics(diagnostics);
  return diagnostics;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14intent__report(config_text, intent_text) {
  const diagnostics = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13check__intent(config_text, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__intent(intent_text));
  const out = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "# 实验意图对照报告\n\n";
  out.val = `${out.val}${_p}`;
  if (diagnostics.len === 0) {
    const _p$2 = "✅ 全部对上：实验要求的 VLAN、网关、网段、trunk 放行和接口划分都配对了。\n";
    out.val = `${out.val}${_p$2}`;
    return out.val;
  }
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$2 = "和实验要求差了 ";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, diagnostics.len);
  const _p$3 = " 处：\n\n";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  const _p$4 = _string_builder.val;
  out.val = `${out.val}${_p$4}`;
  const _bind = diagnostics.len;
  const _bind$2 = diagnostics.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const diag = _bind$2[_];
      const _bind$3 = diag.severity;
      let label;
      if (_bind$3 === 0) {
        label = "错误";
      } else {
        label = "提醒";
      }
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$5 = "- 【";
      _string_builder$2.val = `${_string_builder$2.val}${_p$5}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, label);
      const _p$6 = "】";
      _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, diag.message);
      const _p$7 = "\n";
      _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
      const _p$8 = _string_builder$2.val;
      out.val = `${out.val}${_p$8}`;
      const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$9 = "  改法：`";
      _string_builder$3.val = `${_string_builder$3.val}${_p$9}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, diag.fix);
      const _p$10 = "`\n";
      _string_builder$3.val = `${_string_builder$3.val}${_p$10}`;
      const _p$11 = _string_builder$3.val;
      out.val = `${out.val}${_p$11}`;
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  return out.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor6report(text) {
  const config = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__config(text);
  const diagnostics = _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13check__config(text);
  let errors = 0;
  let warnings = 0;
  const _bind = diagnostics.len;
  const _bind$2 = diagnostics.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const diag = _bind$2[_];
      const _bind$3 = diag.severity;
      if (_bind$3 === 0) {
        errors = errors + 1 | 0;
      } else {
        warnings = warnings + 1 | 0;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const out = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "# 华为实验配置体检报告\n\n";
  out.val = `${out.val}${_p}`;
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$2 = "共检查 ";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, config.interfaces.len);
  const _p$3 = " 个接口、";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, config.vlans.len);
  const _p$4 = " 个已建 VLAN。\n\n";
  _string_builder.val = `${_string_builder.val}${_p$4}`;
  const _p$5 = _string_builder.val;
  out.val = `${out.val}${_p$5}`;
  if (diagnostics.len === 0) {
    const _p$6 = "✅ 体检通过：没发现 VLAN 未建、接口关闭、IP 重复、网段冲突或 trunk 没放行的问题。\n";
    out.val = `${out.val}${_p$6}`;
    const _p$7 = "如果还是 ping 不通，下一步查对端设备配置、PC 的 IP/网关有没有填对、线有没有接对口。\n";
    out.val = `${out.val}${_p$7}`;
    return out.val;
  }
  const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p$6 = "❌ 发现 ";
  _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, errors);
  const _p$7 = " 个错误、";
  _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, warnings);
  const _p$8 = " 个提醒，按行号排好了：\n\n";
  _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
  const _p$9 = _string_builder$2.val;
  out.val = `${out.val}${_p$9}`;
  const _bind$3 = diagnostics.len;
  const _bind$4 = diagnostics.buf;
  let _tmp$2 = 0;
  while (true) {
    const _ = _tmp$2;
    if (_ < _bind$3) {
      const diag = _bind$4[_];
      const _bind$5 = diag.severity;
      let label;
      if (_bind$5 === 0) {
        label = "错误";
      } else {
        label = "提醒";
      }
      const _string_builder$3 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$10 = "- 第 ";
      _string_builder$3.val = `${_string_builder$3.val}${_p$10}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder$3, diag.line);
      const _p$11 = " 行【";
      _string_builder$3.val = `${_string_builder$3.val}${_p$11}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, label);
      const _p$12 = "】";
      _string_builder$3.val = `${_string_builder$3.val}${_p$12}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$3, diag.message);
      const _p$13 = "\n";
      _string_builder$3.val = `${_string_builder$3.val}${_p$13}`;
      const _p$14 = _string_builder$3.val;
      out.val = `${out.val}${_p$14}`;
      const _string_builder$4 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$15 = "  改法：`";
      _string_builder$4.val = `${_string_builder$4.val}${_p$15}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$4, diag.fix);
      const _p$16 = "`\n";
      _string_builder$4.val = `${_string_builder$4.val}${_p$16}`;
      const _p$17 = _string_builder$4.val;
      out.val = `${out.val}${_p$17}`;
      _tmp$2 = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _p$10 = "\n改完再贴回来体检一遍，全绿了再去 ping，少走弯路。\n";
  out.val = `${out.val}${_p$10}`;
  return out.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12json__escape(text) {
  const out = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _bind = text.length;
  let _tmp = 0;
  while (true) {
    const _string_index = _tmp;
    if (_string_index < _bind) {
      let _decoded_next_string_index;
      let _decoded_char;
      _L: {
        const _bind$2 = text.charCodeAt(_string_index);
        if (_bind$2 >= 55296 && _bind$2 <= 56319 && (_string_index + 1 | 0) < _bind) {
          const _bind$3 = text.charCodeAt(_string_index + 1 | 0);
          if (_bind$3 >= 56320 && _bind$3 <= 57343) {
            const _tmp$2 = _string_index + 2 | 0;
            const _p = (((Math.imul(_bind$2 - 55296 | 0, 1024) | 0) + _bind$3 | 0) - 56320 | 0) + 65536 | 0;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          } else {
            const _tmp$2 = _string_index + 1 | 0;
            const _p = _bind$2;
            _decoded_next_string_index = _tmp$2;
            _decoded_char = _p;
            break _L;
          }
        } else {
          const _tmp$2 = _string_index + 1 | 0;
          const _p = _bind$2;
          _decoded_next_string_index = _tmp$2;
          _decoded_char = _p;
          break _L;
        }
      }
      switch (_decoded_char) {
        case 34: {
          const _p = "\\\"";
          out.val = `${out.val}${_p}`;
          break;
        }
        case 92: {
          const _p$2 = "\\\\";
          out.val = `${out.val}${_p$2}`;
          break;
        }
        case 10: {
          const _p$3 = "\\n";
          out.val = `${out.val}${_p$3}`;
          break;
        }
        case 13: {
          const _p$4 = "\\r";
          out.val = `${out.val}${_p$4}`;
          break;
        }
        case 9: {
          const _p$5 = "\\t";
          out.val = `${out.val}${_p$5}`;
          break;
        }
        default: {
          _M0IPB13StringBuilderPB6Logger11write__char(out, _decoded_char);
        }
      }
      _tmp = _decoded_next_string_index;
      continue;
    } else {
      break;
    }
  }
  return out.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17diagnostics__json(diagnostics) {
  let errors = 0;
  let warnings = 0;
  const _bind = diagnostics.len;
  const _bind$2 = diagnostics.buf;
  let _tmp = 0;
  while (true) {
    const _ = _tmp;
    if (_ < _bind) {
      const diag = _bind$2[_];
      const _bind$3 = diag.severity;
      if (_bind$3 === 0) {
        errors = errors + 1 | 0;
      } else {
        warnings = warnings + 1 | 0;
      }
      _tmp = _ + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const out = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _string_builder = _M0MPB13StringBuilder21StringBuilder_2einner(8);
  const _p = "{\"errors\":";
  _string_builder.val = `${_string_builder.val}${_p}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, errors);
  const _p$2 = ",\"warnings\":";
  _string_builder.val = `${_string_builder.val}${_p$2}`;
  _M0MPB13StringBuilder13write__objectGiE(_string_builder, warnings);
  const _p$3 = ",";
  _string_builder.val = `${_string_builder.val}${_p$3}`;
  const _p$4 = _string_builder.val;
  out.val = `${out.val}${_p$4}`;
  const _p$5 = "\"diagnostics\":[";
  out.val = `${out.val}${_p$5}`;
  const _bind$3 = diagnostics.len;
  let _tmp$2 = 0;
  while (true) {
    const i = _tmp$2;
    if (i < _bind$3) {
      if (i > 0) {
        const _p$6 = ",";
        out.val = `${out.val}${_p$6}`;
      }
      if (i < 0 || i >= diagnostics.len) {
        $panic();
      }
      const diag = diagnostics.buf[i];
      const _bind$4 = diag.severity;
      let severity;
      if (_bind$4 === 0) {
        severity = "error";
      } else {
        severity = "warning";
      }
      const _string_builder$2 = _M0MPB13StringBuilder21StringBuilder_2einner(8);
      const _p$6 = "{\"line\":";
      _string_builder$2.val = `${_string_builder$2.val}${_p$6}`;
      _M0MPB13StringBuilder13write__objectGiE(_string_builder$2, diag.line);
      const _p$7 = ",\"severity\":\"";
      _string_builder$2.val = `${_string_builder$2.val}${_p$7}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, severity);
      const _p$8 = "\",\"message\":\"";
      _string_builder$2.val = `${_string_builder$2.val}${_p$8}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12json__escape(diag.message));
      const _p$9 = "\",\"fix\":\"";
      _string_builder$2.val = `${_string_builder$2.val}${_p$9}`;
      _M0MPB13StringBuilder13write__objectGsE(_string_builder$2, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12json__escape(diag.fix));
      const _p$10 = "\"}";
      _string_builder$2.val = `${_string_builder$2.val}${_p$10}`;
      const _p$11 = _string_builder$2.val;
      out.val = `${out.val}${_p$11}`;
      _tmp$2 = i + 1 | 0;
      continue;
    } else {
      break;
    }
  }
  const _p$6 = "]}";
  out.val = `${out.val}${_p$6}`;
  return out.val;
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12report__json(text) {
  return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17diagnostics__json(_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13check__config(text));
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14topology__json(a_text, b_text) {
  return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17diagnostics__json(_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor15check__topology(a_text, b_text));
}
function _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12intent__json(config_text, intent_text) {
  return _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor17diagnostics__json(_M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13check__intent(config_text, _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor13parse__intent(intent_text)));
}
(() => {
  _M0FP415pharaoh2007100118vrp_2dlab_2ddoctor3cmd3web13register__api((text) => _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12report__json(text), (text) => _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor6report(text), () => "#\nsysname SW1\n#\nvlan batch 10 20\n#\ninterface GigabitEthernet0/0/1\n port link-type access\n port default vlan 10\n#\ninterface GigabitEthernet0/0/2\n port link-type access\n port default vlan 30\n#\ninterface GigabitEthernet0/0/24\n port link-type trunk\n#\ninterface Vlanif10\n ip address 192.168.10.1 255.255.255.0\n shutdown\n#\ninterface Vlanif20\n ip address 192.168.10.2 24\n#\nreturn\n", () => "0.6.0", (a_text, b_text) => _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor16topology__report(a_text, b_text), (config_text, intent_text) => _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14intent__report(config_text, intent_text), (a_text, b_text) => _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor14topology__json(a_text, b_text), (config_text, intent_text) => _M0FP215pharaoh2007100118vrp_2dlab_2ddoctor12intent__json(config_text, intent_text));
})();
