# 华为实验配置体检 vrp-lab-doctor

[![MoonBit](https://img.shields.io/badge/MoonBit-0.5.0-blue)](https://www.moonbitlang.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Tests](https://img.shields.io/badge/tests-99%20passed-brightgreen)](#测试)

把 eNSP / 华为设备里的配置贴进来，逐行体检，用中文大白话报：**第几行错了、为什么错、敲哪条命令改。**

纯 MoonBit 实现，无第三方依赖，配置只在本机处理、不上传。

## 痛点

上华为认证培训、做计算机网络实验时，最折磨人的不是不会敲命令，而是：

照着实验手册敲完一堆命令，最后 **ping 不通**。老师在忙、同学也卡着，只能一条一条命令回头查——是 VLAN 没建？接口没打开？网关网段写错了？trunk 口没放行？查半天不知道错在哪，一节实验课就耗过去了。

这个工具就是把这一步自动化：贴入 `display current-configuration` 的配置文本，它逐行检查实验里最常见的坑，按行号排好，每条都给中文说明和修复命令。改完再贴回来体检，全绿了再去 ping。

## 功能矩阵

| 能力 | 入口 | 说明 |
| --- | --- | --- |
| 单机配置体检 | `check_config` / `report` | 19 类检查（见下表），行号+中文说明+修复命令 |
| JSON 诊断 | `report_json` / `topology_json` / `intent_json` | 接编辑器、教学平台、脚本 |
| 彩色终端报告 | `report_colored` | 错误红、提醒黄、通过绿 |
| 退出码 | `exit_code_of` | 0 没错误 / 1 有错误，脚本与 CI 用 |
| 两台设备拓扑对比 | `check_topology` / `topology_report` | VLAN 集合、网关网段、跨设备 IP 冲突 |
| 互联口两端对照 | `check_link_pair` | access/trunk 模式、trunk 放行对称、PVID、直连网段、shutdown |
| 实验意图对照 | `parse_intent` + `check_intent` / `intent_report` | 预期 VLAN/网关/网段/trunk 放行/接口划分 vs 实际配置 |
| 命令行 | `moon run cmd/cli` | `--demo` / `--json` / `--color` / `--help` / `--version` |
| 网页版 | `web/index.html` | 六大板块：体检 / 双机对比 / 实验意图 / 规则库 / 实验场景 / 排错速查；MoonBit 核心编译为 JS，离线双击打开即可，手机上也能看 |
| 内置示例 | `moon run cmd/demo`、`examples/` | 正确配置、典型错误、两台交换机对比 |

## 和同类工具的区别

| | vrp-lab-doctor | Batfish | 企业级配置审计平台 |
| --- | --- | --- | --- |
| 定位 | 学生实验课排错 | 网络验证/形式化分析 | 运维合规审计 |
| 语言 | 中文大白话+修复命令 | 英文，面向工程师 | 英文/专业术语 |
| 部署 | 单文件库，贴文本即查 | 需部署服务+建模 | 商业授权、重部署 |
| 实验意图对照 | ✅ 按实验手册逐项对 | ❌ | ❌ |
| 两台设备互联对照 | ✅ trunk 对称等实验高频坑 | 部分 | 部分 |

不拼大而全，只解决一件事：实验课上 ping 不通时，30 秒指出错在哪一行、怎么改。

## 架构

```
配置文本 ──▶ parse_config（容错解析，保留行号，认不出的行跳过）
                │
                ├─▶ check_config        19 类单机检查
                ├─▶ check_topology      两台设备整机对比
                ├─▶ check_link_pair     互联口两端对照
                └─▶ check_intent        实验意图对照
                │
                ▼
        Array[Diagnostic]（行号/级别/中文说明/修复命令）
                │
                ├─▶ report / report_colored   人看的报告
                ├─▶ report_json               机器读的 JSON
                └─▶ exit_code_of              脚本退出码
```

设计原则：**宁可降为提醒、不要误报正常配置**；拿不准的只报提醒；畸形输入不崩溃（有专门鲁棒性测试）。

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
| BGP 邻居缺 as-number | 错误 | `peer` 没写对端 AS 号，邻居建不起来 |
| eBGP 邻居不在直连网段 | 错误 | eBGP peer 不在直连网段且没配 `ebgp-max-hop`/`connect-interface` |
| BGP 宣告网段不存在 | 提醒 | `network` 宣告的网段无直连/静态路由对应，宣告不出去 |
| VRRP 虚拟 IP 写错 | 错误 | 虚拟 IP 与接口不在同一网段、与真实 IP 相同、格式不对 |
| VRRP 优先级超范围 | 错误 | 优先级不在 1-254（255 为地址拥有者专用） |
| STP 优先级步长 | 错误 | 根桥优先级非 4096 倍数（0-61440）、端口优先级非 16 倍数（0-240） |
| NAT 地址池写反 | 错误 | `nat address-group` 起始地址大于结束地址 |
| NAT 引用未定义 | 错误 | `nat outbound` 引用的 ACL / address-group 没定义 |
| NAT 地址池含接口 IP | 提醒 | 地址池包含本机接口 IP，转换后冲突 |
| 子接口漏写 dot1q 终结 | 错误 | 子接口配了 IP 却没写 `dot1q termination vid`，带 VLAN 标签的帧进不来（单臂路由最常见坑） |
| 子接口 vid 重复/超范围 | 错误 | 同一父接口两个子接口终结同一 vid；vid 超出 1-4094 |
| 子接口 vid 与编号不一致 | 提醒 | 如 `.10` 终结 VLAN 20，约定俗成同号，不一致多半抄错 |
| 子接口漏开 ARP 广播 | 提醒 | 配了 IP 和 vid 却没敲 `arp broadcast enable`，终端找不到网关 MAC |
| SNMP 默认 community | 提醒 | `snmp-agent community read public` 一类全世界都知道的默认值（非默认口令不保存、不出现在报告里） |
| Telnet 明文登录 | 提醒 | 开了 `telnet server enable`，密码明文传输，建议改 SSH |
| VTY 免认证 | 错误 | `user-interface vty` 下 `authentication-mode none`，谁连上谁进设备 |
| VTY 用 AAA 却无本地用户 | 错误 | `authentication-mode aaa` 但一个 `local-user` 都没建，自己也登不进去 |
| MTU 超范围 | 错误 | `mtu` 超出 68-9600，多半多敲/少敲一位数，大包黑洞 |
| MTU 异常小 / MSS 过大 | 提醒 | MTU 小于 576 大包全分片；`tcp adjust-mss` 大于 MTU-40 等于没钳 |

| DHCP 中继没配服务器 | 错误 | 接口 `dhcp select relay` 但一条 `dhcp relay server-ip` 都没有，请求转发不出去 |
| DHCP 中继服务器地址写错 | 错误/提醒 | server-ip 非法/广播/组播地址（错误）；server-ip 落在本接口网段（提醒，中继应指向另一网段）；配了 server-ip 却没 `dhcp select relay`（提醒，不生效） |
| 路由策略引用未定义 | 错误 | `import-route`/`peer ... route-policy` 引用的 route-policy 没定义；`filter-policy`/`if-match ip-prefix` 引用的 ip-prefix 没定义 |
| 路由策略空定义 | 提醒 | route-policy 没有 node；ip-prefix 定义了却从未被引用 |

## 排错流程

1. 在设备或 eNSP 里敲 `display current-configuration`，把整段配置复制出来。
2. 贴进工具跑体检，先看【错误】再看【提醒】，按行号从上往下改；每条都给了修复命令，照着敲。
3. 改完再贴回来体检一遍，直到报告说「✅ 体检通过」。
4. 还 ping 不通时，按报告提示查工具看不到的部分：对端设备配置、PC 的 IP/网关/掩码、线有没有接对口、接口物理状态（`display interface brief`）。
5. 两台设备互联的实验，用拓扑对比查两边对不上的地方：`check_topology` 对整机，`check_link_pair` 对互联口两端（trunk 放行不对称是最常见坑）。
6. 有实验手册要求时，把预期写成意图文本（`vlan 10`、`gateway 10 192.168.10.1/24`、`trunk-allow 10 20`、`access 接口 vlan 10`），用 `intent_report` 逐项对照。

示例配置在 `examples/`：`correct.cfg` 是配对的配置（零诊断），`typical-errors.cfg` 埋了常见坑，`router-on-a-stick.cfg` 是单臂路由正确配置，`management-and-mtu-errors.cfg` 埋了管理面与 MTU 的坑，`two-switches-a/b.cfg` 是双机对比示例，`scenario-*.cfg` 是六个实验场景预置配置，`expected-report.md` 是各份的预期报告。

解析支持的写法：`vlan batch 10 20`、`vlan batch 10 to 20`、`vlan 10`、`interface X` 视图块、`port link-type access/trunk`、`port default vlan N`、`port trunk allow-pass vlan ...`（含 `all` 和范围）、`port trunk pvid vlan N`、`ip address A.B.C.D 255.255.255.0` / `ip address A.B.C.D 24` / `ip address A.B.C.D/24`、`shutdown` / `undo shutdown`、`interface VlanifN`。认不出的行直接跳过，不中断。

拿不准的只报「提醒」，不误报正常配置。

## 用法

### 网页版（零安装，推荐先试这个）

直接用浏览器打开仓库里的 `web/index.html`（双击文件即可，不需要联网、不需要装任何东西）。顶部胶囊导航切换六大板块：

1. **体检**：左边贴入配置（也可拖 `.cfg` / `.txt` 进编辑区，或点「导入文件」），点「开始体检」（Ctrl / ⌘ + Enter）；右边先给健康度评分，再按「先改错误、再看提醒」分组出中文报告，错误行在行号栏标红、点诊断跳回对应行。修复命令可逐条复制，也可一键复制全部修复脚本、下载 Markdown 报告；最近 5 次体检存在浏览器本地，点一下恢复。
2. **双机对比**：两台设备配置分别贴入（预填两台交换机示例），一键对比 VLAN 集合、网关网段与跨设备 IP 冲突。
3. **实验意图**：贴配置 + 按格式填实验要求（`vlan 10`、`gateway 10 192.168.10.1/24`、`trunk-allow 10 20`、`access 接口 vlan 10`），逐项对照差在哪。
4. **规则库**：19 类检查全部做成可搜索、可按分类筛选的卡片，每张有错例与正确写法，点「载入错例体检」直接看它怎么报。
5. **实验场景**：VLAN 互通、单臂路由、OSPF 邻居、DHCP 中继、ACL 访问控制、NAT 上网六个常见实验，预置配置一键载入体检（源文件在 `examples/scenario-*.cfg`）。
6. **排错速查**：ping 不通交互式排查清单（勾选推进度）+ 30 多条 VRP 常用命令速查（可搜索、点复制）。

手机上自动上下布局，导航可横滑。

<!-- 截图位置：web/index.html 打开后的界面截图放这里（左侧贴配置、右侧诊断卡片） -->

网页版的检查逻辑不是另写一份 JS：`cmd/web/main.mbt` 把 MoonBit 核心函数挂到浏览器全局对象，
`moon build --target js --release cmd/web` 编译出的产物就是 `web/doctor.js`，和命令行版同一份
`doctor.mbt` 代码。改了检查规则后重新编译并覆盖 `web/doctor.js` 即可。所有计算都在浏览器本地完成，配置不上传。

### 命令行 / 作为库

需要 MoonBit 工具链（`moon`）。

```bash
# 跑内置示例：一段埋了常见坑的配置 + 体检报告
moon run cmd/demo

# 命令行体检（退出码 0 没错误 / 1 有错误 / 2 参数不对）
moon run cmd/cli -- --demo
moon run cmd/cli -- --color "vlan batch 10"
moon run cmd/cli -- --json "配置文本"

# 跑测试
moon test
```

> 说明：MoonBit 同步标准库没有文件/stdin 读取 API，CLI 的配置文本走参数传入；作为库使用时把文件内容读成 `String` 调 `report`/`check_config` 即可。

作为库使用：

```moonbit
let text = "...贴入你的 VRP 配置..."
println(@doctor.report(text))          // 中文体检报告
println(@doctor.report_json(text))     // JSON 诊断，接编辑器/脚本用
let diags = @doctor.check_config(text) // 结构化诊断列表（行号/级别/说明/改法）
println(@doctor.topology_report(a, b)) // 两台设备拓扑对比
println(@doctor.intent_report(text, intent_text)) // 实验意图对照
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

## 测试

99 个测试全部通过，覆盖每类检查的正/反例、多设备对比、意图对照、CLI 辅助函数，
以及畸形输入鲁棒性（空输入、乱码、截断命令、超大 VLAN 范围、CRLF、重复接口块、超长行）。

## 路线图

- **0.6**：实验手册意图模板库（常见拓扑一键对照）；教师批改模式（批量配置打分表）；更多协议检查（IS-IS、MPLS 基础）
- **长期**：接 eNSP 拓扑文件自动识别互联关系；mooncakes.io 发布

## AI 辅助开发说明

本项目参加 MoonBit 线上开源黑客松（2026-2027）。选题来自参赛者本人上华为认证培训、做网络实验时反复遇到的真实痛点；代码、测试和文档由 AI 辅助生成，参赛者负责定方向、审看结果并在自己实验课上实际验证。检查规则按「宁可降为提醒、不要误报正常配置」的原则设计。

## License

MIT
