# Claude Code 半天訓練課程

**時長:** 4 小時
**形式:** 講師引導,搭配實作練習
**授課方式:** 實體或線上皆可
**目標學員:** 具備命令列使用經驗的專業軟體開發者

---

## 課程概述

這是一場密集的半天工作坊,讓專業開發者立刻就能上手 Claude Code。學員將學會如何運用 AI 輔助開發,處理跨多種語言與框架的真實開發任務。課程強調實務、動手做的學習方式,搭配貼近真實情境的專案場景。

### 學習目標

課程結束後,學員將能夠:

- 熟練操作 Claude Code 的介面與各種操作模式
- 用 AI 輔助探索、理解陌生的程式碼庫
- 用最少的力氣產生完整的測試與文件
- 用現代化的模式與最佳實踐重構舊有程式碼
- 把 Claude Code 整合進專業的 git 工作流程
- 用 CLAUDE.md 檔案與 Skills 打造自訂工作流程
- 針對複雜的開發任務,運用 Plan Mode 等進階功能

---

## 先備條件

### 必要條件
- 有效的 Claude 訂閱(Pro、Max 5x、Max 20x、Team,或 Enterprise)**或**透過 Claude Console 取得的 API 額度
- 已安裝 Claude Code(`curl -fsSL https://claude.ai/install.sh | bash` 或用 Homebrew / WinGet)
- 熟悉命令列操作
- 熟悉 Git 工作流程
- 具備 Python 3.x、Node.js,或 Java 17+ 的開發環境

### 建議條件
- 至少熟悉以下其中一項:Flask、Spring Boot、TypeScript,或 Grails
- 對網頁開發概念有基本理解
- 一套自己習慣使用的文字編輯器或 IDE

---

## 課程議程

### 模組 1:基礎入門(45 分鐘)
*立刻就能上手*

**主題:**
- 安裝驗證與環境設定(原生安裝程式、Homebrew、WinGet、舊版 npm 安裝方式)
- 介面基礎與操作模式(Command、Auto-Accept、Plan、Auto)
- 訂閱方案等級(Pro / Max / Team / Enterprise)與成本管理
- Surface(存取方式)總覽(CLI、桌面版 *Code* 分頁、網頁版、IDE 外掛、Slack / Chrome / iOS / GitHub Actions / GitLab)
- 核心能力總覽

**實作 Lab:**
- **Lab 1:初次互動**(10 分鐘)
  - 基本互動操作與介面導覽
  - 專案總覽與檔案探索
  - 自然語言下指令的基本功

**重點回顧:** Claude Code 能依情境理解你的程式碼庫,並回應自然語言指令。

---

### 模組 2:程式碼理解與探索(60 分鐘)
*加速理解陌生的程式碼庫*

**主題:**
- 架構分析技巧
- 技術堆疊辨識
- 相依關係追蹤與流程對應
- 用 `@` 語法引用檔案
- 多語言支援示範

**實作 Lab:**
- **Lab 2:程式碼探索**(20 分鐘)
  - 從真實專案中挑一個:Spring Boot PDF service、舊版 Grails 應用程式、TypeScript 網頁應用,或 Flask API
  - 分析架構、找出關鍵元件
  - 追蹤請求流程、理解設定內容

**講師示範:**
- 現代化 Spring Boot 專案(certificate-service)
- 舊版 Grails/Groovy 現代化情境(shopping-service)
- 把 Claude Code 當作專家嚮導,處理陌生框架

**重點回顧:** Claude Code 能加速理解複雜或陌生的程式碼庫,在任何技術堆疊上都能扮演專家嚮導的角色。

---

### 休息(15 分鐘)

---

### 模組 3:加速開發(75 分鐘)
*測試、文件與重構工作流程*

**主題:**
- 自動化測試產生(單元測試、整合測試、邊界情況)
- 建立文件(README、API 文件、架構指南)
- 舊有程式碼現代化策略
- Git 整合(commit、分支、pull request)
- 多工具工作流程與平行執行

