# Claude Code Training Course

一套完整的訓練簡報與實作 Lab 教材,教你在專業軟體開發工作流程中使用 Claude Code。

## 🎯 你將學到什麼

這門課程教專業開發者如何:
- 用 Claude Code 從零打造完整專案
- 在 AI 協助下探索、理解複雜的程式碼庫
- 實踐「分支優先(branch-first)」工作流程,安全地進行實驗
- 產生完整的測試與文件
- 重構舊有程式碼、現代化既有應用程式
- 使用 Plan Mode、自訂指令等 Claude Code 進階功能
- 用 Skills 與 Plugins 擴充能力,打造專屬工作流程
- 依不同學習需求客製化輸出風格(output styles)
- 理解並運用 subagent 處理複雜的多步驟任務
- 用 hooks 與事件驅動工作流程實現精細的自動化

## 🚀 課程教材

本 repo 包含 Claude Code Training 課程的所有教材:

- **`slides.md`**:主要的 Slidev 簡報,內含互動示範
- **`lab_handout.md`**:由淺入深的實作 Lab
- **`instructor-guide.md`**:講師示範用的教學指引,搭配真實程式碼庫練習
- **`half-day-outline.md`**:半天課程的精簡大綱
- **`events/`**:各場活動的說明與課程配置
- **`custom-commands.md`**:展示強大的自訂 slash command,用於工作流程自動化
- **`commands/`**:給學生直接使用的自訂指令檔
- **`skills-and-plugins/`**:自訂 skills 與 plugin 設定範例
- **`hooks-examples/`**:進階 hook 模式,用於工作流程自動化
- **`exercises/`**:多樣化的範例專案集合:
  - **Python**:Flask 網頁應用(`weather-app`)與舊版 API(`flask-api`)
  - **JavaScript/TypeScript**:互動式網頁應用(`lyrics-trainer`)
  - **Java**:現代化 Spring Boot 服務(`certificate-service`)與舊版 Grails 應用(`shopping-service`)

## 🏃‍♀️ 執行簡報

1.  **安裝相依套件:**
    ```bash
    pnpm install
    ```

2.  **啟動簡報:**
    ```bash
    pnpm dev
    ```

3.  在瀏覽器開啟 <http://localhost:3030>

### 📄 最新 PDF

每當 `slides.md` 被合併進 `main` 分支,系統就會自動重新產生簡報 PDF,並附加到一個持續更新的 release 上。固定下載網址:

**<https://github.com/kousen/claude-code-training/releases/latest/download/slides-export.pdf>**

PDF **不會**提交進 repo——它只存放在 [GitHub Releases](https://github.com/kousen/claude-code-training/releases/tag/slides-latest),由 [`.github/workflows/build-slides-pdf.yml`](.github/workflows/build-slides-pdf.yml) 建置。

## 📚 開始進行 Lab

### 先備條件
- 已安裝並設定好 Claude Code
- 已設定 API key:`export ANTHROPIC_API_KEY="your-key"`
- 具備 Python、JavaScript/TypeScript、Java 的開發環境
- VS Code(選用,用於 IDE 整合示範)
- Docker(選用,用於 MCP 與容器化工作流程範例)

### Lab 結構
`lab_handout.md` 包含六個由淺入深的 Lab:

0. **從零開始建立專案** - 打造一個歌詞顯示 App(重現 `lyrics-trainer` 的起源故事)
1. **Claude Code 基礎** - 介面操作與專案探索
2. **程式碼探索** - 理解複雜的程式碼庫
3. **產生測試** - 用 AI 自動產生測試
4. **建立文件** - 專業的文件撰寫工作流程
5. **舊有程式碼重構** - 現代化 Grails/Groovy 應用程式
6. **進階工作流程** - Plan Mode、Skills、Plugins、Output Styles、Hooks、CLAUDE.md,以及自訂指令

### 自訂指令
學生可以探索並使用預先寫好的自訂 slash command:
- 把指令從 `commands/` 複製到 `~/.claude/commands/`
- 詳細說明與使用範例請見 `custom-commands.md`
- 指令涵蓋 Java 現代化、Spring 產生器、安全性檢查等

### 教學筆記
`instructor-guide.md` 檔案包含詳細的講師指引,附上具體的提示詞,並以 `flask-api` 專案為主軸,設計了一段循序漸進的教學情境。

## 🏗️ 課程理念

- **分支優先(Branch-First)工作流程**:強調透過 Git 分支安全地進行實驗
- **實務學習**:橫跨多種語言與框架的真實世界專案
- **由淺入深**:從簡單任務逐步邁向企業級進階工作流程
- **最佳實踐**:專業開發模式與安全性考量
- **擴充性優先**:Skills 與 plugin 提供可持久保存、重複使用的領域知識
- **適應性學習**:Output styles 與 hooks 能適應不同的學習情境
- **智慧自動化**:Subagent 自動處理專項任務,達到最佳效能

## 👤 作者

**Ken Kousen**
- Email: ken.kousen@kousenit.com
- Website: kousenit.com
- Course: Professional Claude Code Training
