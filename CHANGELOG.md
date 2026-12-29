# 更新日志

## 0.6.0

- 新增两类单机检查：DHCP Snooping 与端口安全完整性（接口开 snooping 全局未开、全局开无 trust 口、port-security max-mac-num/sticky 未 enable、max-mac-num 小于 1）、SSH 远程登录完整性（VTY 只许 ssh 却未开 stelnet 服务、开服务未建 ssh user/未生成 RSA 密钥对）。单机检查从 19 类增加到 21 类，网页版规则库同步新增对应卡片。
- 核心鲁棒性补强：新增模糊测试（空输入、只有注释、乱码、确定性伪随机截断/改字符 60 轮、2 万字符超长行、3000 空行）与 5000 行大配置测试，不崩溃、出友好报告；接口名查找改为二分索引，5000 行/1250 个不同接口配置实测（Node 网页核心）约 5 秒降到约 0.23 秒。
- CLI 完善：未知 `--选项` 返回退出码 2 并打印帮助（不再当配置文本体检），新增 `-v` 版本号别名；退出码 0/1/2 约定不变。
- README 门面重做：一句话定位与徽章、功能亮点、六大板块介绍、快速开始（网页/命令行）、21 类检查类别表、示例报告节选、架构与路线图；新增 `docs/flow.svg` 体检流程示意图与 `docs/sections.svg` 六板块示意图（浅色液态玻璃风格，均为示意图非截图）。
- 新增 GitHub Actions CI（`.github/workflows/ci.yml`）：push 与 pull request 时用 MoonBit 官方安装脚本装工具链并自动跑 `moon test`。
- 新增 `CONTRIBUTING.md`（跑测试、新增一类检查的步骤、提交规范）与 `examples/README.md` 示例索引。
- 测试增至 110 个，全部通过。
- 网页版「看不懂、文字太多」专项重构（不加新功能）：每个板块顶部新增统一说明区（大图标 + 一句话定位 + 三步流程图示 + 主按钮）；体检板块顶部新增「不知道用哪个？」按问题选板块的六张引导卡；规则库卡片默认只显示标题/一句话/分类，错例与正确写法点开才展开（手风琴）；实验场景卡默认只显示目标与拓扑小图示，详情折叠、载入按钮常显；排错命令按五组折叠（默认展开第一组，搜索自动展开命中组）；双机示例说明与意图格式说明收进折叠区；加大留白与网格间距、拉开标题层级、辅助文字对比加深；切换板块自动滚回板块顶部。功能与检查逻辑不变。

## 0.5.0

- 网页版升级为六大板块：顶部液态玻璃滑动胶囊导航切换「体检 / 双机对比 / 实验意图 / 规则库 / 实验场景 / 排错速查」，手机端导航可横滑。
- 体检板块新增：修复脚本一键复制全部修复命令、报告下载为 Markdown 文件、最近 5 次体检历史（浏览器本地存储，点恢复；存储不可用时自动降级不崩）。
- 新增「双机对比」板块：两台设备配置贴入对比（核心 `topology_json`），预填两台交换机示例。
- 新增「实验意图」板块：配置与实验要求逐项对照（核心 `intent_json`），带意图格式说明与预填示例。
- 新增「规则库」板块：19 类检查可搜索、可按分类筛选的规则卡片，每张含错例/正确写法，可一键载入错例体检。
- 新增「实验场景」板块：VLAN 互通、单臂路由、OSPF 邻居、DHCP 中继、ACL 访问控制、NAT 上网六个场景，预置配置同步存入 `examples/scenario-*.cfg`。
- 新增「排错速查」板块：ping 不通交互式排查清单（勾选+进度）与 30 多条 VRP 常用命令速查（搜索+点复制）。
- 新增 DHCP 中继检查：`dhcp select relay` 没配 `dhcp relay server-ip`、server-ip 非法/广播/组播、server-ip 落在本网段提醒、配了 server-ip 没启用中继提醒、没敲 `dhcp enable` 提醒。
- 新增路由策略引用完整性检查：`import-route`/`peer route-policy` 引用的 route-policy 未定义、`filter-policy`/`if-match ip-prefix` 引用的 ip-prefix 未定义、空 route-policy 与未被引用的 ip-prefix 提醒。
- 核心新增 `topology_json`/`intent_json`，网页 API 新增 `topologyReport`/`intentReport`/`topologyJson`/`intentJson`。
- 单机检查从 17 类增加到 19 类；测试从 77 个增加到 99 个，全部通过。


- 网页版扫描动画放慢：扫过编辑区约 1.8 秒（原 0.55 秒太快看不清），扫描线加粗发光并带拖尾光带，按钮同步显示「正在逐行扫描…」；开启减少动态效果时仍直接出报告。
- 网页版 UI 全面重做：液态玻璃质感（毛玻璃面板、滑动胶囊示例切换）、去掉 emoji 改内联 SVG 图标；左侧升级为带行号栏的代码编辑器（错误行标红、提醒标黄、当前行高亮、点诊断跳行闪烁）；右侧新增健康度评分环、按严重度分组、修复命令一键复制、交错入场动画；新增三个示例切换、拖拽 / 导入 `.cfg` `.txt` 文件、体检扫描动画与复制反馈。检查逻辑不变，仍是 MoonBit 核心编译的 `doctor.js`。

## 0.4.0

- 新增子接口 dot1q 检查：子接口配了 IP 却漏写 `dot1q termination vid`、同一父接口下 vid 重复、vid 超出 1-4094、vid 与子接口编号不一致提醒、漏开 `arp broadcast enable` 提醒（单臂路由实验）。
- 新增管理面安全检查：SNMP 默认 community（public/private）、Telnet 明文登录、VTY 免认证、VTY 用 AAA 却没建任何 `local-user`。非默认 community 与用户密码只计数/不保存，不出现在报告里。
- 新增接口 MTU/MSS 检查：MTU 超出 68-9600、MTU 小于 576 提醒、`tcp adjust-mss` 大于 MTU-40 提醒；PPPoE 1492、巨帧 9000 等正常值不报。
- 新增网页版 `web/index.html`：左边贴配置、右边中文报告卡片，点诊断跳到对应行，填入示例/清空/复制报告，手机自适应。检查逻辑由 MoonBit 核心经 `cmd/web` 编译为 JS（`web/doctor.js`），与命令行版同一份代码，离线双击打开可用，配置不上传。
- 示例集新增单臂路由正确配置与管理面/MTU 错误配置，预期报告同步更新；README 补网页版使用说明与新规则表。
- 单机检查从 14 类增加到 17 类；测试从 63 个增加到 77 个，全部通过。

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