**實作 Lab:**
- **Lab 3:產生測試**(15 分鐘)
  - 產生完整的測試套件,搭配正確的 mock 設計
  - 自動找出並測試邊界情況
  - 執行並驗證產生出來的測試

- **Lab 4:建立文件**(15 分鐘)
  - 產生專業的 README 檔案
  - 建立 API 文件
  - 加上有意義的程式碼註解

- **Lab 5:舊有程式碼重構**(20 分鐘)
  - 用當前語言特性現代化程式碼
  - 改善錯誤處理與安全性
  - 套用效能最佳化

**講師示範:**
- 「分支優先(branch-first)」工作流程,安全地進行實驗
- 產生 commit 訊息與建立 PR
- 安全漏洞修復工作流程
- 有測試防護網保護下的大型重構(flask-api 專案)

**重點回顧:** 用最少的人工投入,維持高品質的程式碼與完整的文件,同時安全地現代化舊有系統。

---

### 模組 4:進階功能與客製化(60 分鐘)
*進階使用者能力與工作流程自動化*

**主題:**
- Plan Mode 與 Output Styles,用於複雜/教學情境
- CLAUDE.md 專案記憶,以及 AGENTS.md 橋接模式
- **Skills** 作為團隊工作流程的現代化做法(自訂指令現已併入 skills)
- 針對架構決策的推理深度(effort levels)與延伸思考
- Context 管理與對話恢復
- Auto Mode 作為建議使用的安全閥(取代 `--dangerously-skip-permissions`)
- 處理圖片(UI 草稿、錯誤截圖、架構圖)

**實作 Lab:**
- **Lab 6:進階工作流程**(30 分鐘)
  - 用 Plan Mode 處理複雜的功能新增
  - 建立含專案標準的 CLAUDE.md(視情況搭配 AGENTS.md 橋接)
  - 打造一個 Skill(可選擇搭配 `.claude/commands/` 向下相容示範)
  - 實作完整的應用程式改善
  - 練習搭配 git 整合的完整開發循環

**講師示範:**
- Skills 展示:Java 現代化、Spring 產生器、安全性審查——並對照舊版的 `.claude/commands/` 形式
- 設定 statusline 以維持持久情境
- 圖片分析工作流程(從線框稿到程式碼)
- 用 git worktree 進行平行開發 session
- MCP 整合範例(用 Context7 取得最新文件、GitHub 整合)

**重點回顧:** 依你團隊的工作流程客製化 Claude Code,並運用進階功能處理更精細複雜的開發情境。

---

### 模組 5:團隊整合與最佳實踐(25 分鐘)
*專業工作流程與協作*

**主題:**
- 有效的下指令(prompting)策略
- AI 輔助開發的最佳實踐
- 用共享設定進行團隊協作
- 權限管理與安全性控管
- 常見問題與疑難排解

**討論:**
- 跨團隊分享 CLAUDE.md 設定
- 建立團隊使用 AI 輔助的共同慣例
- 針對 AI 產生程式碼的程式碼審查作法
- 與既有開發工作流程的整合

**重點回顧:** 用合適的防護機制與共同慣例,成功地把 Claude Code 整合進專業團隊環境中。

---

## 課程提供教材

### 包含的資源
- 完整的簡報(PDF/PowerPoint 匯出檔)
- 含所有練習的完整 Lab 手冊
- 跨多種語言的真實範例專案:
  - **Python:** Flask 天氣應用程式、刻意寫得很差以供重構練習的 API
  - **JavaScript/TypeScript:** 附測試套件的互動式歌詞訓練 App
  - **Java:** 現代化 Spring Boot PDF service、舊版 Grails 應用程式
- 現成可用的自訂 slash command 範例
- 附具體示範情境的詳細講師指引
- 課程 GitHub repo 的存取權限

### 課後可持續取用的資源
- 終身可存取課程 repo 及其更新
- Claude Code 官方文件連結
- 社群資源與支援管道

---

## 實務成果

學員完成課程後,將帶走:

