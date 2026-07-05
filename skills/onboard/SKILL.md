---
name: onboard
description: Generate a CODEBASE.md architecture overview and a Slidev PRESENTATION.md for new team members. Use for unfamiliar projects where someone needs to come up to speed quickly.
context: fork
model: opus
user-invocable: true
---

# 程式碼庫導覽產生器

這個 skill 在一個分岔出去的 subagent 裡執行,這樣大範圍的探索工作才不會污染到主對話的 context。主對話只會收到一份精簡摘要;完整的分析內容則放在產生出來的檔案裡。

## 執行程序

1. **分析專案結構**
   - 頂層目錄配置、建置工具、語言與框架版本
   - 關鍵進入點、主要模組、對外整合點
   - 值得注意的慣例(測試、錯誤處理、設定、命名方式)

2. **撰寫 `CODEBASE.md`**
   - 架構總覽(高階概觀 + 各模組說明)
   - 環境設定與執行方式
   - 需要知道的關鍵模式——*這個* repo 裡的慣用寫法
   - 踩雷提醒——探索過程中讓你意外的地方
   - 建議從哪裡開始閱讀(5-10 個檔案指引)

3. **產生 `PRESENTATION.md`**,用 Slidev 格式
   - 12-20 張投影片,涵蓋同樣的內容
   - 如果 repo 裡已經有 `slides.md`,就沿用相同的慣例

4. **記錄**任何看起來是「新人上手地雷」的 TODO。

用專業、務實的語氣撰寫。不要放行銷式的空話——新加入的團隊成員需要的是*能馬上開始做事*,而不是被推銷這個專案有多好。
