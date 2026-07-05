# Claude Code 教學課程:示範與練習

本文件整理了 `exercises` 目錄下各專案的建議示範與練習。這些專案涵蓋多種語言、框架與程式碼品質,非常適合用來展現 AI 程式設計助理的能力。

---

### 核心最佳實務:「先開分支」的工作流程

在開始任何涉及大幅程式碼變更的練習之前,請養成建立新 Git 分支的習慣。這是你能採取的最重要的安全措施——它能讓你的工作彼此隔離、放心大膽地實驗,萬一行不通也能輕鬆捨棄變更,而完全不會影響 `main` 分支。

**練習建議的分支策略:**

由於這是一套訓練課程,同一個 repository 裡放了多個專案,建議採用簡單的本機分支方式:

1. **每個練習都建立一個分支:** 依練習內容使用具描述性的名稱
   - 範例:`flask-api-refactor`、`weather-app-forecast`、`lyrics-trainer-debug`

2. **在本機工作即可:** 不需要 push 分支——這只是用於練習與實驗

3. **輕鬆重來:** 如果想要重新開始,只需要:
   ```bash
   git checkout main
   git checkout -b new-attempt
   ```

4. **邊做邊 commit:** 為你的進度建立檢查點
   ```bash
   git commit -m "test: add pytest suite"
   git commit -m "refactor: extract database logic"
   ```

**中文提示詞:** 使用 git 建立一個名為 'flask-api-refactor' 的新功能分支並切換過去。

**English prompt (copy this into Claude Code):** `Using git, create a new feature branch called 'flask-api-refactor' and switch to it.`

---

### 1. Python:`flask-api`(「糟糕」專案)

**主要示範素材。** 這個專案很適合用來示範大規模重構、程式碼清理,以及加入基礎最佳實務。用這個專案來說一個持續改善的故事。

**建議示範與練習:**

*   **示範:初步診斷與理解**
    *   **中文提示詞:** 分析這個專案,找出在程式碼品質、安全性與可維護性方面前 3-5 個需要改善的地方。
    *   **English prompt (copy this into Claude Code):** `Analyze this project and identify the top 3-5 areas for improvement in terms of code quality, security, and maintainability.`

*   **示範:先開分支求安全**
    *   在做任何變更之前,示範「先開分支」的工作流程。
    *   **中文提示詞:** 使用 git 建立一個名為 'flask-api-refactor' 的新功能分支並切換過去。
    *   **English prompt (copy this into Claude Code):** `Using git, create a new feature branch called 'flask-api-refactor' and switch to it.`

*   **練習:建立安全網(撰寫測試)**
    *   **中文提示詞:** 為 app.py 裡的主要端點撰寫單元測試,使用 pytest 框架,並 mock 掉所有資料庫互動。
    *   **English prompt (copy this into Claude Code):** `Write unit tests for the main endpoints in app.py. Use the pytest framework and mock any database interactions.`

*   **示範:大規模重構**
    *   **中文提示詞:** 既然我們已經有測試了,來重構 app.py 吧。把資料庫邏輯、模型與 API 路由拆分到新應用程式結構下各自獨立的模組中。
    *   **English prompt (copy this into Claude Code):** `Now that we have tests, let's refactor app.py. Separate the database logic, models, and API routes into their own modules within a new application structure.`

*   **練習:Git 整合——提交變更**
    *   重構完成後,讓學生使用助理來提交他們的工作成果。
    *   **中文提示詞:** 用一則描述本次重構內容的 Conventional Commit 訊息,提交這個分支上的變更。
    *   **English prompt (copy this into Claude Code):** `Commit the changes on this branch with a Conventional Commit message that describes the refactoring.`

*   **練習:撰寫文件**
    *   **中文提示詞:** 為這個專案建立一份完整的 README.md,包含安裝設定說明與 API 端點文件。
    *   **English prompt (copy this into Claude Code):** `Create a complete README.md for this project, including setup instructions and API endpoint documentation.`

