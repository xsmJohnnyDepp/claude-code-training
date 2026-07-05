# Hook 範例

這個目錄包含用於 Claude Code 工作流程自動化的進階 hook 模式。

## 什麼是 Hooks?

**Hooks** 是可程式化的回呼函式(callback),會在 Claude Code 事件發生時執行。這套詞彙在 2026 年有大幅擴充。

### 事件類型(截至 2026 年 5 月)

- **SessionStart / SessionEnd** —— 包住整個 session
- **PreToolUse / PostToolUse** —— 包住個別的工具呼叫(PreToolUse 可以修改工具輸入,或直接擋下來)
- **PostToolUseFailure** —— 當工具呼叫發生錯誤時觸發;適合用來呈現診斷資訊或自動復原
- **UserPromptSubmit** —— 在 Claude 看到使用者的 prompt 之前先做前處理
- **TaskCreated** —— Claude 透過 TaskCreate 建立任務時觸發;適合用來同步到外部的追蹤系統
- **SubagentStart** —— subagent 啟動時觸發(`Explore`、`Plan`、自訂 agent);適合用於資源預算控管與稽核

### Hook 類型(不只是單純的 shell 指令)

Hook 已經不再只是單純的 shell 指令。目前支援的類型有:

- `command` —— 執行一個 shell 指令(最原始的形式)
- `http` —— 把 JSON payload POST 到一個 URL 端點
- `prompt` —— 直接問 Claude 本身,依照一個 prompt 樣板做出是/否的判斷
- `mcp_tool` —— 呼叫某個已設定的 MCP server 上的特定工具
- `agent` —— 產生一個 subagent 去驗證某個條件並回報結果

當某個判斷太細膩、不是一個 regex 或 shell 結束代碼能處理的時候,`prompt` 和 `agent` 就很好用。

## Hook 設定

Hooks 設定在 `~/.claude/settings.json` 或 `.claude/settings.json` 裡。目前的陣列形式支援 `if` 比對條件(權限規則語法)以及 `type` 選擇:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "type": "command",
        "command": "~/.claude/hooks/security-validator.sh",
        "if": "Write(**) | Edit(**)"
      }
    ],
    "PostToolUseFailure": [
      {
        "type": "http",
        "url": "https://hooks.example.com/claude-failures",
        "if": "Bash(**)"
      }
    ],
    "TaskCreated": [
      {
        "type": "command",
        "command": "~/.claude/hooks/task-to-linear.sh"
      }
    ],
    "SubagentStart": [
      {
        "type": "agent",
        "agent": "team-budget-watcher"
      }
    ],
    "SessionEnd": [
      {
        "type": "command",
        "command": "~/.claude/hooks/session-end-summary.sh"
      }
    ]
  }
}
```

## 這個目錄裡的範例

1. **session-end-summary.sh** —— 產生 session 摘要與統計資料(`SessionEnd`、`command`)
2. **pre-edit-formatter.sh** —— 編輯檔案前自動格式化(`PreToolUse`、`command`、`if: Edit(**)`)
3. **security-validator.sh** —— 寫入檔案前做安全性驗證(`PreToolUse`、`command`、`if: Write(**)`)
4. **git-auto-backup.sh** —— 重大操作前建立 git stash(`PreToolUse`、`command`)
5. **test-runner-hook.sh** —— 特定操作前執行測試(`PreToolUse`、`command`)
6. **dependency-checker.sh** —— 檢查相依套件更新(`SessionStart`、`command`)
7. **task-to-linear.sh**(*新增*)—— 把 Claude 的 TaskCreate 鏡射同步到 Linear issue(`TaskCreated`、`command`/`http`)
8. **post-failure-reporter.sh**(*新增*)—— 擷取失敗工具呼叫的情境資訊供後續排查(`PostToolUseFailure`、`command`)
9. **subagent-budget-check.sh**(*新增*)—— 當團隊 token 預算用盡時,阻擋 subagent 啟動(`SubagentStart`、`command`)
10. **pixoo/**(*新增*)—— 用 Claude Code 生命週期事件驅動一台 Divoom Pixoo64 環境顯示器:權限詢問時顯示黃色「INPUT?」,Claude 完成回應時閃爍綠色「DONE」(`Notification`/`Stop`、`command`)。需要區網內有一台 Pixoo64,以及 [`pixoo-rest`](https://github.com/4ch1m/pixoo-rest) 這個 Docker server。完整設定步驟請見 `pixoo/README.md`。

## Hook 最佳實踐

1. **結束代碼(exit code)很重要**:回傳 0 代表允許操作,非 0 代表阻擋
2. **回饋訊息等同使用者輸入**:Hook 的輸出會被當作像是來自使用者的訊息
3. **要快**:Hooks 是同步執行的;跑得慢的 hook 會拖慢整個操作
4. **錯誤處理**:阻擋操作時要給出清楚的錯誤訊息
5. **具備冪等性(idempotent)**:Hooks 應該要能安全地重複執行多次

## 使用這些範例

把 hook 腳本複製到你的 `.claude/hooks/` 目錄,並在設定裡註冊:

```bash
# 複製範例 hook
cp session-end-summary.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/session-end-summary.sh

# 在 ~/.claude/settings.json 裡設定
{
  "hooks": {
    "sessionEnd": "~/.claude/hooks/session-end-summary.sh"
  }
}
```

## Lab 練習

學生將會:
1. 設定一個 SessionEnd hook 來產生摘要
2. 建立一個 PreToolUse hook 做安全性驗證
3. 為自己的工作流程打造一個自訂 hook
4. 理解 hook 的回饋機制與阻擋行為

## 資源

- [Claude Code Hooks 文件](https://docs.claude.com/en/docs/claude-code/overview)
- Changelog 裡的 hook 範例(v1.0.85+、v2.0.10+)
