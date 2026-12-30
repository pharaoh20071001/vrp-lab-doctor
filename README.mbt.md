# vrp-lab-doctor 库调用示例（可执行文档）

把华为 VRP 配置文本传进来，逐行体检，返回带行号、中文说明和修复命令的诊断。
本文件里的代码块标了 `mbt check`，会被 `moon test` 当作文档测试真正执行，
所以下面的示例和当前 API 保证对得上；改了 API 忘了改这里，测试会先红。

在自己的 MoonBit 项目里引入：

```bash
moon add pharaoh20071001/vrp-lab-doctor
```

然后在 `moon.pkg` 里 import 本包并起一个别名（例如 `doctor`），
调用时把下面示例里的 `@vrp-lab-doctor` 换成你的别名即可。
（本文件在本仓库内运行，所以直接用包名 `@vrp-lab-doctor` 引用本包。）

## 结构化诊断：check_config

`check_config` 返回诊断列表，每条带行号（`line`）、级别（`severity`，
`Error` / `Warning`）、中文说明（`message`）和修复命令（`fix`）。
下面这段配置把接口划进了没建过的 VLAN 30：

```mbt check
///|
test "README 示例：check_config 找出没建的 VLAN" {
  let diags = @vrp-lab-doctor.check_config(
    (
      #|vlan batch 10
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port default vlan 30
      #|
    ),
  )
  assert_eq(diags.length(), 1)
  assert_eq(diags[0].line, 4)
  assert_true(diags[0].severity == Error)
  assert_true(diags[0].message.contains("VLAN 30"))
  assert_true(diags[0].fix.contains("vlan batch 30"))
}
```

## 中文体检报告：report

`report` 直接生成给人看的中文报告；没问题时明确说「体检通过」：

```mbt check
///|
test "README 示例：report 生成中文报告" {
  let bad = @vrp-lab-doctor.report(
    (
      #|vlan batch 10
      #|interface GigabitEthernet0/0/1
      #| port link-type access
      #| port default vlan 30
      #|
    ),
  )
  assert_true(bad.contains("第 4 行"))
  assert_true(bad.contains("VLAN 30"))
  let clean = @vrp-lab-doctor.report("vlan batch 10\n")
  assert_true(clean.contains("体检通过"))
}
```

## JSON 诊断：report_json

接编辑器或脚本时用 `report_json`，形状是
`{"errors":N,"warnings":M,"diagnostics":[...]}`：

```mbt check
///|
test "README 示例：report_json 输出 JSON 诊断" {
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
  assert_true(json.contains("\"line\":4"))
  assert_true(json.contains("\"severity\":\"error\""))
  let clean = @vrp-lab-doctor.report_json("vlan batch 10\n")
  assert_eq(clean, "{\"errors\":0,\"warnings\":0,\"diagnostics\":[]}")
}
```

## 退出码：exit_code_of

脚本/CI 里判断「有没有错误」用 `exit_code_of`：0 = 没错误（提醒不算失败），
1 = 有错误：

```mbt check
///|
test "README 示例：exit_code_of 给脚本用" {
  assert_eq(@vrp-lab-doctor.exit_code_of("vlan batch 10\n"), 0)
  assert_eq(
    @vrp-lab-doctor.exit_code_of(
      (
        #|vlan batch 10
        #|interface GigabitEthernet0/0/1
        #| port link-type access
        #| port default vlan 30
        #|
      ),
    ),
    1,
  )
}
```

## 双机分类汇总与意图达成率

`topology_summary` 把双机对比结果按分类计数；`intent_score` 给实验
意图的达成率、分类达成与未达成清单：

```mbt check
///|
test "README 示例：topology_summary 与 intent_score" {
  let summary = @vrp-lab-doctor.topology_summary(
    "vlan batch 10 20\n", "vlan batch 10\n",
  )
  assert_eq(summary.length(), 1)
  assert_eq(summary[0].0, "VLAN与Trunk")
  assert_eq(summary[0].2, 1)
  let score = @vrp-lab-doctor.intent_score(
    "vlan batch 10\ninterface Vlanif10\n ip address 192.168.10.1 24\n",
    @vrp-lab-doctor.parse_intent(
      "vlan 10\nvlan 20\ngateway 10 192.168.10.1/24\n",
    ),
  )
  assert_eq(score.total, 3)
  assert_eq(score.achieved, 2)
  assert_eq(score.percent, 66)
  assert_eq(score.unmet.length(), 1)
}
```

更多入口（双机对比 `check_topology` / `topology_report`、实验意图对照
`intent_report`、彩色报告 `report_colored` 等）见
[README.md](README.md) 的「主要入口一览」。
