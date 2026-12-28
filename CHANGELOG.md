# 更新日志

## 0.3.0

- 新增 BGP 基础检查：peer 缺 `as-number`、eBGP 邻居不在直连网段且未配多跳、`network` 宣告网段无路由对应。
- 新增 VRRP 检查：虚拟 IP 与接口不同网段/与真实 IP 相同、优先级超出 1-254。
- 新增 STP 检查：根桥优先级须为 4096 倍数、端口优先级须为 16 倍数。
- 新增 NAT 检查：地址池起止写反、`nat outbound` 引用未定义 ACL/地址池、地址池包含接口 IP。
- 新增多设备拓扑对比 `check_topology`/`topology_report` 与互联口两端对照 `check_link_pair`（模式、trunk 放行对称、PVID、直连网段、shutdown）。
- 新增实验意图对照 `parse_intent`/`check_intent`/`intent_report`：预期 VLAN/网关/网段/trunk 放行/接口划分与实际配置逐项比对。
- 新增命令行 `cmd/cli`（`--demo`/`--json`/`--color`/`--help`/`--version`，退出码 0/1/2）与库函数 `report_colored`/`exit_code_of`/`version`/`cli_usage`。
- 解析修复：顶格的 bgp/ospf/vlan/acl/stp/sysname 视为新视图，漏写 `#` 分隔也不被接口块吞掉。
- 示例集新增两台交换机对比配置；README 产品级升级（功能矩阵、同类对比、架构、路线图）。
- 测试从 32 个增加到 63 个，含畸形输入鲁棒性测试，全部通过。

## 0.2.0

- 新增 OSPF 基础检查：`network` 宣告网段里没有接口 IP、区域不一致提醒、接口 `ospf enable` 区域与宣告对不上。
- 新增静态路由检查：下一跳不在直连网段、目标网段与直连网段重叠。
- 新增 ACL 引用未定义检查：`traffic-filter` 引用的 ACL 没定义过。
- 新增 DHCP 基础检查：`dhcp select global` 但没建地址池、没敲 `dhcp enable`、地址池网段与 Vlanif 不一致、`gateway-list` 网关不在池网段里。
- 新增 Eth-Trunk 成员提醒（单成员、成员口不存在、成员口误配 IP）与接口描述规范提醒（描述无意义、描述重复）。
- 新增 `report_json`：诊断列表 JSON 输出，方便接编辑器和教学平台。
- 新增示例配置集 `examples/`：正确配置、典型错误配置与预期报告。
- README 补检查规则表与排错流程。
- 测试从 16 个增加到 32 个，全部通过。

## 0.1.0

- 第一版：VRP 配置解析（VLAN、接口视图、access/trunk、IP 三种掩码写法、shutdown 状态，均保留行号）。
- 五类检查：VLAN 未建先用、接口 shutdown 未 undo、IP 地址重复、网关/网段问题、trunk 口未放行 VLAN。
- 中文体检报告（Markdown 兼容纯文本）与可运行示例 `cmd/demo`。
- 16 个测试，MIT 许可证。
