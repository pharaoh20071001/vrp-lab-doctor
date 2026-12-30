# 示例配置的预期体检报告

`examples/` 下有两份示例配置，报告由工具实际运行生成，改检查规则时用它对照有没有误报/漏报。

## correct.cfg（正确配置）

一份 VLAN 划分、三层网关、OSPF 宣告和静态路由都配对的配置，预期零诊断：

```
# 华为实验配置体检报告

共检查 5 个接口、2 个已建 VLAN。

✅ 体检通过：没发现 VLAN 未建、接口关闭、IP 重复、网段冲突或 trunk 没放行的问题。
如果还是 ping 不通，下一步查对端设备配置、PC 的 IP/网关有没有填对、线有没有接对口。
```

## typical-errors.cfg（典型错误配置）

埋了实验课最常见的坑：VLAN 30 没建就用、trunk 没放行、Vlanif shutdown 未打开、两个网关同网段、OSPF network 网段写错、静态路由下一跳不在直连网段；另外 Vlanif20 没有成员口、OSPF 没写 router-id 也会被提醒。预期 5 个错误、3 个提醒：

```
# 华为实验配置体检报告

共检查 5 个接口、2 个已建 VLAN。

❌ 发现 5 个错误、3 个提醒，按行号排好了：

- 第 12 行【错误】接口 GigabitEthernet0/0/2 的 port default vlan 用了 VLAN 30，但整段配置里没建这个 VLAN。VLAN 没建，接口划进去也不生效，ping 不通很可能就卡在这。
  改法：`system-view 后敲 vlan batch 30，再回来配接口`
- 第 14 行【提醒】接口 GigabitEthernet0/0/24 配成了 trunk，但一条 port trunk allow-pass 都没有。trunk 口默认只放行 VLAN 1，实验里其他 VLAN 的流量到这里就被拦下了，对端再怎么配也通不了。
  改法：`进 interface GigabitEthernet0/0/24 敲 port trunk allow-pass vlan 10 30`
- 第 19 行【错误】接口 Vlanif10 已经配了 IP/VLAN，但还处于 shutdown（关闭）状态。接口关着，配置再对也通不了。
  改法：`进 interface Vlanif10 敲 undo shutdown`
- 第 21 行【提醒】三层接口 Vlanif20 配了 IP 192.168.10.2，但整段配置里没有任何接口属于 VLAN 20（没有 access 口划进来、trunk 口也没放行）。Vlanif 没有成员口时是 down 状态，终端把网关指到 192.168.10.2 也 ping 不通。只贴了部分配置的话请忽略这条。
  改法：`把接终端的口划进来：进接口敲 port link-type access 和 port default vlan 20；或在 trunk 口敲 port trunk allow-pass vlan 20`
- 第 22 行【错误】接口 Vlanif20（192.168.10.2/24）和接口 Vlanif10（192.168.10.1/24，第 18 行）的网段重叠了。同一台设备两个三层接口不能落在同一个网段，设备不知道包该往哪个口发，Vlanif 网关最容易栽在这。
  改法：`把两个接口划到不同网段，如一个用 192.168.10.1/24、另一个用 192.168.20.1/24`
- 第 24 行【提醒】配了 OSPF 进程 1，但没写 router-id（全局 router id 也没有）。设备会自己挑一个接口 IP 当 ID，接口 down 或设备重启后 ID 可能变，邻居关系跟着震荡，实验拓扑里要求的 ID 也对不上。
  改法：`进 ospf 1 敲 router-id 1.1.1.1（每台设备写不同的，如 2.2.2.2），或在 system-view 敲 router id 1.1.1.1`
- 第 26 行【错误】OSPF 宣告的网段 192.168.99.0（区域 0.0.0.0）里没有任何接口的 IP。network 后面要写接口所在网段加反掩码，写错了这个接口就不会参与 OSPF，邻居建不起来。
  改法：`对照接口 IP 改，如接口是 192.168.10.1/24 就敲 network 192.168.10.0 0.0.0.255`
- 第 28 行【错误】静态路由到 192.168.30.0/24 的下一跳 10.0.0.2 不在本机任何直连网段里。下一跳必须是直连网段里的对端地址，不然包发不出去。
  改法：`把下一跳改成对端接口的 IP，并确认本机接口和它在同一网段`

改完再贴回来体检一遍，全绿了再去 ping，少走弯路。
```

## 两台交换机对比（two-switches-a.cfg / two-switches-b.cfg）

单机体检两台都通过，但拓扑对比能抓到：SW-B 的 trunk 只放行了 VLAN 10，
VLAN 20 的流量过不去；SW-B 也没有 Vlanif20 网关。
用 `check_link_pair(a, "GigabitEthernet0/0/24", b, "GigabitEthernet0/0/24")`
报 trunk 放行不对称错误，用 `check_topology(a, b)` 对比整机 VLAN 与网关。

## router-on-a-stick.cfg（单臂路由正确配置，0.4 新增）

子接口 dot1q 终结、ARP 广播都配齐，预期零诊断：

```
# 华为实验配置体检报告

共检查 3 个接口、0 个已建 VLAN。

✅ 体检通过：没发现 VLAN 未建、接口关闭、IP 重复、网段冲突或 trunk 没放行的问题。
如果还是 ping 不通，下一步查对端设备配置、PC 的 IP/网关有没有填对、线有没有接对口。
```

## management-and-mtu-errors.cfg（管理面与 MTU 错误，0.4 新增）

埋了 SNMP 默认 community、Telnet 明文、VTY 免认证、子接口漏写 dot1q termination vid、MTU 多敲一位。预期 3 个错误、2 个提醒：

```
# 华为实验配置体检报告

共检查 2 个接口、0 个已建 VLAN。

❌ 发现 3 个错误、2 个提醒，按行号排好了：

- 第 4 行【提醒】SNMP 的只读 community 用的是全世界都知道的默认值。网管实验里图省事可以理解，但只要设备连上真实网络，任何人都能用这个默认值读配置甚至改配置。
  改法：`改成自己定的 community：snmp-agent community read 你自己定的口令`
- 第 5 行【提醒】开了 Telnet 远程登录（telnet server enable）。Telnet 是明文协议，登录密码在网线上裸奔，抓包就能看到；实验要求用 Telnet 的话做完记得关。
  改法：`改用加密的 SSH：stelnet server enable，并 undo telnet server enable`
- 第 12 行【错误】VTY 远程登录设成了免认证（authentication-mode none）。只要网络通，任何人 telnet/ssh 过来不用密码就能进设备，这一步实验里最容易被老师抓。
  改法：`改成 authentication-mode aaa 并在 aaa 视图建 local-user，或至少 authentication-mode password`
- 第 15 行【错误】子接口 GigabitEthernet0/0/1.10 配了 IP 192.168.10.1，但没写 dot1q termination vid。单臂路由靠这条命令认 VLAN 标签，没写的话交换机打了标签的帧到路由器就被丢掉，网关 ping 不通。
  改法：`进 interface GigabitEthernet0/0/1.10 敲 dot1q termination vid 10，再敲 arp broadcast enable`
- 第 18 行【错误】接口 GigabitEthernet0/0/2 的 mtu 15000 超出合理范围 68-9600，多半是多敲或少敲了一位数。MTU 写错时小包能通、大包黑洞，是实验里最难查的那种半通不通。
  改法：`进 interface GigabitEthernet0/0/2 改回 mtu 1500（巨帧实验才用 9000 一类大值，且两端要一致）`

改完再贴回来体检一遍，全绿了再去 ping，少走弯路。
```
