---
theme: seriph
background: https://images.unsplash.com/photo-1555066931-4365d14bab8c?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80

addons:
  - slidev-component-progress
  - slidev-addon-qrcode

class: text-center
highlighter: shiki
lineNumbers: false
info: |
  ## Claude Code Training
  
  By Kenneth Kousen
  
  Learn more at [KouseniT](https://kousenit.com)
drawings:
  persist: false
transition: slide-left
title: "Claude Code Training"
mdc: true
slidev:
  slide-number: true
  controls: true
  progress: true
css: unocss
---

<style>
.slidev-page-num {
  display: block !important;
  opacity: 1 !important;
  visibility: visible !important;
  position: fixed !important;
  bottom: 1rem !important;
  right: 1rem !important;
  z-index: 100 !important;
  color: #666 !important;
  font-size: 0.875rem !important;
}
</style>

# Claude Code Training

<div class="pt-12">
  <span @click="$slidev.nav.next" class="px-2 py-1 rounded cursor-pointer" hover="bg-white bg-opacity-10">
    按空白鍵前往下一頁 <carbon:arrow-right class="inline"/>
  </span>
</div>

---

# 聯絡資訊

Ken Kousen  
Kousen IT, Inc.

- ken.kousen@kousenit.com
- http://www.kousenit.com
- http://kousenit.org (部落格)
- 社群媒體：
  - [@kenkousen](https://twitter.com/kenkousen) (twitter)
  - [@kenkousen@foojay.social](https://foojay.social/@kenkousen) (mastodon)
  - [@kousenit.com](https://bsky.app/profile/kousenit.com) (bluesky)
- *Tales from the jar side*（免費電子報）
  - https://kenkousen.substack.com
  - https://youtube.com/@talesfromthejarside

---

# 課程概覽

<v-clicks>

- **時長**：5 小時實作學習
- **形式**：講師帶領,搭配多個 Lab
- **實作 Lab**：Python、JavaScript、Java 的真實程式碼庫
- **先備知識**：命令列使用經驗、開發背景

</v-clicks>

---

# 涵蓋主題

<v-clicks>

- **基礎**：安裝、操作介面、CLI 基本操作、程式碼探索
- **核心技能**：測試、文件撰寫、git 操作
- **客製化**：CLAUDE.md、skills、hooks、output styles
- **擴充性**：Plugins、MCP 整合
- **進階**：Effort Levels、Plan Mode、Ultraplan、Subagents、Agent Teams、動態工作流程、SDKs

</v-clicks>

---

# 什麼是 Claude Code？

<v-clicks>

- 橫跨 **5 種主要操作介面**（CLI、VS Code、JetBrains、Desktop、Web）的 AI 開發工具,另外還有整合（Slack、Chrome、iOS、GitHub Actions、GitLab CI/CD）
- 具備情境感知的程式碼庫理解能力
- 自主、協作、以及**多代理（multi-agent）**模式
- 支援多種語言,具備 **LSP 程式碼智慧**
- 內建 git 操作
- **可擴充**：Skills、Plugins、MCP、Hooks

</v-clicks>

---
layout: image-right
image: https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80
backgroundSize: cover
---

# 五種操作介面

<v-clicks>

- **CLI（終端機）** — 功能最完整的主要介面
- **VS Code 擴充套件** — 行內差異比對、@-mentions、計畫審閱
- **JetBrains 外掛** — IntelliJ、PyCharm、WebStorm
- **Desktop App** — 原生 Mac/Windows 應用,含視覺化差異比對、排程、連接器
- **Web（claude.ai/code）** — 瀏覽器操作,不需要本機設定

本機介面共用：settings、CLAUDE.md、MCP servers、skills、hooks。Web session 只會繼承 repo 內已提交的設定,不會套用使用者層級的 `~/.claude` 設定。

</v-clicks>

---

# Claude Desktop App

<v-clicks>

- **三個分頁**：Chat（一般對話）、Cowork（背景代理）、Code（互動式寫程式）
- **視覺化差異比對**，含行內留言與「Review code」按鈕
- **即時應用程式預覽**，內嵌瀏覽器並自動驗證
- **排程任務** — 常駐、本機執行、重啟後仍保留
- **連接器** — GitHub、Slack、Linear、Notion、Google Calendar
- **Computer use**（研究預覽版）— Claude 可在 macOS/Windows 上操控畫面
- **平行 session**，自動用 git worktree 隔離

</v-clicks>

---

# Web 版 Claude Code

<v-clicks>

- **claude.ai/code** — 在 Anthropic 雲端基礎架構上執行任務
- **`--remote` 旗標**：從 CLI 啟動 web session：`claude --remote "Fix the auth bug"`
- **差異檢視畫面**：建立 PR 前逐檔審閱變更
- **自動修復 PR**：Claude 會自動回應 CI 失敗與審閱留言
  - **注意事項**：回覆會用你的帳號發佈——可能會觸發自動化流程（Atlantis、Actions）
- **`/teleport`**：把 web session 拉回本機終端機
- **設定方式**：連接 GitHub、安裝 Claude GitHub App、選擇環境
- 也可以從 **Claude iOS 與 Android app** 使用

</v-clicks>

---

# 整合功能與無介面（Headless）操作環境

<v-clicks>

- **Slack** — 在頻道與討論串中呼叫 Claude Code
- **Chrome 擴充套件** — 在瀏覽器中提供感知頁面內容的協助
- **iOS app** — 從手機讀取 session、派發任務、審閱差異
- **GitHub Actions** — 用 `anthropics/claude-code-action` 做 PR 審閱、自動修復、腳本化工作流程
- **GitLab CI/CD** — 官方 pipeline 整合
- **目前尚無**從 Desktop *Code* 分頁順暢交接回終端機的方式——請自行規劃

</v-clicks>

之後還會再遇到這些操作介面切換用的斜線指令：
- `/desktop`（別名 `/app`）— 終端機 → desktop *Code* 分頁 *(macOS / Windows)*
- `/teleport`（別名 `/tp`）— web → 終端機
- `/remote-control`（別名 `/rc`）— 讓終端機 session 可從 claude.ai 遠端操控

---

# Dispatch 與 Remote Control

<v-clicks>

### Dispatch
- 從**手機**把任務送到**Desktop app**
- Dispatch 會把開發任務導向 Code 分頁,其他任務導向 Cowork
- 完成或需要核准時會推播通知

### Remote Control
- 從手機或瀏覽器繼續**執行中的 CLI session**
- `claude --rc` 啟動時就開啟 Remote Control
- `/remote-control` 可在 session 進行中隨時開啟
- Session 仍在本機執行——web/手機只是一個操控視窗

</v-clicks>

---

# Ultraplan

<v-clicks>

- 針對複雜、橫跨整個程式碼庫的變更提供**雲端規劃**
- 啟動方式：`/ultraplan migrate the auth service from sessions to JWTs`
- 或在任何提示詞中加入「ultraplan」
- Claude 在雲端草擬計畫,**你可以同時繼續在本機工作**
- **瀏覽器審閱**：行內留言、表情符號反應、大綱導覽
- **執行選項**：在雲端執行（會建立 PR）或 teleport 回終端機

</v-clicks>

```
Terminal status indicators:
◇ ultraplan           — Claude is researching and drafting
◇ ultraplan needs your input  — Clarifying question
◆ ultraplan ready     — Plan ready to review in browser
```

---

# 什麼時候不該用 Claude Code

<v-clicks>

- **你已經知道怎麼改的單行修改** — 直接打字比下提示詞快
- **高度受監管的程式碼庫**，若還沒有企業方案 + 稽核紀錄機制
- **需要即時人類判斷的任務**（UX 文案決策、品牌語氣、法務審查）
- **有時間壓力的正式環境事故** — 要和真人搭配處理,不要單靠它獨立處理
- **學習新語言/框架時** — 先讓自己碰點阻力,學習效果才好
- **你沒辦法審閱 diff 的時候** — 不打算看的東西,就不要上線

</v-clicks>

真正該問的問題不是「Claude 能不能做這件事」,而是「上線的東西我看得懂嗎」。

---

# 訂閱方案

<v-clicks>

- **Pro** — $20/月 · 每 5 小時約 10-40 次提示詞 · Sonnet（目前預設模型）
- **Max 5x** — $100/月 · 每 5 小時約 50-200 次提示詞 · Sonnet 或 Opus
- **Max 20x** — $200/月 · 每 5 小時約 200-800 次提示詞 · Sonnet 或 Opus
- **Team** — 共用席位、集中計費、管理者控制
- **Enterprise** — SSO、稽核、自訂資料保留、Bedrock / Vertex / Foundry 路由
- Opus 的用量約為 Sonnet 的 5 倍；額度每 5 小時重置一次
- API 使用方式：透過 Console 預付額度；會自動建立一個「Claude Code」workspace 以便追蹤成本

</v-clicks>

📖 **完整說明**：[Using Claude Code with your Pro or Max plan](https://support.anthropic.com/en/articles/11145838-using-claude-code-with-your-pro-or-max-plan)

---

# 選擇模型

<v-clicks>

| 等級 | 適用時機 |
|---|---|
| **Opus**（最高階） | 架構決策、跨多檔案重構、困難除錯、代理協調 |
| **Sonnet**（預設日常主力） | 大部分寫程式、探索、文件產出 |
| **Haiku**（最快/最便宜） | 快速迭代、批次操作、hooks、分類器、低成本工具呼叫 |

- **對話中途切換**：`Alt+P` / `Option+P`，或 `/model`（按 `s` 只套用本次 session、按 `d` 設為新 session 的預設值）
- **啟動時指定 session 模型**：`claude --model opus`
- **Effort levels**（`/effort low\|medium\|high\|xhigh`）是獨立的維度——無論選哪個模型都能控制思考深度

</v-clicks>

執行 `/model` 可查看目前狀態——模型陣容經常更新（截稿當下最新的是 Opus 4.8 與 Fable 系列；目前的 Opus 預設是 **high** effort）。

經驗法則：先用 Sonnet。等 Sonnet 已經失敗過一次,再換 Opus,不要一開始就搶先用。

---

# 企業版供應商

<v-clicks>

三家提供第一級支援、適合需要自建基礎架構的企業使用：

- **AWS Bedrock** — `CLAUDE_CODE_USE_BEDROCK=1`
- **Google Vertex AI** — `CLAUDE_CODE_USE_VERTEX=1`
- **Microsoft Foundry** — `CLAUDE_CODE_USE_FOUNDRY=1`

</v-clicks>

<v-clicks>

⚠️ **注意——簡短的模型別名(`opus`、`sonnet`)在這三家供應商上,通常會對應到*上一代*模型,比最新版慢一個世代。**

如果需要最新模型,不要依賴別名——請釘選明確的版本 ID,並查詢你所用供應商的模型目錄取得正確字串：
```bash
ANTHROPIC_MODEL=claude-opus-4-8         # explicit version, not the bare "opus" alias
ANTHROPIC_MODEL=claude-sonnet-4-6       # explicit version, not the bare "sonnet" alias
```

驗證方式是透過雲端供應商的 IAM,而非 Anthropic API key。LLM gateway 模式：`ANTHROPIC_BASE_URL` + `CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1`。

</v-clicks>

---

# 安裝方式

<v-clicks>

- **建議做法**（macOS / Linux / WSL）：原生安裝程式,自動更新
  ```bash
  curl -fsSL https://claude.ai/install.sh | bash
  ```
- **Homebrew**（macOS）：`brew install --cask claude-code` *(需手動升級)*
- **WinGet**（Windows）：`winget install Anthropic.ClaudeCode` *(需手動升級)*
- **Linux 套件**：Debian / Fedora / RHEL / Alpine 分別用 `apt`、`dnf`、`apk`
- **進階做法（舊式）**：`npm install -g @anthropic-ai/claude-code`
- 驗證安裝：`claude --version`

</v-clicks>

`claude` 執行檔本身就是原生程式——npm 已不再是主要安裝途徑。

---

# 從零開始建立專案

<v-clicks>

- **從無到有**：空目錄 + 一個點子 = 可運作的應用程式
- **迭代式開發**：概念 → 基礎架構 → 功能強化
- **全端建立**：UI、邏輯、樣式、測試,一次 session 全部完成
- **實際案例**：我們的 `lyrics-trainer` 練習就是這樣起頭的

</v-clicks>

```bash
mkdir my-project && cd my-project && git init
claude
"Create a web app that displays song lyrics one line at a time
with Next, Previous, and Play buttons"
```

---

# 操作模式

<v-clicks>

- **命令模式**（預設）— 互動式對話
- **自動接受模式**（Shift+Tab）— 自主執行
- **Plan Mode**（`/plan` 或用 `Shift+Tab` 循環切換）— 執行前先審閱計畫
- **Auto Mode** — 安全分類器會消除權限提示（需自行選用啟用）
- **Effort levels**：`/effort low|medium|high|xhigh` 控制推理深度
- **切換模型**：`Alt+P` / `Option+P`，或 `/model`，可在對話中途切換模型

</v-clicks>

---
layout: image-right
image: https://images.unsplash.com/photo-1517077304055-6e89abbf09b0?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80
backgroundSize: cover
---

# 核心生產力功能

<div class="text-center mt-20">
  <h2 class="text-4xl font-bold text-white bg-black bg-opacity-60 px-6 py-3 rounded-lg">
    立刻提升生產力
  </h2>
  <p class="text-xl text-white bg-black bg-opacity-60 px-4 py-2 rounded mt-4">
    日常開發工作的核心功能
  </p>
</div>

---

# 程式碼探索

<v-clicks>

- 尋找檔案、函式、模式
- 理解系統架構
- 追蹤相依關係
- 辨識所用框架
- 用 `@path/to/file.java` 指定特定檔案

</v-clicks>

```bash
"Analyze the UserService class"
"Explain @src/main/java/com/example/UserController.java"
"How does @pom.xml configure Spring Boot?"
```

---

# 測試產生

<v-clicks>

- 建立單元測試
- 找出邊界案例
- 整合測試
- 設定 mock 物件

</v-clicks>

```bash
"Create unit tests for the UserService"
"Add tests for error scenarios"
```

---

# 重構、文件、除錯

<v-clicks>

### 重構
```bash
"Convert all callbacks in @src/api/ to async/await"
"Replace the manual JSON parsing with Jackson annotations"
```

### 文件
```bash
"Generate JavaDoc for every public method in UserService"
"Write a README.md from the current package.json scripts and folder layout"
```

### 除錯
```bash
"Here's the stack trace — trace it back to the root cause and propose a fix"
"@logs/2026-05-08.log shows three different errors. Group them by likely cause."
```

</v-clicks>

模式：點出*檔案或符號*、說明*想要的結果*,把步驟怎麼做交給 Claude 決定。

---
layout: image-right
image: https://images.unsplash.com/photo-1556075798-4825dfaaf498?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80
---

# Git 整合

<v-clicks>

- 產生 commit 訊息
- 分支管理
- 合併衝突解決
- 建立 pull request

</v-clicks>

```bash
"Commit these changes with an appropriate message"
"Create a pull request for this feature"
```

---

# 多工具工作流程

<v-clicks>

- **批次操作**：一次回應內呼叫多個工具
- **平行執行**：同時執行 git status + diff + log
- **效能最佳化**：減少來回溝通次數
- **複雜工作流程**：串接有相依關係的操作

</v-clicks>

```bash
# Parallel git operations
"Show me git status, recent commits, and current diff"

# Multi-file analysis
"Check all test files and their coverage simultaneously"
```

💡 **小技巧**：要求「平行處理（in parallel）」可以加快執行速度

---

---
layout: image-left
image: https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80
backgroundSize: cover
---

# 必備工作流程工具

<div class="text-center mt-20">
  <h2 class="text-4xl font-bold text-white bg-black bg-opacity-60 px-6 py-3 rounded-lg">
    打造專屬於你的使用體驗
  </h2>
  <p class="text-xl text-white bg-black bg-opacity-60 px-4 py-2 rounded mt-4">
    Session 管理與個人化設定
  </p>
</div>

---

# CLAUDE.md 檔案

<v-clicks>

- **專案記憶**：`./CLAUDE.md`（與團隊共用）
- **使用者記憶**：`~/.claude/CLAUDE.md`（個人偏好設定）
- **規則目錄**：`.claude/rules/` 用來整理歸類專案規則
- 會自動往上層目錄搜尋
- **快速新增**：輸入開頭打 `#` 即可新增記憶
- **自動記憶**：Claude 會跨 session 記錄並回想內容
- **指令**：`/memory` 編輯、`/init` 初始化建立
- **匯入檔案**：使用 `@path/to/import` 語法

</v-clicks>

---

# AGENTS.md vs CLAUDE.md（陷阱所在）

<v-clicks>

- **`AGENTS.md`** 是*其他*工具（Codex 等）的慣例檔名
- **Claude Code 原生並不會讀取 `AGENTS.md`**——只會讀 `CLAUDE.md`（相關未解決議題 [#6235](https://github.com/anthropics/claude-code/issues/6235)）
- 一個同時有兩個檔案的 repo 看起來像雙語支援,但對 Claude Code 來說其實默默只吃到單一語言的內容
- **橋接模式（Bridge pattern）**——在 `CLAUDE.md` 裡引用 `AGENTS.md`，讓 Claude Code 也能讀到：

```markdown
# CLAUDE.md
…project-specific guidance for Claude Code…

## Cross-tool conventions
See @AGENTS.md for conventions shared with Codex and other agentic tools.
```

- `@` 匯入語法能維持單一事實來源,不必重複內容

</v-clicks>

---

# 自訂 Statusline

<v-clicks>

- **設定狀態列顯示內容**：`~/.claude/settings.json` 或 `/statusline`
- 顯示 git 分支、狀態、工作目錄、自訂資訊
- 讓重要情境資訊隨時可見,不用另外詢問
- 減少重複的狀態確認動作

</v-clicks>

```json
{
  "statusline": {
    "items": [
      {"type": "git_branch"},
      {"type": "git_status"},
      {"type": "cwd"},
      {"type": "custom", "command": "node -v"}
    ]
  }
}
```

非常適合想要統一團隊狀態列顯示格式的團隊

---

# 斜線指令（四種類別）

<v-clicks>

- **內建指令** — `/help`、`/clear`、`/compact`、`/init`、`/memory`、`/permissions`、`/agents`、`/config`、`/plan`、`/login`、`/mcp`……（約 30 個,持續增加中）
- **自訂指令（現已併入 skills）** — `.claude/commands/<name>.md` 仍然可用；skills 是現代化的做法
- **由 Skill 衍生** — 任何設定 `user-invocable: true` 的 skill 都會產生對應的 `/<skill-name>`
- **由 Plugin 提供** — 安裝的 plugin 會貢獻自己的指令
- **探索方式**：`/help` 列出目前所有指令；打字時可用 `/` 自動完成
- **衝突規則**：如果指令和 skill 同名,skill 優先
- **作用範圍**：專案層級（`.claude/`）與團隊共用；使用者層級（`~/.claude/`）為個人專屬

</v-clicks>

不用死背整份清單——它每個月都在變。學會分類邏輯,讓 `/help` 幫你列出目前有哪些。

---

# 建立自訂指令

<v-clicks>

- **簡單指令**：只要一個 markdown 檔案——不需要 frontmatter
- **Skills**：加上 YAML frontmatter 指定 model、effort、tools、paths
- **使用 `$ARGUMENTS`** 或 `$0`、`$1` 帶入動態內容

</v-clicks>

```bash
# Quick command (lightweight)
mkdir -p .claude/commands
echo "Create service for $ARGUMENTS entity" > .claude/commands/service.md

# User-scoped command (personal, available across projects)
mkdir -p ~/.claude/commands
echo "Fix issue #$ARGUMENTS" > ~/.claude/commands/fix.md

# Usage: /service User  or  /fix 123
```

實際案例：
```markdown
# ~/.claude/commands/docs.md
Update both the README.md and CLAUDE.md files as appropriate.
If either file does not exist, please create it. Generate the
CLAUDE.md file as though the user invoked the init task.
```

---

# Hooks 與自動化

<v-clicks>

- **事件驅動的工作流程自動化**,共有四種 hook 類型：
  - **Command hooks**：事件發生時執行 shell 指令
  - **HTTP hooks**：把 JSON POST 到指定網址端點
  - **Prompt hooks**：請 Claude 做是/否的判斷
  - **Agent hooks**：派生 subagent 來驗證條件
- **條件式 hooks**：`if` 欄位可篩選 hook 何時觸發（採用權限規則語法）
- **PreToolUse**：修改工具輸入內容、封鎖危險操作
- **安全控管**：操作執行前先驗證並過濾
- **設定位置**：`~/.claude/settings.json` 或 `.claude/settings.json`

</v-clicks>

---

# Hook 範例

<v-clicks>

### 安全驗證（封鎖危險的編輯操作）
```json
{ "hooks": { "PreToolUse": [{
  "type": "command", "command": "validate-edit.sh", "if": "Edit(**)"
}] } }
```

### 工作流程自動化（寫入時自動格式化）
```json
{ "hooks": { "PreToolUse": [{
  "type": "command", "command": "prettier --write $FILE", "if": "Write(**)"
}] } }
```

### Session 生命週期（結束時產生報告）
```json
{ "hooks": { "SessionEnd": [{
  "type": "command", "command": "generate-session-report.sh"
}] } }
```

</v-clicks>

**重要**：把 hook 的回饋當成使用者輸入來看待——被阻擋時 Claude 會自行調整。

---

# Hook 事件

<v-clicks>

- **Session 類**：`SessionStart`、`SessionEnd`、`InstructionsLoaded`
- **工具類**：`PreToolUse`、`PostToolUse`、`PermissionRequest`、`PermissionDenied`
- **團隊類**：`TeammateIdle`、`TaskCreated`、`TaskCompleted`
- **檔案類**：`FileChanged`、`CwdChanged`、`WorktreeCreate`、`WorktreeRemove`
- **設定類**：`ConfigChange`、`Notification`
- **情境類**：`PreCompact`、`PostCompact`
- **輸出類**：`MessageDisplay` — 轉換或隱藏助理訊息文字
- **MCP 類**：`Elicitation`、`ElicitationResult`
- **代理層級 hooks**：Skills 與 agents 可在各自的 frontmatter 中定義自己的 hooks

</v-clicks>

---

# 可自訂的鍵盤快速鍵

<v-clicks>

- **`/keybindings`** 指令用來設定鍵盤快速鍵
- **設定檔位置**：`~/.claude/keybindings.json`
- 可將任何動作重新綁定到偏好的按鍵組合
- **`chat:newline`** 動作可設定多行輸入的觸發鍵
- **參數簡寫**：自訂指令中可用 `$0`、`$1`（不只是 `$ARGUMENTS`）

</v-clicks>

```json
{
  "chat:submit": "enter",
  "chat:newline": "shift+enter",
  "chat:switch_model": "alt+p",
  "chat:open_external_editor": "ctrl+x ctrl+e"
}
```

常用快速鍵：`Ctrl+B`（背景執行）、`Ctrl+X Ctrl+K`（終止代理）、`Ctrl+X Ctrl+E`（外部編輯器）

---

# LSP：程式碼智慧

<v-clicks>

- 整合 **Language Server Protocol**，提供精準的程式碼導覽
- **跳到定義**：跳轉到符號的定義位置
- **尋找參照**：找出整個程式碼庫中所有使用位置
- **游標懸停資訊**：取得型別資訊與文件說明
- **呼叫階層**：追蹤呼叫進出關係
- **工作區符號搜尋**：在整個專案中搜尋符號
- 可搭配任何已設定的 LSP server 使用（TypeScript、Java、Python 等）

</v-clicks>

---

# Output Styles

<v-clicks>

- **修改系統提示詞**，設定角色、語氣、格式——而非改變 Claude 知道的知識
- **內建樣式**：**Default**、**Explanatory**、**Learning**
- **自訂樣式**：可在 `~/.claude/output-styles/`（使用者層級）或 `.claude/output-styles/`（專案層級）建立自己的樣式
- **應用情境**：
  - 讓新進團隊成員上手（Explanatory）
  - 結對程式設計與教學（Learning——會插入 `TODO(human)` 標記讓你自己完成）
  - 為程式碼審查、正式環境作業等情境訂製不同的表達方式
- **若是專案專屬的規範**（慣例、程式碼庫事實），請改用 `CLAUDE.md`

</v-clicks>

---

# 使用內建 Output Styles

<v-clicks>

- **Default**：標準的軟體工程系統提示詞
- **Explanatory**：在寫程式的步驟之間加入教學性質的「Insights」
- **Learning**：協作式邊做邊學——Claude 會插入 `TODO(human)` 標記讓你自己實作
- **透過 `/config` 切換** → 從選單選擇 **Output style**
- 或直接編輯 `.claude/settings.local.json` 裡的 `outputStyle`：

```json
{ "outputStyle": "Explanatory" }
```

- **變更會在下一個 session 生效**（系統提示詞在 session 開始時就固定,以維持 prompt caching 的效果）

</v-clicks>

---

# 建立自訂 Output Style

建立 `~/.claude/output-styles/production.md`：

```markdown
---
name: Production
description: Concise output for experienced developers
---

# Instructions for Claude

- Be concise and action-focused
- Skip explanations unless asked
- Show code without lengthy preambles
- Assume expert-level knowledge
```

接著執行 `/config` → **Output style**，選擇 `Production`。開啟新的 session 後變更才會套用。

---

# 恢復對話

<v-clicks>

- **`--continue`**：自動恢復最近一次的對話
- **`--resume`**：互動式選單,顯示對話歷史記錄與時間戳記、訊息數量
- **完整歷史還原**：完整訊息情境會被保留（即使有數百則訊息也一樣）
- **保留原始設定**：模型與設定都會維持不變
- **本機儲存**：完整的對話資料庫都存在你自己的機器上

</v-clicks>

```bash
# Continue most recent conversation
claude --continue

# Show conversation picker with details
claude --resume

# Continue with new prompt
claude --continue --print "Continue with my task"
```

---
layout: image-right
image: https://images.unsplash.com/photo-1586953208448-b95a79798f07?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80
---

# 處理圖片

<v-clicks>

- 把圖片**拖曳**到 Claude Code 視窗中
- 用 `Ctrl+V` **複製貼上**（就算在 Mac 上也不是用 `Cmd+V`！）
- **提供檔案路徑**：「分析這張圖片：`/path/to/screenshot.png`」
- 分析 UI 設計稿、錯誤截圖、示意圖
- 根據視覺化的設計稿產生程式碼
- 除錯視覺相關問題與版面配置

</v-clicks>

```bash
# Common image workflows
"Analyze this error screenshot and suggest fixes"
"Generate HTML/CSS for this UI mockup"
"Explain what this diagram shows"
"Convert this whiteboard sketch to code"
```

---

# Jupyter 與資料科學支援

<v-clicks>

- **讀取 .ipynb 檔案**，含完整的 cell 輸出結果
- **分析 notebook**：程式碼、markdown、視覺化圖表
- **編輯 notebook cell**：使用 NotebookEdit 工具
- **資料分析工作流程**：處理資料集與結果
- **視覺化理解**：解讀圖表與圖形

</v-clicks>

```bash
"Analyze this Jupyter notebook and explain the data pipeline"
"Add error handling to the data processing cells"
"Convert this notebook to a production Python script"
```

---
layout: image-right
image: https://images.unsplash.com/photo-1451187580459-43490279c0fa?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80
backgroundSize: cover
---

# 進階功能

<div class="mt-20">
  <h2 class="text-4xl font-bold text-white bg-black bg-opacity-60 px-6 py-3 rounded-lg">
    進階使用者能力
  </h2>
  <p class="text-xl text-white bg-black bg-opacity-60 px-4 py-2 rounded mt-4">
    複雜工作流程所需的進階功能
  </p>
</div>

---

# 決策階梯（The Decision Ladder）

<v-clicks>

在動手建立任何東西之前,先想清楚你要建立的到底是什麼：

| 如果... | 你需要的是... | 放在 |
|-------|---------------|----------|
| 這件事**只做一次** | **提示詞（Prompt）** | 對話中 |
| 每次都用同樣方式重複執行 | **Skill** | `.claude/skills/<name>/SKILL.md` |
| 需要交付一整套完整功能組合 | **Plugin** | `<plugin>/.claude-plugin/plugin.json` |
| 代理需要**即時存取**某個系統 | **MCP server** | `.mcp.json`（或包在 plugin 裡） |
| 某個步驟必須**確定性執行** | **Hook** | `settings.json`（或 plugin 的 `hooks/`） |

大多數可安裝的能力都是**單一 skill**。Plugin 通常是同一作者打包的一整套完整功能——`document-skills` 內含約 16 個 skills（xlsx、pdf、docx、pptx…）；`autoresearch` 約有 10 個。

📖 完整詞彙表請見 repository 根目錄的 **`glossary.md`**。

</v-clicks>

---

# Skills：持久化的領域專業知識

<v-clicks>

- **模組化能力**，能擴充 Claude 基礎模型以外的功能
- **與斜線指令整合**（v2.1）：Skills 與 commands 已合併為單一系統
- **三層載入機制**，提升效率：
  - Metadata（永遠載入）：名稱與描述（約 100 tokens）
  - Instructions（觸發時載入）：SKILL.md 主體中的操作程序
  - Resources（依需求載入）：腳本、範本、參考檔案
- **熱重載**：編輯 SKILL.md 後,變更立即生效
- 在情境相關時**自動啟用**
- **漸進式揭露（Progressive disclosure）**：只載入每個任務所需的部分

</v-clicks>

---

# 內建 Skills

<v-clicks>

Anthropic 提供四個可直接上線使用的 Agent Skills：

- **📊 Excel (xlsx)**：建立試算表、產生含圖表的報告
- **📄 Word (docx)**：建立並格式化正式文件
- **📽️ PowerPoint (pptx)**：建立並編輯簡報
- **📑 PDF (pdf)**：產生格式化的 PDF 文件與報告

**使用方式**：當你提到相關檔案類型或要求建立文件時,這些 skills 會自動啟用

</v-clicks>

```bash
# Skills activate automatically
"Create a quarterly report spreadsheet with sales data"
"Generate a PDF proposal document with our company branding"
"Build a presentation deck for the product launch"
```

---

# 建立自訂 Skills

<v-clicks>

### Skill 結構
```
~/.claude/skills/my-skill/
├── SKILL.md          # Required: Instructions with YAML frontmatter
├── templates/        # Optional: Reusable templates
├── scripts/          # Optional: Helper scripts
└── reference/        # Optional: Documentation, schemas
```

### SKILL.md 範例
```markdown
---
name: Java Spring Generator
description: Generate Spring Boot components following team patterns
effort: high
paths:
  - "src/**/*.java"
---

# Instructions

When generating Spring Boot code:
1. Use constructor injection, not @Autowired
2. Follow package conventions: controller/service/repository
3. Include comprehensive JavaDoc
4. Generate corresponding test files with @SpringBootTest
```

新增的 frontmatter 欄位：`effort`、`context: fork`、`paths`、`shell`、`model`

</v-clicks>

---

# Plugins：團隊層級的擴充能力

<v-clicks>

- **Plugin 系統**（v2.0.12+）提供可安裝的 commands、agents、hooks、MCP servers 打包套件
- **Plugin marketplace**：探索並分享團隊工作流程
- **Repository 層級設定**：企業可用 `extraKnownMarketplaces` 集中控管
- **管理指令**：
  - `/plugin install <name>` - 從 marketplace 安裝
  - `/plugin enable/disable <name>` - 控制啟用/停用哪些 plugin
  - `/plugin marketplace` - 瀏覽可用的 plugin
  - `/plugin list` - 檢視已安裝的 plugin

</v-clicks>

---

# Plugin 使用情境

<v-clicks>

### 企業工作流程
- 統一團隊間的程式碼產生模式
- 落實安全審查流程
- 自動產生合規文件
- 與內部工具及 API 整合

### 團隊協作
- 分享自訂 commands 與 agents
- 散布 MCP server 設定
- 維持一致的開發實務
- 加速新進團隊成員上手

### 範例
```bash
# Install company's internal plugin
/plugin install acme-corp-standards

# Plugin provides:
# - Custom slash commands for service generation
# - Security review hooks
# - MCP servers for internal APIs
# - Pre-configured output styles
```

</v-clicks>

---
layout: image-right
image: https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80
---

# Effort Levels

<v-clicks>

- **`/effort low|medium|high|xhigh`** 控制推理深度（選單標籤為 Faster ↔ Smarter）
- **Low**：簡單任務的快速回應
- **Medium**：均衡的推理程度
- **High**：複雜架構的深度分析（目前 Opus 預設就是這個等級）
- **xhigh**：最困難任務所需的最大深度
- **關鍵字仍然有效**：「think」、「think harder」、「ultrathink」
- 可在 skill frontmatter 中設定：`effort: high`

</v-clicks>

```bash
/effort high

# Or use keywords in your prompt
"Ultrathink about the best approach for implementing OAuth2"
```

---

# Plan Mode

<v-clicks>

- 輸入 **`/plan`** 或用 `Shift+Tab` 循環切換來啟用
- Claude 會在寫程式碼之前先提出實作計畫
- 你可以審閱策略、核准,或修改做法
- 非常適合複雜、跨多檔案的變更
- 背後其實是**使用 Plan subagent**
- **`/ultraplan`**：針對橫跨整個程式碼庫的變更提供雲端規劃（見 Surfaces 那節）

</v-clicks>

---

# Subagents：專門任務處理器

<v-clicks>

- Claude 為特定任務啟動的**自主代理**
- **動態選擇**：Claude 會自動挑選合適的 subagent
- **模型選擇**：不同 subagent 可以用不同模型
- **內建類型**：
  - **Plan**：策略性任務拆解與規劃
  - **Explore**：快速的程式碼庫探索與搜尋
  - **General-purpose**：具完整讀寫權限,處理複雜工作
- **自訂代理**：在 `.claude/agents/` 用含 YAML frontmatter 的 markdown 定義
  - 可指定：`model`、`tools`、`effort`、`hooks`、`permissionMode`
- **背景執行**：`Ctrl+B` 轉為背景執行、`Ctrl+X Ctrl+K` 終止
- **Worktree 隔離**：`isolation: "worktree"` 可安全地平行作業

</v-clicks>

---

# Claude 何時會使用 Subagents

<v-clicks>

### 自動啟用
當任務符合特定能力時,Claude 會啟動對應的 subagent：

```bash
# Triggers Explore subagent (read-only, fast search)
"Find all API endpoints in this codebase"
"How does authentication work across the project?"

# Triggers Plan subagent
/plan or "Create a plan for adding OAuth"

# Triggers General-purpose subagent (full read/write)
"Generate comprehensive test coverage for UserService"
"Create API documentation for all REST endpoints"
```

**這不需要你操心**——Claude 會自動處理 subagent 的選擇,以取得最佳結果

</v-clicks>

---

# Agent Teams（研究預覽版）

<v-clicks>

- **多代理協調**：由一個 lead agent 統籌多個隊員（teammate）
- **共用任務清單**：任務有相依關係、擁有者、狀態追蹤
- **獨立情境**：每個隊員都有自己的 context window
- **代理間訊息傳遞**：直接訊息、廣播、以及結束協調
- **自動工作分配**：隊員完成手上工作後會自行認領新任務

</v-clicks>

```bash
# Enable teams (still gated by this env var)
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1

# Example prompt
"Create a team to refactor the auth module: one agent updates
the service layer, another updates tests, a third updates docs"
```

設定該環境變數後,**每個 session 就已經內建一個隱含的 team**——不需要
額外的 `TeamCreate` 步驟。

---

# Agent Teams 如何運作

<v-clicks>

- **Lead agent** 直接透過 **Agent 工具的 `name` 參數**派生隊員——舊有的 `TeamCreate`/`TeamDelete` 工具已被移除
- **隊員**各自獨立作業、回報結果、認領新任務
- **訊息傳遞**：用 `SendMessage` 延續與某個隊員的對話（轉發的訊息不帶有使用者授權——這是一項安全防護機制）
- **閒置狀態很正常**：隊員在回合之間會閒置,收到訊息才會被喚醒
- **Hook 事件**：`TeammateIdle`、`TaskCompleted` 可用於自動化
- **最適合用於**：大型重構、跨多檔案功能開發、程式碼與測試平行進行

</v-clicks>

```
Lead Agent ──→ creates tasks ──→ assigns teammates
     ↑                              │
     └── receives results ←─────────┘
         (via shared task list + messages)
```

---

# Dynamic Workflows（動態工作流程）

<v-clicks>

- 一次請求就能**協調數十到數百個背景代理**
- **確定性控制流程**：由迴圈、條件判斷、fan-out、pipeline 決定要執行什麼——而非模型即興發揮
- **需自行選用**：在提示詞中加入關鍵字 **`ultracode`**，或直接請 Claude「使用 workflow」（此關鍵字已從 `workflow` 改名為 `ultracode`）
- **在背景執行**：每個代理的工具輸出不會佔用你的主要 context；完成後會通知你
- **檢視執行紀錄**：`/workflows`

</v-clicks>

<v-clicks>

適合處理單一 context 裝不下的工作：全面性、多維度的程式碼審查、橫掃眾多檔案的遷移作業、或是拿 N 種各自獨立的設計方案互相比較評分。

</v-clicks>

---

# Agent Teams 對比 Dynamic Workflows

<v-clicks>

| | **Agent Teams** | **Dynamic Workflows** |
|---|---|---|
| 協調方式 | 模型驅動——由 lead agent 決定 | 腳本驅動——確定性控制流程 |
| 最適合 | 工作型態邊做邊浮現 | 事前就能描述清楚結構 |
| 規模 | 少數幾個隊員 | 數十到數百個代理 |
| 觸發方式 | `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` + 開口要求 | `ultracode` 關鍵字 / 「使用 workflow」 |

- **兩者**在大規模時都很耗費 token——只在真正大型、可平行處理的工作上使用,不要用來做快速小修改

</v-clicks>

---

# 背景代理

<v-clicks>

- **你繼續工作的同時執行任務**——你的輸入不會被佔用
- **`Ctrl+B`** 把執行中的代理轉為背景執行
- **`Ctrl+X Ctrl+K`** 終止所有背景代理
- **`/batch` skill**：跨多檔案的平行修改（底層使用 worktree）
- **Subagent** 可在 frontmatter 中宣告 `isolation: "worktree"`，安全地平行寫入
- Worktree 的運作機制請見後面的 *Git Worktrees* 那張投影片

</v-clicks>

---

# Session 管理

<v-clicks>

- **具名 session**：`/rename my-feature` 方便日後辨識
- **與 PR 連結的 session**：`claude --from-pr 123` 會載入 PR 情境並恢復
- **Session 分支**：想同時嘗試兩條路線時,用 `/branch` 分岔對話
- **恢復選單**：`claude --resume` 顯示最近多達 50 個 session 及其時間戳記
- **繼續上一個**：`claude --continue` 直接回到最近一次的 session
- **自動記憶**：Claude 會跨 session 記錄並回想情境

</v-clicks>

（跨介面交接——`--remote`、`/teleport`、`/desktop`、Dispatch——已在 Surfaces 那節說明過。）

---

# 自動記憶（Auto-Memory）

<v-clicks>

- Claude 在工作過程中會**自動記錄並回想**記憶內容
- 儲存於 `~/.claude/projects/<project>/memory/`
- Session 開始時會載入 **`MEMORY.md`** 索引檔（前 200 行）
- 相關的主題檔案會依需求載入
- **`/memory`** 指令可檢視並管理記憶
- 記憶類型：使用者偏好、回饋、專案情境、參考資料
- Subagent 也能維護自己的自動記憶
- 可用 `autoMemoryEnabled` 設定開關此功能

</v-clicks>

---

# Auto Mode

<v-clicks>

- 透過背景安全分類器**消除權限提示**
- 分類器會審查每個動作,自動允許或封鎖
- **與 Auto-Accept 不同**（`Shift+Tab`）：Auto Mode 是智慧判斷,不是全部照單放行
- **允許**：本機檔案操作、安裝相依套件、唯讀的 HTTP 請求、推送到目前分支
- **封鎖**：下載並執行程式碼、正式環境部署、強制推送、IAM 變更
- **需求**：Team / Enterprise / API 方案,且使用目前版本的 Sonnet 或 Opus 模型
- 啟用方式：`--enable-auto-mode` 或用 `Shift+Tab` 循環切換
- 對於新的工作流程,**建議優先使用這個**而非 `--dangerously-skip-permissions`；舊旗標在個人 / Pro 方案下仍可使用

</v-clicks>

---

# 排程任務：三種層級

<v-clicks>

| | **`/loop`** | **Desktop** | **Cloud** |
|---|---|---|---|
| **執行位置** | 你的機器 | 你的機器 | Anthropic 雲端 |
| **需要開啟中的 session** | 是 | 否 | 否 |
| **常駐** | 否 | 是 | 是 |
| **本機檔案存取** | 是 | 是 | 否 |
| **最短間隔** | 1 分鐘 | 1 分鐘 | 1 小時 |

</v-clicks>

---

# 使用排程任務

<v-clicks>

- **`/loop`** — 限定於 session 內的輪詢：`/loop 5m check if the deployment finished`
- **Desktop** — 常駐的本機任務,重啟後仍會保留
- **Cloud** — 透過 `/schedule` 永遠在線——即使機器關機也會執行
- Cloud 任務每次執行都會重新 clone 一份 repo（預設分支）

</v-clicks>

---

# Channels（研究預覽版）

<v-clicks>

- 把外部來源的事件**推送**到執行中的 Claude Code session
- 目前支援：**Telegram**、**Discord**、**iMessage**（透過 plugin）
- 雙向溝通：Claude 讀取事件並回覆
- 應用情境：從手機建立聊天橋接、CI/監控 webhook
- 用 **`--channels`** 旗標啟用：`claude --channels plugin:telegram@claude-plugins-official`
- 需要登入 claude.ai
- 企業版：需由管理者啟用 `channelsEnabled`

</v-clicks>

---

# Model Context Protocol（MCP）

<v-clicks>

- AI 與系統連接的標準協定
- 工具整合（API、資料庫、服務）
- 增強情境資訊,提升 AI 回應品質
- 安全控管與權限機制
- **MCP Tool Search**（v2.1 起預設啟用）：依需求延遲載入工具
  - 在有大量 MCP 工具時,能減少約 95% 的情境用量
  - 需要時會自動探索工具

</v-clicks>

---

# MCP 設定

<v-clicks>

```bash
# Import from Claude Desktop
claude mcp add-from-claude-desktop

# Add remote server (HTTP)
claude mcp add --transport http context7 https://mcp.context7.com/mcp

# Add local server
claude mcp add context7 -- npx -y @upstash/context7-mcp
```

- **專案設定**：專案根目錄下的 `.mcp.json`
- **管理方式**：`claude mcp list`、`/mcp enable|disable`

</v-clicks>

---

# MCP Server 範例

<v-clicks>

- **GitHub MCP** - Repository 操作、issues、PR
- **Context7** - 下載最新 API 文件與範例,供現代化程式碼使用
- **Docker MCP Toolkit** - 容器管理與操作
- **Playwright MCP** - UI 測試產生與瀏覽器自動化
- **Heroku MCP** - 部署與應用程式管理

</v-clicks>

---

# 設定 MCP Server

<v-clicks>

- 互動式設定：`claude mcp`
- 本機 server：可完整控制設定
- 遠端 server：OAuth 驗證,零維護
- Docker MCP Toolkit：`docker mcp gateway run`

</v-clicks>

```bash
# List existing MCP servers
claude mcp list

# Add local server
claude mcp add my-server -e API_KEY=123 -- /path/to/server

# Add remote server (HTTP)
claude mcp add --transport http remote-server https://example.com/mcp

# Add Docker MCP toolkit
claude mcp add docker-mcp docker mcp gateway run
```

---

# Claude Code SDKs

<v-clicks>

- **可用 SDK**：TypeScript、Python、命令列
- **把 AI 驅動的寫程式助理**建置進你的工作流程
- **多輪對話**與 session 管理
- **自訂系統提示詞**與彈性的輸入/輸出格式
- **MCP 整合**以擴充能力

</v-clicks>

```bash
# Command line usage
claude -p "Write a function to calculate Fibonacci numbers"
claude -p "Generate a hello world function" --output-format json
```

```typescript
// TypeScript SDK
import { query } from "@anthropic-ai/claude-code";

for await (const message of query({
  prompt: "Write a haiku about foo.py",
  options: { maxTurns: 3 }
})) {
  // Process messages
}
```

---

# SDK 的三種使用模式

<v-clicks>

### Python — 用 context files 做非同步迭代
```python
from claude_code import query

async for msg in query("Refactor this module",
                       context_files=["app.py"], max_turns=3):
    print(msg.content)
```

### CI/CD — 輸出 JSON 供程式解析
```yaml
- name: AI Code Review
  run: claude -p "Review PR changes" --output-format json > review.json
```

### Git hooks — 限制工具、快速失敗
```bash
# .git/hooks/pre-commit
claude -p "Check for security issues" --allowed-tools read,grep
```

</v-clicks>

同一套 SDK,三種部署形態：互動式腳本、CI 步驟、git hook。

---

# VS Code 擴充套件

<v-clicks>

- **原生 IDE 整合**，把 Claude Code 帶進你的編輯器
- **編輯器內操作體驗**：不必離開 VS Code 就能與 Claude 協作
- **情境感知**：能存取你的工作區檔案與設定
- **完整 Claude Code 功能**：Skills、MCP、自訂指令都可用
- **安裝方式**：在 VS Code Extensions marketplace 搜尋「Claude Code」

</v-clicks>

---

# VS Code 擴充套件功能

<v-clicks>

### 整合式工作流程
- 直接在 VS Code 中用 `@` 語法引用檔案
- 檢視差異並就地核准變更
- **Session 管理**：AI 產生標題、重新命名、分岔
- **Plan 檢視面板**：完整 markdown 顯示與留言功能
- 在擴充套件中透過 `/mcp` **管理 MCP server**
- **壓縮情境顯示**：以可摺疊卡片呈現

### 也支援
- **JetBrains 外掛**：IntelliJ、PyCharm、WebStorm——核心功能相同

</v-clicks>

---
layout: image-left
image: https://images.unsplash.com/photo-1460925895917-afdab827c52f?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80
backgroundSize: cover
---

# 管理與控制

<div class="mt-20">
  <h2 class="text-4xl font-bold text-white bg-black bg-opacity-70 px-6 py-3 rounded-lg">
    監控與控制
  </h2>
  <p class="text-xl text-white bg-black bg-opacity-70 px-4 py-2 rounded mt-4">
    成本、情境、權限管理
  </p>
</div>

---

# 成本監控

<v-clicks>

- 用 `/cost` 指令檢查用量
- 顯示目前用量與額度限制
- Pro 方案：顯示提示詞次數對比限額
- Max 方案：顯示每月用量摘要
- 額度每 5 小時重置一次
- 密集工作階段前先預先規劃

</v-clicks>

```bash
# Check your current usage
/cost

# Example output (Pro Plan):
# 📊 Cost information:
#    - Input tokens: 1,245
#    - Output tokens: 3,782
#    - Total cost: $0.076

# Example output (Max Plan):
# With your Claude Max subscription, no need to monitor cost
# — your subscription includes Claude Code usage
```

---

# 情境管理

<v-clicks>

- **`/compact`** 會壓縮對話歷史,同時保留重點內容
- **自動壓縮**會在接近情境上限時觸發；觸發前你會先看到警告
- 當你知道某個邏輯段落已經完成時,**手動壓縮更好**——自己挑選斷點
- 定期壓縮能讓**長時間 session** 在數百則訊息後仍維持連貫
- **`/context`** 顯示目前是什麼在佔用情境視窗

</v-clicks>

```bash
/compact   # proactive — pick your moment

# What you'll see when auto-compaction is imminent:
⚠️ Context limit approaching. Auto-compacting in next response
to preserve conversation history and continue working.
```

---

# 設定權限

<v-clicks>

- 對 Claude Code 的能力進行**細緻控管**
- **用 `/permissions` 介面**管理工具權限
- 針對特定工具與動作設定**允許/拒絕規則**
- **企業政策**可做組織層級的統一控管
- **權限優先順序**：Enterprise → CLI → Project → User

</v-clicks>

```bash
# Example permission rules
Bash(npm run test:*)     # Allow npm test commands
Edit(docs/**)           # Allow editing docs directory
Read(src/*)             # Allow reading source files

# Access permissions UI
/permissions
```

---

# 權限模式

<v-clicks>

### 六種模式（用 `Shift+Tab` 循環切換）
- **Default**：每個動作都會詢問
- **Accept Edits**：自動核准檔案編輯
- **Plan**：唯讀探索,不做任何編輯
- **Auto**：由安全分類器決定（Team/Enterprise/API）
- **Don't Ask**：只執行事先核准的工具（適合 CI/CD）
- **Bypass Permissions**：完全不詢問

</v-clicks>

```bash
# Quick permission profiles via aliases
alias claude-dev='claude --allowed-tools all'
alias claude-review='claude --allowed-tools read,grep'
alias claude-safe='claude --disabled-tools bash,webfetch'
alias claude-ci='claude --allowed-tools bash,git,test'
```

---
layout: image-left
image: https://images.unsplash.com/photo-1522071820081-009f0129c71c?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80
backgroundSize: cover
---

# 團隊協作與最佳實務

<div class="text-center mt-20">
  <h2 class="text-4xl font-bold text-white bg-black bg-opacity-60 px-6 py-3 rounded-lg">
    有效協作
  </h2>
  <p class="text-xl text-white bg-black bg-opacity-60 px-4 py-2 rounded mt-4">
    團隊工作流程與專業實務
  </p>
</div>

---

# 用 Git Worktree 做平行 Session

<v-clicks>

- **內建 worktree 支援**：`claude -w` 或 `claude --worktree`
  - 自動建立隔離的 worktree + 新分支
  - Session 結束時會詢問要保留還是移除
- **手動建立 worktree** 也可以,能完整掌控細節
- 共用 git 歷史,同時隔離工作中的檔案
- 非常適合多功能並行開發

</v-clicks>

```bash
# Built-in (preferred) — automatic isolation
claude -w                     # Start in new worktree
claude --worktree             # Same thing

# Manual worktrees for full control
git worktree add ../project-feature-a -b feature-a
cd ../project-feature-a && claude

# Manage worktrees
git worktree list
git worktree remove ../project-feature-a
```

---

# 有效下提示詞與最佳實務

<div class="grid grid-cols-2 gap-8">
<div>

### 有效下提示詞
<v-clicks>

- **具體說明**你想達成的目標
- **提供情境資訊**，說明你的目標與限制
- 複雜任務要**迭代式修正**
- 盡量**附上範例**,展示你想要的模式

</v-clicks>

</div>
<div>

### 最佳實務
<v-clicks>

- 任何重大變更**先建立 git 分支**
- 開發過程中**定期建立 commit 檢查點**
- 接受前**審閱所有 AI 產生的程式碼**
- **徹底測試**產生的程式碼

</v-clicks>

</div>
</div>

---

# 疑難排解與設定

<v-clicks>

### 系統健康檢查
```bash
claude /doctor  # Diagnose installation issues
```

### 全域設定
```bash
claude config set -g model claude-sonnet-4-6
claude config set -g verbose true
claude config set -g max_conversation_turns 10
```

### 檢查目前設定
```bash
claude config list  # View all settings
echo $ANTHROPIC_API_KEY  # Verify API key
```

</v-clicks>

---

# 常見問題：安裝

<v-clicks>

- **找不到指令** → 檢查 PATH：`which claude`（原生安裝）或 `npm list -g @anthropic-ai/claude-code`（npm 安裝）
- **權限被拒** → 重新執行原生安裝程式；若是 npm 安裝,調整 prefix 或改用 sudo
- **Windows 使用者** → 使用 WinGet 或在 WSL 2 中執行（注意：`/sandbox` 需要 WSL 2,原生 Windows 或 WSL 1 不支援）

</v-clicks>

```bash
# Recommended: native installer (auto-updates)
curl -fsSL https://claude.ai/install.sh | bash

# Legacy npm (still works, no auto-update)
npm uninstall -g @anthropic-ai/claude-code
npm install -g @anthropic-ai/claude-code
```

---

# 常見問題：執行階段

<v-clicks>

- **找不到 API key** → 設定 `ANTHROPIC_API_KEY` 環境變數
- **達到速率限制** → 用 `/cost` 監控用量
- **情境過大** → 用 `/compact` 縮減對話大小

</v-clicks>

```bash
# Reinstall the native binary (auto-updates after install)
curl -fsSL https://claude.ai/install.sh | bash
```

---

# 開發流程

<v-clicks>

- 從乾淨的 git 狀態開始
- 若沒有測試就先產生測試
- 定期建立 commit 檢查點
- 用 Claude 處理 git 工作流程（commit、issue、合併）
- 用 git worktree 在不同分支上做平行 session
- 接受前先審閱變更
- 徹底測試產生的程式碼

</v-clicks>

---

# 指令參考：工作流程

<v-clicks>

| 指令 | 說明 |
|---------|-------------|
| `/effort low\|medium\|high\|xhigh` | 設定推理深度 |
| `/plan` | 從提示詞進入 Plan Mode |
| `/ultraplan` | 雲端規劃 session |
| `/workflows` | 檢視 dynamic-workflow 執行紀錄（用 `ultracode` 觸發） |
| `/batch` | 跨程式碼庫的平行修改 |
| `/loop 5m prompt` | 重複執行的提示詞 |
| `/memory` | 檢視並管理自動記憶 |

</v-clicks>

---

# 指令參考：工具類

<v-clicks>

| 指令 | 說明 |
|---------|-------------|
| `/branch` | 分岔對話（前身為 `/fork`） |
| `/copy N` | 複製倒數第 N 則回應到剪貼簿 |
| `/context` | 取得情境最佳化建議 |
| `/color` | 設定本次 session 的提示列顏色 |
| `/powerup` | 互動式功能教學 |

**已移除**：`/tag`、`/vim`（改用 `/config`）。

</v-clicks>

---

# 快速連結

<div class="grid grid-cols-2 gap-8 mt-8 place-items-center">
  <div class="flex flex-col items-center">
    <h3>Claude Code 文件</h3>
    <QRCode
      :width="200"
      :height="200"
      type="svg"
      data="https://docs.anthropic.com/en/docs/claude-code/overview"
      :margin="5"
      :dotsOptions="{ type: 'rounded', color: '#3b82f6' }"
    />
    <p class="text-sm mt-2">docs.anthropic.com/claude-code</p>
  </div>
  <div class="flex flex-col items-center">
    <h3>課程 Repository</h3>
    <QRCode
      :width="200"
      :height="200"
      type="svg"
      data="https://github.com/kousen/claude-code-training"
      :margin="5"
      :dotsOptions="{ type: 'rounded', color: '#10b981' }"
    />
    <p class="text-sm mt-2">github.com/kousen/claude-code-training</p>
  </div>
</div>

---

# 重要連結

<div class="mt-8 space-y-6 text-xl">

<v-clicks>

### 📚 Claude Code 文件
`https://docs.anthropic.com/en/docs/claude-code`

### 🐙 官方 GitHub Repository
`https://github.com/anthropics/claude-code`

### 💻 課程原始碼與練習題
`https://github.com/kousen/claude-code-training`

### 🆘 支援與問題回報
`https://github.com/anthropics/claude-code/issues`

</v-clicks>

</div>

---

# 謝謝大家！

<div class="text-center">

## 有問題嗎？

<div class="pt-12">
  <span class="text-6xl"><carbon:logo-github /></span>
</div>

**Kenneth Kousen**  
*作家、講者、Java 與 AI 專家*

[kousenit.com](https://kousenit.com) | [@kenkousen](https://twitter.com/kenkousen)

</div>