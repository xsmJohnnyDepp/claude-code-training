# Claude Code 訓練實作手冊 (Claude Code Training Labs)

本文件包含一系列實作練習,協助你學習如何在專業開發流程中使用 Claude Code。

<a id="table-of-contents"></a>
## 目錄 (Table of Contents)

0. [Lab 0: 從零開始建立專案](#lab-0-project-creation-from-scratch)
1. [Lab 1: Claude Code 入門](#lab-1-first-steps-with-claude-code)
2. [Lab 2: 程式碼探索](#lab-2-code-exploration)
3. [Lab 3: 測試產生](#lab-3-test-generation)
4. [Lab 4: 文件建立](#lab-4-documentation-creation)
5. [Lab 5: 舊有程式碼重構](#lab-5-legacy-code-refactoring)
6. [Lab 6: 進階工作流程](#lab-6-advanced-workflows)

## 先決條件 (Prerequisites)

- 已安裝 Claude Code(`curl -fsSL https://claude.ai/install.sh | bash`,或使用 Homebrew / WinGet——詳見投影片)
- 有效的訂閱方案(Pro / Max / Team / Enterprise)**或**透過 Claude Console 取得的 API 額度
- Git repository 存取權限
- 支援多種語言的開發環境(Python、JavaScript/TypeScript、Java)

### 權限模式(背景知識)

在實作過程中你會接觸到幾種權限模式:

- **Default(預設)**——Claude 在執行有風險的動作前會先詢問。適合學習階段使用。
- **Auto-Accept(自動接受,`Shift+Tab`)**——對寫入類動作一律自動核准。當你信任接下來幾個步驟時可以使用。
- **Auto Mode(自動模式)**——由背景的安全分類器針對每個動作自行判斷。這是目前建議使用的逃生艙口(取代 `--dangerously-skip-permissions`,該旗標仍可使用,但已屬舊版做法)。
- **`/sandbox`**——用沙箱化的 shell 執行有風險的指令。**注意:**`/sandbox` 需要 WSL 2——原生 Windows 或 WSL 1 皆不支援。

在無頭(headless)或 CI 工作流程中限制工具時,建議優先使用 `--disallowedTools` 而非 `--allowedTools`——在 `bypassPermissions` 模式下,允許清單(allow-list)旗標可能會被忽略。

<a id="lab-0-project-creation-from-scratch"></a>
## Lab 0: 從零開始建立專案 (Project Creation from Scratch)

**時間**:20 分鐘
**目標**:從零開始建立一個歌詞顯示應用程式(這正是 `lyrics-trainer` 專案當初誕生的方式,我們稍後會回來看它)

### 事前準備 (Setup)

1. 建立一個新的空目錄:`mkdir lyrics-display && cd lyrics-display`
2. 初始化 git:`git init`
3. 啟動 Claude Code:`claude`
4. 建立你的第一個分支:`git checkout -b basic-lyrics-app`
5. 選擇來源文字:示範時建議優先使用公版(public-domain)內容,避免版權過濾機制影響 Claude 的回應品質。本 repo 根目錄已附上莎士比亞的 `sonnet_18.txt`,可直接複製作為起點:
   ```bash
   cp ../sonnet_18.txt lyrics.txt
   ```
   你也可以使用其他任何公版文字——Project Gutenberg 上有數千種選擇。請避免使用有版權的歌詞,因為它們容易觸發內容過濾機制,讓示範變得不穩定。

### 練習 (Exercises)

1. **專案基礎架構**:

   **中文提示詞:**
   > 我把歌詞存在 lyrics.txt 裡。請建立一個網頁應用程式,一次顯示一行歌詞,並提供三個按鈕:Next(下一行)、Previous(上一行)、Play(播放)。按下 Play 後要每 2 秒自動往下一行播放。

   **English prompt (copy this into Claude Code):**
   ```
   I have song lyrics saved in lyrics.txt. Create a web application that displays these lyrics one line at a time with three buttons: Next, Previous, and Play. The Play button should automatically advance through lines with a 2-second delay.
   ```

2. **強化功能**:

   **中文提示詞:**
   > 請加入行號,顯示進度(例如「第 5 行,共 32 行」),並讓 Play 按鈕在播放中切換顯示為 Pause。整體風格請設計得現代且簡潔。

   **English prompt (copy this into Claude Code):**
   ```
   Add line numbering, show progress (e.g., 'Line 5 of 32'), and make the Play button toggle to Pause when active. Style it to look modern and clean.
   ```

3. **視覺優化**:

   **中文提示詞:**
   > 請在行與行之間加入平滑的轉場效果、改善字體排版,並支援響應式設計(responsive design)。用具有音樂感的配色方案讓畫面更有視覺吸引力。

   **English prompt (copy this into Claude Code):**
   ```
   Add smooth transitions between lines, better typography, and responsive design. Make it visually appealing with a music-themed color scheme.
   ```

4. **進階功能**:

   **中文提示詞:**
   > 請加入鍵盤快捷鍵:空白鍵控制播放/暫停,方向鍵控制上一行/下一行。另外加上一個顯示歌曲播放位置的進度條。

   **English prompt (copy this into Claude Code):**
   ```
   Add keyboard shortcuts: spacebar for play/pause, arrow keys for next/previous. Also add a progress bar showing position in the song.
   ```

5. **文件與結構整理**:

   **中文提示詞:**
   > 請建立一份說明此專案的 README.md,並把程式碼拆分成獨立的 CSS 與 JavaScript 檔案,方便後續維護。

   **English prompt (copy this into Claude Code):**
   ```
   Create a README.md explaining the project, and organize the code into separate CSS and JavaScript files for better maintainability.
   ```

6. **版本控制與實驗**:

   **中文提示詞:**
   > 請幫我把目前的成果 commit 起來,然後建立一個名為 'speed-control' 的新分支,並加入一個可以調整播放速度的滑桿(slider)。

   **English prompt (copy this into Claude Code):**
   ```
   Help me commit this work, then create a new branch called 'speed-control' and add a slider to control the playback speed.
   ```

### 預期成果 (Expected Outcomes)

- 從無到有建立一個真正實用的應用程式
- 觀察 Claude Code 如何處理檔案互動與使用者介面邏輯
- 體驗完整的開發循環:概念 → 可運作的應用程式 → 功能強化
- 理解這正是 `lyrics-trainer` 專案最初誕生的過程
- 練習與 AI 協作的迭代開發方式

**備註**:這個練習重現了 exercises 資料夾中 `lyrics-trainer` 專案的起源故事——你正在體驗打造我們其中一個範例應用程式的完整過程!

[← 回到目錄](#table-of-contents)

<a id="lab-1-first-steps-with-claude-code"></a>
## Lab 1: Claude Code 入門 (First Steps with Claude Code)

**時間**:5 分鐘
**目標**:熟悉 Claude Code 的基本操作介面

### 事前準備 (Setup)

1. 切換到任一個既有的專案目錄
2. 啟動 Claude Code:`claude`
3. 確認介面能正常回應基本指令

### 練習 (Exercises)

1. **基本互動**:請 Claude Code 說明它能做什麼

   **中文提示詞:**
   > 你在開發協助方面主要有哪些能力?

   **English prompt (copy this into Claude Code):**
   ```
   What are your main capabilities for helping with development?
   ```

2. **專案概覽**:取得高層次的整體了解

   **中文提示詞:**
   > 請給我這個專案結構的概覽。

   **English prompt (copy this into Claude Code):**
   ```
   Give me an overview of this project structure
   ```

3. **檔案探索**:尋找特定檔案

   **中文提示詞:**
   > 請幫我找出這個專案裡主要的應用程式檔案。

   **English prompt (copy this into Claude Code):**
   ```
   Show me the main application files in this project
   ```

### 預期成果 (Expected Outcomes)

- 理解 Claude Code 的對話式介面
- 觀察它如何分析專案結構
- 練習用自然語言互動

[← 回到目錄](#table-of-contents)

<a id="lab-2-code-exploration"></a>
## Lab 2: 程式碼探索 (Code Exploration)

**時間**:10 分鐘
**目標**:運用 Claude Code 理解一個複雜的程式碼庫

### 事前準備 (Setup)

從以下提供的練習專案中選一個:
- `exercises/java/certificate-service`(Spring Boot PDF 產生功能)
- `exercises/java/shopping-service`(舊有的 Grails/Groovy 應用程式)
- `exercises/javascript/lyrics-trainer`(TypeScript 網頁應用程式)
- `exercises/python/weather-app`(Flask 應用程式)

### 練習 (Exercises)

1. **架構分析**:

   **中文提示詞:**
   > 請分析這個應用程式的架構,並說明主要元件。

   **English prompt (copy this into Claude Code):**
   ```
   Analyze the architecture of this application and explain the main components
   ```

2. **技術堆疊辨識**:

   **中文提示詞:**
   > 這個專案使用了哪些框架與函式庫?

   **English prompt (copy this into Claude Code):**
   ```
   What frameworks and libraries does this project use?
   ```

3. **進入點探索**:

   **中文提示詞:**
   > 請告訴我主要的進入點,以及應用程式是如何啟動的。

   **English prompt (copy this into Claude Code):**
   ```
   Show me the main entry points and how the application starts
   ```

4. **設定檔分析**:

   **中文提示詞:**
   > 請說明各個設定檔的用途。

   **English prompt (copy this into Claude Code):**
   ```
   Explain the configuration files and their purposes
   ```

5. **相依關係對應**:

   **中文提示詞:**
   > 請追蹤從主要 controller 到 service 層的流程。

   **English prompt (copy this into Claude Code):**
   ```
   Trace the flow from the main controller to the service layer
   ```

### 預期成果 (Expected Outcomes)

- 快速理解不熟悉的程式碼庫
- 辨識關鍵的架構模式
- 學習如何提出有效的探索性問題

[← 回到目錄](#table-of-contents)

<a id="lab-3-test-generation"></a>
## Lab 3: 測試產生 (Test Generation)

**時間**:15 分鐘
**目標**:運用 Claude Code 產生完整的測試套件

### 事前準備 (Setup)

沿用 Lab 2 選定的專案,聚焦在 service 類別或核心商業邏輯上。

### 練習 (Exercises)

1. **單元測試產生**:

   **中文提示詞:**
   > 請為 [ServiceName] 類別建立涵蓋範圍完整的單元測試。

   **English prompt (copy this into Claude Code):**
   ```
   Create unit tests for the [ServiceName] class with comprehensive coverage
   ```

2. **邊界案例辨識**:

   **中文提示詞:**
   > [methodName] 這個方法有哪些邊界案例(edge case)應該要測試?請幫我產生對應的測試。

   **English prompt (copy this into Claude Code):**
   ```
   What edge cases should I test for the [methodName] method? Generate tests for them
   ```

3. **整合測試建立**:

   **中文提示詞:**
   > 請為 [ControllerName] 建立整合測試,測試完整的請求/回應流程。

   **English prompt (copy this into Claude Code):**
   ```
   Create integration tests for the [ControllerName] that test the full request/response cycle
   ```

4. **Mock 設定**:

   **中文提示詞:**
   > 請產生測試並為外部相依項目做好適當的 mock。

   **English prompt (copy this into Claude Code):**
   ```
   Generate tests with proper mocking for external dependencies
   ```

5. **測試資料產生**:

   **中文提示詞:**
   > 請為這些測試案例建立真實可信的測試資料與 fixtures。

   **English prompt (copy this into Claude Code):**
   ```
   Create realistic test data and fixtures for these test cases
   ```

### 預期成果 (Expected Outcomes)

- 理解自動化測試產生
- 學習邊界案例辨識
- 練習搭配 AI 協助的測試驅動開發(TDD)

[← 回到目錄](#table-of-contents)

<a id="lab-4-documentation-creation"></a>
## Lab 4: 文件建立 (Documentation Creation)

**時間**:15 分鐘
**目標**:運用 Claude Code 產生專業文件

### 事前準備 (Setup)

延續你選定的專案,聚焦在尚未撰寫文件的部分。

### 練習 (Exercises)

1. **產生 README**:

   **中文提示詞:**
   > 請為這個專案建立一份完整的 README 檔案,內容包含安裝設定、使用方式與範例。

   **English prompt (copy this into Claude Code):**
   ```
   Create a comprehensive README file for this project including setup, usage, and examples
   ```

2. **API 文件**:

   **中文提示詞:**
   > 請為這個應用程式裡所有的 REST 端點產生 API 文件。

   **English prompt (copy this into Claude Code):**
   ```
   Generate API documentation for all the REST endpoints in this application
   ```

3. **程式碼註解**:

   **中文提示詞:**
   > 請為主要的 service 類別加上有意義的 JavaDoc/docstring 註解。

   **English prompt (copy this into Claude Code):**
   ```
   Add meaningful JavaDoc/docstring comments to the main service classes
   ```

4. **架構文件**:

   **中文提示詞:**
   > 請建立一份架構概覽文件,說明系統設計。

   **English prompt (copy this into Claude Code):**
   ```
   Create an architectural overview document explaining the system design
   ```

5. **疑難排解指南**:

   **中文提示詞:**
   > 請為這個應用程式常見的問題產生一份疑難排解指南。

   **English prompt (copy this into Claude Code):**
   ```
   Generate a troubleshooting guide for common issues with this application
   ```

### 預期成果 (Expected Outcomes)

- 建立專業品質的文件
- 學習不同的文件格式
- 理解如何維護文件

[← 回到目錄](#table-of-contents)

<a id="lab-5-legacy-code-refactoring"></a>
## Lab 5: 舊有程式碼重構 (Legacy Code Refactoring)

**時間**:15 分鐘
**目標**:運用 Claude Code 協助現代化舊有程式碼,並初步體驗 skills

### 事前準備 (Setup)

使用 `exercises/java/shopping-service`(Grails/Groovy)專案,或你手邊任何舊有程式碼。你也可以選擇性地從本 repo 安裝兩個 skill,讓現代化與安全性檢查工作只要一個 slash command 就能完成:

```bash
# From the project root
mkdir -p ~/.claude/skills
cp -r skills/modernize-java skills/security-review ~/.claude/skills/
```

### 練習 (Exercises)

1. **程式碼現代化**(先試試 skill,再試試自由格式的提示詞):

   **English (slash command):**
   ```
   /modernize-java
   ```
   接著,針對另一個檔案:

   **中文提示詞:**
   > 請重構這個類別,改用現代 Java 特性,例如 records、switch expressions 以及 Optional。

   **English prompt (copy this into Claude Code):**
   ```
   Refactor this class to use modern Java features like records, switch expressions, and Optional
   ```

2. **Spring Boot 更新**:

   **中文提示詞:**
   > 請更新這個 Spring 設定,改用現代 Spring Boot 的模式與註解(annotation)。

   **English prompt (copy this into Claude Code):**
   ```
   Update this Spring configuration to use modern Spring Boot patterns and annotations
   ```

3. **例外處理改善**:

   **中文提示詞:**
   > 請改善這個 service 類別的錯誤處理,使用適當的例外型別與訊息。

   **English prompt (copy this into Claude Code):**
   ```
   Improve the error handling in this service class with proper exception types and messages
   ```

4. **效能優化**:

   **中文提示詞:**
   > 請檢視這段程式碼是否有效能問題,並提出優化建議。

   **English prompt (copy this into Claude Code):**
   ```
   Review this code for performance issues and suggest optimizations
   ```

5. **安全性檢查**(試試這個 skill——注意它透過 `allowed-tools` 被限制為唯讀):

   **English (slash command):**
   ```
   /security-review
   ```
   再與自由格式的請求做比較:

   **中文提示詞:**
   > 請檢查這個 controller 是否有安全性漏洞,並提出修正建議。

   **English prompt (copy this into Claude Code):**
   ```
   Review this controller for security vulnerabilities and suggest fixes
   ```

### 預期成果 (Expected Outcomes)

- 學習系統化的重構方法
- 理解現代開發模式
- 練習以安全性為導向的程式碼審查
- 體驗 skill 的 frontmatter(例如 `allowed-tools: Read, Grep, Glob`)如何影響其行為

[← 回到目錄](#table-of-contents)

<a id="lab-6-advanced-workflows"></a>
## Lab 6: 進階工作流程 (Advanced Workflows)

**時間**:約 63 分鐘
**目標**:精通 Claude Code 的進階功能,包括 Plan Mode、Skills、Plugins、Output Styles、Hooks、MCP、Agent Teams 與 Surfaces

### 事前準備 (Setup)

本 lab 請切換到 `exercises/python/weather-app` 目錄。

**Part B 的一次性前置需求**:安裝 osquery(用於 skill 封裝練習)。它是免費、跨平台的工具,安裝只需約 30 秒:

```bash
# macOS
brew install --cask osquery

# Linux (Debian/Ubuntu — see https://osquery.io/downloads for others)
curl -L https://pkg.osquery.io/deb/pubkey.gpg | sudo apt-key add -
sudo add-apt-repository 'deb [arch=amd64] https://pkg.osquery.io/deb deb main'
sudo apt-get update && sudo apt-get install osquery

# Windows
# Download the MSI from https://osquery.io/downloads
```

用以下指令驗證安裝結果:
```bash
osqueryi --json "SELECT version FROM osquery_info;"
```

### 練習 (Exercises)

#### Part A:Plan Mode 與 Subagents(5 分鐘)

1. **使用 Plan Mode**:
   - 輸入 `/plan` 啟動 Plan Mode(或用 `Shift+Tab` 循環切換)

   **中文提示詞:**
   > 請規劃一個全面性的改進方案,為這個 Flask 應用程式加入錯誤處理與日誌記錄。

   **English prompt (copy this into Claude Code):**
   ```
   Plan a comprehensive improvement to add error handling and logging to this Flask application
   ```
   - 在執行前先檢視這份計畫
   - 觀察 Plan Mode 是如何使用 Plan subagent 的
   - 逐步執行,或是一次核准整個計畫

2. **理解 Subagents 與 Effort Levels(投入程度)**:

   **中文提示詞:**
   > 請說明你會使用哪些 subagent,以及它們分別在什麼情況下會自動啟用。

   **English prompt (copy this into Claude Code):**
   ```
   Explain which subagents you use and when they activate automatically
   ```
   - 了解 Explore、Plan、General-purpose 這幾種 subagent
   - 理解 Claude 如何為每個任務挑選合適的 agent
   - **Effort levels(投入程度)**:`/effort low|medium|high|xhigh` 可以控制推理深度
   - **鍵盤快捷鍵**:`Alt+P`(或 `/model`)可以在對話過程中切換模型

#### Part B:從 Skill 到 Plugin(18 分鐘)

> **注意**:自 Claude Code 2.1 起,**自訂 slash command 已經併入 skills**。建議採用 `.claude/skills/<name>/SKILL.md` 的形式;`.claude/commands/<name>.md` 仍然可以運作,但屬於舊版做法。若 command 與 skill 同名,skill 會優先生效。Skill 支援 `paths`、`allowed-tools`、`context: fork`、`disable-model-invocation`、`user-invocable`、`model`、`effort` 等 frontmatter 欄位。支援熱重載(hot-reload)——編輯後立即生效。優先順序:`Enterprise > Personal > Project`;plugin 內的 skill 則另外採用獨立的命名空間(namespace)。

> **決策階梯(decision ladder)。** 在動手打造任何東西之前,先想清楚你要做的是哪一種:
> - **Prompt(提示詞)**——工作只做一次。
> - **Skill**——工作會反覆執行,而且每次做法相同。是一套可重複使用的操作程序,而不是一段存起來的提示詞。你會用到的多數可安裝能力都是單一 skill。
> - **Plugin**——為一個或多個 skill 做「打包」。實務上,多數 plugin 會把來自同一作者的**一套連貫的功能組合**捆綁在一起(例如 Anthropic 的 `document-skills` plugin 就包含 16 個 skill:xlsx、pdf、docx、pptx、canvas-design、brand-guidelines 等)。單一 skill 的 plugin 也是合法的——通常是因為發佈管道(例如官方 marketplace)要求一定要用 plugin 包裝。
> - **MCP / hook**——分別對應「即時外部存取」(MCP)與「確定性檢查」(hooks)這兩個正交的層次。
>
> 這個部分會爬上前兩階:先打造一個 skill,再把它包裝成 plugin。

3. **探索內建 Skills**:

   **中文提示詞:**
   > 請建立一份季度天氣報告,格式為 Excel 試算表,並用圖表呈現溫度趨勢。

   **English prompt (copy this into Claude Code):**
   ```
   Create a quarterly weather report as an Excel spreadsheet with charts showing temperature trends
   ```
   - xlsx 這個 skill 會自動啟用
   - 觀察 skill 是如何漸進式載入的

4. **打造一個封裝 CLI 工具的 skill——以 osquery 為例**(約 7 分鐘):

   *為什麼選 osquery?* 它是一套系統診斷工具,原生介面是針對系統資料表(例如 `processes`、`memory_info`、`interface_addresses` 等)下 SQL 查詢。幾乎沒有人會把整套 schema 背下來。透過 skill,可以把「為什麼我的風扇一直轉」這類問題,轉換成正確的查詢語法並用白話文回答。同樣的模式也適用於任何語法不直觀的 CLI 工具——例如 `kubectl`、`aws`、`gh api`、`jq`、`ffmpeg`、`psql`。

   在你的專案中,請 Claude 幫忙建立這個 skill 的骨架:
   **中文提示詞:**
   > 請幫我在 .claude/skills/osquery/SKILL.md 打造一個封裝 osqueryi 的 skill。
   >
   > Frontmatter 需求:
   > - allowed-tools: Bash
   > - description 要能在使用者問出類似「為什麼我的電腦這麼慢」、「什麼東西在吃我的 CPU」、「什麼在吃記憶體」、「風扇一直狂轉」、「現在有哪些程序在跑」這類問題時被觸發
   >
   > Body(主體內容)需要:
   > - 告訴 Claude 要執行 `osqueryi --json "<SQL>"` 以取得結構化輸出
   > - 針對真實的資料表(processes、memory_info、interface_addresses、system_info)提供 4-5 個「自然語言 → SQL」的對應範例
   > - 告訴 Claude 要用白話文解讀 JSON 結果

   **English prompt (copy this into Claude Code):**
   ```
   Help me build a skill at .claude/skills/osquery/SKILL.md that wraps osqueryi.

   Frontmatter:
   - allowed-tools: Bash
   - description should trigger on questions like "why is my computer slow",
     "what's using my CPU", "what's using memory", "fan is running hot",
     "what processes are running"

   Body should:
   - Tell Claude to run `osqueryi --json "<SQL>"` for structured output
   - Include 4-5 example natural-language → SQL mappings against real tables
     (processes, memory_info, interface_addresses, system_info)
   - Tell Claude to interpret the JSON result in plain English
   ```

   用一個全新的問題測試(提示詞裡不要提到 osquery——讓 skill 的 description 自己觸發):

   **中文提示詞:**
   > 現在到底是什麼東西在狂吃我的 CPU?

   **English prompt (copy this into Claude Code):**
   ```
   What's hammering my CPU right now?
   ```
   - 這個 skill 應該會根據它的 description 自動啟用
   - Claude 會執行一個 osquery 查詢並解釋結果

   *參考實作*(如果想對照或卡關可以參考):本 repo 中的 `skills-and-plugins/osquery-plugin/skills/osquery/SKILL.md`。

5. **把你的 skill 包裝成 plugin**(約 8 分鐘):

   *為什麼要這樣做?* 這裡是在學習其中的機制——manifest 檔案配置、命名空間(namespacing)、以及 `--plugin-dir` 測試循環——這樣當你日後要打造一整組相關 skill(這才是實務上最常見的情境)時,就已經知道該怎麼打包了。單一 skill 的 plugin 在你需要版本控制或想在 marketplace 上架單一能力時也很有用。

   建立 plugin 的骨架(放在任一專案之外——plugin 本身是可攜的):
   ```bash
   mkdir -p ~/osquery-plugin/.claude-plugin
   mkdir -p ~/osquery-plugin/skills/osquery
   cp .claude/skills/osquery/SKILL.md ~/osquery-plugin/skills/osquery/SKILL.md
   ```

   建立 `~/osquery-plugin/.claude-plugin/plugin.json`:
   ```json
   {
     "name": "osquery-tools",
     "description": "Natural-language system diagnostics via osquery",
     "version": "0.1.0",
     "author": { "name": "Your Name" }
   }
   ```

   > **Manifest 規則**(枯燥但缺一不可的部分):
   > - Manifest **必須**放在 `.claude-plugin/plugin.json`——*不是*放在 plugin 的根目錄。
   > - Skill 要放在 `<plugin-root>/skills/<name>/SKILL.md`——*不是*放在 `.claude-plugin/` 裡面。
   > - 只有 `name` 是必填欄位。`description`、`version`、`author` 則是建議填寫。

   不需要安裝就能測試——啟動一個指向該 plugin 目錄的全新 Claude Code session:
   ```bash
   claude --plugin-dir ~/osquery-plugin
   ```

   在新的 session 中,執行 `/help` 並找找你的 skill。**它會被加上命名空間**:顯示成 `/osquery-tools:osquery`,而不是單純的 `/osquery`。Plugin 內的 skill *一律*會以 `<plugin-name>:<skill-name>` 的形式加上命名空間,以避免命名衝突。這個命名空間就是 `plugin.json` 裡的 `name` 欄位。

   現在用自然語言問同樣的診斷問題:

   **中文提示詞:**
   > 現在到底是什麼東西在狂吃我的 CPU?

   **English prompt (copy this into Claude Code):**
   ```
   What's hammering my CPU right now?
   ```
   這個 skill 會根據它的 description 自動載入,行為跟獨立版本一模一樣。**改變的只是打包方式**。

   *迭代小技巧*:編輯 `SKILL.md` 後執行 `/reload-skills` 即可——不需要重新啟動。

6. **這個 plugin 接下來可以怎麼發展**(約 2 分鐘討論):
   - **主流做法是把多個 skill 綁在一起。** 你剛才打造的 plugin 只有一個 skill,這其實是比較*少見*的用法。看看任何已安裝 plugin 的 session 裡的 `/help`:你通常會看到像 `document-skills:xlsx`、`document-skills:pdf`、`document-skills:docx` 這類以 plugin 命名空間分組的清單(那一個 plugin 裡就有 16 個 skill);還有 `autoresearch:plan`、`autoresearch:debug`、`autoresearch:fix` 等(共 10 個 skill)。當你有兩三個類似 osquery 這種封裝工具——例如一個給 `osqueryi`、一個給 `kubectl`、一個給 `aws`——這就是把它們捆成一個 plugin(例如叫做 `cli-wrappers`)的自然時機。
   - 當**其他人**也需要用到時 → 把 plugin 資料夾推到一個 git repo,再把它註冊到一個 [plugin marketplace](https://code.claude.com/docs/en/plugin-marketplaces)。
   - 當某個 skill 需要**即時的外部情境資訊**時(例如讀取監控系統或工單系統的資料)→ 在 plugin 裡加入 MCP server 設定(在 plugin 根目錄放一個 `.mcp.json`)。
   - 當某個步驟必須是**確定性(deterministic)**的時(例如永遠要阻擋觸及敏感資料表的查詢)→ 加入一個 hook(在 plugin 根目錄放 `hooks/hooks.json`)。

   多層次應用情境的參考範例:`skills-and-plugins/plugin-examples/team-standards-plugin.md`。

**課後練習**(下課後自行完成):
> 挑一個你不喜歡背語法的 CLI 工具——例如 `kubectl`、`aws`、`gh api`、`jq`、`ffmpeg`、`psql`。依照 osquery 的模式把它包裝成一個 skill。如果你的團隊會用到,再把這個 skill 進一步包裝成 plugin。

#### Part C:Output Styles(輸出風格)(5 分鐘)

> **注意**:在近期版本中,輸出風格改為透過 `/config` → **Output style** 切換(舊版單獨的 `/output-style` 指令已經移除)。系統提示詞(system prompt)在 session 開始時就固定了,所以切換風格**要到下一個 session 才會生效**——切換後請重新啟動 Claude Code。

7. **測試內建的 Output Styles**(Default / Explanatory / Learning):

   在目前的 session 中,執行:
   ```
   /config
   ```
   切到 **Output style**,選擇 **Explanatory**。離開並在此目錄重新啟動 Claude Code,然後問:

   **中文提示詞:**
   > 請解釋天氣 API 整合是如何運作的。

   **English prompt (copy this into Claude Code):**
   ```
   Explain how the weather API integration works
   ```
   注意 Claude 在撰寫程式碼的步驟之間穿插的「Insights(洞見)」內容。

   接著改用 **Learning** 再試一次(`/config` → Output style → Learning,再重新啟動):

   **中文提示詞:**
   > 請解釋天氣 API 整合是如何運作的。

   **English prompt (copy this into Claude Code):**
   ```
   Explain how the weather API integration works
   ```
   同樣的提示詞,但回答方式更具協作性——Claude 可能會插入 `TODO(human)` 標記,要求你自己動手完成一小部分程式碼。

8. **建立自訂 Output Style**:

   **中文提示詞:**
   > 請幫我建立一個名為 'production' 的自訂 output style,要求如下:
   > - 簡潔且以行動為導向
   > - 除非被要求,否則不多做解釋
   > - 假設使用者具備專家級知識
   > - 直接顯示程式碼,不加前言
   > 請把它存到 ~/.claude/output-styles/production.md

   **English prompt (copy this into Claude Code):**
   ```
   Help me create a custom output style called 'production' that:
   - Is concise and action-focused
   - Skips explanations unless asked
   - Assumes expert-level knowledge
   - Shows code without preambles
   Save it to ~/.claude/output-styles/production.md
   ```

   接著執行 `/config` → **Output style** → **production**,重新啟動,並確認新的風格已套用。

#### Part D:Hooks 與自動化(10 分鐘)

9. **設定一個 SessionEnd Hook**:
   ```bash
   # Copy example hook (run from project root)
   mkdir -p ~/.claude/hooks
   cp hooks-examples/session-end-summary.sh ~/.claude/hooks/
   chmod +x ~/.claude/hooks/session-end-summary.sh
   ```

   接著設定它:

   **中文提示詞:**
   > 請幫我在 ~/.claude/settings.json 中加入一個 SessionEnd hook,執行 ~/.claude/hooks/session-end-summary.sh,使用目前的 hook 陣列格式。

   **English prompt (copy this into Claude Code):**
   ```
   Add a SessionEnd hook to my ~/.claude/settings.json that runs ~/.claude/hooks/session-end-summary.sh using the current hook array format
   ```

10. **測試 PreToolUse Hook**——安全性驗證器:
   ```bash
   # Copy security hook (run from project root)
   cp hooks-examples/security-validator.sh ~/.claude/hooks/
   chmod +x ~/.claude/hooks/security-validator.sh
   ```

   設定它:

   **中文提示詞:**
   > 請為 Write 操作加入一個 PreToolUse hook,執行 ~/.claude/hooks/security-validator.sh 來檢查是否有寫死(hardcoded)的機密資訊。請使用目前的 hook 陣列格式,搭配 "if" matcher。

   **English prompt (copy this into Claude Code):**
   ```
   Add a PreToolUse hook for Write operations that runs ~/.claude/hooks/security-validator.sh to check for hardcoded secrets. Use the current hook array format with an "if" matcher.
   ```

   測試它:

   **中文提示詞:**
   > 請建立一個設定檔,內容為:API_KEY = 'sk_live_1234567890abcdef'

   **English prompt (copy this into Claude Code):**
   ```
   Create a config file with: API_KEY = 'sk_live_1234567890abcdef'
   ```
   - 這個 hook 應該會阻擋這個操作並說明原因
   - 改用環境變數的做法再試一次

11. **建立你自己的 Hook**:

   **中文提示詞:**
   > 請建立一個 hook,在任何 Edit 操作之前先執行 prettier 自動格式化 Python 檔案。請把它存到 ~/.claude/hooks/format-python.sh

   **English prompt (copy this into Claude Code):**
   ```
   Create a hook that runs prettier to auto-format Python files before any Edit operation. Save it to ~/.claude/hooks/format-python.sh
   ```

#### Part E:MCP Server 整合(5 分鐘)

> **注意**:MCP Tool Search(延遲載入)目前預設為啟用。Claude 不再一開始就載入所有工具定義,而是依需求動態發現工具——在使用大量 MCP 工具時可以減少約 95% 的 context 用量。

12. **列出並探索 MCP Servers**:
   ```bash
   # List currently configured MCP servers
   claude mcp list
   ```

   接著在 Claude Code 中:

   **中文提示詞:**
   > 目前有哪些可用的 MCP server?它們各自提供哪些工具?

   **English prompt (copy this into Claude Code):**
   ```
   What MCP servers are available and what tools do they provide?
   ```

13. **加入 Context7 MCP Server**(用於取得最新的文件):
   ```bash
   # Add Context7 for fetching latest library docs
   claude mcp add --transport http context7 https://mcp.context7.com/mcp
   ```

   測試它:

   **中文提示詞:**
   > 請用 Context7 查詢 Flask 最新的錯誤處理文件。

   **English prompt (copy this into Claude Code):**
   ```
   Using Context7, look up the latest Flask documentation for error handling
   ```

14. **從 Claude Desktop 匯入**(如果你有安裝 Claude Desktop):
   ```bash
   # Import any MCP servers configured in Claude Desktop
   claude mcp add-from-claude-desktop
   ```

15. **探索 MCP 工具**:

   **中文提示詞:**
   > 請告訴我 MCP server 提供了哪些可用的工具,並示範其中一個。

   **English prompt (copy this into Claude Code):**
   ```
   Show me what tools are available from the MCP servers and demonstrate one
   ```
   - 觀察 MCP 如何擴充 Claude 的能力
   - 注意工具名稱前面的 `mcp__` 前綴

#### Part F:CLAUDE.md、AGENTS.md,以及 Skills 與 Commands 的比較(5 分鐘)

16. **建立 CLAUDE.md**:

   **中文提示詞:**
   > 請為這個天氣應用程式建立一份 CLAUDE.md,內容包含 Python 程式碼規範、相依套件與專案背景資訊。

   **English prompt (copy this into Claude Code):**
   ```
   Create a CLAUDE.md file for this weather app with Python coding standards, dependencies, and project context
   ```

   請注意,內建的 slash command `/init` 也能建立 `CLAUDE.md` 檔案,但你也可以直接請 Claude 幫你建立。

17. **AGENTS.md 陷阱(以及橋接模式)**:

   **中文提示詞:**
   > 這個 repo 裡也有一份 AGENTS.md(Codex 的慣例)。Claude Code 原生並不會讀取它。請更新 CLAUDE.md,加入對 @AGENTS.md 的引用,讓跨工具的慣例可以被一併讀取。並說明你改了什麼、為什麼要這樣改。

   **English prompt (copy this into Claude Code):**
   ```
   This repo also has an AGENTS.md (Codex's convention). Claude Code does not natively read it. Update CLAUDE.md to reference @AGENTS.md so the cross-tool conventions are picked up. Explain what changed and why.
   ```

   觀察 `@filepath` 這種匯入方式如何維持單一事實來源(single source of truth)。

18. **Skill 與舊版 command 的比較**(並列比較):

   **中文提示詞:**
   > 請幫我在 .claude/skills/update-deps/SKILL.md 底下建立一個名為 'update-deps' 的 skill,用來安全地更新 Python 相依套件。請用 frontmatter 限定可用工具範圍(Bash、Read、Edit),並在偵測到 requirements.txt 或 pyproject.toml 時觸發。接著用舊版的 .claude/commands/update-deps.md 檔案建立同樣的工作流程,並說明 skill 具備哪些 command 沒有的能力。

   **English prompt (copy this into Claude Code):**
   ```
   Help me create a skill called 'update-deps' under .claude/skills/update-deps/SKILL.md for updating Python dependencies safely. Use frontmatter to scope tools (Bash, Read, Edit) and trigger on requirements.txt and pyproject.toml. Then create the same workflow as a legacy .claude/commands/update-deps.md file and explain which capabilities the skill has that the command doesn't.
   ```

   這個對比——同樣的自動化,兩種不同形式——正是這次合併的核心精神。

#### Part G:結合所有工具的功能強化(5 分鐘)

18. **綜合性強化**:

   現在請結合你學到的所有新工具,搭配 Plan Mode 使用:

   **中文提示詞:**
   > 請用 Plan Mode,為這個應用程式加入完整的錯誤處理與結構化日誌記錄。安全性 hook 應該要驗證沒有新增任何機密資訊,完成後請用該 skill 產生 API 文件。

   **English prompt (copy this into Claude Code):**
   ```
   Using Plan Mode, add comprehensive error handling and structured logging to this application. The security hook should verify no secrets are added, and generate API documentation using the skill when done.
   ```

   - 觀察多個進階功能如何協同運作
   - 留意 subagent 的選擇、skill 的啟用,以及 hook 的執行

#### Part H:Agent Teams(10 分鐘)

> **注意**:Agent Teams 是一項研究預覽(research preview)功能。請用以下方式啟用:
> ```bash
> export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
> ```

19. **啟動一個 Agent Team**:

   切換到 `exercises/java/certificate-service` 目錄:

   **中文提示詞:**
   > 請建立一個 agent 團隊來改善這個專案。一個 agent 負責檢視測試套件並找出涵蓋範圍的缺口,另一個負責檢查程式碼的安全性問題,第三個負責更新文件。請協調彼此的工作,完成後給我一份摘要。

   **English prompt (copy this into Claude Code):**
   ```
   Create a team of agents to improve this project. One agent should review
   the test suite and identify coverage gaps, another should review the code
   for security issues, and a third should update the documentation.
   Coordinate the work and give me a summary when done.
   ```

   觀察重點:
   - 主導(lead)agent 會建立任務清單並分派給團隊成員
   - 每個團隊成員都在各自獨立的 context 中運作
   - 團隊成員完成任務後會回報結果
   - 主導 agent 會整合彙總所有結果

20. **監控團隊進度**:

   在團隊工作期間,觀察:
   - 輸出中任務狀態的更新
   - agent 之間的訊息往來(團隊成員之間的私訊)
   - 閒置的團隊成員如何在被指派新工作時重新啟動
   - 帶有相依關係的共用任務清單

21. **較簡化的團隊練習**(時間不夠時的替代方案):

   **中文提示詞:**
   > 請建立一個有兩個 agent 的團隊:一個負責為 certificate controller 加入輸入驗證,另一個負責為該驗證邏輯撰寫測試。負責測試的 agent 應該要等到負責驗證的 agent 完成後才開始。

   **English prompt (copy this into Claude Code):**
   ```
   Create a team with two agents: one to add input validation to the
   certificate controller, and another to write tests for that validation.
   The test agent should wait until the validation agent finishes.
   ```

   這個練習展示了任務相依關係(`blocks`/`blockedBy`)。

22. **背景 Agent 與 Worktree 隔離**:
   ```bash
   # Start Claude in an isolated worktree
   claude -w
   ```

   **中文提示詞:**
   > 請把 PdfService 重構為使用 builder pattern,然後執行所有測試。

   **English prompt (copy this into Claude Code):**
   ```
   Refactor the PdfService to use the builder pattern, then run all tests
   ```
   - 注意你目前是在一個獨立目錄中的獨立分支上工作
   - 這些變更不會影響你主要的工作目錄(working tree)
   - 結束時系統會詢問你要保留還是移除這個 worktree

#### Part I:Surfaces 與遠端工作流程(10 分鐘,選讀)

23. **探索 `/powerup`**(自學功能):
   ```
   /powerup
   ```
   - 瀏覽關於 Claude Code 功能的互動式課程
   - 試試一個你還沒用過的功能課程

24. **試試 Remote Session(遠端連線)**(若你有 claude.ai/code 的存取權限):
   ```bash
   # Start a cloud session from your terminal
   claude --remote "Analyze the weather-app for potential performance improvements"
   ```
   - 觀察這個 session 是在 Anthropic 雲端上執行的
   - 造訪 claude.ai/code,在瀏覽器中查看這個 session
   - 試試 `/teleport`,把它拉回你的終端機

25. **討論:Surfaces 與 Dispatch**:
   - 複習這 5 種 surface(操作介面):CLI、VS Code、JetBrains、桌面應用程式、Web
   - 討論 Dispatch:把任務從手機發送到桌面裝置
   - 你會在什麼情況下使用哪一種 surface?
   - 排程任務(scheduled task)在不同 surface 之間有什麼差異?

### 預期成果 (Expected Outcomes)

完成這個 lab 之後,你將能夠:
- 精通 Plan Mode,並理解 subagent 架構
- 知道何時、如何運用 Skills 取得特定領域的專業能力
- 理解 plugin 系統如何促成團隊協作
- 針對不同情境自訂 output style
- 運用 hooks 實現工作流程自動化
- 設定並使用 MCP server 來擴充能力
- 用 CLAUDE.md 建立可重複使用的專案設定
- 為常見工作流程打造 skill(並可對照選讀的 `.claude/commands/` 舊版形式)
- 協同運用多項進階功能
- **啟動並協調 Agent Teams 進行平行作業**
- **運用 worktree 隔離進行安全實驗**
- **執行背景 agent 以支援並行工作流程**
- **理解 Claude Code 的 5 種 surface,以及各自的使用時機**
- **運用 `/powerup` 進行自主學習**

### 疑難排解 (Troubleshooting)

**Skill 沒有啟用?**
- 檢查 SKILL.md 是否有正確的 YAML frontmatter
- 確認 skill 目錄位於 `~/.claude/skills/`
- 問問 Claude 這個 skill 是否已載入:`/skills list`(若有支援此指令)

**Hook 沒有執行?**
- 確認 hook 腳本有執行權限:`chmod +x hook.sh`
- 檢查 settings.json 的語法是否是合法的 JSON
- 檢視 hook 的輸出——錯誤訊息會以使用者訊息的形式出現

**Output style 沒有改變?**
- 確認檔案位於 `~/.claude/output-styles/`(專案範圍則是 `.claude/output-styles/`)
- 檢查 YAML frontmatter 格式
- **重新啟動 Claude Code**——output style 是在 session 開始時就設定好的;在對話中途變更要等到下一個 session 才會生效
- 透過 `/config` → **Output style** 確認選到的是正確的風格

**MCP server 無法運作?**
- 執行 `claude mcp list` 確認 server 是否已設定
- 確認遠端 server 是否可連線(網路/防火牆設定)
- 若是本機 server,確認該指令存在且可執行
- 新增 MCP server 後請重新啟動 Claude Code
- 注意:MCP Tool Search(延遲載入)代表工具要用到時才會顯示

**Agent Teams 無法啟動?**
- 確認環境變數:`echo $CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS`
- 必須在啟動 Claude Code 之前就設為 `1`
- Team 功能需要足夠的方案額度(每個團隊成員都會各自消耗 token)
- 如果團隊成員看起來卡住了,主導 agent 通常會自動重試或重新分派

**Worktree 出問題?**
- 使用 `claude -w` 必須位於一個 git repository 中
- Worktree 會建立在該 repo 底下的 `.claude/worktrees/`
- 如果有 worktree 沒有被清除,可以用 `git worktree list` 和 `git worktree remove` 處理

[← 回到目錄](#table-of-contents)

## 成功要訣 (Tips for Success)

### 有效的提示技巧 (Effective Prompting)
- 具體說明你想達成的目標
- 提供關於你的目標與限制的背景資訊
- 針對複雜任務採用反覆修正(iterative refinement)
- 盡可能提供範例

### 最佳實務 (Best Practices)
- 在進行重大變更前先確保 git 狀態乾淨
- 開發過程中定期建立 commit 檢查點
- 接受前務必審視所有 AI 產生的程式碼
- 徹底測試產生出來的程式碼

### 常見問題與解法 (Common Issues and Solutions)

**問題**:Claude Code 不理解這個專案
**解法**:先請它探索這個專案:「Analyze this project structure」

**問題**:產生的程式碼不符合專案慣例
**解法**:建立一份包含你的程式碼規範的 CLAUDE.md 檔案

**問題**:程式碼產生後測試失敗
**解法**:請 Claude 修正:「These tests are failing, please analyze and fix them」

**問題**:程式碼太冗長或未經優化
**解法**:要求精煉:「Make this code more concise and efficient」

## 後續步驟 (Next Steps)

完成這些 lab 之後:

1. **定期練習**:在日常開發任務中使用 Claude Code
2. **與團隊分享**:向同事介紹有效的工作流程
3. **客製化**:建立專案專屬的 CLAUDE.md 檔案(適用時可搭配 `@AGENTS.md` 橋接模式)以及 skill
4. **持續迭代**:根據成果精進你的提示技巧
5. **保持更新**:持續關注 Claude Code 的更新與新功能

## 延伸資源 (Additional Resources)

- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code)
- [Best Practices Guide](https://www.anthropic.com/engineering/claude-code-best-practices)
- [MCP Server Directory](https://github.com/modelcontextprotocol/servers)