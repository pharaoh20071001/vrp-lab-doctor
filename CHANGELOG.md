# 更新日志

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