*   **練習:弱點修復**
    *   這個練習示範了真實世界中的安全性工作流程。
    *   **步驟一:找出弱點。** 讓學生請助理檢查有沒有過時的套件。
    *   **中文提示詞:** 分析 requirements.txt 檔案。這些套件是最新的嗎?這些特定版本有沒有已知的安全漏洞?
    *   **English prompt (copy this into Claude Code):** `Analyze the requirements.txt file. Are these packages up-to-date? Are there any known security vulnerabilities in these specific versions?`
    *   **步驟二:規劃升級。** 請助理擬定一份把套件升級到安全版本的計畫。
    *   **中文提示詞:** 擬定一份計畫,把 requirements.txt 裡的套件升級到最新的安全版本。有哪些可能造成 breaking change 的地方需要注意?
    *   **English prompt (copy this into Claude Code):** `Create a plan to upgrade the packages in requirements.txt to the latest secure versions. What are the potential breaking changes I should be aware of?`
    *   **步驟三:執行升級。** 讓學生指示助理執行升級。
    *   **中文提示詞:** 現在請把 requirements.txt 更新到 Flask、Werkzeug 與 MarkupSafe 最新的穩定安全版本。
    *   **English prompt (copy this into Claude Code):** `Now, please update the requirements.txt file to the latest stable and secure versions of Flask, Werkzeug, and MarkupSafe.`
    *   **步驟四:驗證修復結果。** 更新完成後,學生應該執行測試,確認應用程式仍然正常運作。
    *   **中文提示詞:** 執行測試,確認升級後應用程式仍然可以正常運作。
    *   **English prompt (copy this into Claude Code):** `Run the tests to ensure the application is still functional after the upgrade.`

---

### 2. Python:`weather-app`(「新手」專案)

這個專案很適合示範如何一步步逐步加入功能,以及如何處理不同類型的檔案。

**建議示範與練習:**

*   **練習:影像分析——從線框圖到程式碼**
    *   使用提供的線框圖(wireframe)來產生初版 UI。
    *   **中文提示詞:** 分析 weather-app-wireframes.jpg,並產生首頁主頁面的 HTML 與 CSS。
    *   **English prompt (copy this into Claude Code):** `Analyze the weather-app-wireframes.jpg and generate the HTML and CSS for the main home page.`

*   **練習:新增功能**
    *   **中文提示詞:** 修改這個應用程式,新增一個從主要城市天氣頁面連結過去的五日預報頁面。
    *   **English prompt (copy this into Claude Code):** `Modify the application to add a 5-day forecast page that is linked from the main city weather view.`

*   **示範:錯誤處理與強健性**
    *   **中文提示詞:** 為取得天氣資料的邏輯加上錯誤處理。如果外部 API 失敗或回傳錯誤,顯示一個對使用者友善的錯誤頁面。
    *   **English prompt (copy this into Claude Code):** `Add error handling to the weather data fetching logic. If the external API fails or returns an error, display a user-friendly error page.`

---

### 3. JavaScript/TypeScript:`lyrics-trainer`

一個具有既有測試套件的現代網頁專案,很適合示範在真實、當代技術棧上的工作流程。

**建議示範與練習:**

*   **示範:搭配既有測試套件工作**
    *   **中文提示詞:** 檢視 tests/ 目錄下既有的測試。接著,為 src/script.ts 撰寫一個新的測試檔案,驗證主要應用程式邏輯。
    *   **English prompt (copy this into Claude Code):** `Review the existing tests in the tests/ directory. Now, write a new test file for src/script.ts that verifies the main application logic.`

*   **練習:除錯**
    *   刻意加入一個 bug,讓學生使用助理與測試套件找出並修復它。
    *   **中文提示詞:** 使用者輸入時歌詞沒有正確往前推進。先執行測試確認確實失敗,再分析 src/script.ts 找出並修復這個 bug。
    *   **English prompt (copy this into Claude Code):** `The lyrics are not advancing correctly when the user types. Run the tests to confirm the failure, then analyze src/script.ts to find and fix the bug.`

---

### 4. Java:`shopping-service`(舊版 Grails 專案)

這個專案是經典的「舊系統現代化」情境,很適合示範 AI 助理如何充當老舊或不熟悉技術的專業顧問。

**建議示範與練習:**

*   **示範:「教我這個框架」**
    *   **中文提示詞:** 這是一個 Grails 專案。請解釋 'grails-app/controllers'、'grails-app/domain' 與 'grails-app/views' 這些關鍵目錄的用途。
    *   **English prompt (copy this into Claude Code):** `This is a Grails project. Explain the purpose of the key directories like 'grails-app/controllers', 'grails-app/domain', and 'grails-app/views'.`

*   **練習:理解並轉譯程式碼**
    *   **中文提示詞:** 解釋 ProductController.groovy 這個檔案。它主要有哪些 action?把其中的 'list' action 轉換成 Java 搭配 Spring Boot 的對應寫法。
    *   **English prompt (copy this into Claude Code):** `Explain the ProductController.groovy file. What are its main actions? Translate the 'list' action to an equivalent in Java with Spring Boot.`

*   **示範:現代化計畫**
    *   **中文提示詞:** 一步一步思考,擬定一份詳細計畫,把這個 Grails 專案遷移到現代化的 Spring Boot 應用程式。新的應用程式應該提供 JSON REST API,而不是伺服器端 view。
    *   **English prompt (copy this into Claude Code):** `Think step-by-step and create a detailed plan to migrate this Grails project to a modern Spring Boot application. The new application should provide a JSON REST API instead of server-side views.`

