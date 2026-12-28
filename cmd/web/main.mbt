///|
/// 网页版入口：把 MoonBit 核心检查函数挂到浏览器全局对象上，
/// web/index.html 直接调用，检查逻辑与命令行版完全同一份代码。
/// 编译：moon build --target js --release cmd/web
/// 产物复制为 web/doctor.js 后，页面离线双击打开也能用。
/// 非 js 后端（wasm 等）用空实现占位，保证 moon test 全后端可跑。

///|
#cfg(target = "js")
extern "js" fn register_api(
  check_json : (String) -> String,
  report_text : (String) -> String,
  example : () -> String,
  version : () -> String,
  topology_report : (String, String) -> String,
  intent_report : (String, String) -> String,
  topology_json : (String, String) -> String,
  intent_json : (String, String) -> String,
) -> Unit =
  #| (checkJson, reportText, example, version, topologyReport, intentReport, topologyJson, intentJson) => {
  #|   globalThis.vrpLabDoctor = {
  #|     checkJson: checkJson,
  #|     report: reportText,
  #|     exampleConfig: example,
  #|     version: version,
  #|     topologyReport: topologyReport,
  #|     intentReport: intentReport,
  #|     topologyJson: topologyJson,
  #|     intentJson: intentJson,
  #|   };
  #| }

///|
#cfg(not(target = "js"))
fn register_api(
  _check_json : (String) -> String,
  _report_text : (String) -> String,
  _example : () -> String,
  _version : () -> String,
  _topology_report : (String, String) -> String,
  _intent_report : (String, String) -> String,
  _topology_json : (String, String) -> String,
  _intent_json : (String, String) -> String,
) -> Unit {
  ()
}

///|
fn main {
  register_api(
    fn(text) { @doctor.report_json(text) },
    fn(text) { @doctor.report(text) },
    fn() { @doctor.example_config() },
    fn() { @doctor.version() },
    fn(a_text, b_text) { @doctor.topology_report(a_text, b_text) },
    fn(config_text, intent_text) {
      @doctor.intent_report(config_text, intent_text)
    },
    fn(a_text, b_text) { @doctor.topology_json(a_text, b_text) },
    fn(config_text, intent_text) {
      @doctor.intent_json(config_text, intent_text)
    },
  )
}
