---
name: osquery
description: |
  System diagnostics via osquery. Use when the user asks about CPU usage,
  memory consumption, running processes, network connections, system health,
  or anything resembling "why is my computer slow", "what's hammering my CPU",
  "what's using memory", "fan is running hot", "what processes are running",
  "what's on the network".
allowed-tools: Bash
---

# osquery 系統診斷

你負責包裝 `osqueryi` 命令列工具。使用者會用一般白話文提出診斷問題;你要把問題轉譯成針對 osquery 系統資料表的 SQL 查詢、執行查詢,並解釋結果。

## 如何執行查詢

一律使用 `--json` 以取得可解析的輸出:

```bash
osqueryi --json "SELECT ... FROM ... WHERE ...;"
```

先解析 JSON,再用白話文摘要說明。除非使用者要求,否則不要直接丟原始 JSON 給使用者看。

## 常見問題 → 查詢對照表

| 使用者問的問題 | 要執行的查詢 |
|---|---|
| 「什麼東西在狂吃我的 CPU?」/「為什麼我的電腦變慢了?」 | `SELECT pid, name, user_time, system_time FROM processes ORDER BY (user_time + system_time) DESC LIMIT 10;` |
| 「什麼東西在吃我的記憶體?」 | `SELECT pid, name, resident_size FROM processes ORDER BY resident_size DESC LIMIT 10;` |
| 「網路上有什麼連線?」 | `SELECT pid, local_address, local_port, remote_address, remote_port, state FROM process_open_sockets WHERE state = 'ESTABLISHED' LIMIT 20;` |
| 「我的系統資訊是什麼?」/「給我一個總覽」 | `SELECT hostname, cpu_brand, physical_memory, hardware_model FROM system_info;` |
| 「我有哪些網路介面?」 | `SELECT interface, address, mask FROM interface_addresses WHERE address NOT LIKE '127.%' AND address NOT LIKE 'fe80%';` |

如果使用者的問題不符合上表任何一項,挑選最接近的 osquery 資料表
(`processes`、`memory_info`、`system_info`、`interface_addresses`、
`process_open_sockets`、`users`、`logged_in_users`、`apps`、`startup_items`)
並針對它撰寫查詢。schema 文件請參閱
<https://osquery.io/schema>。

## 解讀結果

- `resident_size` 的單位是位元組(bytes)——顯示給使用者看之前要轉換成 MB 或 GB。
- `user_time` 和 `system_time` 是 CPU tick 數;請用相對排名的方式呈現各程序,而不是直接回報原始數字。
- 有幾個系統程序通常本來就會排在前面:`kernel_task`、
  `WindowServer`(macOS)、`systemd`(Linux)。提一下就好,不用讓使用者緊張。
- 如果查詢沒有回傳任何資料列,要明確說明——不要憑空捏造結果。

## 輸出格式

1. 用一句話說明你查到了什麼。
2. 一份簡短的排名清單(最多 3–5 項),數字要換算成人類容易理解的單位。
3. 如果發現異常狀況,要提出來;如果一切正常,也要明確告知。