---

### 5. Java:`certificate-service`(現代 Spring Boot 專案)

這個專案代表當前常見的技術棧,很適合示範進階、符合最佳實務的開發工作流程。

**建議示範與練習:**

*   **示範:進階測試產生**
    *   **中文提示詞:** 為 CertificateService 類別撰寫測試。使用 Mockito mock 掉 repository 相依,並驗證 service 的方法有被正確呼叫。
    *   **English prompt (copy this into Claude Code):** `Write a test for the CertificateService class. Use Mockito to mock the repository dependency and verify that the service's methods are called correctly.`

*   **練習:處理建置檔案**
    *   **中文提示詞:** 為這個專案加入 Spring Boot Actuator 相依套件。正確修改 build.gradle.kts 檔案以納入它。
    *   **English prompt (copy this into Claude Code):** `Add the Spring Boot Actuator dependency to this project. Modify the build.gradle.kts file correctly to include it.`

*   **練習:用自訂指令自動化工作流程**
    *   展示如何建立一個自訂的、專案專屬的指令(command)。
    *   **中文提示詞:** 建立一個名為 /newcert 的專案層級自訂指令。當我執行 '/newcert PDF' 時,它應該在對應目錄下自動產生新的 PdfCertificateController.java 與 PdfCertificateService.java。
    *   **English prompt (copy this into Claude Code):** `Create a project-level custom command named /newcert. When I run '/newcert PDF', it should scaffold a new PdfCertificateController.java and a PdfCertificateService.java in the appropriate directories.`

*   **示範:部署與 DevOps 工作**
    *   **中文提示詞:** 首先,解釋 heroku-deploy.sh 這個腳本。接著,建立一個多階段(multi-stage)Dockerfile,有效率地建置並執行這個 Spring Boot 應用程式。
    *   **English prompt (copy this into Claude Code):** `First, explain the heroku-deploy.sh script. Then, create a multi-stage Dockerfile to build and run this Spring Boot application efficiently.`

---

## 進階功能示範

本節涵蓋 Claude Code 最新功能的示範:Skills、Plugins、Output Styles、Hooks 與 Subagents。這些示範展示了適合企業開發團隊的尖端能力。

---

### 6. Skills:持續性的領域知識

**專案:** 任何專案皆可(以 Java 的 `certificate-service` 示範)

Skills 提供持續存在、可重複使用的知識,會在情境相關時自動啟用。它們採用三層式載入系統以提升效率。

**示範流程:**

*   **示範:內建 Skills——文件產生**
    *   展示內建 skill 如何自動啟用
    *   **中文提示詞:** 建立一份記錄 certificate service API 的專業 PDF 報告。包含端點說明、請求/回應範例,以及使用說明。
    *   **English prompt (copy this into Claude Code):** `Create a professional PDF report documenting the certificate service API. Include endpoint descriptions, request/response examples, and usage instructions.`
    *   **觀察:** PDF skill 自動載入
    *   **重點提示:** 不需要手動啟用 skill——它是依情境自動觸發的

*   **示範:安裝自訂 Skill**
    ```bash
    # Show the skill directory structure
    ls -la skills-and-plugins/spring-boot-skill/

    # Install it locally
    cp -r skills-and-plugins/spring-boot-skill ~/.claude/skills/
    ```

    *   **中文提示詞:** 建立一個新的 Spring Boot REST controller,處理訓練證書並具備完整的 CRUD 操作。
    *   **English prompt (copy this into Claude Code):** `Create a new Spring Boot REST controller for handling training certificates with full CRUD operations.`
    *   **觀察:** Spring Boot skill 啟用,自動套用團隊標準
    *   **重點提示:** 注意 constructor injection、JavaDoc、恰當的 package 結構

*   **練習:建立你自己的 Skill**
    *   **中文提示詞:**
        > 幫我建立一個給我們團隊測試標準用的自訂 skill,需要強制要求:
        > - 使用 AssertJ 做斷言(assertion)
        > - 所有測試都加上 @DisplayName 註解
        > - 採用 Given-When-Then 註解結構
        > - 確保測試彼此獨立
        > 儲存到 ~/.claude/skills/team-testing-standards/
    *   **English prompt (copy this into Claude Code):**
        ```
        Help me create a custom skill for our team's testing standards. It should enforce:
            - Use of AssertJ for assertions
            - @DisplayName annotations on all tests
            - Given-When-Then comment structure
            - Proper test isolation
            Save it to ~/.claude/skills/team-testing-standards/
        ```
    *   **追問:**
        *   **中文提示詞:** 現在用這個新 skill 為 CertificateService 撰寫測試
        *   **English prompt (copy this into Claude Code):** `Now write tests for CertificateService using this new skill`
    *   **觀察:** skill 啟用並套用你的標準

