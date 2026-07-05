# 詞彙表(Glossary)

Claude Code 訓練課程的詞彙表。可以在 Lab 過程中當作快速參考,也可以當作
一份「讀完會在往後每次 session 都用得上」的概念清單。

## 決策階梯(The decision ladder)

這份詞彙表的骨幹,是一個層層遞進的問題:*這份工作該變成哪一種產物(artifact)?*

> 如果這件事只做一次,一個 prompt 就夠了。如果同樣的事情會重複發生,那你需要
> 的是一個 skill。如果這個工作流程需要在不同人、不同專案、不同工具、不同環境
> 之間流通,那你需要的是一個 plugin。如果 agent 需要即時存取另一個系統,那就
> 是 MCP server 的工作。如果某個步驟必須是確定性的、不能交給模型自由發揮,那
> 就該用 hook 或 script。
>
> —— 改寫自 Nate B. Jones,《Codex plugins matter because the bottleneck moved》(2026 年 5 月)

這個階梯在 Codex 和 Claude Code 上是一樣的,差別只在檔案路徑。這份詞彙表
統一使用 Claude Code 的路徑。

---

## A

### AGENTS.md
一個跨工具的慣例檔案,由 Codex 及其他 agentic 工具使用。**Claude
Code 本身不會原生讀取它**([issue #6235](https://github.com/anthropics/claude-code/issues/6235))。
橋接的做法是在 `CLAUDE.md` 裡用 `@AGENTS.md` 把它匯入進來,讓兩種工具
共用同一份單一事實來源。*參見:CLAUDE.md。*

### Agent Teams(研究預覽版)
多個自訂 subagent 針對同一份共享任務清單平行執行,並由主導 agent(lead
agent)彙整結果摘要。用環境變數 `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`
啟用;啟用後,每個 session 都會有一個隱含的 team,隊友透過 Agent 工具
的 `name` 參數直接產生(舊版的 `TeamCreate`/`TeamDelete` 工具已移除)。
最適合處理彼此獨立的關注面(例如一次同時做「檢查測試/檢查安全性/更新
文件」)。*參見:Subagent、Dynamic Workflows。*

### Dynamic Workflows
用腳本(script)驅動、從單一請求出發、協調數十到數百個背景 agent 的
編排方式,採用確定性的控制流程(迴圈、條件判斷、fan-out、pipeline),
而不是交由模型即興協調。用關鍵字 `ultracode`(原名 `workflow`)或直接
請 Claude「use a workflow」來啟用;用 `/workflows` 查看執行狀況。與
Agent Teams 的差別在於:Agent Teams 是由一個主導 agent 動態協調。
*參見:Agent Teams、Subagent。*

### Auto Mode
一種權限模式,用一個背景的安全性分類器,針對每個動作個別判斷是否需要
使用者核准,而不是每件事都要問、或每件事都直接放行。這是目前建議使用
的現代化安全閥。**取代**了 `--dangerously-skip-permissions`(這個參數
仍然可用,但已被歸類為舊版做法)。*參見:Plan Mode。*

## C

### CLAUDE.md
專案記憶的權威檔案。會自動載入到專案工作目錄下的每一個 session 中。
個人的全域指令放在 `~/.claude/CLAUDE.md`。用 `@檔案路徑` 語法可以匯入
其他檔案(例如 `AGENTS.md`)。*參見:AGENTS.md。*

### Custom command *(舊版做法)*
2.1 版之前的形式:一個放在 `.claude/commands/<name>.md`(個人版則是
`~/.claude/commands/<name>.md`)的純 Markdown 檔。**從 Claude Code 2.1
版起已併入 skills 機制。** 一個 `.claude/commands/deploy.md` 檔案和一個
`.claude/skills/deploy/SKILL.md` skill,兩者都會建立 `/deploy` 指令,
行為也相同。既有的 command 檔案仍可正常運作,但**新的工作建議直接用
skill**。如果 command 和 skill 同名,skill 優先。*參見:Skill。*

## H

### Hook
一個註冊在 Claude Code 事件上的生命週期處理器(handler),會在
`PreToolUse`、`PostToolUse`、`PostToolUseFailure`、`SessionEnd`、
`SessionStart`、`SubagentStart`、`TaskCreated` 等事件觸發。設定於
`.claude/settings.json`(專案)或 `~/.claude/settings.json`(個人),
或是放在 plugin 裡的 `hooks/hooks.json`。Hook 的*類型*包含 `command`、
`http`、`mcp_tool`、`prompt`、`agent`。**當某個步驟必須是確定性的、
不能信任模型自由發揮時,就該用 hook。** *參見:Script。*

## M

### Manifest *(plugin)*
用來標識一個 plugin 的檔案:`<plugin-root>/.claude-plugin/plugin.json`。
**必填欄位:** `name`(同時也會變成 skill 的命名空間前綴)。**建議欄位:**
`description`、`version`、`author`。元件目錄(`skills/`、`agents/`、
`hooks/`、`commands/`)會在 plugin 根目錄下自動被發現——**不需要**在
manifest 裡另外列出。*參見:Plugin。*

### Marketplace *(plugin)*
一份目錄,告訴 Claude Code 哪裡可以找到可安裝的 plugin。公開的
marketplace(Anthropic 官方的、社群的)以及私人/團隊專屬的 marketplace
都支援。如果只是本機開發,其實根本不需要 marketplace——直接用
`claude --plugin-dir <path>` 就能載入 plugin。*參見:Plugin。*

### MCP server *(Model Context Protocol)*
一個獨立的行程(process),讓 agent 能**即時存取第三方系統或工具**——
例如 Linear、Slack、Postgres、Playwright、GitHub,或你自己內部的
API。設定於 `.mcp.json`(專案根目錄)、`.claude/settings.json`,或
`~/.claude/settings.json`。可以用 `/mcp` 互動管理。**當 agent 需要讀取
或操作一個非本機檔案的系統時,就該用 MCP server。** *參見:Plugin
(可以把 MCP 設定一起打包進去)。*

## O

### Output style
一種指令,用來改變 Claude *呈現*回應的方式,但不會改變它能做什麼。
內建的有:**Default**、**Explanatory**、**Learning**。自訂的 output
style 放在 `~/.claude/output-styles/<name>.md`(個人)、
`.claude/output-styles/`(專案),或是 plugin 裡的 `output-styles/`
目錄。透過 `/config` → **Output style** 切換(舊版單獨的
`/output-style` 指令已經移除),或直接編輯
`.claude/settings.local.json` 裡的 `outputStyle` 欄位。**變更會在下一次
session 開始時生效**——因為 system prompt 是在 session 開始時就固定
下來的,這樣才能維持 prompt cache 的效益。

## P

### Plan Mode
一種把「提案」和「執行」分開的模式。Claude 會先產出一份結構化的計畫;
在你核准或修改之前,不會執行任何動作。用 `/plan` 或連按兩次
`Shift+Tab` 啟動(按一次是 auto-accept,按兩次才是 Plan Mode)。
**當「先看過計畫」會改變你接下來的做法時,就該用這個模式。** 如果是
你已經想清楚的單一檔案修改,可以略過。*參見:Auto Mode。*

### Plugin
一個把一個或多個 skill(也可以選擇性包含 agent、hook、MCP 設定、LSP
server、monitor)打包起來以便發佈的套件。Plugin 本質上是**打包
(packaging)**——真正做事的還是 skill。實務上,**大多數 plugin 是同一
位作者發佈的一整套一致主題的內容**:`document-skills` 就一次打包了約
16 個 skill(xlsx、pdf、docx、pptx……);`autoresearch` 則打包了約 10
個。也存在只包一個 skill 的 plugin,通常是因為發佈管道(例如官方
marketplace)要求一定要用 plugin 的形式包裝。Plugin 裡的 skill **一律
會加上命名空間**:一個叫 `my-tools` 的 plugin 裡有個 `hello` skill,
呼叫時就是 `/my-tools:hello`。可以用 `claude --plugin-dir <path>` 在
本機測試;用 `/reload-skills` 重新載入編輯後的內容。*參見:Manifest、
Marketplace、Skill。*

### Prompt
只做一次的工作。用清楚、具體的白話文字對 agent 提出請求。當工作流程
是一次性、不值得特地包裝時,這就是最合適的產物形式。*參見:Skill
(當這個 prompt 開始變得重複出現時)。*

## S

### Script
一個可以執行的檔案(shell、Python,或任何可執行的東西)。skill 或
hook 可以透過 Bash 呼叫一個 script;但 script 本身**不是** Claude
Code 的原生元件——它沒有生命週期整合機制。想要*實作*一個確定性的
步驟時用 script;想讓這個步驟在某個 Claude Code 事件發生時自動觸發,
就用 hook。*參見:Hook。*

### Skill
一套可重複使用的操作程序,教 Claude 如何完成一件特定的工作。**它不是
存起來的 prompt**——一個 skill 會編碼進判斷力:該套用什麼標準、該避免
什麼錯誤、什麼樣的輸出才算「完成」。放在 `.claude/skills/<name>/SKILL.md`
(專案)、`~/.claude/skills/<name>/SKILL.md`(個人),或是放在 plugin
裡。Frontmatter 裡的 `description` 是**觸發依據**:當對話內容跟這段
描述相符時,Claude 就會自動載入這個 skill。其他常用的 frontmatter
欄位還有:`allowed-tools`、`paths`、`context: fork`、
`disable-model-invocation`、`user-invocable`、`model`、`effort`。
**你會用到的大多數可安裝能力,都是單一 skill 的形式。** 編輯後會
自動熱重載。*參見:Plugin(當一個或多個 skill 需要被分享出去時)。*

### Subagent
一個為了專注處理某項任務而產生的獨立 Claude context,擁有自己的工具
權限,也可以選擇性地使用自己的模型。內建類型有:**Explore**(唯讀
搜尋)、**Plan**(供 Plan Mode 使用)、**general-purpose**。自訂的
subagent 放在 `.claude/agents/<name>.md`(專案)或
`~/.claude/agents/<name>.md`(個人)。用來保護主對話的 context
window,避免被雜訊淹沒。*參見:Agent Teams。*

### Surface
存取 Claude Code 的方式。截至 2026 年為止有:**終端機 CLI**、
**桌面應用程式的 *Code* 分頁**、**網頁版**(`claude.ai/code`)、
**VS Code 擴充套件**、**JetBrains 外掛**(beta)、**iOS App**、
**Slack**、**Chrome 擴充套件**、**GitHub Actions**、**GitLab
CI/CD**。本機的各種 surface 會共用設定、`CLAUDE.md`、MCP server、
skill 與 hook;網頁版 session 則只會繼承已提交進 repo 的設定。
切換指令:`/desktop`(終端機 → 桌面版,macOS/Windows)、
`/teleport`(網頁版 → 終端機)、`/remote-control`(終端機 → 網頁版)。

---

## 對照表:什麼需求該用什麼產物

| 需求 | 產物 | 存放位置 |
|---|---|---|
| 一次性的請求 | Prompt | 對話當中 |
| 重複的操作程序(個人) | Skill | `.claude/skills/<name>/SKILL.md` |
| 重複的操作程序(團隊) | Skill(放進 repo) | 提交進 `.claude/skills/` |
| 要發佈的一整套一致內容 | Plugin | `<plugin>/.claude-plugin/plugin.json` |
| 即時存取某個系統 | MCP server | `.mcp.json`(或放在 plugin 裡) |
| 針對 Claude 事件的確定性檢查 | Hook | `settings.json`(或 plugin 的 `hooks/hooks.json`) |
| 可重複使用的可執行檔 | Script | `$PATH` 上任何位置;由 skill 或 hook 呼叫 |
| 動作前先提出多步驟提案 | Plan Mode | `/plan` 或按兩次 `Shift+Tab` |
| 更安全地減少權限詢問次數 | Auto Mode | `/auto` 或設定 |
| 每個 session 都會載入的專案記憶 | CLAUDE.md | 專案根目錄 |
| 跨工具的記憶(Codex 等) | AGENTS.md(從 CLAUDE.md 匯入) | 專案根目錄 |

---

*最後更新:2026-06-26。若有任何內容可能已經變動,請對照
[Anthropic 官方文件](https://code.claude.com/docs/) 重新確認。*
