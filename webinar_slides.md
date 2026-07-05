---
theme: seriph
background: https://images.unsplash.com/photo-1555066931-4365d14bab8c?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80
addons:
  - slidev-component-progress
  - slidev-addon-asciinema
  - slidev-addon-qrcode
  - slidev-addon-bluesky
class: text-center
highlighter: shiki
lineNumbers: false
info: |
  ## Claude Code Webinar
  
  By Kenneth Kousen
  
  Learn more at [KouseniT](https://kousenit.com)
drawings:
  persist: false
transition: slide-left
title: "Claude Code: The Highlights"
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
.tip-box {
  background: rgba(59, 130, 246, 0.35);
  border: 1px solid rgba(59, 130, 246, 0.6);
  border-left: 4px solid #3b82f6;
  padding: 1rem 1.25rem;
  border-radius: 0.5rem;
  margin-top: 1rem;
}
.tip-box code {
  background: rgba(255, 255, 255, 0.15);
  padding: 0.125rem 0.375rem;
  border-radius: 0.25rem;
}
</style>

# Claude Code: The Highlights
## 用 AI 加速開發

<div class="pt-12">
  <span @click="$slidev.nav.next" class="px-2 py-1 rounded cursor-pointer" hover="bg-white bg-opacity-10">
    按空白鍵前往下一頁 <carbon:arrow-right class="inline"/>
  </span>
</div>

---

# 關於講師

**Ken Kousen**<br>
*Java Champion*<br>
*Professor of Practice, CS Dept., Trinity College (Hartford, CT)*

- 著作:
    - *Help Your Boss Help You*
    - *Mockito Made Clear*
    - *Modern Java Recipes*
    - *Gradle Recipes for Android*
    - *Kotlin Cookbook*
    - *Making Java Groovy*
- **Kousen IT, Inc.**(訓練與顧問服務)

---

# 什麼是 Claude Code?

<v-clicks>

- **命令列 AI 工具**,就活在你的終端機裡
- **具備情境理解能力**:理解你整個專案的結構
- **具 Agentic 能力**:能規劃、執行、除錯、驗證工作成果
- **整合度高**:直接與你的 git、檔案系統、各種工具搭配運作
- **安全**:為企業級工作流程而設計

</v-clicks>

---

# 訂閱方案

<v-clicks>

- **Pro Plan**(每月 $20)
  - 適合輕量使用(每 5 小時約 10-40 個 prompt)
- **Max Plan 5x**(每月 $100)
  - 適合認真開發(每 5 小時約 50-200 個 prompt)
- **Max Plan 20x**(每月 $200)
  - 適合大量 agentic 工作流程(每 5 小時約 200-800 個 prompt)

</v-clicks>

<v-click>

<div class="tip-box">
  <strong>小提示:</strong> 追求速度與成本效益就用 <code>Sonnet</code>;需要處理複雜規劃就用 <code>Opus</code>。
</div>

</v-click>

---

# 核心生產力功能

<v-clicks>

- **探索程式碼**:「解釋一下認證流程是怎麼運作的」
- **重構**:「把這段邏輯抽出成獨立的 service」
- **產生測試**:「幫這個類別產生邊界情況的測試」
- **除錯**:「分析這個 stack trace 並修好問題」
- **Git 整合**:「用符合慣例的訊息 commit 這些變更」

</v-clicks>

---
layout: section
---

# Demo 1:「神奇」的起手式
## 從零打造一個網頁應用程式

---

# Demo 1 回顧

<v-clicks>

- **從零開始**:一個空目錄
- **自然語言**:用英文(或中文)直接描述需求
- **多檔案一次生成**:HTML、CSS、JS 瞬間建立完成
- **反覆精修**:根據畫面回饋逐步加上新功能
- **MCP 整合**:用 Playwright 做自動化 UI 測試

</v-clicks>

---
layout: section
---

# Demo 2:馴服舊有程式碼
## 理解並重構 Java 專案

---

# Demo 2 回顧

<v-clicks>

- **架構分析**:Claude 理解了 Spring/Groovy 的結構
- **智慧重構**:在保留邏輯的前提下現代化程式碼
- **產生測試**:在改動程式碼之前先建立防護網
- **Slash Commands**:自動化像 commit 這類重複性工作流程

</v-clicks>

---
layout: section
---

# Demo 2.5:安全性審查
## Skills 實戰

---

# Demo 2.5 回顧

<v-clicks>

- **Skills**:把領域知識打包成可重複使用的工作流程
- **安全性審查**:基於 OWASP 的漏洞掃描
- **可執行的輸出**:嚴重程度分級 + 修復程式碼
- **團隊共享**:Skills 放在 `.claude/skills/`

</v-clicks>

---
layout: section
---

# Demo 3:進階工作流程
## Plan Mode 與 MCP

---

# 進階功能:Plan Mode

<v-clicks>

- 按 **Shift+Tab+Tab** 進入 Plan Mode
- **Subagents(子代理)**:
    - **Planner(規劃者)**:拆解複雜任務
    - **Explorer(探索者)**:蒐集必要的情境資訊
    - **Coder(編碼者)**:實作變更內容
    - **Tester(測試者)**:驗證實作成果
- **Human-in-the-loop(人在迴路中)**:計畫要先經過你核准才會執行

</v-clicks>

---

# 延伸能力:MCP

**Model Context Protocol(MCP)** 讓 Claude 能連接你的各種工具。

<v-clicks>

- **Context7**:即時抓取函式庫文件
- **PostgreSQL**:直接查詢你的資料庫
- **GitHub**:管理 issue 與 PR
- **自訂 Server**:連接你內部的 API

</v-clicks>

---

# 重點回顧

<v-clicks>

1.  **速度**:幾分鐘、而不是幾小時就能啟動一個專案。
2.  **理解力**:有一位專家級的結對程式設計夥伴陪你深入舊有程式碼。
3.  **威力**:用 Plan Mode 協調複雜的工作流程。
4.  **掌控權**:主導權始終在你手上。

</v-clicks>

---

# Q&A

謝謝大家!

- **Email**: ken.kousen@kousenit.com
- **Website**: https://kousenit.com
- **Newsletter**: https://kenkousen.substack.com