*   **討論重點:**
    - Skills 會跨對話持續存在(不像一次性的提示詞)
    - 三層式載入:metadata(一律載入)、instructions(觸發時載入)、resources(需要時載入)
    - Skills 與自訂指令的差異:何時該用哪一個
    - 團隊協作:透過版本控制分享 skills

---

### 7. Plugins:團隊層級的標準化

**專案:** 純示範,不涉及實際寫程式

Plugins 把 commands、skills、hooks 與 MCP servers 打包成可安裝的套件,供團隊散布使用。

**示範流程:**

*   **示範:Plugin 架構**
    *   開啟並檢視 `skills-and-plugins/plugin-examples/team-standards-plugin.md`
    *   展示 plugin.json 的結構
    *   解釋 plugin 如何把多種能力打包在一起:
        - 自訂 slash command
        - 特定領域的 skills
        - 驗證用的 hooks
        - MCP server 設定
        - 團隊範本

*   **示範:Plugin 使用情境**
    *   **企業情境:**「想像一下 Acme 公司有 50 位 Java 開發者」
    *   **問題:** 要如何確保以下事項的一致性:
        - 程式碼產生模式
        - 安全性審查流程
        - API 標準
        - 測試方法
    *   **解法:** 建立一個 `acme-corp-standards` plugin
    *   **散布方式:** `/plugin install acme-corp-standards`
    *   **結果:** 所有開發者都能立即取得:
        - Spring Boot 服務用的 `/service` 指令
        - 安全性審查 hooks
        - 內部 API 的 MCP servers
        - 全公司通用的 skills

*   **示範:Plugin Marketplace 設定**
    *   展示 `~/.claude/settings.json` 設定:
    ```json
    {
      "extraKnownMarketplaces": [
        {
          "name": "Acme Internal",
          "url": "https://plugins.acme.corp/marketplace.json"
        }
      ]
    }
    ```
    *   解釋 marketplace 的可發現性(discoverability)與直接安裝的差異

*   **練習:設計你們團隊的 Plugin**
    *   讓學生為自己的組織設計(不須實作)一個 plugin
    *   引導提問:
        - 哪些指令能幫團隊省時間?
        - 哪些 skills 能封裝你們的最佳實務?
        - 哪些 hooks 能落實品質關卡(quality gate)?
        - 哪些內部系統需要 MCP 整合?
    *   讓學生向全班分享自己的設計

*   **討論重點:**
    - Plugin 的版本管理與更新
    - 專案層級與使用者層級的 plugin 安裝差異
    - Plugin 散布的安全性考量
    - 圍繞共用工具建立團隊文化

---

### 8. Output Styles:自適應的溝通方式

**專案:** 任何專案皆可(用 `weather-app` 增添變化)

Output styles 可以自訂 Claude 呈現解法的方式,以配合不同情境與學習偏好。

**示範流程:**

> **給講師的提醒:** output style 現在改用 `/config` → **Output style** 切換(單純的 `/output-style` slash command 已經取消)。樣式變更會在**下一次啟動 session 時**才生效,而不是在對話中途馬上生效,因為系統提示詞(system prompt)是在 session 開始時就固定下來,以維持 prompt caching 的效果。以下示範會在切換樣式之間重新啟動 Claude。

*   **示範:內建樣式比較**(Default / Explanatory / Learning)

    在專案中開啟 Claude Code。執行 `/config`,切到 **Output style**,選擇 **Explanatory**。結束對話後重新啟動。

    *   **中文提示詞:** 解釋這個 Flask app 裡天氣 API 整合的運作方式
    *   **English prompt (copy this into Claude Code):** `Explain how the weather API integration works in this Flask app`
    *   **注意:** 觀察夾雜在回答中的教育性「Insights」

    重複:`/config` → **Output style** → **Learning**,結束後重新啟動。

    *   **同樣的提示詞:** 解釋這個 Flask app 裡天氣 API 整合的運作方式
    *   **English prompt (copy this into Claude Code):** `Explain how the weather API integration works in this Flask app`
    *   **比較:** 更具協作性——Claude 可能會插入 `TODO(human)` 標記,請使用者自己動手實作一小部分

