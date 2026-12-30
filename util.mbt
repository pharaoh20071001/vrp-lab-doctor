// ---------- 基础字符串工具 ----------

///|
fn chars_of(text : String) -> Array[Char] {
  let chars : Array[Char] = []
  for c in text {
    chars.push(c)
  }
  chars
}

///|
fn trim(text : String) -> String {
  let chars = chars_of(text)
  let mut start = 0
  let mut finish = chars.length()
  while start < finish &&
        (chars[start] == ' ' || chars[start] == '\t' || chars[start] == '\r') {
    start += 1
  }
  while finish > start &&
        (
          chars[finish - 1] == ' ' ||
          chars[finish - 1] == '\t' ||
          chars[finish - 1] == '\r'
        ) {
    finish -= 1
  }
  let out = StringBuilder()
  for i in start..<finish {
    out.write_char(chars[i])
  }
  out.to_string()
}

///|
/// ASCII 转小写，命令匹配用（接口名本身保留原样展示）。
fn lower_ascii(text : String) -> String {
  let upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
  let lower = "abcdefghijklmnopqrstuvwxyz"
  let out = StringBuilder()
  for c in text {
    let mut replaced = c
    let mut i = 0
    for u in upper {
      if c == u {
        replaced = chars_of(lower)[i]
      }
      i += 1
    }
    out.write_char(replaced)
  }
  out.to_string()
}

///|
fn split_lines(text : String) -> Array[String] {
  let lines : Array[String] = []
  let mut current = StringBuilder()
  for c in text {
    if c == '\n' {
      lines.push(current.to_string())
      current = StringBuilder()
    } else {
      current.write_char(c)
    }
  }
  lines.push(current.to_string())
  lines
}

///|
/// 按空白切词。
fn split_tokens(line : String) -> Array[String] {
  let tokens : Array[String] = []
  let mut current = StringBuilder()
  let mut in_token = false
  for c in line {
    if c == ' ' || c == '\t' || c == '\r' {
      if in_token {
        tokens.push(current.to_string())
        current = StringBuilder()
        in_token = false
      }
    } else {
      current.write_char(c)
      in_token = true
    }
  }
  if in_token {
    tokens.push(current.to_string())
  }
  tokens
}

///|
fn digit_value(c : Char) -> Int32? {
  match c {
    '0' => Some(0)
    '1' => Some(1)
    '2' => Some(2)
    '3' => Some(3)
    '4' => Some(4)
    '5' => Some(5)
    '6' => Some(6)
    '7' => Some(7)
    '8' => Some(8)
    '9' => Some(9)
    _ => None
  }
}

///|
fn parse_int(text : String) -> Int32? {
  let mut value = 0
  let mut seen_digit = false
  for c in trim(text) {
    match digit_value(c) {
      Some(digit) => {
        value = value * 10 + digit
        seen_digit = true
      }
      None => return None
    }
  }
  if seen_digit {
    Some(value)
  } else {
    None
  }
}

///|
fn contains_int(values : Array[Int32], target : Int32) -> Bool {
  for value in values {
    if value == target {
      return true
    }
  }
  false
}

///|
/// 解析 VLAN 列表：`10 20`、`10 to 20` 都认，`all` 返回空数组并由调用方处理。
fn parse_vlan_list(tokens : Array[String], start : Int32) -> Array[Int32] {
  let result : Array[Int32] = []
  let mut i = start
  while i < tokens.length() {
    let token = lower_ascii(tokens[i])
    if token == "to" && i + 1 < tokens.length() && result.length() > 0 {
      match parse_int(tokens[i + 1]) {
        Some(end_vlan) => {
          let begin_vlan = result[result.length() - 1]
          let mut v = begin_vlan + 1
          while v <= end_vlan && v <= 4094 {
            if !contains_int(result, v) {
              result.push(v)
            }
            v += 1
          }
          i += 2
        }
        None => i += 1
      }
    } else {
      match parse_int(tokens[i]) {
        Some(vlan) =>
          if vlan >= 1 && vlan <= 4094 && !contains_int(result, vlan) {
            result.push(vlan)
          }
        None => ()
      }
      i += 1
    }
  }
  result
}

// ---------- IP / 掩码 ----------

///|
/// 解析点分十进制 IP，返回 32 位数值；格式不对返回 None。
fn parse_ipv4(text : String) -> Int64? {
  let parts : Array[String] = []
  let mut current = StringBuilder()
  for c in text {
    if c == '.' {
      parts.push(current.to_string())
      current = StringBuilder()
    } else {
      current.write_char(c)
    }
  }
  parts.push(current.to_string())
  if parts.length() != 4 {
    return None
  }
  let mut value : Int64 = 0
  for part in parts {
    match parse_int(part) {
      Some(octet) =>
        if octet < 0 || octet > 255 {
          return None
        } else {
          value = value * 256 + octet.to_int64()
        }
      None => return None
    }
  }
  Some(value)
}

///|
/// 点分掩码转前缀长度，掩码不连续（如 255.0.255.0）返回 None。
fn mask_to_prefix(mask_text : String) -> Int32? {
  match parse_ipv4(mask_text) {
    None => None
    Some(mask) => {
      let mut prefix = 0
      let mut seen_zero = false
      let mut bit = 31
      while bit >= 0 {
        let is_one = ((mask >> bit.to_int()) & 1L) == 1L
        if is_one {
          if seen_zero {
            return None
          }
          prefix += 1
        } else {
          seen_zero = true
        }
        bit -= 1
      }
      Some(prefix)
    }
  }
}

///|
/// 网段大小（地址个数），prefix 为 0..32。
fn subnet_size(prefix : Int32) -> Int64 {
  1L << (32 - prefix).to_int()
}

///|
fn network_of(ip : Int64, prefix : Int32) -> Int64 {
  let size = subnet_size(prefix)
  ip - ip % size
}

