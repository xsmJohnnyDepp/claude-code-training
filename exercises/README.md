# Claude Code Training 練習

這個目錄包含 Claude Code 訓練課程的實作練習。每個練習都設計來展示 Claude Code 在不同程式語言與框架上的特定能力。

## 目錄結構

這些練習依程式語言分類:

```
exercises/
├── python/
│   ├── weather-app/        # API 整合與測試練習
│   └── flask-api/          # 舊有程式碼重構練習
├── javascript/
│   ├── lyrics-trainer/     # 前端重構與文件撰寫
│   └── api-client/         # 產生測試與錯誤處理
└── java/
    ├── spring-boot-service/  # 現代化 Java 重構
    ├── certificate-service/  # Spring Boot PDF 產生
    └── shopping-service/     # REST API 開發
```

## 開始使用

每個練習目錄都包含:
- `README.md` —— 練習說明與目標
- 供你操作的原始碼
- `EXERCISE.md` —— 用 Claude Code 完成的具體任務

## 練習類型

### 1. 程式碼探索與理解
- 在陌生的程式碼庫中導覽
- 找出架構模式
- 追蹤執行流程

### 2. 重構與現代化
- 把舊有程式碼更新成現代化的模式
- 改善程式碼品質與可讀性
- 套用該語言特定的最佳實踐

### 3. 產生測試
- 建立完整的測試套件
- 找出邊界情況
- 實踐測試驅動開發

### 4. 建立文件
- 產生 README 檔案
- 加上行內程式碼註解
- 建立 API 文件

### 5. 除錯與修 Bug
- 分析錯誤訊息
- 追蹤問題的根本原因
- 搭配測試實作修復方案

## 先備條件

- 已安裝並設定好 Claude Code
- 具備 Python、JavaScript/Node.js、Java 的開發環境
- 對相對應語言有基本熟悉度

## 如何使用這些練習

1. 切換到某個練習的目錄
2. 閱讀該練習的 README.md
3. 啟動 Claude Code:`claude`
4. 依照練習說明進行
5. 視情況使用不同的 Claude Code 模式(default、auto-accept、plan mode)

## 成功小訣竅

- 如果你是 Claude Code 新手,先從比較簡單的練習開始
- 複雜的重構工作用 Plan Mode(`Shift+Tab+Tab`)
- 進行重大變更前先建立 git 分支
- 常常 commit,建立檢查點
- 接受 Claude 的建議前,先自己看過一遍

## 各語言的環境設定

### Python
```bash
# 建立虛擬環境
python -m venv venv
source venv/bin/activate  # Windows 上用:venv\Scripts\activate

# 安裝相依套件
pip install -r requirements.txt
```

### JavaScript/Node.js
```bash
# 安裝相依套件
npm install
# 或
pnpm install
```

### Java/Spring Boot
```bash
# 使用 Maven
mvn clean install

# 使用 Gradle
./gradlew build
```

## 練習難度進程

1. **初階**:從 weather-app(Python)或 api-client(JavaScript)開始
2. **中階**:試試 spring-boot-service 或 flask-api 的重構練習
3. **進階**:挑戰 certificate-service 或 shopping-service 的完整實作

## 需要幫助?

- 參考主要課程簡報
- 查看各練習專屬的 README 檔案
- 用 Claude Code 幫你解釋陌生的程式碼
- 訓練課程中隨時詢問你的講師
