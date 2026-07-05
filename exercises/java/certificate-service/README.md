# Certificate Service(憑證服務)

一個 Spring Boot 應用程式,能為書籍產生個人化的所有權憑證(certificate of ownership),並附帶數位簽章與 QR code 驗證功能。

## 線上展示(Live Demo)

這個服務有部署一個版本,可透過以下網址使用:
**https://certificate-service.kousenit.com**

你可以直接在網頁介面中試用憑證產生功能。

## 概觀

這個服務會為購買書籍的顧客,產生設計精美的所有權憑證。每張憑證都:

- 會以購買者姓名個人化
- 包含書名
- 採用典雅的背景設計
- 使用 4096 位元 RSA 金鑰進行數位簽章
- 內含可供線上驗證的 QR code

## 功能特色

- **PDF 產生**:使用 HTML 範本轉譯為 PDF,產生美觀的憑證
- **數位簽章**:每份 PDF 都會經過加密簽章以確保真實性
- **憑證驗證**:QR code 會連結到含有簽章詳細資訊的驗證頁面
- **憑證儲存**:保留所有已產生憑證的副本
- **分析儀表板**:提供完整的分析功能,包含圖表、指標與使用情況追蹤
- **RESTful API**:提供簡單的 API 供憑證產生與取得使用

## 使用技術

- Java 21(搭配虛擬執行緒 virtual threads)
- Spring Boot 3.4
- Spring Data JPA 搭配 Hibernate
- H2 資料庫(開發環境)/ PostgreSQL(正式環境)
- PDFBox 3.0,用於 PDF 操作與簽章
- BouncyCastle,用於加密
- ZXing,用於產生 QR code
- Thymeleaf 範本引擎,用於網頁 UI
- Chart.js,用於分析視覺化
- jqwik,用於 property-based 測試

## 架構

### 高階系統架構

```mermaid
flowchart TB
    subgraph Client["Client Layer"]
        WebUI["Web Browser"]
        API["API Client (curl, etc.)"]
    end

    subgraph Controllers["Controller Layer"]
        HC["HomeController"]
        CC["CertificateController"]
        VC["VerificationController"]
        ADC["AnalyticsDashboardController"]
        AC["AnalyticsController"]
    end

    subgraph Services["Service Layer"]
        PS["PdfService"]
        PBG["PdfBoxGenerator"]
        PSig["PdfSigner"]
        QRG["QrCodeGenerator"]
        CSS["CertificateStorageService"]
        KSP["KeyStoreProvider"]
        AS["AnalyticsService"]
        MAS["MetricsAggregationService"]
        CMS["CertificateMetadataService"]
    end

    subgraph Data["Data Layer"]
        CER["CertificateEventRepository"]
        CMR["CertificateMetadataRepository"]
        AMR["AggregatedMetricsRepository"]
        DB[(Database)]
    end

    subgraph Storage["File Storage"]
        FS["Certificate Files"]
        KS["KeyStore (PKCS#12)"]
    end

    WebUI --> HC & CC & VC & ADC
    API --> CC & AC

    CC --> PS & CSS & AS & CMS
    VC --> AS
    ADC --> AS
    AC --> AS

    PS --> PBG & QRG & PSig
    PSig --> KSP
    KSP --> KS

    CSS --> FS
    AS --> CER & MAS
    CMS --> CMR
    MAS --> AMR

    CER & CMR & AMR --> DB
```

### 憑證產生流程

```mermaid
sequenceDiagram
    autonumber
    participant C as Client
    participant CC as CertificateController
    participant PS as PdfService
    participant QRG as QrCodeGenerator
    participant PBG as PdfBoxGenerator
    participant PSig as PdfSigner
    participant KSP as KeyStoreProvider
    participant CSS as CertificateStorageService
    participant AS as AnalyticsService
    participant CMS as CertificateMetadataService
    participant DB as Database

    C->>CC: POST /api/certificates
    Note over CC: Validate CertificateRequest

    CC->>PS: createPdf(request)
    PS->>QRG: generateQrCodeData(name, book, date)
    QRG-->>PS: QR Code PNG bytes

    PS->>PBG: createCertificatePdfWithQrData()
    Note over PBG: Load fonts & background<br/>Draw text & QR code
    PBG-->>PS: Unsigned PDF Path

    PS->>PSig: sign(unsignedPdf)
    PSig->>KSP: keyStore()
    Note over KSP: Load or create<br/>PKCS#12 keystore
    KSP-->>PSig: KeyStore
    Note over PSig: Extract private key<br/>Create CMS signature
    PSig-->>PS: Signed PDF Path
    PS-->>CC: Signed PDF Path

    CC->>CSS: storeCertificate(pdf, request)
    Note over CSS: Generate filename<br/>Copy to storage
    CSS-->>CC: Stored Path

    par Async Operations
        CC--)AS: trackCertificateGenerated()
        AS--)DB: Save CertificateEvent
    and
        CC--)CMS: saveCertificateMetadata()
        CMS--)DB: Save CertificateMetadata
    end

    CC-->>C: 200 OK + PDF binary
```

