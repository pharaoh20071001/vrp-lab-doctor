# vrp-lab-doctor — Huawei VRP Lab Configuration Checker

[中文](README.md) | [English](README.en.md)

**Paste a Huawei VRP configuration (from eNSP or a real device) and get a line-by-line health check: which line is wrong, why it breaks connectivity, and the exact command to fix it.**

[![CI](https://github.com/pharaoh20071001/vrp-lab-doctor/actions/workflows/ci.yml/badge.svg)](https://github.com/pharaoh20071001/vrp-lab-doctor/actions/workflows/ci.yml)
[![Version](https://img.shields.io/badge/version-0.8.0-0a7c6c)](CHANGELOG.md)
[![Tests](https://img.shields.io/badge/tests-166%20passed-brightgreen)](#tests)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![MoonBit](https://img.shields.io/badge/MoonBit-core-blue)](https://www.moonbitlang.com)
[![mooncakes](https://img.shields.io/badge/mooncakes-pharaoh20071001%2Fvrp--lab--doctor-orange)](https://mooncakes.io/docs/pharaoh20071001/vrp-lab-doctor)

Written in pure MoonBit with no third-party dependencies. The web UI and the command-line tool share the same checking core, and configurations are processed locally — nothing is uploaded.

> Note: diagnostic messages are currently in Chinese, aimed at Chinese networking-lab students. This English README documents the tool; the reports themselves remain Chinese.

**▶ Live demo: <https://pharaoh20071001.github.io/vrp-lab-doctor/>** (paste a configuration and check it right away, no installation)

## Why this exists

In networking labs, the time sink is rarely typing the commands — it is finishing the manual, finding that `ping` fails, and not knowing which line is at fault: a VLAN that was never created, an interface left shut down, a gateway in the wrong subnet, a trunk port that does not allow the VLAN through. The only option is to re-check everything line by line.

vrp-lab-doctor automates that pass. Paste the output of `display current-configuration` and it checks the most common lab pitfalls, sorts the findings by line number, and gives a plain-language explanation plus the fix command for each one. Fix, paste again, and re-check until everything is green before you ping.

![Web UI screenshot (desktop, 1280px)](docs/screenshot-desktop.png)

<img src="docs/screenshot-mobile.png" width="360" alt="Web UI screenshot (mobile, 390px)">

## Highlights

- **38 single-device check families** covering VLANs, interface state, IP/subnet mistakes, OSPF, static routes, ACLs, DHCP (including relay), BGP, VRRP, STP, NAT, sub-interfaces, management-plane security, MTU/MSS, route-policy references, DHCP snooping / port security, SSH login completeness, link-type contradictions, inverted ACL wildcard masks, OSPF router-ids, DHCP exclusion ranges, trunk PVIDs that are not allowed through, Layer-2/Layer-3 port-mode conflicts, Vlanif interfaces with no member ports, out-of-range VLAN ids, Eth-Trunk member consistency, OSPF interface parameters, RIP network statements, GRE tunnels, duplicate VRRP groups/virtual IPs, BGP peer references, ACL rule shadowing, NAT server port mappings, and STP mode conflicts (see [Check families](#check-families)).
- **Diagnostics you can act on directly**: every finding carries the original line number, the reason, and the fix command. In the web UI you can click a diagnostic to jump to the line, copy fixes one by one, copy the whole fix script at once, or download a Markdown report.
- **More than one device**: whole-device comparison of two configurations (VLAN sets, one-sided trunk allow-lists, gateway subnets, cross-device IP conflicts, duplicate OSPF router-ids, BGP peering and AS numbers, VRRP group virtual IPs and priorities — summarized by category), point-to-point link-end comparison (access/trunk mode, trunk allow symmetry, PVID, directly connected subnet, shutdown state), and "lab intent" checking that verifies a configuration against a checklist from the lab manual, with an achievement percentage, per-category progress, and an unmet-items list.
- **Zero-install web UI**: open `web/index.html` in a browser and it works offline, including on phones; the last 5 checks are kept in browser-local storage.
- **Scriptable**: the CLI offers a colored report, JSON diagnostics, and exit codes (0 = no errors, 1 = errors found, 2 = bad arguments), and the core can be called as a MoonBit library.
- **Conservative by design**: the guiding principle is "downgrade to a warning rather than flag a correct configuration". Uncertain cases are warnings, unrecognized lines are skipped, and malformed input never aborts the check.

## Web UI sections

| Section | When to use it | What it does |
| --- | --- | --- |
| **Check** | One device will not connect | Paste or drop a `.cfg` / `.txt` configuration (Ctrl / ⌘ + Enter to run), see a health score and a report grouped into "fix errors first, then warnings"; error lines are marked in the line-number gutter, clicking a diagnostic jumps to the line; copy the fix script, download the report, restore recent checks |
| **Two-device compare** | Two devices cannot reach each other | Paste two configurations and compare VLANs/trunk allow-lists, gateway subnets, cross-device IPs, OSPF router-ids, BGP peering, and VRRP groups, summarized by category (two example switches are prefilled) |
| **Lab intent** | Verify the lab objectives are actually met | Paste a configuration plus one requirement per line (e.g. `vlan 10`, `gateway 10 192.168.10.1/24`, `trunk-allow 10 20`, `access <interface> vlan 10`) and see exactly what is missing, with an achievement percentage, per-category progress, and an unmet list |
| **Rule library** | Learn what common mistakes look like | Searchable, category-filterable cards for every check family, each with a wrong example and the correct form; load a wrong example into the checker with one click to see how it is reported |
| **Lab scenarios** | No configuration yet, want to practice | Six common labs — VLAN interconnection, router-on-a-stick, OSPF neighbors, DHCP relay, ACL access control, NAT Internet access — with reference configurations ready to load (sources in [`examples/`](examples/README.md)) |
| **Troubleshooting** | Ping fails and you have no lead | An interactive ping-failure checklist (tick items to advance) plus 30+ common VRP commands (searchable, click to copy) |

## Quick start

### Option 1: Web UI (zero install, try this first)

Open [`web/index.html`](web/index.html) from the repository in a browser — just double-click the file. No network connection and no installation required. A capsule navigation bar switches between the six sections; on phones the layout stacks vertically and the navigation scrolls horizontally.

The checking logic is not a second JavaScript implementation: `cmd/web` exposes the MoonBit core functions to the browser, and the compiled output is `web/doctor.js` — the exact same MoonBit core as the CLI. All computation happens locally in the browser.

### Option 2: Command line / library

You need the [MoonBit toolchain](https://www.moonbitlang.com) (the `moon` command, `moonc` version 1.0.0-rc3 or later). On Linux / macOS:

```bash
curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash
export PATH="$HOME/.moon/bin:$PATH"
moon version --all   # confirm moonc >= v1.0.0-rc3
```

For Windows, see the [MoonBit download page](https://www.moonbitlang.com/download).

The package is published on [mooncakes.io](https://mooncakes.io/docs/pharaoh20071001/vrp-lab-doctor); add it to your own MoonBit project as a library:

```bash
moon add pharaoh20071001/vrp-lab-doctor
```

Or clone the repository and run the CLI and examples directly:

```bash
git clone https://github.com/pharaoh20071001/vrp-lab-doctor.git
cd vrp-lab-doctor
```

```bash
# Built-in demo: a configuration with common pitfalls planted in it, plus its report
moon run cmd/demo

# CLI checks (exit codes: 0 = no errors, 1 = errors found, 2 = bad arguments)
moon run cmd/cli -- --demo
moon run cmd/cli -- --file examples/correct.cfg   # check a configuration file
moon run cmd/cli -- --file=examples/correct.cfg   # same, equals-sign form
moon run cmd/cli -- examples/correct.cfg          # same, bare .cfg path
cat examples/correct.cfg | moon run cmd/cli -- -        # read from standard input
cat examples/correct.cfg | moon run cmd/cli -- --stdin  # same
moon run cmd/cli -- --color "vlan batch 10"
moon run cmd/cli -- --json --file examples/correct.cfg  # JSON diagnostics; combines with --file/--stdin
moon run cmd/cli -- --help
moon run cmd/cli -- --version

# Run the tests
moon test
```

> The CLI accepts exactly one configuration source: `--file <path>` (or `--file=<path>`, or a bare `.cfg` path) reads a file, `-` / `--stdin` reads standard input (pipes), or the configuration text can be passed as an argument. `--file`/`--stdin` combine with `--json`/`--color`. As a library, read the file into a `String` and call the API below.

### Prebuilt CLI binary

Release packages provide a native Linux x86-64 binary (`vrp-lab-doctor`); unpack and run `./vrp-lab-doctor --file your.cfg` or pipe a configuration via `--stdin`. On other platforms, build from source:

```bash
moon build --target native --release cmd/cli
# binary: _build/native/release/build/cmd/cli/cli.exe
```

### Library usage

```moonbit
let text = "...paste your VRP configuration..."
println(@doctor.report(text))              // human-readable report (Chinese)
println(@doctor.report_json(text))         // JSON diagnostics, for editors/scripts
let diags = @doctor.check_config(text)     // structured diagnostics (line/severity/message/fix)
println(@doctor.topology_report(a, b))     // two-device topology comparison
println(@doctor.intent_report(text, intent_text)) // lab-intent comparison
```

A runnable minimal example lives in [README.mbt.md](README.mbt.md): its code blocks are executed by `moon test` as documentation tests, so the examples cannot silently drift from the API.

Main entry points:

| Capability | Entry point |
| --- | --- |
| Single-device check | `check_config` / `report` |
| JSON diagnostics | `report_json` / `topology_json` / `intent_json` |
| Colored terminal report | `report_colored` |
| Exit code | `exit_code_of` |
| Two-device topology comparison | `check_topology` / `topology_summary` / `topology_report` |
| Link-end comparison | `check_link_pair` |
| Lab-intent comparison | `parse_intent` + `check_intent` / `intent_score` / `intent_report` |
| CLI | `moon run cmd/cli` (`--demo` / `--file` / `--stdin` / `--json` / `--color` / `--help` / `--version`) |
| Built-in examples | `moon run cmd/demo`, [`examples/`](examples/README.md) |

## Example report

The input is [`examples/typical-errors.cfg`](examples/typical-errors.cfg) (VLAN 30 used before being created, a trunk that allows nothing through, Vlanif left shut down, two gateways in the same subnet, a wrong OSPF network statement, a static-route next hop outside every connected subnet). Excerpt below; the full report is in [`examples/expected-report.md`](examples/expected-report.md). Messages are shown as produced (Chinese):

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

When nothing is wrong, the report says so explicitly and points at what the tool cannot see: the peer device's configuration, PC IP/gateway/mask settings, cabling, and physical interface state (`display interface brief`).

## Check families

Single-device checking covers 38 families, grouped below as in the web UI's rule library. Each family contains several concrete rules, at two severities: **error** (very likely to break connectivity or make a setting ineffective) and **warning** (worth double-checking, not necessarily wrong).

| Group | Family | What it checks |
| --- | --- | --- |
| Layer 2 | VLAN used before creation | VLANs referenced by `port default vlan` / `port trunk allow-pass vlan` / `port trunk pvid vlan` / `interface VlanifN` that were never created with `vlan batch` / `vlan N` (VLAN 1 exists by default and is not flagged) [error] |
| Layer 2 | Interface left shut down | An interface with an IP or VLAN configured is still `shutdown` [error] |
| Layer 2 | Trunk allows nothing | A trunk interface has no `allow-pass` at all, or only the default VLAN 1 [warning] |
| Layer 2 | Eth-Trunk members & descriptions | Aggregation with a single member, nonexistent member ports, member ports wrongly given IPs; descriptions equal to the interface name/too short, or duplicated across interfaces [warning] |
| Layer 2 | STP root-bridge priority | Root priority not a multiple of 4096 (0–61440), port priority not a multiple of 16 (0–240) [error] |
| Layer 2 | Sub-interface dot1q termination | Sub-interface with an IP but no `dot1q termination vid` [error]; duplicate vid on the same parent or vid outside 1–4094 [error]; vid differing from the sub-interface number, missing `arp broadcast enable` [warning] |
| Layer 3 & gateways | Duplicate IP on one device | Two interfaces configured with the same IP [error] |
| Layer 3 & gateways | Gateway / subnet problems | Malformed IP or mask; IP is the network/broadcast address (/31 and /32 exempt); overlapping subnets between two Layer-3 interfaces on one device [error] |
| Layer 3 & gateways | VRRP virtual IP | Virtual IP outside the interface subnet, equal to the real IP, or malformed [error]; priority outside 1–254 (255 is reserved for the address owner) [error] |
| Layer 3 & gateways | MTU / MSS sanity | `mtu` outside 68–9600 [error]; MTU below 576, `tcp adjust-mss` greater than MTU−40 [warning] |
| Routing | OSPF network / area | A `network` statement (by wildcard mask) covering no interface IP [error]; one process advertising multiple areas, interface `ospf enable` area disagreeing with the network statement [warning] |
| Routing | Static-route next hop | Next hop in none of the device's connected subnets [error]; destination overlapping a connected subnet so the route never takes effect [warning] |
| Routing | BGP peers | `peer` without the remote AS number [error]; eBGP peer outside connected subnets with no `ebgp-max-hop` / `connect-interface` [error]; `network` statement with no matching connected/static route [warning] |
| Routing | Route-policy references | `import-route` / `peer ... route-policy` referencing an undefined route-policy; `filter-policy` / `if-match ip-prefix` referencing an undefined ip-prefix [error]; route-policy with no nodes, ip-prefix defined but never referenced [warning] |
| Services & security | Undefined ACL reference | `traffic-filter` referencing an ACL never defined with `acl number/name` [error] |
| Services & security | DHCP address pools | `dhcp select global` with no `ip pool`, `gateway-list` gateway outside the pool subnet [error]; missing `dhcp enable`, pool subnet disagreeing with the Vlanif subnet [warning] |
| Services & security | DHCP relay | `dhcp select relay` with no `dhcp relay server-ip` [error]; illegal/broadcast/multicast server-ip [error]; server-ip inside the interface's own subnet, server-ip configured but relay not enabled [warning] |
| Services & security | NAT reference integrity | `nat address-group` start address greater than end address [error]; `nat outbound` referencing an undefined ACL / address-group [error]; address pool containing one of the device's own interface IPs [warning] |
| Services & security | Management-plane security | Default SNMP community, plaintext Telnet login [warning]; VTY with no authentication, VTY using AAA but no `local-user` created [error]. Non-default passwords are never stored or shown in reports |
| Services & security | DHCP snooping & port security | Interface `dhcp snooping enable` while globally disabled [error]; globally enabled but no interface configured as `dhcp snooping trust`, so legitimate DHCP replies get dropped [warning]; `port-security max-mac-num` below 1 [error]; max-mac-num/sticky configured without `port-security enable` [warning] |
| Services & security | SSH login completeness | VTY `protocol inbound ssh` without `stelnet server enable` [error]; SSH service on but no `ssh user`, no RSA key pair generated, or an ssh user created while the service is off [warning] |
| Layer 2 | link-type contradictions | Access port configured with `port trunk allow-pass` / `port trunk pvid`, trunk port with `port default vlan` — commands that do not take effect for that port mode [error] (hybrid is legal; no link-type written means no guessing) |
| Routing | OSPF router-id | OSPF process without a `router-id` [warning]; malformed router-id, 0.0.0.0, multicast/broadcast address [error] |
| Services & security | Inverted ACL wildcard mask | ACL rule wildcard written as a normal mask (e.g. `255.255.255.0` instead of `0.0.0.255`), completely changing the matched address range [error] |
| Services & security | DHCP exclusion range | `excluded-ip-address` start/end reversed or outside the pool subnet, so the exclusion does not work and the gateway itself may be handed out [error] |
| Layer 2 | Trunk PVID not allowed | The `port trunk pvid vlan` VLAN is not in the `allow-pass` list, so untagged frames are dropped at the trunk [error] (not repeated when the PVID is default VLAN 1, `allow-pass all` is used, or there is no allow-pass at all) |
| Layer 2 | Layer-2/Layer-3 port-mode conflicts | Access/trunk/hybrid Layer-2 port given an `ip address` directly [error]; `undo portswitch` Layer-3 port given Layer-2 commands such as `port default vlan` / `allow-pass` / `pvid` [error] (no link-type written means no guessing) |
| Layer 3 & gateways | Vlanif with no member ports | Vlanif has an IP but no access port joins, trunk port allows, or hybrid port carries that VLAN anywhere in the configuration, so the Vlanif stays down [warning] (not flagged for fragments with no Layer-2 ports at all) |
| Layer 2 | VLAN id out of range / reversed range | VLAN id outside 1–4094 (`vlan batch 5000`, `port default vlan 4095`) [error]; reversed range (`vlan batch 20 to 10`) [error] |
| Layer 2 | Eth-Trunk member consistency | Member ports (and the Eth-Trunk itself) explicitly configured with different `port link-type` values [error]; all member ports `shutdown`, so the aggregate is effectively down [warning] |
| Routing | OSPF interface parameters | `ospf dr-priority` outside 0–255, `ospf cost` zero or outside 1–65535 [error]; `ospf timer dead` less than or equal to `hello`, or zero, making neighbors flap [error] (a single timer is not compared against defaults) |
| Routing | RIP network statements | A `network` statement whose classful network contains no interface IP [error]; illegal/multicast advertised address [error]; RIP process with neither `network` nor interface `rip enable` [warning] |
| Routing | GRE tunnel completeness | Tunnel interface missing `source` or `destination` [error]; `destination` set to one of the device's own IPs or malformed [error]; `source` not a local address / nonexistent interface [warning] |
| Layer 3 & gateways | VRRP group / virtual-IP duplication | `vrid` outside 1–255 [error]; two VRRP groups sharing one virtual IP [error]; `track interface` pointing at a nonexistent interface [warning] |
| Routing | BGP peer references / local address | `peer` address set to one of the device's own interface IPs [error]; `connect-interface` / `update-source` naming a nonexistent interface [error]; `as-number` set to 0 [error] |
| Services & security | ACL rule shadowing | Rules after a match-all `permit/deny ip source any destination any` with the opposite action can never be reached [warning] (same-action redundancy, and mixed numbered/unnumbered rules, are not guessed at) |
| Services & security | NAT server port mapping | `nat server` global/inside port outside 1–65535, malformed inside address [error]; inside address outside connected subnets with no static route pointing to it [warning] |
| Layer 2 | STP mode / edge-port conflicts | Explicit `stp mode stp/rstp` combined with `stp instance` (instances only take effect in MSTP) [error]; trunk port configured with `stp edged-port enable` [warning] (no mode written means default MSTP, so `instance` is not flagged) |

Beyond single-device checking there are three cross-configuration comparisons: whole-device comparison of two devices, link-end comparison, and lab-intent comparison (see [Highlights](#highlights)).

Common configuration forms the parser understands include `vlan batch 10 20`, `vlan batch 10 to 20`, `vlan 10`, `interface X` view blocks, `port link-type access/trunk`, `port default vlan N`, `port trunk allow-pass vlan ...` (including `all` and ranges), `port trunk pvid vlan N`, all three mask spellings (`ip address A.B.C.D 255.255.255.0` / `ip address A.B.C.D 24` / `ip address A.B.C.D/24`), `shutdown` / `undo shutdown`, and `interface VlanifN`. Unrecognized lines are skipped, never fatal.

## Architecture

```text
                     ┌─▶ Web UI web/index.html (MoonBit compiled to JS, opens offline)
MoonBit core ────────┤
(root *.mbt)         ├─▶ CLI cmd/cli (--demo / --file / --stdin / --json / --color / exit codes)
                     └─▶ Library API (report / report_json / check_config …)
```

Core sources are split by responsibility within one package: `types.mbt` (diagnostic and parse-result types), `util.mbt` (string/IP helpers), `parse.mbt` (fault-tolerant VRP configuration parser), `checks.mbt` (the 38 single-device check families), `topology.mbt` (two-device topology and link-end comparison), `intent.mbt` (lab-intent comparison), `report.mbt` (human/colored/JSON reports and CLI helpers); `doctor_test.mbt` holds the 166 tests. Entry points live in `cmd/cli`, `cmd/demo`, and `cmd/web`.

Internal pipeline:

```text
config text ──▶ parse_config (fault-tolerant, keeps line numbers, skips unknown lines)
                  │
                  ├─▶ check_config        38 single-device check families
                  ├─▶ check_topology      two-device comparison
                  ├─▶ check_link_pair     link-end comparison
                  └─▶ check_intent        lab-intent comparison
                  │
                  ▼
        Array[Diagnostic] (line / severity / explanation / fix command)
                  │
                  ├─▶ report / report_colored   human-readable report
                  ├─▶ report_json               machine-readable JSON
                  └─▶ exit_code_of              script exit code
```

The web UI and the CLI share one MoonBit core, so the rules cannot drift apart; after changing a rule, rebuild the web core and refresh `web/doctor.js` (see [CONTRIBUTING.md](CONTRIBUTING.md)).

## Limitations

- This is **static text checking**, not device simulation: it cannot see the peer device, PC IP/gateway settings, cabling, or physical interface state. If the report is all green and ping still fails, keep going through the items the report lists.
- Only configuration forms common in labs are covered; unrecognized commands are skipped rather than flagged, so "not reported" does not mean "guaranteed correct".
- The target is student lab troubleshooting; it does not replace enterprise configuration auditing or formal network verification tools.

## Tests

All 166 tests pass. They cover positive and negative cases for every check family, multi-device comparison, intent comparison and achievement scoring, CLI helpers, and robustness against malformed input: empty input, comments only, BOM/CR line endings, comment lines inside interface blocks, unclosed quotes, control characters, overlong numbers (saturating instead of overflowing negative), repeatedly filled VLAN ranges, 20,000-character lines, 3,000 blank lines, 2,000 interfaces, and fixed-seed deterministic fuzzing — 1,000 mutations of seed configurations (replace/insert/delete/truncate, including garbage and control characters) plus 1,000 structured-garbage configurations, asserting no crashes, diagnostic line numbers in bounds, and byte-identical results across repeated runs of the same input.

Measured performance (web core `web/doctor.js` under Node on the development machine, median of repeated runs after warm-up, configurations of 4 lines per interface with distinct subnets): single-device check of 5,004 lines / 1,250 interfaces ≈ 0.1 s; 20,004 lines / 5,000 interfaces ≈ 0.3–0.6 s; two-device comparison of two 5,004-line configurations ≈ 0.1 s and of two 20,004-line configurations ≈ 0.5 s; intent comparison on 5,004 lines ≈ 0.02–0.07 s. Duplicate-IP, subnet-overlap, and cross-device pairing checks use sort/binary-search scans, diagnostics are merge-sorted, and quadratic loops over interfaces have been eliminated. Continuous integration is enabled: the GitHub Actions workflow [`.github/workflows/ci.yml`](.github/workflows/ci.yml) installs the MoonBit toolchain on every push / pull request and runs `moon check` (type checking), `moon build`, and `moon test` (166 tests) across Linux, macOS, and Windows; status is on the CI badge above and the repository [Actions](https://github.com/pharaoh20071001/vrp-lab-doctor/actions) page.

## Roadmap

- **Near term**: lab-manual intent template library (one-click checks for common topologies); teacher grading mode (batch configuration score sheets); more protocol checks (IS-IS, basic MPLS)
- **Long term**: read eNSP topology files to infer link relationships automatically

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for running tests, adding a check family, and commit conventions; [examples/README.md](examples/README.md) indexes the example configurations; [CHANGELOG.md](CHANGELOG.md) records version changes.

## AI-assisted development disclosure

This project is entered in the MoonBit online open-source hackathon (2026–2027). The topic comes from a real pain point the entrant hit repeatedly during Huawei certification training and networking labs; code, tests, and documentation were generated with AI assistance, while the entrant sets the direction, reviews the results, and validates them in actual lab classes. Check rules follow the principle of "downgrade to a warning rather than flag a correct configuration".

## License

Project code is released under the [MIT License](LICENSE).

The bundled `web/doctor.js` is generated by the MoonBit compiler and contains MoonBit core library code; MoonBit core is distributed under the Apache License 2.0 (Copyright 2025 International Digital Economy Academy). The license text is in [LICENSES/Apache-2.0.txt](LICENSES/Apache-2.0.txt), the attribution notice is in the root [NOTICE](NOTICE), and `web/doctor.js` carries the notice in its file header. Rebuild the web core with `scripts/build-web.sh`, which re-applies the license header automatically.
