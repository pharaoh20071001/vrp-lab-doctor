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
  // 快路径：首尾都不是空白就原样返回，parse_int 每调一次都走这里
  let mut first = 'x'
  let mut last = 'x'
  let mut seen = false
  for c in text {
    if !seen {
      first = c
      seen = true
    }
    last = c
  }
  if !seen ||
    (
      first != ' ' &&
      first != '\t' &&
      first != '\r' &&
      last != ' ' &&
      last != '\t' &&
      last != '\r'
    ) {
    return text
  }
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
  // 快路径：没有大写字母就原样返回（绝大多数命令 token 都是小写，
  // 解析每行要 lower 很多次，避免反复拼字符串）
  let mut has_upper = false
  for c in text {
    if c >= 'A' && c <= 'Z' {
      has_upper = true
    }
  }
  if !has_upper {
    return text
  }
  let upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
  let lower_chars = chars_of("abcdefghijklmnopqrstuvwxyz")
  let out = StringBuilder()
  for c in text {
    let mut replaced = c
    let mut i = 0
    for u in upper {
      if c == u {
        replaced = lower_chars[i]
      }
      i += 1
    }
    out.write_char(replaced)
  }
  out.to_string()
}

///|
fn split_lines(text : String) -> Array[String] {
  // \n、\r\n、单独 \r 都算换行（Windows 记事本/老设备导出都见过），
  // \r\n 只算一行，保证行号和编辑器里看到的一致。
  let lines : Array[String] = []
  let mut current = StringBuilder()
  let mut after_cr = false
  for c in text {
    if c == '\r' {
      lines.push(current.to_string())
      current = StringBuilder()
      after_cr = true
    } else if c == '\n' {
      if after_cr {
        after_cr = false
      } else {
        lines.push(current.to_string())
        current = StringBuilder()
      }
    } else {
      after_cr = false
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
    if c == ' ' || c == '\t' || c == '\r' || c == '\u{feff}' {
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
        // 超长数字饱和封顶，不让 Int32 溢出翻成负数（畸形输入如
        // vlan batch 99999999999999 要报「编号超范围」，不能报负数）。
        if value <= 99999999 {
          value = value * 10 + digit
        }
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
  while i < tokens.length() && result.length() < 4094 {
    let token = lower_ascii(tokens[i])
    if token == "to" && i + 1 < tokens.length() && result.length() > 0 {
      match parse_int(tokens[i + 1]) {
        Some(end_vlan) => {
          let begin_vlan = result[result.length() - 1]
          let mut v = begin_vlan + 1
          while v <= end_vlan && v <= 4094 && result.length() < 4094 {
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
  // 前缀钳到 0..32：畸形输入（/99、负数）不让移位量越界，结果仍确定。
  let clamped = if prefix < 0 { 0 } else if prefix > 32 { 32 } else { prefix }
  1L << (32 - clamped).to_int()
}

///|
fn network_of(ip : Int64, prefix : Int32) -> Int64 {
  let size = subnet_size(prefix)
  ip - ip % size
}

///|
/// 按 Int64 键稳定归并排序下标数组（原地）：大配置里重复 IP/网段重叠
/// 这类两两配对检查先排序再扫描，避免接口数平方级循环。
fn sort_indices_by(keys : Array[Int64], indices : Array[Int32]) -> Unit {
  let n = indices.length()
  if n < 2 {
    return
  }
  let buffer : Array[Int32] = []
  for index in indices {
    buffer.push(index)
  }
  let mut width = 1
  while width < n {
    let mut start = 0
    while start < n {
      let mid = if start + width < n { start + width } else { n }
      let end = if start + 2 * width < n { start + 2 * width } else { n }
      let mut i = start
      let mut j = mid
      let mut k = start
      while i < mid && j < end {
        if keys[indices[j]] < keys[indices[i]] {
          buffer[k] = indices[j]
          j += 1
        } else {
          buffer[k] = indices[i]
          i += 1
        }
        k += 1
      }
      while i < mid {
        buffer[k] = indices[i]
        i += 1
        k += 1
      }
      while j < end {
        buffer[k] = indices[j]
        j += 1
        k += 1
      }
      for t in start..<end {
        indices[t] = buffer[t]
      }
      start += 2 * width
    }
    width *= 2
  }
}
