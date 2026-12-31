# 华为实验配置体检 vrp-lab-doctor

[中文](README.md) | [English](README.en.md)

**把 eNSP / 华为设备的 VRP 配置贴进来，逐行体检，用中文告诉你：第几行错了、为什么错、敲哪条命令改。**

[![CI](https://github.com/pharaoh20071001/vrp-lab-doctor/actions/workflows/ci.yml/badge.svg)](https://github.com/pharaoh20071001/vrp-lab-doctor/actions/workflows/ci.yml)
[![Version](https://img.shields.io/badge/version-0.8.0-0a7c6c)](CHANGELOG.md)
[![Tests](https://img.shields.io/badge/tests-166%20passed-brightgreen)](#测试)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![MoonBit](https://img.shields.io/badge/MoonBit-core-blue)](https://www.moonbitlang.com)
[![mooncakes](https://img.shields.io/badge/mooncakes-pharaoh20071001%2Fvrp--lab--doctor-orange)](https://mooncakes.io/docs/pharaoh20071001/vrp-lab-doctor)

纯 MoonBit 实现，无第三方依赖。网页版与命令行共用同一份检查核心，配置只在本机处理、不上传。

**▶ 在线演示：<https://pharaoh20071001.github.io/vrp-lab-doctor/>**（打开就能贴配置体检，无需安装）

ping 不通先查什么、配置怎么贴、误报怎么反馈：见 [常见问题 FAQ](docs/FAQ.md)。

## 为什么做这个

网络实验里最耗时间的，往往不是不会敲命令，而是照着手册敲完之后 **ping 不通**，却不知道卡在哪一条：VLAN 没建？接口没打开？网关网段写错？trunk 口没放行？只能一条一条回头查。

vrp-lab-doctor 把这一步自动化：贴入 `display current-configuration` 的配置文本，它逐行检查实验里最常见的坑，按行号排好，每条都给中文说明和修复命令。改完再贴回来复检，全绿了再去 ping。

![体检流程示意图](docs/flow.svg)

*上图为流程示意图（非软件截图）；网页版真实界面见下方「网页版真实界面」一节的截图。*

## 功能亮点

- **38 类单机检查**：覆盖 VLAN、接口状态、IP/网段、OSPF、静态路由、ACL、DHCP（含中继）、BGP、VRRP、STP、NAT、子接口、管理面安全、MTU/MSS、路由策略引用、DHCP Snooping/端口安全、SSH 登录、link-type 矛盾、ACL 通配符写反、OSPF router-id、DHCP 排除范围、trunk PVID 未放行、二层/三层端口模式矛盾、Vlanif 无成员口、VLAN 编号越界、Eth-Trunk 成员一致性、OSPF 接口参数、RIP 宣告、GRE 隧道、VRRP 组号/虚拟 IP 重复、BGP 邻居引用、ACL 规则遮蔽、NAT server 映射、STP 模式矛盾等实验高频问题（见[检查类别](#检查类别)）。
- **诊断能直接照着改**：每条都带原始行号、中文原因和修复命令；网页版可点诊断跳回对应行、逐条复制修复命令，或一键复制全部修复脚本、下载 Markdown 报告。
- **不只查一台**：两台设备整机对比（VLAN 集合、单 trunk 放行对称、网关网段、跨设备 IP 冲突、OSPF router-id 跨机重复、BGP 对等与 AS、VRRP 同组虚拟 IP/优先级，结果按分类汇总）、互联口两端对照（access/trunk 模式、trunk 放行对称、PVID、直连网段、shutdown），以及按实验手册逐项对照的「实验意图」检查（给出达成率百分比、分类达成与未达成清单）。
- **零安装网页版**：双击 `web/index.html` 即可离线使用，手机上也能看；最近 5 次体检保存在浏览器本地。
- **也能接脚本**：命令行支持彩色报告、JSON 诊断和退出码（0 没错误 / 1 有错误 / 2 参数不对），可作为 MoonBit 库调用。
- **克制不误报**：设计原则是「宁可降为提醒、不要误报正常配置」；拿不准的只报提醒，认不出的行跳过，畸形输入不中断检查。

## 网页版真实界面

下面两张是网页版首页的真实截图（不是示意图）：桌面端 1280px 宽、手机端 390px 宽，打开 [`web/index.html`](web/index.html) 看到的就是这个样子。

![网页版首页真实截图（桌面端，1280px）](docs/screenshot-desktop.png)

<img src="docs/screenshot-mobile.png" width="360" alt="网页版首页真实截图（手机端，390px）">

*上图为网页版真实界面截图；本页其他带「示意图」字样的图（体检流程、六大板块）仍是示意图，不是截图。*

## 网页版六大板块

![网页版六大板块示意图](docs/sections.svg)

*上图为板块示意图（非软件截图）；真实界面见上一节截图。*

| 板块 | 适合什么时候用 | 能做什么 |
| --- | --- | --- |
| **体检** | 一台设备配置不通 | 贴入或拖入 `.cfg` / `.txt` 配置（Ctrl / ⌘ + Enter 快速体检），看健康度评分与按「先改错误、再看提醒」分组的报告；错误行在行号栏标红，点诊断跳行；复制修复脚本、下载报告、恢复最近体检 |
| **双机对比** | 两台设备连不通 | 两份配置分别贴入，对比 VLAN/trunk 放行、网关网段、跨设备 IP、OSPF router-id、BGP 对等与 VRRP 同组，结果按分类汇总（预填两台交换机示例） |
| **实验意图** | 想验证实验目标做到没 | 贴配置，再一行一条写实验要求（如 `vlan 10`、`gateway 10 192.168.10.1/24`、`trunk-allow 10 20`、`access 接口 vlan 10`），逐项对照差在哪，并给出达成率、分类达成与未达成清单 |
| **规则库** | 想学常见错误长什么样 | 检查类别做成可搜索、可按分类筛选的卡片，每张含错例与正确写法，可一键把错例载入体检看它怎么报 |
| **实验场景** | 没配置，想先练一练 | VLAN 互通、单臂路由、OSPF 邻居、DHCP 中继、ACL 访问控制、NAT 上网六个常见实验，预置参考配置一键载入（源文件在 [`examples/`](examples/README.md)） |
| **排错速查** | ping 不通，没头绪 | ping 不通交互式排查清单（勾选推进度）+ 30 多条 VRP 常用命令速查（可搜索、点复制） |

## 快速开始

### 方式一：网页版（零安装，推荐先试这个）

用浏览器打开仓库里的 [`web/index.html`](web/index.html) 即可——双击文件，不需要联网、不需要安装任何东西。顶部胶囊导航切换六大板块，手机上自动上下布局、导航可横滑。

检查逻辑不是另写一份 JS：`cmd/web` 把 MoonBit 核心函数挂到浏览器全局对象，编译产物就是 `web/doctor.js`，与命令行版是同一份 MoonBit 核心代码。所有计算都在浏览器本地完成。

### 方式二：命令行 / 作为库

需要 [MoonBit 工具链](https://www.moonbitlang.com)（`moon` 命令，`moonc` 版本不低于 1.0.0-rc3）。Linux / macOS 安装：

```bash
curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash
export PATH="$HOME/.moon/bin:$PATH"
moon version --all   # 确认 moonc >= v1.0.0-rc3
```

Windows 安装方式见 [MoonBit 官网下载页](https://www.moonbitlang.com/download)。

已发布到 [mooncakes.io](https://mooncakes.io/docs/pharaoh20071001/vrp-lab-doctor)，在自己的 MoonBit 项目里作为库引入：

```bash
moon add pharaoh20071001/vrp-lab-doctor
```

或克隆仓库直接跑命令行与示例：

```bash
git clone https://github.com/pharaoh20071001/vrp-lab-doctor.git
cd vrp-lab-doctor
```

```bash
# 跑内置示例：一段埋了常见坑的配置 + 体检报告
moon run cmd/demo

# 命令行体检（退出码 0 没错误 / 1 有错误 / 2 参数不对）
moon run cmd/cli -- --demo
moon run cmd/cli -- --file examples/correct.cfg   # 体检一个配置文件
moon run cmd/cli -- --file=examples/correct.cfg   # 同上（等号写法）
moon run cmd/cli -- examples/correct.cfg          # 同上（单个 .cfg 路径）
cat examples/correct.cfg | moon run cmd/cli -- -        # 从标准输入读配置
cat examples/correct.cfg | moon run cmd/cli -- --stdin  # 同上
moon run cmd/cli -- --color "vlan batch 10"
moon run cmd/cli -- --json --file examples/correct.cfg  # JSON 诊断，可与 --file/--stdin 组合
moon run cmd/cli -- --help
moon run cmd/cli -- --version

# 跑测试
moon test
```

> 说明：CLI 可用 `--file <路径>`（或 `--file=<路径>`、单个 `.cfg` 路径）直接读配置文件，也可用 `-` / `--stdin` 从标准输入读（管道），还可把配置文本作为参数传入；配置来源只能选一个，`--file`/`--stdin` 可与 `--json`/`--color` 组合。作为库使用时，把文件内容读成 `String` 再调用即可。

作为库使用：

```moonbit
let text = "...贴入你的 VRP 配置..."
println(@doctor.report(text))              // 中文体检报告
println(@doctor.report_json(text))         // JSON 诊断，接编辑器/脚本用
let diags = @doctor.check_config(text)     // 结构化诊断列表（行号/级别/说明/改法）
println(@doctor.topology_report(a, b))     // 两台设备拓扑对比
println(@doctor.intent_report(text, intent_text)) // 实验意图对照
```

可直接运行的库调用最小示例见 [README.mbt.md](README.mbt.md)：里面的代码块会被 `moon test` 当作文档测试真正执行，示例和 API 不会悄悄对不上。

主要入口一览：

| 能力 | 入口 |
| --- | --- |
| 单机配置体检 | `check_config` / `report` |
| JSON 诊断 | `report_json` / `topology_json` / `intent_json` |
| 彩色终端报告 | `report_colored` |
| 退出码 | `exit_code_of` |
| 两台设备拓扑对比 | `check_topology` / `topology_summary` / `topology_report` |
| 互联口两端对照 | `check_link_pair` |
| 实验意图对照 | `parse_intent` + `check_intent` / `intent_score` / `intent_report` |
| 命令行 | `moon run cmd/cli`（`--demo` / `--file` / `--stdin` / `--json` / `--color` / `--help` / `--version`） |
| 内置示例 | `moon run cmd/demo`、[`examples/`](examples/README.md) |

## 示例报告

输入是 [`examples/typical-errors.cfg`](examples/typical-errors.cfg)（埋了 VLAN 30 没建就用、trunk 没放行、Vlanif shutdown 未打开、两个网关同网段、OSPF 宣告网段写错、静态路由下一跳不在直连网段）。报告节选如下，完整版见 [`examples/expected-report.md`](examples/expected-report.md)：

```text
# 华为实验配置体检报告

共检查 5 个接口、2 个已建 VLAN。

❌ 发现 5 个错误、3 个提醒，按行号排好了：

- 第 12 行【错误】接口 GigabitEthernet0/0/2 的 port default vlan 用了 VLAN 30，但整段配置里没建这个 VLAN。VLAN 没建，接口划进去也不生效，ping 不通很可能就卡在这。
  改法：`system-view 后敲 vlan batch 30，再回来配接口`
- 第 14 行【提醒】接口 GigabitEthernet0/0/24 配成了 trunk，但一条 port trunk allow-pass 都没有。trunk 口默认只放行 VLAN 1，实验里其他 VLAN 的流量到这里就被拦下了，对端再怎么配也通不了。
  改法：`进 interface GigabitEthernet0/0/24 敲 port trunk allow-pass vlan 10 30`
- 第 19 行【错误】接口 Vlanif10 已经配了 IP/VLAN，但还处于 shutdown（关闭）状态。接口关着，配置再对也通不了。
  改法：`进 interface Vlanif10 敲 undo shutdown`

改完再贴回来体检一遍，全绿了再去 ping，少走弯路。
```

没问题时报告会明确说「✅ 体检通过」，并提示下一步查工具看不到的部分：对端设备配置、PC 的 IP/网关/掩码、线有没有接对口、接口物理状态（`display interface brief`）。

## 检查类别

单机体检共 38 类。下表按网页版「规则库」的分类列出；每一类内部包含多条具体判断，级别分为【错误】（大概率导致不通或不生效）和【提醒】（值得核对，但不一定是错）。

| 分类 | 检查类别 | 查什么 |
| --- | --- | --- |
| 二层 | VLAN 未建先用 | `port default vlan` / `port trunk allow-pass vlan` / `port trunk pvid vlan` / `interface VlanifN` 引用的 VLAN 没在 `vlan batch` / `vlan N` 里建过（VLAN 1 默认存在，不报）【错误】 |
| 二层 | 接口 shutdown 未 undo | 配了 IP 或 VLAN 的接口还处于 `shutdown` 状态【错误】 |
| 二层 | trunk 没放行 VLAN | trunk 接口一条 `allow-pass` 都没有，或只放行了默认 VLAN 1【提醒】 |
| 二层 | Eth-Trunk 成员与接口描述 | 聚合口只有一个成员、成员口不存在、成员口误配 IP；描述和接口名一样/太短、两个接口描述完全相同【提醒】 |
| 二层 | STP 根桥优先级 | 根桥优先级非 4096 倍数（0–61440）、端口优先级非 16 倍数（0–240）【错误】 |
| 二层 | 子接口 dot1q 终结 | 子接口配了 IP 却漏写 `dot1q termination vid`【错误】；同一父接口 vid 重复或超出 1–4094【错误】；vid 与子接口编号不一致、漏开 `arp broadcast enable`【提醒】 |
| 三层与网关 | 同一设备 IP 重复 | 两个接口配了同一个 IP【错误】 |
| 三层与网关 | 网关 / 网段问题 | IP 或掩码格式写错；IP 是网络地址/广播地址（/31、/32 不报）；同一设备两个三层接口网段重叠【错误】 |
| 三层与网关 | VRRP 虚拟 IP | 虚拟 IP 与接口不在同一网段、与真实 IP 相同、格式不对【错误】；优先级不在 1–254（255 为地址拥有者专用）【错误】 |
| 三层与网关 | MTU / MSS 合理范围 | `mtu` 超出 68–9600【错误】；MTU 小于 576、`tcp adjust-mss` 大于 MTU−40【提醒】 |
| 路由协议 | OSPF 宣告 / 区域 | `network` 宣告网段（按反掩码算）里没有任何接口 IP【错误】；同一进程宣告多个区域、接口 `ospf enable` 区域与宣告对不上【提醒】 |
| 路由协议 | 静态路由下一跳 | 下一跳不在本机任何直连网段里【错误】；目标网段与直连网段重叠、这条路由不会生效【提醒】 |
| 路由协议 | BGP 邻居 | `peer` 没写对端 AS 号【错误】；eBGP 邻居不在直连网段且没配 `ebgp-max-hop` / `connect-interface`【错误】；`network` 宣告网段无直连/静态路由对应【提醒】 |
| 路由协议 | 路由策略引用 | `import-route` / `peer ... route-policy` 引用的 route-policy 未定义；`filter-policy` / `if-match ip-prefix` 引用的 ip-prefix 未定义【错误】；route-policy 没有 node、ip-prefix 定义了却从未被引用【提醒】 |
| 服务与安全 | ACL 引用未定义 | `traffic-filter` 引用的 ACL 没用 `acl number/name` 定义过【错误】 |
| 服务与安全 | DHCP 地址池 | `dhcp select global` 但没建 `ip pool`、`gateway-list` 网关不在地址池网段里【错误】；没敲 `dhcp enable`、地址池网段与 Vlanif 网段不一致【提醒】 |
| 服务与安全 | DHCP 中继 | 接口 `dhcp select relay` 但没有 `dhcp relay server-ip`【错误】；server-ip 非法/广播/组播【错误】；server-ip 落在本接口网段、配了 server-ip 却没启用中继【提醒】 |
| 服务与安全 | NAT 引用完整性 | `nat address-group` 起始地址大于结束地址【错误】；`nat outbound` 引用的 ACL / address-group 未定义【错误】；地址池包含本机接口 IP【提醒】 |
| 服务与安全 | 管理面安全 | SNMP 默认 community、Telnet 明文登录【提醒】；VTY 免认证、VTY 用 AAA 却没建任何 `local-user`【错误】。非默认口令不保存、不出现在报告里 |
| 服务与安全 | DHCP Snooping 与端口安全 | 接口 `dhcp snooping enable` 但全局没开【错误】；全局开了却没有一个接口配 `dhcp snooping trust`、合法 DHCP 应答被丢【提醒】；`port-security max-mac-num` 小于 1【错误】，配了 max-mac-num/sticky 却没 `port-security enable`【提醒】 |
| 服务与安全 | SSH 远程登录完整性 | VTY `protocol inbound ssh` 却没敲 `stelnet server enable`【错误】；开了 SSH 服务没建 `ssh user`、没生成 RSA 密钥对、建了 ssh user 却没开服务【提醒】 |

| 二层 | 接口 link-type 与配置矛盾 | access 口配 `port trunk allow-pass` / `port trunk pvid`、trunk 口配 `port default vlan`，命令与端口模式对不上不生效【错误】（hybrid 合法、没写 link-type 不猜） |
| 路由协议 | OSPF router-id | 配了 OSPF 进程却没写 `router-id`【提醒】；router-id 格式非法、0.0.0.0、组播/广播地址【错误】 |
| 服务与安全 | ACL 通配符掩码写反 | ACL 规则通配符写成正掩码（如 `255.255.255.0` 应为 `0.0.0.255`），圈定的地址范围完全变样【错误】 |
| 服务与安全 | DHCP 排除地址范围 | `excluded-ip-address` 起止写反或不在地址池网段内，排除不生效、可能把网关也分出去【错误】 |
| 二层 | trunk PVID 未放行 | `port trunk pvid vlan` 的 VLAN 不在 `allow-pass` 列表里，不带标签的帧到 trunk 口被丢【错误】（pvid 为默认 VLAN 1、`allow-pass all`、一条 allow-pass 都没有时不重复报） |
| 二层 | 二层 / 三层端口模式矛盾 | access/trunk/hybrid 二层口直接配 `ip address`【错误】；`undo portswitch` 三层口配 `port default vlan` / `allow-pass` / `pvid` 等二层命令【错误】（没写 link-type 不猜） |
| 三层与网关 | Vlanif 无成员口 | Vlanif 配了 IP，但整段配置里没有 access 口划入、trunk 口放行或 hybrid 带上这个 VLAN，Vlanif 是 down 的【提醒】（只贴片段、连二层口都没有时不报） |
| 二层 | VLAN 编号越界 / 范围写反 | VLAN 编号不在 1–4094（`vlan batch 5000`、`port default vlan 4095`）【错误】；范围写反（`vlan batch 20 to 10`）【错误】 |
| 二层 | Eth-Trunk 成员一致性 | 成员口（及 Eth-Trunk 本身）明确写了不同的 `port link-type`【错误】；成员口全部 `shutdown`、聚合口实际 down【提醒】 |
| 路由协议 | OSPF 接口参数 | `ospf dr-priority` 超出 0–255、`ospf cost` 为 0 或超出 1–65535【错误】；`ospf timer dead` 小于等于 `hello` 或写 0，邻居反复震荡【错误】（只写一个定时器不和默认值比） |
| 路由协议 | RIP 宣告网段 | `network` 宣告的主类网段里没有任何接口 IP【错误】；宣告地址非法/组播段【错误】；配了 RIP 进程却既没 `network` 也没接口 `rip enable`【提醒】 |
| 路由协议 | GRE 隧道完整性 | Tunnel 口漏 `source` 或 `destination`【错误】；`destination` 写成本机 IP 或格式非法【错误】；`source` 不是本机地址/接口不存在【提醒】 |
| 三层与网关 | VRRP 组号 / 虚拟 IP 重复 | `vrid` 超出 1–255【错误】；两个 VRRP 组共用同一个虚拟 IP【错误】；`track interface` 的接口不存在【提醒】 |
| 路由协议 | BGP 邻居引用 / 本机地址 | `peer` 地址写成本机接口 IP【错误】；`connect-interface` / `update-source` 接口不存在【错误】；`as-number` 写 0【错误】 |
| 服务与安全 | ACL 规则遮蔽 | 全匹配 `permit/deny ip source any destination any` 后面动作相反的规则永远轮不到【提醒】（同动作冗余、编号有写有没写时不猜） |
| 服务与安全 | NAT server 端口映射 | `nat server` 的 global/inside 端口超出 1–65535、inside 地址格式非法【错误】；inside 地址不在直连网段且无静态路由指过去【提醒】 |
| 二层 | STP 模式 / 边缘端口矛盾 | 明确 `stp mode stp/rstp` 却配 `stp instance`（实例只在 MSTP 生效）【错误】；trunk 口配 `stp edged-port enable`【提醒】（没写 mode 默认 MSTP，配 instance 不报） |

除单机检查外，还有三组跨配置对照：两台设备整机对比、互联口两端对照、实验意图对照（见[功能亮点](#功能亮点)）。

解析支持的常见写法包括：`vlan batch 10 20`、`vlan batch 10 to 20`、`vlan 10`、`interface X` 视图块、`port link-type access/trunk`、`port default vlan N`、`port trunk allow-pass vlan ...`（含 `all` 和范围）、`port trunk pvid vlan N`、三种掩码写法（`ip address A.B.C.D 255.255.255.0` / `ip address A.B.C.D 24` / `ip address A.B.C.D/24`）、`shutdown` / `undo shutdown`、`interface VlanifN`。认不出的行直接跳过，不中断。

## 架构

```text
                     ┌─▶ 网页版 web/index.html（MoonBit 编译为 JS，离线双击打开）
MoonBit 核心 ────────┤
（根目录 *.mbt）     ├─▶ 命令行 cmd/cli（--demo / --file / --stdin / --json / --color / 退出码）
                     └─▶ 作为库调用（report / report_json / check_config …）
```

核心源码按职责拆分（同一包）：`types.mbt`（诊断与解析结果类型）、`util.mbt`（字符串/IP 工具）、`parse.mbt`（VRP 配置容错解析）、`checks.mbt`（38 类单机检查）、`topology.mbt`（双机拓扑与互联口对照）、`intent.mbt`（实验意图对照）、`report.mbt`（中文/彩色/JSON 报告与 CLI 辅助）；`doctor_test.mbt` 为 166 个测试。入口在 `cmd/cli`、`cmd/demo`、`cmd/web`。

核心内部流水线：

```text
配置文本 ──▶ parse_config（容错解析，保留行号，认不出的行跳过）
                │
                ├─▶ check_config        38 类单机检查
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

网页版与命令行版共用同一份 MoonBit 核心，不存在两套规则漂移的问题；改了检查规则后，重新编译网页核心并更新 `web/doctor.js` 即可（见 [CONTRIBUTING.md](CONTRIBUTING.md)）。

## 边界说明

- 这是**静态文本检查**，不是真机模拟：它看不到对端设备、PC 的 IP/网关设置、接线和接口物理状态。报告全绿仍 ping 不通时，按报告提示继续查这些部分。
- 只覆盖实验里常见的配置写法；认不出的命令会被跳过而不是报错，因此「没报」不等于「一定没问题」。
- 定位是学生实验排错，不替代企业级配置审计或形式化网络验证工具。

## 测试

166 个测试全部通过，覆盖每类检查的正/反例、多设备对比、意图对照与达成率、CLI 辅助函数，以及畸形输入鲁棒性：空输入、只有注释、BOM/CR 换行、接口块内注释行、未闭合引号、控制字符、超长数字（饱和封顶不溢出成负数）、反复写满 VLAN 范围、2 万字符超长行、3000 空行、2000 个接口，并有固定种子确定性模糊测试——对种子配置做 1000 个变异（替换/插入/删除/截断，含乱码与控制字符）加 1000 份结构化乱码配置，断言不崩溃、诊断行号不越界、同一输入两次结果逐字一致。

性能实测（本机 Node 跑网页核心 `web/doctor.js`，每项预热后多次取中位数，配置为每接口 4 行、IP 各不同网段）：5004 行 / 1250 个接口单机体检约 0.1 秒；20004 行 / 5000 个接口约 0.3–0.6 秒；两台各 5004 行双机对比约 0.1 秒、两台各 20004 行约 0.5 秒；5004 行意图对照约 0.02–0.07 秒。重复 IP、网段重叠、跨机 IP/Vlanif 配对均已改为排序/二分查找扫描，诊断排序为归并排序，接口数平方级的循环已消除。持续集成已启用：GitHub Actions 工作流 [`.github/workflows/ci.yml`](.github/workflows/ci.yml) 在每次 push / pull request 时自动安装 MoonBit 工具链，依次跑 `moon check`（类型检查）、`moon build`（构建）、`moon test`（166 个测试），覆盖检查、构建、测试全流程；运行状态见本页顶部 CI 徽章与仓库 [Actions](https://github.com/pharaoh20071001/vrp-lab-doctor/actions) 页面。

## 路线图

- **近期**：实验手册意图模板库（常见拓扑一键对照）；教师批改模式（批量配置打分表）；更多协议检查（IS-IS、MPLS 基础）
- **长期**：接 eNSP 拓扑文件自动识别互联关系

## 参与贡献

跑测试、加一类新检查的步骤和提交规范见 [CONTRIBUTING.md](CONTRIBUTING.md)；示例配置的索引见 [examples/README.md](examples/README.md)；版本变化见 [CHANGELOG.md](CHANGELOG.md)。

## AI 辅助开发说明

本项目参加 MoonBit 线上开源黑客松（2026–2027）。选题来自参赛者本人上华为认证培训、做网络实验时反复遇到的真实痛点；代码、测试和文档由 AI 辅助生成，参赛者负责定方向、审看结果并在自己实验课上实际验证。检查规则按「宁可降为提醒、不要误报正常配置」的原则设计。

## License

本项目代码以 [MIT License](LICENSE) 发布。

随仓分发的 `web/doctor.js` 由 MoonBit 编译生成，包含 MoonBit core 库的实现；MoonBit core 依 Apache License 2.0 分发（Copyright 2025 International Digital Economy Academy）。许可正文见 [LICENSES/Apache-2.0.txt](LICENSES/Apache-2.0.txt)，适用署名声明见根目录 [NOTICE](NOTICE)，`web/doctor.js` 文件头亦附声明。重新编译网页核心请用 `scripts/build-web.sh`，它会自动加回许可声明头。
