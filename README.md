# 华为实验配置体检 vrp-lab-doctor

把 eNSP / 华为设备里的配置贴进来，逐行体检，用中文大白话告诉你：**第几行错了、为什么错、敲哪条命令改。**

纯 MoonBit 实现，无第三方依赖，配置只在本机处理、不上传。

## 痛点

上华为认证培训、做计算机网络实验时，最折磨人的不是不会敲命令，而是：

照着实验手册敲完一堆命令，最后 **ping 不通**。老师在忙、同学也卡着，只能一条一条命令回头查——是 VLAN 没建？接口没打开？网关网段写错了？trunk 口没放行？查半天不知道错在哪，一节实验课就耗过去了。

这个工具就是把这一步自动化：贴入 `display current-configuration` 的配置文本，它逐行检查实验里最常见的坑，按行号排好，每条都给中文说明和修复命令。改完再贴回来体检，全绿了再去 ping。

## 检查规则表

| 检查 | 级别 | 说明 |
| --- | --- | --- |
| VLAN 未建先用 | 错误 | `port default vlan` / `port trunk allow-pass vlan` / `port trunk pvid vlan` / `interface VlanifN` 引用的 VLAN 没在 `vlan batch` / `vlan N` 里建过（VLAN 1 默认存在，不报） |
| 接口 shutdown 未 undo | 错误 | 配了 IP 或 VLAN 的接口还处于 `shutdown` 状态 |
| IP 地址重复 | 错误 | 两个接口配了同一个 IP |
| 网关/网段问题 | 错误 | IP 或掩码格式写错；IP 是网络地址/广播地址（/31、/32 不报）；同一设备两个三层接口网段重叠 |
| trunk 口没放行 | 提醒 | trunk 接口一条 `allow-pass` 都没有，或只放行了默认 VLAN 1 |
| OSPF network 网段无接口 IP | 错误 | `network` 宣告的网段（按反掩码算）里没有任何接口 IP，邻居建不起来 |
| OSPF 区域不一致 | 提醒 | 同一进程宣告多个区域（非 ABR 多半抄错）；接口 `ospf enable` 区域与 `network` 宣告对不上 |
| 静态路由下一跳不可达 | 错误 | 下一跳不在本机任何直连网段里 |
| 静态路由目标与直连重叠 | 提醒 | 目标网段和直连网段重叠，直连优先级更高，这条路由不会生效 |
| ACL 引用未定义 | 错误 | `traffic-filter` 引用的 ACL 没用 `acl number/name` 定义过 |
| DHCP 无地址池/网关写错 | 错误 | `dhcp select global` 但没建 `ip pool`；`gateway-list` 网关不在地址池网段里 |
| DHCP 服务未开/网段对不上 | 提醒 | 没敲 `dhcp enable`；地址池网段和 Vlanif 网段不一致 |
| Eth-Trunk 成员问题 | 提醒 | 聚合口只有一个成员、成员口不存在、成员口误配 IP |
| 接口描述不规范 | 提醒 | 描述和接口名一样/太短、两个接口描述完全相同 |

## 排错流程

1. 在设备或 eNSP 里敲 `display current-configuration`，把整段配置复制出来。
2. 贴进工具跑体检，先看【错误】再看【提醒】，按行号从上往下改；每条都给了修复命令，照着敲。
3. 改完再贴回来体检一遍，直到报告说「✅ 体检通过」。
4. 还 ping 不通时，按报告提示查工具看不到的部分：对端设备配置、PC 的 IP/网关/掩码、线有没有接对口、接口物理状态（`display interface brief`）。
5. 两台设备互联的实验，两边的配置各体检一遍；trunk 两端放行的 VLAN、相连接口的区域号要人工对照一致。

示例配置在 `examples/`：`correct.cfg` 是配对的配置（零诊断），`typical-errors.cfg` 埋了常见坑，`expected-report.md` 是两份的预期报告。