*   **示範:建立自訂 Output Style**
    *   **情境:**「在正式環境中,我們希望得到簡潔、專家級的回覆」
    *   **中文提示詞:**
        > 建立一個名為 'production' 的自訂 output style,具備以下特性:
        > - 簡潔、聚焦行動
        > - 除非明確要求,否則略過說明
        > - 假設使用者具備專家級知識
        > - 直接顯示程式碼,不加開場白
        > - 自由使用技術術語
        > 儲存到 ~/.claude/output-styles/production.md
    *   **English prompt (copy this into Claude Code):**
        ```
        Create a custom output style called 'production' with these characteristics:
            - Concise and action-focused
            - Skip explanations unless explicitly asked
            - Assume expert-level knowledge
            - Show code without preambles
            - Use technical terminology freely
            Save it to ~/.claude/output-styles/production.md
        ```

    *   **啟用它:** `/config` → **Output style** → **production**,結束後重新啟動。
    *   **同樣的提示詞:** 解釋天氣 API 整合的運作方式
    *   **English prompt (copy this into Claude Code):** `Explain how the weather API integration works`
    *   **比較:** 注意這次簡潔、面向專家的回覆風格

*   **示範:何時使用哪種樣式**
    *   **Default:** 一般的軟體工程工作
    *   **Explanatory:** 新進團隊成員上手、程式碼審查
    *   **Learning:** 訓練課程、結對程式設計、教學不熟悉的概念
    *   **自訂(例如 production):** 配合團隊自己的語氣與溝通文化

*   **練習:為你的情境設計樣式**
    *   **中文提示詞:**
        > 建立一個用於程式碼審查場合的 output style,要求:
        > - 聚焦潛在問題與改善空間
        > - 提供具體的修正建議
        > - 解釋建議背後的理由
        > - 使用具建設性、協作的語氣
    *   **English prompt (copy this into Claude Code):**
        ```
        Create an output style for code review sessions that:
            - Focuses on potential issues and improvements
            - Provides specific fix recommendations
            - Explains the reasoning behind suggestions
            - Uses a constructive, collaborative tone
        ```
    *   **測試提示詞:** 檢查 weather_service.py 裡的錯誤處理
    *   **English prompt (copy this into Claude Code):** `Review the error handling in weather_service.py`

*   **討論重點:**
    - Output style 不會改變 Claude 的能力,只會改變呈現方式
    - 可以依 session 設定,也可以設成預設值
    - 可考慮為不同的團隊角色分別建立樣式
    - 在詳細程度與開發者體驗之間取得平衡

---

### 9. Hooks:工作流程自動化

**專案:** `weather-app` 或 `certificate-service`

Hooks 會在 Claude Code 事件發生時執行 shell 指令,能達成精密的工作流程自動化。

**示範流程:**

*   **示範:SessionEnd Hook**
    ```bash
    # Install the session summary hook
    cp hooks-examples/session-end-summary.sh ~/.claude/hooks/
    chmod +x ~/.claude/hooks/session-end-summary.sh
    ```

    *   **中文提示詞:** 在我的 settings.json 中設定一個 sessionEnd hook,執行 ~/.claude/hooks/session-end-summary.sh
    *   **English prompt (copy this into Claude Code):** `Configure a sessionEnd hook in my settings.json to run ~/.claude/hooks/session-end-summary.sh`
    *   做幾次檔案編輯與 commit
    *   結束 Claude Code
    *   **展示:** 產生出來、帶有統計數據的 session 摘要

*   **示範:PreToolUse Hook——安全性驗證**
    ```bash
    # Install security validator
    cp hooks-examples/security-validator.sh ~/.claude/hooks/
    chmod +x ~/.claude/hooks/security-validator.sh
    ```

    *   **中文提示詞:** 為 Write 操作加上一個 preToolUse hook,執行 security-validator.sh
    *   **English prompt (copy this into Claude Code):** `Add a preToolUse hook for Write operations that runs security-validator.sh`

    *   **測試看看——這次應該會被 BLOCK:**
    *   **中文提示詞:** 建立一個 config.py 檔案,內容為:API_KEY = "sk_live_1234567890abcdef"
    *   **English prompt (copy this into Claude Code):** `Create a config.py file with: API_KEY = "sk_live_1234567890abcdef"`
    *   **觀察:** Hook 擋下這個操作,並說明安全性問題所在

    *   **修正它:**
    *   **中文提示詞:** 把那段改成使用環境變數:API_KEY = os.getenv("API_KEY")
    *   **English prompt (copy this into Claude Code):** `Update that to use environment variables: API_KEY = os.getenv("API_KEY")`
    *   **觀察:** Hook 允許這次操作通過

