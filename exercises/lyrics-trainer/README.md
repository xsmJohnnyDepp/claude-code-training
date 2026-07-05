# Lyrics Trainer

一個單頁應用程式,一次顯示一行歌詞,用於背誦練習。沒有建置步驟、沒有框架——
純粹的 HTML/CSS/JS,搭配一個小型的 ES module 放可測試的邏輯。

## 執行方式

瀏覽器會擋掉 `file://` 網址下的 `fetch()`,所以要用 HTTP 方式提供這個資料夾:

```bash
python3 -m http.server 8000
```

接著開啟 http://localhost:8000。把你的歌詞放進 `lyrics.txt`(檔案裡每一行
對應歌曲的一行)。

## 操作方式

- **Next / Previous** 按鈕,或 **← / →** 方向鍵
- **Play / Pause** 按鈕,或 **空白鍵**——每 N 秒自動前進一行
  (預設 2 秒;可以用延遲滑桿調整)

## 測試

`lyrics-logic.js` 存放純邏輯(行數解析、導覽邊界、標籤/進度格式化),
不依賴 DOM,所以可以直接用 [Vitest](https://vitest.dev) 做單元測試:

```bash
pnpm install
pnpm test
```

## 檔案說明

| 檔案                    | 用途                                              |
|-------------------------|-------------------------------------------------------|
| `index.html`             | 介面、樣式、DOM 連接、鍵盤快捷鍵           |
| `lyrics-logic.js`        | 純函式:解析、導覽、格式化       |
| `lyrics-logic.test.js`   | 針對 `lyrics-logic.js` 的 Vitest 單元測試               |
| `lyrics.txt`              | App 顯示的歌詞內容(每行對應一行)   |
