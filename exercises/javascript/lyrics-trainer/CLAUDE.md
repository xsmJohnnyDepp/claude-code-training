# Lyrics Trainer - Claude 筆記

這份檔案提供資訊,幫助 Claude Code 更有效地協助這個專案。

## 專案總覽

Lyrics Trainer 是一個 Progressive Web App,一次顯示一行歌詞。它允許上傳自訂歌詞檔、提供導覽控制,並記住上次的播放位置。

## 關鍵目錄與檔案

- `/src/script.ts` - 主要的 TypeScript 原始碼檔案
- `/public/` - 編譯後的資產與靜態檔案
- `/lyrics/` - 歌詞文字檔(原始檔案)
- `/public/lyrics/` - 網頁應用程式可存取的歌詞檔
- `/tests/` - Vitest 的測試檔案
- `/vitest.config.ts` - Vitest 設定

## 常用指令

要執行這些指令,請使用 Bash 工具:

```bash
# 建置專案
npm run build

# 開發時監看變更並自動重新建置
npm run watch

# 在本機啟動 App(http://localhost:5173)
npm run serve

# 執行測試
npm test

# 以監看模式執行測試
npm run test:watch

# 搭配 UI 執行測試
npm run test:ui

# 產生測試覆蓋率
npm run test:coverage
```

## 測試

測試是用 Vitest 撰寫的,放在 `/tests` 目錄裡。測試使用 JSDOM 模擬瀏覽器環境,並包含以下項目的 mock:

- localStorage
- fetch
- DOM 元素
- 事件處理

新增功能時,務必一併建立對應的測試。

## 檔案結構

歌詞檔案以 `.txt` 格式存放在 `/lyrics` 目錄裡。編輯或新增歌詞檔時,請記得:

1. 把它們加進 `/lyrics` 目錄
2. 複製到 `/public/lyrics`,讓 App 能夠存取
3. 視需要更新程式碼裡的相關引用

## 主要功能

- 從文字檔載入歌詞
- 記住上次使用的檔案與播放位置
- 支援深色/淺色主題切換
- 行動裝置友善,支援滑動手勢
- 可設定延遲時間的自動播放

## 專案改進項目

規劃中的改善項目與已完成的任務,請參考 `suggested_improvements.md`。

## 修改程式碼時

- 變更後執行測試(`npm test`)
- 新增功能時同步更新文件
- 遵循 `script.ts` 裡使用的 TypeScript 慣例
- 確保 App 在桌面與行動裝置環境下都能正常運作