*   **示範:PreToolUse Hook——自動格式化**
    ```bash
    # Install formatter hook
    cp hooks-examples/pre-edit-formatter.sh ~/.claude/hooks/
    chmod +x ~/.claude/hooks/pre-edit-formatter.sh
    ```

    *   **中文提示詞:** 為 Edit 操作加上一個 preToolUse hook,自動格式化檔案
    *   **English prompt (copy this into Claude Code):** `Add a preToolUse hook for Edit operations that auto-formats files`
    *   對一個格式很差的 Python 檔案做編輯
    *   **觀察:** Hook 在編輯套用前自動完成格式化
    *   **重點提示:** Hooks 是透明地在背後運作,持續維持程式碼品質

*   **示範:Hook 的回饋會被當成使用者輸入**
    *   當 hook 擋下某個操作時,它的輸出會像是來自使用者一樣呈現
    *   Claude 會根據 hook 的回饋調整行為
    *   這形成了一張協作式的安全網

*   **練習:打造一個測試執行 Hook**
    *   **中文提示詞:** 建立一個 hook,在任何 git commit 操作之前執行 pytest。如果測試失敗,就擋下這次 commit。
    *   **English prompt (copy this into Claude Code):** `Create a hook that runs pytest before any git commit operation. If tests fail, block the commit.`
    *   **測試看看:** 做一個會讓測試失敗的變更,嘗試 commit
    *   **觀察:** Hook 阻止了有問題的程式碼被 commit 進去

*   **示範:用 `if` 欄位做條件式 Hook**
    *   展示一個只在 Python 檔案上執行的 hook:
    ```json
    {
      "hooks": {
        "PreToolUse": [{
          "type": "command",
          "command": "python-lint.sh",
          "if": "Edit(**.py)"
        }]
      }
    }
    ```
    *   **重點提示:** `if` 欄位使用權限規則(permission rule)語法,來篩選 hook 觸發的時機

*   **討論重點:**
    - 退出碼(exit code)0 = 允許,非零 = 擋下
    - 四種 hook 類型:command、HTTP、prompt、agent
    - Hooks 應該要快(它們是同步執行的)
    - Hooks 可用於:驗證、格式化、安全性、備份
    - 專案層級與使用者層級的 hook 設定
    - 用 `if` 欄位做針對性的條件式 hook

---

### 10. Subagents:專職的任務處理者

**專案:** `flask-api`,做完整示範

Subagents 是 Claude 針對特定任務類型自動啟動的自主專職代理。

**示範流程:**

*   **示範:探索 Subagent 類型**
    *   **中文提示詞:** 解釋你會用到哪些 subagent,以及每一種各自在什麼時候自動啟動
    *   **English prompt (copy this into Claude Code):** `Explain which subagents you use and when each activates automatically`
    *   **回顧:** 三種內建類型:Plan、Explore 與 General-purpose
    *   **重點:** 你不需要手動選擇這些——Claude 會自行做出最適選擇

*   **示範:Plan Subagent(Plan Mode)**
    *   輸入 `/plan` 啟用 Plan Mode
    *   **中文提示詞:** 規劃一次全面性的重構,用 blueprints、更好的錯誤處理與結構化日誌來讓這個 Flask app 現代化
    *   **English prompt (copy this into Claude Code):** `Plan a comprehensive refactoring to modernize this Flask app with blueprints, better error handling, and structured logging`
    *   **觀察:** Plan subagent 建立詳細的策略
    *   **重點提示:** 這採用的是策略性拆解,與直接執行不同
    *   核准這份計畫,觀察逐步執行的過程

*   **示範:Explore Subagent**
    *   **中文提示詞:** 找出這個程式碼庫裡所有的 API 端點,並解釋它們的身分驗證要求
    *   **English prompt (copy this into Claude Code):** `Find all API endpoints in this codebase and explain their authentication requirements`
    *   **觀察:** Explore subagent 自動啟動
    *   **重點提示:** 唯讀,比 general-purpose 探索更快
    *   **展示:** 系統化的程式碼庫搜尋結果

*   **示範:General-purpose Subagent**
    *   **中文提示詞:** 為所有 API 端點產生完整的測試涵蓋,包含邊界情況與錯誤情境
    *   **English prompt (copy this into Claude Code):** `Generate comprehensive test coverage for all API endpoints with edge cases and error scenarios`
    *   **觀察:** General-purpose subagent 處理測試、文件撰寫及其他複雜任務
    *   **重點提示:** 具備完整的讀寫權限——需要修改程式碼的任務,Claude 會委派給它

*   **示範:為 Subagent 選擇模型**
    *   解釋不同的 subagent 可以使用不同的模型
    *   快速型的 subagent(Explore)可能用 Haiku(最快等級)
    *   複雜型的 subagent(Plan)可能用 Opus(最高等級)
    *   這同時最佳化了成本與效能