### 套件結構

```mermaid
classDiagram
    namespace controller {
        class CertificateController {
            +create(CertificateRequest) ResponseEntity
            +getAvailableBooks() Map
            +listStoredCertificates() Map
            +downloadStoredCertificate(filename) ResponseEntity
            +getSignatureInfo() Map
        }
        class VerificationController {
            +verify(name, book, date, id) String
        }
        class HomeController {
            +home() String
        }
    }

    namespace service {
        class PdfService {
            +createPdf(CertificateRequest) Path
        }
        class PdfBoxGenerator {
            +createCertificatePdfWithQrData() Path
        }
        class PdfSigner {
            +sign(Path) Path
        }
        class QrCodeGenerator {
            +generateQrCodeData() byte[]
        }
        class CertificateStorageService {
            +storeCertificate(Path, Request) Path
            +listCertificates() List
        }
        class KeyStoreProvider {
            +keyStore() KeyStore
        }
    }

    namespace model {
        class CertificateRequest {
            <<record>>
            +purchaserName: String
            +bookTitle: String
            +purchaserEmail: Optional~String~
        }
    }

    CertificateController --> PdfService
    CertificateController --> CertificateStorageService
    PdfService --> PdfBoxGenerator
    PdfService --> QrCodeGenerator
    PdfService --> PdfSigner
    PdfSigner --> KeyStoreProvider
    CertificateController ..> CertificateRequest
```

### 分析子系統

```mermaid
flowchart LR
    subgraph Events["Event Sources"]
        GEN["Certificate Generated"]
        DL["Certificate Downloaded"]
        VER["Certificate Verified"]
        FAIL["Operation Failed"]
    end

    subgraph Tracking["Async Event Tracking"]
        AS["AnalyticsService"]
        ATI["ApiTrackingInterceptor"]
    end

    subgraph Storage["Persistence"]
        CER["CertificateEventRepository"]
        CMR["CertificateMetadataRepository"]
        AMR["AggregatedMetricsRepository"]
    end

    subgraph Aggregation["Scheduled Aggregation"]
        MAS["MetricsAggregationService"]
        DAILY["Daily (1 AM)"]
        WEEKLY["Weekly (Mon 2 AM)"]
        MONTHLY["Monthly (1st 3 AM)"]
    end

    subgraph Output["Analytics Output"]
        DASH["Web Dashboard<br/>/admin/dashboard"]
        AAPI["REST API<br/>/api/analytics/*"]
    end

    GEN & DL & VER & FAIL --> AS
    ATI --> AS
    AS --> CER & CMR

    MAS --> DAILY & WEEKLY & MONTHLY
    DAILY & WEEKLY & MONTHLY --> AMR

    CER & CMR & AMR --> AS
    AS --> DASH & AAPI
```

### 資料庫結構描述

```mermaid
erDiagram
    CERTIFICATE_EVENTS {
        bigint id PK
        varchar event_type "GENERATED|DOWNLOADED|VERIFIED|FAILED"
        varchar certificate_id
        varchar purchaser_name
        varchar purchaser_email
        varchar book_title
        timestamp timestamp
        bigint duration_ms
        varchar ip_address
        varchar user_agent
        text error_message
        varchar endpoint
    }

    CERTIFICATE_METADATA {
        varchar certificate_id PK
        varchar filename
        varchar file_hash "SHA-256"
        bigint file_size
        timestamp created_at
        integer verification_count
        timestamp last_verified_at
    }

    AGGREGATED_METRICS {
        bigint id PK
        varchar metric_name
        varchar metric_key
        varchar time_frame "daily|weekly|monthly"
        double metric_value
        timestamp timestamp
        timestamp calculated_at
    }

    CERTIFICATE_EVENTS ||--o| CERTIFICATE_METADATA : "certificate_id"
```

### 請求/回應流程

```mermaid
flowchart LR
    subgraph Request
        REQ["POST /api/certificates"]
        BODY["{\n  purchaserName: 'Ada Lovelace',\n  bookTitle: 'Modern Java Recipes',\n  purchaserEmail: 'ada@example.com'\n}"]
    end

    subgraph Validation
        V1["@NotBlank purchaserName"]
        V2["@ValidBookTitle bookTitle"]
        V3["@Email purchaserEmail (optional)"]
    end

    subgraph Processing
        PDF["Generate PDF"]
        SIGN["Sign PDF"]
        STORE["Store Certificate"]
        TRACK["Track Event (async)"]
    end

    subgraph Response
        RES["200 OK"]
        HEADERS["Content-Type: application/pdf\nContent-Disposition: attachment"]
        BINARY["PDF Binary"]
    end

    REQ --> BODY
    BODY --> V1 & V2 & V3
    V1 & V2 & V3 --> PDF --> SIGN --> STORE
    STORE --> TRACK
    STORE --> RES --> HEADERS --> BINARY
```

## API 端點

### 建立憑證

```
POST /api/certificates
```