1. **立即可用的生產力:** 具備日常開發任務中運用 Claude Code 的實作能力
2. **真實範例:** 跨多種技術堆疊完成的練習成果
3. **可重複使用的設定:** 自訂的 CLAUDE.md 檔案與 Skills
4. **最佳實踐:** AI 輔助開發的專業工作流程
5. **團隊資源:** 可分享給同事、協助團隊一致採用的教材

---

## 訂閱方案等級總覽

*供學員規劃參考*

- **Pro**(每月 $20):每 5 小時約 10-40 個 prompt,使用 Sonnet(目前的預設模型)
- **Max 5x**(每月 $100):每 5 小時約 50-200 個 prompt,可用 Sonnet 或 Opus
- **Max 20x**(每月 $200):每 5 小時約 200-800 個 prompt,可用 Sonnet 或 Opus
- **Team**:共用席位、集中計費、管理員控管
- **Enterprise**:SSO、稽核紀錄、自訂資料保留期限;支援路由至 Bedrock / Vertex / Foundry

*額度每 5 小時重置一次。密集訓練當天建議使用 Max 方案(或更高階方案)。也支援透過 Claude Console 預付額度的 API 使用路徑。*

---

## 講師資訊

**Kenneth Kousen**
作者、講者、Java 與 AI 專家
Kousen IT, Inc.

- Email: ken.kousen@kousenit.com
- Website: https://kousenit.com
- Blog: https://kousenit.org
- Newsletter: *Tales from the jar side*(https://kenkousen.substack.com)

**社群媒體:**
- Twitter: [@kenkousen](https://twitter.com/kenkousen)
- Mastodon: [@kenkousen@foojay.social](https://foojay.social/@kenkousen)
- Bluesky: [@kousenit.com](https://bsky.app/profile/kousenit.com)

---

## 技術需求

### 學員需準備
- 具備管理員權限、可自行安裝軟體的筆電
- 穩定的網路連線(線上授課尤其重要)
- 已設定好 API key 的 Claude 訂閱
- 已安裝並設定好 Git
- 至少一種語言的開發環境:Python 3.x、Node.js 18+,或 Java 17+
- 終端機/命令列應用程式

### 場地需求(實體授課)
- 投影機/螢幕供簡報使用
- 所有學員都能穩定使用的 Wi-Fi
- 所有學員都能就近使用的電源插座
- 供討論使用的白板或掛紙

### 線上授課需求
- 視訊會議平台(Zoom、Teams 等)
- 螢幕分享功能
- 支援分組討論室以進行小組練習
- 供提問使用的聊天功能

---

## 客製化選項

這門半天課程可以依你組織的特定需求調整:

- **語言/框架聚焦:** 側重 Python、JavaScript、Java,或其他技術堆疊
- **舊系統現代化路線:** 加強更新老舊程式碼庫的內容
- **安全性與合規性:** 額外涵蓋權限控管與安全性工作流程
- **團隊工作流程整合:** 針對你團隊實際流程的 Skills(以及舊版 `.claude/commands/`)
- **後續課程:** 進階工作坊或落地導入的顧問諮詢

---

## 成效指標

導入企業通常會看到:

- **更快的新人上手速度:** 新進開發者理解程式碼庫的速度快 3-5 倍
- **更高的程式碼品質:** 完整的測試覆蓋率與文件成為標準配備
- **降低技術債:** 有系統地重構舊有程式碼
- **提升生產力:** 例行性的程式碼任務都能靠 AI 輔助完成
- **更好的知識分享:** 透過共享的 CLAUDE.md 檔案,建立標準化的工作流程

---

## 下一步

如果想為你的團隊安排這場訓練:

1. 聯絡 Ken Kousen:ken.kousen@kousenit.com
2. 討論你團隊的具體需求與目標
3. 確認學員人數與偏好的授課形式
4. 安排訓練日期
5. 學員會收到課前的環境設定說明

**有問題嗎?** 歡迎隨時聯繫,一起討論這門課程是否適合你的組織。

---

*課程 repo:https://github.com/kousen/claude-code-training*
*Claude Code 文件:https://docs.anthropic.com/en/docs/claude-code*