*   **示範:自訂 Agent 定義**
    *   展示用來定義自訂 agent 的 `.claude/agents/` 目錄
    *   每個 agent 都是一個帶有 YAML frontmatter 的 markdown 檔案:
      - `model`、`tools`、`effort`、`hooks`、`permissionMode`
    *   **中文提示詞:** 示範如何建立一個用於安全性審查的自訂 agent 定義
    *   **English prompt (copy this into Claude Code):** `Show me how to create a custom agent definition for security review`

*   **討論重點:**
    - Subagents 是透明的——你看得到它們何時啟動
    - 它們是自動的——不需要手動選擇
    - 它們同時在工具與推理上做了專職化
    - `.claude/agents/` 裡的自訂 agent 是對內建類型的延伸
    - 把它們想成 Claude 找來的「專家顧問」

---

### 11. 整合運用多項功能

**專案:** `certificate-service`(最終的綜合示範)

示範 Skills、Hooks、Output Styles 與 Subagents 如何無縫協同運作。

**示範流程:**

*   **前置準備:設定環境**
    ```bash
    # Ensure skills are installed
    ls ~/.claude/skills/spring-boot-skill/

    # Ensure hooks are configured
    cat ~/.claude/settings.json  # Show security hook

    # Set production output style: /config → Output style → production
    # (Restart Claude Code so the new system prompt applies)
    claude
    ```

*   **示範:完整功能開發**
    *   啟用 Plan Mode:`/plan`(或用 `Shift+Tab` 循環切換)
    *   **中文提示詞:**
        > 規劃並實作一個新的訓練逐字稿 PDF 產生功能,包含:
        > - 遵循我們 Spring Boot 標準的 REST controller
        > - 具備商業邏輯的 service layer
        > - 完整的測試
        > - API 文件
        > - 安全性驗證(程式碼中不可有機密資訊)
        > 完成後產生 PDF 文件。
    *   **English prompt (copy this into Claude Code):**
        ```
        Plan and implement a new training transcript PDF generation feature with:
            - REST controller following our Spring Boot standards
            - Service layer with business logic
            - Comprehensive tests
            - API documentation
            - Security validation (no secrets in code)
            Generate the PDF documentation when done.
        ```

    *   **觀察整個協同運作過程:**
        1. Plan subagent 建立實作策略
        2. Spring Boot skill 啟動,負責產生程式碼
        3. Security hook 驗證程式碼中沒有寫死的機密資訊
        4. Testing skill 確保測試涵蓋足夠
        5. PDF skill 產生文件
        6. Production 樣式讓回覆保持簡潔

    *   **重點提示:** 所有功能自動協同運作

*   **示範:Session 收尾**
    *   完成幾次 commit
    *   結束 Claude Code
    *   **展示:** SessionEnd hook 產生摘要
    *   回顧在所有工具協同運作下完成了哪些事

*   **反思問題:**
    - 哪些功能帶來最大的價值?
    - 你會如何為自己的團隊設定這些功能?
    - 哪些自訂 skills 能幫助你的工作流程?
    - 哪些 hooks 能落實你的品質關卡?

---

## 進階功能教學心法

**節奏掌握:**
- 一次介紹一項功能
- 先展示再解釋——示範比理論更有說服力
- 每次示範後,讓學生立刻動手實驗

**常見問題:**

*問:什麼時候該用 skill,什麼時候該用自訂指令?*
- **Skills:** 依情境自動啟用、持續存在的領域知識
- **Commands(指令):** 針對重複性提示詞的快捷方式
- **範例:** Spring Boot 標準 = skill;「建立 service」= command

*問:一定要用 hooks 嗎?*
- 不一定,它們是可選的工作流程強化功能
- 一開始不用 hooks,等有需求再加
- 對有嚴格品質關卡要求的團隊來說很有幫助

*問:Output styles 會影響程式碼品質嗎?*
- 不會,只影響呈現風格
- 底層能力與推理過程完全相同
- 依情境與受眾選擇合適的樣式

*問:我能自己決定要啟動哪個 subagent 嗎?*
- 不行,Claude 會自動選擇以達到最佳效果
- 相信這套系統——它的設計就是為了選對
- Plan Mode 是唯一需要手動觸發的 subagent

**疑難排解:**

*Skill 沒有啟動:*
- 檢查 YAML frontmatter 格式
- 確認目錄位置(~/.claude/skills/)
- Skill 的 description 必須符合任務情境

*Hooks 靜默失敗:*
- 檢查執行權限(chmod +x)
- 驗證 settings 裡的 JSON 語法
- 檢查 hook script 有沒有錯誤