請求主體:
```json
{
  "purchaserName": "Ada Lovelace",
  "bookTitle": "Modern Java Recipes",
  "purchaserEmail": "ada@example.com"
}
```

回應:PDF 憑證檔案

### 可用書名清單

```
GET /api/certificates/books
```

回傳可用於產生憑證的書名清單。

### 列出已儲存的憑證

```
GET /api/certificates/stored
```

回傳所有已儲存憑證的清單。

### 取得已儲存的憑證

```
GET /api/certificates/stored/{filename}
```

依檔名回傳特定的已儲存憑證。

### 憑證驗證

```
GET /verify-certificate
```

顯示憑證驗證資訊,以及驗證數位簽章的操作說明。

### 分析儀表板

```
GET /admin/dashboard
```

網頁介面,顯示完整的分析資訊,包括:
- 憑證產生的指標與趨勢
- 書籍熱門程度統計
- 效能指標與回應時間
- 最近的活動紀錄

### 分析 API

```
GET /api/analytics/dashboard    # Complete dashboard data
GET /api/analytics/summary      # Summary statistics
GET /api/analytics/trends       # Daily trend data
GET /api/analytics/books        # Book popularity data
GET /api/analytics/performance  # Performance metrics
```

回傳 JSON 資料,供程式化存取分析資訊。

## 本機執行

### 先決條件

- Java 21 或以上版本
- Gradle 8.5 或以上版本

### 資料庫設定

這個應用程式在本機開發時使用 H2 記憶體內資料庫,正式環境則使用 PostgreSQL:

- **開發環境**:自動設定 H2,並可透過 `/h2-console` 存取主控台
- **正式環境**:透過設定 `DATABASE_URL` 環境變數來使用 PostgreSQL

### 操作步驟

1. 複製(clone)這個 repository
   ```bash
   git clone https://github.com/yourusername/certificate-service.git
   cd certificate-service
   ```

2. 建置應用程式
   ```bash
   ./gradlew build
   ```

3. 執行應用程式
   ```bash
   ./gradlew bootRun
   ```

### 設定

這個服務依賴 `certificate.verification.base-url` 這個屬性來產生絕對路徑的 QR code 連結。預設情況下它會繼承 `server.url` 的設定值,但你可以用以下兩種方式之一覆寫它:
1. 設定環境變數(句點會變成底線):
   ```bash
   export CERTIFICATE_VERIFICATION_BASE_URL=https://yourdomain.com
   ```
2. 在 `src/main/resources/application.yaml` 中覆寫:
   ```yaml
   certificate:
     verification:
       base-url: https://yourdomain.com
   ```

### 測試

這個專案同時使用傳統的單元測試與 property-based 測試:

1. 執行所有測試
   ```bash
   ./gradlew test
   ```

2. 執行特定的 property-based 測試
   ```bash
   ./gradlew test --tests "com.kousen.cert.service.QrCodeGeneratorPropertyTest"
   ```
3. 執行整合(端對端)測試
   ```bash
   ./gradlew test --tests "*IntegrationTest"
   ```

Property-based 測試會用大量隨機輸入,系統化地測試應用程式的各種性質(property),有助於發現傳統單元測試可能遺漏的邊界情況。

4. 產生一張憑證(以 curl 為例)
   ```bash
   curl -X POST http://localhost:8080/api/certificates \
        -H "Content-Type: application/json" \
        -d '{"purchaserName":"Ada Lovelace","bookTitle":"Modern Java Recipes"}' \
        -o ada.pdf
   ```

5. 開啟產生出來的 PDF
   ```bash
   open ada.pdf
   ```

6. 檢視分析儀表板
   ```
   http://localhost:8080/admin/dashboard
   ```

## 部署

### 部署到 Heroku

這個應用程式已經設定好,可以輕鬆搭配 PostgreSQL 部署到 Heroku:

1. **新增 PostgreSQL**:`heroku addons:create heroku-postgresql:essential-0`
2. **設定環境變數**:
   ```bash
   heroku config:set SPRING_PROFILES_ACTIVE=production
   heroku config:set HIBERNATE_DDL_AUTO=validate
   ```
3. **部署**:用標準的 git push 方式推送到 Heroku

這個應用程式會自動偵測 Heroku PostgreSQL 的 `DATABASE_URL`,並從 H2 切換為持久化儲存。

## 關於數位簽章的說明

這些憑證是用自簽憑證(self-signed certificate)簽署的,這代表 Adobe Reader 與其他 PDF 閱讀器可能會顯示關於簽章有效性的警告。這是正常現象,不會影響簽章本身的完整性。透過 QR code 進入的驗證頁面會說明該如何解讀這些警告。

## 字型與圖片資源

把你自訂的資源放在 `src/main/resources` 底下:

```
fonts/CinzelDecorative-Regular.ttf
fonts/GreatVibes-Regular.ttf
images/certificate-bg.png
```

## 授權

這個專案採用 MIT License 授權——詳情請參閱 LICENSE 檔案。

## 作者

Ken Kousen - Tales from the Jar Side