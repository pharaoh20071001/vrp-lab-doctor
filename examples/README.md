# 示例配置索引

这里的 `.cfg` 都是虚构的实验配置，可以直接贴进网页版「体检」板块（或用命令行/库函数）试效果。预期结果汇总在 [`expected-report.md`](expected-report.md)，改检查规则时用它对照有没有误报/漏报。

## 基础示例

| 文件 | 用途 | 预期结果 |
| --- | --- | --- |
| [`correct.cfg`](correct.cfg) | 配对的参考配置：VLAN 划分、三层网关、OSPF 宣告、静态路由都正确 | 零诊断，报告「✅ 体检通过」 |
| [`typical-errors.cfg`](typical-errors.cfg) | 埋了实验课最常见的坑：VLAN 30 没建就用、trunk 没放行、Vlanif shutdown 未打开、两个网关同网段、OSPF 宣告网段写错、静态路由下一跳不在直连网段 | 5 个错误、1 个提醒，逐条带行号和修复命令 |
| [`router-on-a-stick.cfg`](router-on-a-stick.cfg) | 单臂路由正确配置：子接口 dot1q 终结、ARP 广播都配齐 | 零诊断 |
| [`management-and-mtu-errors.cfg`](management-and-mtu-errors.cfg) | 管理面与 MTU 的坑：SNMP 默认 community、Telnet 明文、VTY 免认证、子接口漏写 dot1q termination vid、MTU 多敲一位 | 3 个错误、2 个提醒 |

## 双机对比示例

| 文件 | 用途 | 预期结果 |
| --- | --- | --- |
| [`two-switches-a.cfg`](two-switches-a.cfg) | 设备 SW-A：VLAN 10/20、双网关、trunk 放行 10 和 20 | 单机体检通过 |
| [`two-switches-b.cfg`](two-switches-b.cfg) | 设备 SW-B：trunk 只放行 VLAN 10，且没有 Vlanif20 网关 | 单机体检通过；与 A 做拓扑对比（`check_topology`）能抓到两边对不上的地方，互联口对照（`check_link_pair`）能报 trunk 放行不对称 |

> 网页版「双机对比」板块预填的示例与这两份文件略有不同：预填的设备 B 把 Vlanif10 改成了与 A 相同的 IP，故意埋一个跨设备 IP 冲突，方便第一次点「开始对比」就有发现。

## 实验场景参考配置

与网页版「实验场景」板块一一对应，都是配对的参考配置，可一键载入体检看「全绿长什么样」，也可以改坏一处再看报告怎么报。

| 文件 | 场景 | 关键配置 |
| --- | --- | --- |
| [`scenario-vlan-interconnect.cfg`](scenario-vlan-interconnect.cfg) | VLAN 互通 | 三层交换机上 VLAN 10/20 网关落在 Vlanif，trunk 上联放行 10 和 20 |
| [`scenario-single-arm-routing.cfg`](scenario-single-arm-routing.cfg) | 单臂路由 | 路由器子接口 `.10` / `.20` 分别终结 VLAN 10/20 并开 ARP 广播 |
| [`scenario-ospf-neighbor.cfg`](scenario-ospf-neighbor.cfg) | OSPF 邻居 | 接口 IP 与 `network` 宣告网段对齐，LoopBack 做 router-id |
| [`scenario-dhcp-relay.cfg`](scenario-dhcp-relay.cfg) | DHCP 中继 | `dhcp enable` + Vlanif10 上 `dhcp select relay` 指向另一网段的服务器 |
| [`scenario-acl-access-control.cfg`](scenario-acl-access-control.cfg) | ACL 访问控制 | 先建 ACL 3000，再在接口上 `traffic-filter inbound` 引用 |
| [`scenario-nat-internet.cfg`](scenario-nat-internet.cfg) | NAT 上网 | ACL 圈内网网段、address-group 给公网地址池、出接口 `nat outbound` 引用两者 |

## 预期报告

| 文件 | 用途 |
| --- | --- |
| [`expected-report.md`](expected-report.md) | 上面基础示例与双机对比的预期体检报告（由工具实际运行生成）。改检查规则后对照它，确认没有新的误报/漏报；预期确实变了就同步更新 |
