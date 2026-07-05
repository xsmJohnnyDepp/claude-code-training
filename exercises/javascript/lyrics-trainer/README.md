# Lyrics Trainer

一個功能豐富、支援離線使用的 Progressive Web App,能一次一行帶你讀完整首歌詞。預設內建「This Is the Moment」,也支援從文字檔上傳自訂歌詞。具備手動與自動切換、鍵盤支援、狀態持久保存,以及行動裝置友善的介面。

## 功能特色

- **一次顯示一行歌詞**,加強可視性
- **上傳自訂歌詞**,從文字檔(.txt 格式)放進 lyrics 資料夾
- **手動導覽**(Next、Previous、拖曳進度條、鍵盤快捷鍵)
- **行動裝置友善**,支援滑動手勢與響應式設計
- **主題支援**,可手動切換深色/淺色模式,也會偵測系統偏好設定
- **自動播放**,延遲時間可調整(0.5-10 秒)
- **狀態持久保存**,透過 `localStorage`(記住播放位置、設定,以及自訂歌詞)
- **離線支援**,透過 service worker(完整 PWA 能力)
- **錯誤處理**,附有對使用者友善的訊息
- **觸控最佳化**介面,提供適當的觸控範圍
- **穩定的版面配置**,不會因為文字長度不同而跳動

## 上手起步

### 先備條件

- Node.js(>=14)
- npm

### 安裝

```bash
npm install
```

### 建置

把 TypeScript 原始碼編譯到 `public/` 目錄:

```bash
npm run build
```

### 開發

有變動時自動重新建置:

```bash
npm run watch
```

### 啟動伺服器

在本機 http://localhost:5173 啟動編譯好的應用程式:

```bash
npm run serve
```

### 測試

執行測試套件:

```bash
npm test
```

以監看模式執行測試(方便開發時使用):

```bash
npm run test:watch
```

搭配 UI 儀表板執行測試:

```bash
npm run test:ui
```

產生測試覆蓋率報告:

```bash
npm run test:coverage
```

想了解更多測試做法的細節,請見 [TESTING.md](TESTING.md)。

### 行動裝置存取

要在同一個網路上的行動裝置存取:
1. 找出你電腦的 IP 位址
2. 在行動裝置上前往 `http://[YOUR-IP]:5173`

## 使用方式

### 桌面版
- **導覽**:使用 Previous/Next 按鈕、方向鍵,或拖曳進度條
- **播放/暫停**:按空白鍵,或點擊 Play 按鈕
- **主題**:點擊月亮/太陽圖示切換深色/淺色模式
- **鍵盤快捷鍵**:
  - `←` 上一行
  - `→` 下一行
  - `Space` 播放/暫停
  - `Home` 第一行
  - `End` 最後一行

### 行動版
- **滑動手勢**:在歌詞區域左右滑動來導覽
- **觸控友善**:所有按鈕都針對觸控操作最佳化
- **主題**:點擊月亮/太陽圖示切換主題

### 自訂歌詞
- **上傳**:點擊「Upload Lyrics (.txt)」並選擇一個文字檔
- **格式**:文字檔裡每一行對應歌詞的一行
- **Lyrics 資料夾**:所有歌詞檔案都存放在 `lyrics` 資料夾裡
- **重設**:點擊「Reset to Default」回到原本的預設歌詞
- **持久保存**:不同 session 之間會記得上次使用的歌詞檔

## 專案結構

```
.
├── lyrics/                     # 歌詞文字檔
│   ├── sonnet_18.txt           # 預設歌詞(公版文本)
│   ├── casey_at_the_bat.txt    # 第二個範例(公版文本)
│   └── ...                     # 使用者新增的歌詞檔
├── public/                     # 編譯後的資產與靜態檔案
│   ├── index.html
│   ├── style.css
│   ├── script.js
│   ├── lyrics/                 # 對外提供的歌詞檔
│   │   ├── sonnet_18.txt       # 預設歌詞
│   │   └── casey_at_the_bat.txt
│   ├── manifest.json
│   ├── service-worker.js
│   ├── icon-192.png            # PWA 圖示
│   └── icon-512.png            # PWA 圖示
├── src/                        # TypeScript 原始碼
│   └── script.ts
├── tests/                      # 測試檔案
│   ├── setup.ts                # 測試設定與 mock
│   ├── utils.test.ts           # 工具函式測試
│   ├── state.test.ts           # 狀態管理測試
│   └── theme.test.ts           # 主題功能測試
├── suggested_improvements.md   # 未來改進的規劃藍圖
├── TESTING.md                  # 測試相關文件
├── vitest.config.ts            # Vitest 設定
├── package.json
├── tsconfig.json
└── README.md
```

## PWA / 離線支援

這個 App 是一個完整的 Progressive Web App,具備:
- 用於離線功能的 service worker
- 用於安裝的 App manifest
- 主畫面圖示
- 針對歌詞的 network-first 快取策略

## 近期改善項目

- ✅ 加上載入狀態與錯誤處理
- ✅ 實作手動主題切換
- ✅ 用滑動手勢加強行動裝置體驗
- ✅ 改善歌詞可視性
- ✅ 修正 localStorage 處理方式
- ✅ 加上響應式設計
- ✅ 建立 PWA 圖示
- ✅ 加上從文字檔上傳自訂歌詞的功能
- ✅ 建立專屬的 lyrics 資料夾,方便管理
- ✅ 用穩定的尺寸修正版面跳動問題

## 建議改進項目

想了解未來改進的想法,請見 [suggested_improvements.md](suggested_improvements.md),包括:
- 支援多首歌曲
- 歌詞搜尋功能
- 動畫轉場效果
- 進度指示器
- 還有更多……

## 部署

這個 App 可以部署到任何靜態代管服務:

- **GitHub Pages**:推送到 `gh-pages` 分支,或在 repo 設定裡設定
- **Netlify**:連接你的 GitHub repo,並部署 `public` 目錄
- **Vercel**:匯入你的 GitHub repo
- **任何網頁伺服器**:上傳 `public` 目錄裡的內容

建置完成後,這個 App 完全是靜態的,不需要任何後端服務。

## 授權

MIT License —— 詳情請見 [LICENSE](LICENSE) 檔案。
