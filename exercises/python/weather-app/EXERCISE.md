# Weather App 練習

## 總覽
這是一個簡單的 Python 天氣應用程式,會從某個 API 抓取天氣資料。程式碼可以正常運作,但有幾個地方可以用 Claude Code 來改善。

## 學習目標
- 用 Claude Code 探索並理解一個陌生的程式碼庫
- 為 API 互動產生完整的測試
- 改善錯誤處理與邊界情況
- 建立專業的文件

## 練習任務

### 任務 1:程式碼探索(10 分鐘)
1. 在這個目錄啟動 Claude Code
2. 請 Claude 分析專案結構
3. 請 Claude 解釋主要元件與資料流程
4. 找出潛在的問題或可以改善的地方

**範例提示詞:**

**中文提示詞:**
> 「給我這個天氣 App 的總覽」
> 「解釋一下 API 整合是怎麼運作的」
> 「這裡用了什麼設計模式?」
> 「找出任何潛在的 bug 或問題」

**English prompts (copy these into Claude Code):**
```
"Give me an overview of this weather app"
"Explain how the API integration works"
"What design patterns are used here?"
"Identify any potential bugs or issues"
```

### 任務 2:產生測試(15 分鐘)
1. 請 Claude 為主要函式產生單元測試
2. 要求針對邊界情況(無效輸入、API 失敗)產生測試
3. 為 API 呼叫加上整合測試
4. 為外部相依項目實作 mock 物件

**範例提示詞:**

**中文提示詞:**
> 「為天氣服務建立完整的單元測試」
> 「加上針對網路故障等錯誤情境的測試」
> 「為無效的城市名稱和 API 回應產生測試」
> 「為外部 API 呼叫設定好正確的 mock」

**English prompts (copy these into Claude Code):**
```
"Create comprehensive unit tests for the weather service"
"Add tests for error scenarios like network failures"
"Generate tests for invalid city names and API responses"
"Set up proper mocking for the external API calls"
```

### 任務 3:錯誤處理(10 分鐘)
1. 改善整個應用程式的錯誤處理
2. 加上正確的例外(exception)類型
3. 實作對使用者友善的錯誤訊息
4. 加上方便除錯的日誌記錄

**範例提示詞:**

**中文提示詞:**
> 「改善 API client 裡的錯誤處理」
> 「為不同的錯誤情境加上自訂例外」
> 「在整個應用程式裡實作正確的日誌記錄」

**English prompts (copy these into Claude Code):**
```
"Improve error handling in the API client"
"Add custom exceptions for different error scenarios"
"Implement proper logging throughout the application"
```

### 任務 4:建立文件(10 分鐘)
1. 產生一份完整的 README
2. 為所有函式加上 docstring
3. 建立使用範例
4. 記錄 API 需求

**範例提示詞:**

**中文提示詞:**
> 「為這個專案建立一份專業的 README」
> 「依照 Python 慣例加上詳細的 docstring」
> 「為文件產生使用範例」

**English prompts (copy these into Claude Code):**
```
"Create a professional README for this project"
"Add detailed docstrings following Python conventions"
"Generate usage examples for the documentation"
```

## 環境設定步驟

1. 建立並啟用虛擬環境:
   ```bash
   python -m venv venv
   source venv/bin/activate  # Windows 上用:venv\Scripts\activate
   ```

2. 安裝相依套件:
   ```bash
   pip install -r requirements.txt
   ```

3. 設定你的 API key(如果需要的話):
   ```bash
   export WEATHER_API_KEY="your-api-key-here"
   ```

## 成功標準
- [ ] 所有主要函式都有完整的測試覆蓋率
- [ ] 錯誤處理涵蓋所有對外部 API 的互動
- [ ] 文件清楚說明環境設定與使用方式
- [ ] 程式碼符合 Python 最佳實踐
- [ ] 所有測試都成功通過

## 小訣竅
- 善用 Claude 快速理解程式碼庫的能力
- 讓 Claude 提出你可能沒想到的改善建議
- 針對不同任務嘗試不同的 Claude Code 模式
- 別忘了邊做邊 commit 你的變更

## 加碼挑戰
- 加上天氣預報功能
- 實作快取機制,減少 API 呼叫次數
- 建立一個簡單的 CLI 介面
- 支援多個天氣服務
