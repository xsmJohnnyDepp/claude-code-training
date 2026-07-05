# CLAUDE.md

這份檔案為 Claude Code(claude.ai/code)在這個 repo 裡處理程式碼時提供指引。

## 總覽

`shopping` 是一個 Grails 2.4.3 / Groovy 的 REST service(曾在 SpringOne2GX 2014 上展示過),透過
JSON/XML/HAL 對外提供 Customer → Order → OrderLine → Product 的領域模型。在這個訓練 repo 裡,
它被當作舊系統現代化的練習素材。架構圖(Mermaid)與已知不穩定的地方請見 README.md。

## 指令

所有指令都透過 Grails wrapper(`./grailsw`)執行,第一次使用時會自動把 Grails 2.4.3 下載到
`wrapper/` 裡——不需要另外安裝 Grails。

- 執行應用程式:`./grailsw run-app`(在 `http://localhost:8080/shopping` 提供服務)
- 執行所有單元測試:`./grailsw test-app`
- 執行單一測試:`./grailsw test-app s2gx.OrderSpec`(只需類別名稱,不用完整套件路徑)
- 執行單一測試方法:`./grailsw test-app s2gx.OrderSpec.methodName`
- 編譯:`./grailsw compile`
- 建置 WAR 檔:`./grailsw war`
- 開啟 Grails console(來自 `console` plugin):`./grailsw console`

測試是放在 `test/unit/s2gx/` 底下的 Spock specification,每個 controller 和每個 domain 類別各對應一個。

## 架構

**Domain 關係圖**(`grails-app/domain/s2gx/`):`Customer` `hasMany` `Order`(`belongsTo` `Customer`);
`Order` `hasMany` `OrderLine`(`belongsTo` `Order`);`OrderLine` 參照 `Product`。`Order.price` 和
`OrderLine.price` 是計算出來的屬性(不是實際儲存的欄位),在讀取時透過加總/相乘算出——
不要預期 `orders` 資料表上會有一個 `price` 欄位,它只在 `orderLines fetch: 'join'` 積極載入時才存在。

**路由**(`grails-app/conf/UrlMappings.groovy`):`/orders`、`/products`、`/customers` 被宣告為
REST `resources`,`/customers/:id/orders` 則巢狀掛在 customers 底下。其他情況則回退到慣例的
`/$controller/$action?/$id?(.$format)?` 對應方式。Controller 都很單薄——只做 CRUD,沒有 service 層——
依賴 domain 類別上的 `@Resource(formats: [...])` 加上 Grails 的 `respond()` 來做內容協商(content negotiation)。

**自訂渲染方式**(`grails-app/conf/spring/resources.groovy`、`src/groovy/s2gx/OrderXmlRenderer.groovy`):
渲染器是手動註冊成 Spring bean,而不是交給 Grails 預設處理,因為這個練習刻意混用了不同的渲染風格:
- `Product` 使用一般的 `JsonRenderer`/`JsonCollectionRenderer`(排除 `class` 欄位),另外還有獨立的
  HAL JSON 和 HAL XML 渲染器。
- `Order` 的 XML 是由一個**自訂**的 `AbstractRenderer`(`OrderXmlRenderer`)渲染,用 `MarkupBuilder`
  手動組出 XML——它不是根據 domain 類別的結構自動衍生出來的,所以如果 `Order` 的欄位有變動,
  這個渲染器也必須手動更新。
- `Customer` 的集合,會針對一個自訂的 mime type(`application/vnd.s2gx.cust+json`)註冊一個 HAL 渲染器。
- README 裡提到,對*個別*(而非集合)domain 物件做 HAL 渲染時不太穩定——
  不要假設單一資源的 HAL 請求一定能正常運作。

**資料**:H2 記憶體內資料庫(`grails-app/conf/DataSource.groovy`),每次重啟都會重建
(開發環境設定 `dbCreate = "create-drop"`)。`BootStrap.groovy` 會植入棒球/美式足球/籃球商品資料、
一位客戶(「Charlie Brown」),以及兩筆訂單——手動測試端點時可以拿來當範例資料。

**手動 API 範例**:repo 根目錄的 `curl_samples.txt` 裡有可以直接複製貼上的 `curl` 指令
(JSON、XML、`.format` 後綴對比 `Accept` header、POST/PUT/DELETE、巢狀的 customer→orders)——
要了解預期的請求/回應格式,請參考這份檔案,而不是重新從 controller 反推。

**Java/Groovy REST client 示範**:`src/groovy/s2gx/client_demo.groovy` 展示如何用 `http-builder`
函式庫(宣告在 `BuildConfig.groovy` 裡)從 Groovy 呼叫這個 API,跟應用程式本身的執行環境是分開的。

## 補充說明

- 目標/原始碼相容性設定為 Java 1.6(`BuildConfig.groovy` 裡的
  `grails.project.target.level`/`source.level`)——這是這個練習刻意設定的過時舊版目標,
  不是目前建議採用的版本。
- Plugin/相依套件(scaffolding、cache、asset-pipeline、hibernate4、database-migration、jquery、console)
  全部都宣告在 `BuildConfig.groovy` 裡的 Ivy/Maven 風格 DSL 中,不是 Gradle。
