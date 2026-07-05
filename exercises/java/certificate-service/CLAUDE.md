# CLAUDE.md

這份檔案為 Claude Code(claude.ai/code)在這個 repo 裡處理程式碼時提供指引。

## 建置指令
- 建置:`./gradlew build`
- 執行應用程式:`./gradlew bootRun`
- 執行所有測試:`./gradlew test`
- 執行單一測試:`./gradlew test --tests "com.kousen.cert.service.KeyStoreProviderTest"`
- 執行 property test:`./gradlew test --tests "com.kousen.cert.service.QrCodeGeneratorPropertyTest"`
- 乾淨建置:`./gradlew clean build`

## 測試資源
- 建立測試時,請確認必要的資源(字體、圖片等)也已放在 src/test/resources 裡
- 針對加密相關測試的 property-based test,應該用受控的參數產生方式,避免 ASN.1 解析問題

## 程式碼風格指南
- Java 21 搭配 Spring Boot 3.4.4
- 類別名稱用 PascalCase,方法/變數名稱用 camelCase
- import 的排列順序:java.*、javax.*、org.*、com.*(各組內按字母排序)
- 表示可能不存在的值時,優先用 Optional<T>,而不是 null
- Spring 相依項目一律使用明確的建構子注入
- 例外處理:使用具體的例外類型,並附上有意義的訊息
- 測試命名:方法名稱要有描述性,並加上 'should' 前綴
- JUnit 和 Mockito 的方法使用 static import
- 維持關注點分離(controller/service/model)
- 不可變欄位使用 final
- 盡可能用 record 來表示簡單的資料類別
- 移除未使用的 import

## 架構總覽
- **主要應用程式**:憑證產生,含 PDF 簽署與 QR code
- **Analytics 套件**:`com.kousen.cert.analytics` 底下完整的追蹤與儀表板系統
- **資料庫**:開發環境用 H2,正式環境透過環境變數改用 PostgreSQL
- **非同步處理**:事件追蹤使用 @Async 以提升效能
- **網頁介面**:Thymeleaf 樣板搭配 Bootstrap 和 Chart.js,用於 analytics 儀表板

## 資料庫設定
- 支援用環境變數覆寫:DATABASE_URL、DATABASE_DRIVER、DATABASE_USERNAME 等
- Hibernate DDL 模式可透過 HIBERNATE_DDL_AUTO 環境變數設定
- application-production.yaml 裡有提供正式環境設定檔
- Analytics 資料表:certificate_events、certificate_metadata、aggregated_metrics

## Analytics 功能
- 針對憑證產生、驗證、下載的即時事件追蹤
- /admin/dashboard 提供含圖表與指標的儀表板
- /api/analytics/ 底下提供 REST API 端點,供程式化存取
- 非同步事件處理,避免阻塞主要的應用程式流程
- 提供指標彙整服務,用於效能最佳化

## 資料庫相容性注意事項
- SQL 查詢必須同時相容於 H2 和 PostgreSQL
- 使用 CAST() 函式,而不是資料庫專屬的函式(例如用 CAST(timestamp AS DATE),而不是 DATE())
- JPA @Query 的 ORDER BY 子句應該參照 entity 的屬性,而不是 SELECT 的別名