解析支持的写法：`vlan batch 10 20`、`vlan batch 10 to 20`、`vlan 10`、`interface X` 视图块、`port link-type access/trunk`、`port default vlan N`、`port trunk allow-pass vlan ...`（含 `all` 和范围）、`port trunk pvid vlan N`、`ip address A.B.C.D 255.255.255.0` / `ip address A.B.C.D 24` / `ip address A.B.C.D/24`、`shutdown` / `undo shutdown`、`interface VlanifN`。认不出的行直接跳过，不中断。

拿不准的只报「提醒」，不误报正常配置。

## 用法

需要 MoonBit 工具链（`moon`）。

```bash
# 跑内置示例：一段埋了常见坑的配置 + 体检报告
moon run cmd/demo

# 跑测试
moon test
```

作为库使用：

```moonbit
let text = "...贴入你的 VRP 配置..."
println(@doctor.report(text))          // 中文体检报告
println(@doctor.report_json(text))     // JSON 诊断，接编辑器/脚本用
let diags = @doctor.check_config(text) // 结构化诊断列表（行号/级别/说明/改法）
```

## 示例

输入（节选，完整版见 `cmd/demo`）：

```
vlan batch 10 20
#
interface GigabitEthernet0/0/2
 port link-type access
 port default vlan 30
#
interface GigabitEthernet0/0/24
 port link-type trunk
#
interface Vlanif10
 ip address 192.168.10.1 255.255.255.0
 shutdown
#
interface Vlanif20
 ip address 192.168.10.2 24
```

输出：

```
# 华为实验配置体检报告

共检查 5 个接口、2 个已建 VLAN。

❌ 发现 3 个错误、1 个提醒，按行号排好了：

- 第 12 行【错误】接口 GigabitEthernet0/0/2 的 port default vlan 用了 VLAN 30，但整段配置里没建这个 VLAN。VLAN 没建，接口划进去也不生效，ping 不通很可能就卡在这。
  改法：`system-view 后敲 vlan batch 30，再回来配接口`
- 第 14 行【提醒】接口 GigabitEthernet0/0/24 配成了 trunk，但一条 port trunk allow-pass 都没有。trunk 口默认只放行 VLAN 1，实验里其他 VLAN 的流量到这里就被拦下了，对端再怎么配也通不了。
  改法：`进 interface GigabitEthernet0/0/24 敲 port trunk allow-pass vlan 10 30`
- 第 19 行【错误】接口 Vlanif10 已经配了 IP/VLAN，但还处于 shutdown（关闭）状态。接口关着，配置再对也通不了。
  改法：`进 interface Vlanif10 敲 undo shutdown`
- 第 22 行【错误】接口 Vlanif20（192.168.10.2/24）和接口 Vlanif10（192.168.10.1/24，第 18 行）的网段重叠了。同一台设备两个三层接口不能落在同一个网段，设备不知道包该往哪个口发，Vlanif 网关最容易栽在这。
  改法：`把两个接口划到不同网段，如一个用 192.168.10.1/24、另一个用 192.168.20.1/24`

改完再贴回来体检一遍，全绿了再去 ping，少走弯路。
```

没问题时报告会明确说「✅ 体检通过」，并提示下一步查对端配置、PC 的 IP/网关和接线。

## 计划

- **多设备拓扑对照**：贴入两台设备的配置，查 trunk 两端 allow-pass 不一致、access/trunk 模式对不上、两端网关不在同一网段
- **实验意图对照**：先填实验要求（哪个 VLAN、网关是多少），再和实际配置逐项对
- 命令行版：从文件读配置（JSON 诊断已可通过 `report_json` 输出）

## AI 辅助开发说明

本项目参加 MoonBit 线上开源黑客松（2026-2027）。选题来自参赛者本人上华为认证培训、做网络实验时反复遇到的真实痛点；代码、测试和文档由 AI 辅助生成，参赛者负责定方向、审看结果并在自己实验课上实际验证。检查规则按「宁可降为提醒、不要误报正常配置」的原则设计。

## License

MIT
