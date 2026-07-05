# Webinar Demo Scripts(網路研討會示範腳本)

## Demo 1:Zero to Hero(網頁應用程式)
**Directory**: `~/temp/lyrics-demo`(重新建立一個)

**Script**:
1.  `mkdir -p ~/temp/lyrics-demo && cd ~/temp/lyrics-demo`
2.  `claude`
3.  **提示詞(中文)**:「請建立一個顯示歌詞的簡單網頁應用程式,介面要乾淨、走深色模式。提供 Next(下一行)和 Previous(上一行)按鈕來切換歌詞行,再加一個大的 Play/Pause 按鈕,按下後每 3 秒自動往下一行播放。」
    **Prompt (English, type this into Claude Code)**: "Create a simple web app that displays a song's lyrics. It should have a clean, dark-mode interface. Include Next and Previous buttons to cycle through lines, and a big Play/Pause button that auto-advances the lyrics every 3 seconds."
4.  *等待生成完成。*
5.  執行 `python3 -m http.server`(或 `npx serve`),打開 localhost 的網址。
6.  **精修調整(中文)**:「這個很不錯。請在畫面下方加一個進度條,顯示目前播放到整首歌的哪個位置。」
    **English**: "This is great. Please add a progress bar at the bottom showing how far we are through the song."
7.  *展示更新後的介面。*
8.  **加入 Playwright MCP**:`claude mcp add playwright -- npx -y @anthropic-ai/mcp-server-playwright`
9.  **測試介面(中文)**:「請用 Playwright MCP 來測試這個歌詞顯示應用程式。確認 Next/Previous 按鈕能正常運作,而且自動播放能正確地往下一行前進。」
    **English**: "Use the Playwright MCP to test the lyrics display app. Verify that the Next/Previous buttons work and that auto-play advances the lyrics correctly."
10. *展示產生出來的測試在應用程式上執行的過程。*

**重點提示**:
- 完全不需要準備樣板(boilerplate)。
- CSS/JS 都自動處理好了。
- 展示反覆精修(iterative refinement)的流程。
- MCP 能擴充 Claude 的能力(這裡用 Playwright 做 UI 測試)。

---

## Demo 2:舊有程式碼分析
**Directory**: `exercises/java/shopping-service`

**Script**:
1.  `cd exercises/java/shopping-service`
2.  `claude`
3.  **提示詞(中文)**:「請分析這個專案。它用的是什麼框架?主要的商業邏輯是什麼?」
    **English**: "Analyze this project. What framework is it using and what is the main business logic?"
4.  *強調重點分析結果。*
5.  **視覺化(中文)**:「請畫一張 Mermaid 圖,呈現這個系統的高階架構,以及各個元件之間如何互動。」
    **English**: "Create a Mermaid diagram showing the high-level architecture of the system and how the components interact."
6.  *在終端機展示渲染出來的 Mermaid 圖。*
7.  **先建分支**:`git checkout -b demo-refactor`
8.  **重構(中文)**:「`ProductService.groovy` 裡的 `updateProduct` 方法寫得很亂。請用比較現代的寫法重構,讓它更易讀、更穩健。」
    **English**: "The `updateProduct` method in ProductService.groovy is messy. Please refactor it to be more readable and robust using modern idioms."
9.  *展示 diff。*
10. **測試(中文)**:「請幫這個 service 產生一份 Spock 規格測試(單元測試)。」
    **English**: "Generate a Spock specification (unit test) for this service."
11. **自訂 Slash Command**:「接下來我示範怎麼自動化常見的工作流程。」
12. 展示 `/commit` 指令:輸入 `/commit`,示範自訂 slash command 如何自動產生一則符合慣例的 commit 訊息。
13. *說明團隊可以透過 repo 裡的 `.claude/commands/` 分享指令。*

**重點提示**:
- 支援多種語言(Java/Groovy)。
- 理解舊有框架。
- 分支優先(branch-first)工作流程,安全地進行實驗。
- 自訂 slash command 能自動化重複性任務。

---

## Demo 2.5:用 Skills 做安全性檢查
**Directory**: `exercises/python/flask-api`

**Script**:
1.  `cd exercises/python/flask-api`
2.  `claude`
3.  **鋪陳情境**:「這是一支快速寫成的 Flask API。我們來看看有沒有安全性問題。」
4.  **呼叫 Skill(中文)**:「請用 security-review 這個 skill 來審查這份程式碼庫。」
    **English**: "Use the security-review skill to audit this codebase."
5.  *觀察 Claude 找出漏洞並標示嚴重程度。*
6.  *強調一個關鍵發現(通常是 SQL injection 或寫死的機密資訊)。*
7.  **修一個問題(中文)**:「請修復你剛才找到最嚴重的那個漏洞。」
    **English**: "Fix the most critical vulnerability you found."
8.  *展示含修復內容的 diff。*

**重點提示**:
- **Skills** 提供領域知識與結構化的工作流程。
- Skills 放在 `.claude/skills/`,可以跨團隊分享。
- 安全性審查能在問題進到正式環境之前就先攔下來。
- Skills 對比 Slash Commands:Skills 能提供更豐富的情境與指引。

---

## Demo 3:進階 Agentic 工作流程
**Directory**: `exercises/python/weather-app`

**Script**:
1.  `cd exercises/python/weather-app`
2.  `claude`
3.  **即時測試(中文)**:「我已經設定好 `OPENWEATHERMAP_API_KEY` 這個環境變數了。請幫我抓波士頓目前的天氣,驗證 API 能不能正常運作。」
    **English**: "My `OPENWEATHERMAP_API_KEY` environment variable is set. Fetch the current weather for Boston to verify the API works."
4.  *展示即時的 API 回應。*
5.  **啟用 Plan Mode**:按 `Shift+Tab+Tab`。
6.  **提示詞(中文)**:「請規劃一次全面性的更新:
    1. 幫 API 呼叫加上重試機制。
    2. 把天氣結果快取到本機的 JSON 檔案,避免太頻繁打 API。
    請用 Context7 MCP 查一下 'tenacity'(一個 Python 重試函式庫)的最新文件。」
    **English**: "Plan a comprehensive update:
    1. Add a retry mechanism to the API calls.
    2. Cache the weather results in a local JSON file to avoid hitting the API too often.
    Use the Context7 MCP to check the latest docs for 'tenacity' (a Python retry library)."
7.  *帶學員看過 Claude 提出的計畫。*
8.  *核准並執行這個計畫。*
9.  *展示最終的變更,並驗證應用程式仍能正常運作。*

**重點提示**:
- **Plan Mode**:面對複雜變更時,先思考再動手。
- **Context7 MCP**:抓取最新的函式庫文件。
- **Human-in-the-loop(人在迴路中)**:計畫要先經過你核准才會執行。
