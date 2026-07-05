# Claude Code Skills —— 常見問題

---

## 一般問題

- **問題**:什麼是 Claude Code Skills?
- **回答**:Skills 是專門的能力,能延伸 Claude Code 在特定任務上的功能,例如文件產生、設計、測試,以及開發工作流程。它們提供超越 Claude 基礎能力的領域知識與工具。

---

- **問題**:我該怎麼在 Claude Code 裡使用一個 Skill?
- **回答**:只要請 Claude 執行一項符合某個 skill 領域的任務,或直接用名稱明確要求某個 skill 即可。Claude 會自動呼叫對應的 skill,並依照它的專門指示行動。

---

- **問題**:Skills 是從哪裡來的?
- **回答**:Skills 可以來自 Anthropic Marketplace(由 Anthropic 預先建置),也可以是使用者在自己本機的 `.claude/` 設定目錄裡自訂的。

---

## 文件類 Skills

- **問題**:Claude Code 能透過 Skills 處理哪些文件格式?
- **回答**:Claude Code 透過專門的文件 skill,支援 Excel 試算表(.xlsx)、Word 文件(.docx)、PowerPoint 簡報(.pptx),以及 PDF 檔案。

---

- **問題**:Claude Code 能建立含公式的試算表嗎?
- **回答**:可以,`document-skills:xlsx` 這個 skill 支援建立含公式、格式設定、資料分析,以及視覺化能力的試算表。

---

- **問題**:Claude Code 能填寫 PDF 表單嗎?
- **回答**:可以,`document-skills:pdf` 這個 skill 能填寫 PDF 表單、擷取文字與表格、建立新的 PDF,以及合併或拆分現有文件。

---

## 創意與設計類 Skills

- **問題**:Claude Code 能建立視覺設計與美術作品嗎?
- **回答**:可以,`canvas-design` 這個 skill 能以 PNG/PDF 格式建立海報、視覺藝術與設計,而 `algorithmic-art` 則能用 p5.js 產生以程式碼為基礎的生成藝術。

---

- **問題**:Claude Code 能製作動態 GIF 嗎?
- **回答**:可以,`slack-gif-creator` 這個 skill 能建立針對 Slack 最佳化的動態 GIF,附有檔案大小限制的驗證機制,以及可組合的動畫元件。

---

## 開發類 Skills

- **問題**:Claude Code 能幫我打造自己的 Skills 嗎?
- **回答**:可以,`skill-creator` 這個 skill 提供指引,協助建立有效的自訂 skill,用專門的知識與工作流程延伸 Claude 的能力。

---

- **問題**:`mcp-builder` 這個 skill 是做什麼用的?
- **回答**:`mcp-builder` 這個 skill 協助你建立 MCP(Model Context Protocol)server,讓 Claude 能透過設計良好的工具跟外部服務互動,同時支援 Python(FastMCP)和 Node/TypeScript。

---

- **問題**:Claude Code 能測試網頁應用程式嗎?
- **回答**:可以,`webapp-testing` 這個 skill 用 Playwright 跟本機的網頁應用程式互動並進行測試,支援 UI 驗證、截圖擷取,以及瀏覽器日誌檢視。

---

## 主題與品牌類 Skills

- **問題**:我能對 Claude 建立的文件套用一致的樣式嗎?
- **回答**:可以,`theme-factory` 這個 skill 提供 10 種預設主題,也能為簡報、文件、報告、HTML 頁面即時產生自訂主題。

---

- **問題**:Anthropic 有提供品牌指南作為 skill 嗎?
- **回答**:有,`brand-guidelines` 這個 skill 會把 Anthropic 官方的品牌色彩與字體套用到適合呈現 Anthropic 風格的產物上。

---

## 自訂 Skills

- **問題**:我能建立自己的自訂 Skills 嗎?
- **回答**:可以,你可以在自己的 `.claude/` 目錄裡定義自訂 skill。關於結構、prompt、最佳實踐的指引,可以使用 `skill-creator` 這個 skill。

---

- **問題**:我該怎麼跟團隊分享 Skills?
- **回答**:Skills 可以提交進專案的 `.claude/` 目錄,或是透過你組織的 plugin marketplace 設定來分享。

---

## 可用性與存取權限

- **問題**:所有 Claude Code 使用者都能用所有的 Skills 嗎?
- **回答**:來自 Anthropic 的 marketplace skill,一般 Claude Code 使用者都能使用。有些 skill 可能需要啟用特定的 plugin 或設定。

---

- **問題**:我該怎麼查看目前有哪些 Skills 可用?
- **回答**:直接問 Claude Code「有哪些 skill 可用?」,它就會列出目前從 Anthropic marketplace 和任何使用者自訂設定載入的所有 skill。

---

*最後更新:2024 年 12 月*