*Output style 沒有套用:*
- 確認檔案位置(使用者層級用 `~/.claude/output-styles/`,專案層級用 `.claude/output-styles/`)
- 檢查 YAML frontmatter
- **重新啟動 Claude Code**——output style 是在 session 開始時設定的,在 `/config` 裡中途選擇不會立即生效,要重新啟動才會套用

---

### 12. Surfaces、Dispatch 與 Ultraplan

**專案:** 任何專案皆可

示範多重介面(surface)生態系與雲端規劃功能。

**示範流程:**

*   **示範:五大 Surfaces 總覽**
    *   展示 5 種 surface:CLI、VS Code、JetBrains、桌面應用程式、Web(claude.ai/code)
    *   強調:本機端的 surfaces 共用設定、CLAUDE.md、MCP servers、skills、hooks。注意:web session 只會繼承 repo 裡已提交的設定,不會繼承使用者層級的 `~/.claude` 設定。
    *   **討論:** 什麼情況下該用哪一種 surface?

*   **示範:遠端 Session**
    ```bash
    # Start a cloud session from CLI
    claude --remote "Analyze the certificate-service for dependency updates"
    ```
    *   展示這個 session 出現在 claude.ai/code 上
    *   示範用 `/teleport` 把它拉回終端機

*   **示範:Ultraplan**
    *   **中文提示詞:** /ultraplan 規劃一次把 shopping-service 從 Grails 遷移到 Spring Boot 的計畫
    *   **English prompt (copy this into Claude Code):** `/ultraplan Plan a migration of the shopping-service from Grails to Spring Boot`
    *   **觀察:** Claude 在雲端草擬計畫時,終端機會顯示 `◇ ultraplan` 狀態
    *   準備好之後,在瀏覽器中檢視並用行內留言(inline comments)review
    *   **重點提示:** ultraplan 執行的同時,你可以繼續在本機工作

*   **討論:Dispatch**
    *   說明:把任務從 Claude 手機 app 傳送到桌面應用程式
    *   使用情境:「通勤時,我把『更新 CI 設定』這個任務傳到我的桌機」
    *   Dispatch 會把開發工作導向 Code 分頁,其他工作導向 Cowork 分頁

---

### 13. Auto-Memory、排程任務與 Channels

**專案:** 任何專案皆可

**示範流程:**

*   **示範:Auto-Memory**
    *   **中文提示詞:** /memory
    *   **English prompt (copy this into Claude Code):** `/memory`
    *   展示 Claude 如何記錄專案情境、偏好與模式
    *   **重點提示:** 記憶會跨 session 持續存在,存放於 `~/.claude/projects/<project>/memory/`
    *   討論:Claude 會記住哪些類型的東西(使用者偏好、回饋、專案情境)

*   **示範:用 `/loop` 做輪詢**
    ```
    /loop 2m check if there are any new issues on this repo
    ```
    *   **觀察:** 每 2 分鐘執行一次這個提示詞
    *   **重點提示:** 範圍侷限在該 session——退出後就會停止
    *   與桌面排程(持續存在)及雲端排程(全天候運作)做比較

*   **討論:Channels(研究預覽版)**
    *   把 Telegram、Discord、iMessage 的事件推送進 Claude session
    *   使用情境:監控 Claude 可以主動處理的告警
    *   用 `--channels` 旗標啟用
    *   企業版:管理員必須啟用 `channelsEnabled`

---

## 課程總結:融會貫通

完成所有示範與練習後,學生應該理解:

1. **核心功能:** 程式碼產生、探索、測試、文件撰寫
2. **Surfaces:** CLI、VS Code、JetBrains、桌面應用程式、Web——以及各自何時該用
3. **客製化:** CLAUDE.md、skills、output styles、effort 等級
4. **可擴充性:** Plugins、MCP 整合、自訂 agent 定義
5. **自動化:** Hooks(command、HTTP、prompt、agent)、排程任務
6. **智慧化:** Subagents、Agent Teams、動態工作流程、Ultraplan
7. **跨裝置:** Dispatch、遠端控制、session 管理
8. **企業實務:** Auto Mode、安全性、團隊協作、品質關卡

**期末練習:** 讓學生為自己的組織設計理想的 Claude Code 環境設定,包含:
- 他們會建立哪些 skills
- 哪些 hooks 能落實品質
- 他們會如何架構團隊的 plugin
- 團隊會在不同工作流程中使用哪些 surfaces
- 哪些排程任務能自動化日常工作

**接下來的步驟:**
- 在真實的工作專案中練習
- 與團隊分享設定
- 嘗試用 `/powerup` 進行自主學習
- 為 plugin 生態系做出貢獻
- 持續關注新功能
