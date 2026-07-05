---
name: Security Code Review
description: Identify security vulnerabilities and suggest secure coding practices
---

# 安全性程式碼審查指引

在審查程式碼的安全性問題時,要有系統地檢查常見漏洞,並提出安全的替代方案。

## OWASP Top 10 重點領域

### 1. Injection Attacks(注入攻擊)(SQL、NoSQL、Command、LDAP)

**檢查重點**:
- SQL 查詢中使用字串串接(string concatenation)
- 資料庫查詢中含有未經過濾(unsanitized)的使用者輸入
- 直接執行使用者輸入的內容

**有漏洞的寫法**:
```java
// SQL Injection
String query = "SELECT * FROM users WHERE username = '" + username + "'";
Statement stmt = connection.createStatement();
ResultSet rs = stmt.executeQuery(query);

// Command Injection
Runtime.getRuntime().exec("ping " + userInput);
```

**安全的寫法**:
```java
// Use Prepared Statements
String query = "SELECT * FROM users WHERE username = ?";
PreparedStatement pstmt = connection.prepareStatement(query);
pstmt.setString(1, username);
ResultSet rs = pstmt.executeQuery();

// Avoid direct command execution; use APIs instead
// If unavoidable, validate and sanitize input
List<String> allowedHosts = Arrays.asList("localhost", "example.com");
if (allowedHosts.contains(userInput)) {
    // proceed
}
```

### 2. Broken Authentication(認證機制失效)

**檢查重點**:
- 密碼以明文儲存
- 密碼強度要求過弱
- 缺少 session 逾時機制
- session ID 可被預測
- 缺少多因子認證(multi-factor authentication)

**有漏洞的寫法**:
```java
// Plain text password
user.setPassword(password);

// Weak session ID
String sessionId = user.getId() + System.currentTimeMillis();
```

**安全的寫法**:
```java
// Hash passwords with bcrypt
BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();
String hashedPassword = encoder.encode(password);
user.setPassword(hashedPassword);

// Use cryptographically secure random session IDs
String sessionId = UUID.randomUUID().toString();
```

### 3. Sensitive Data Exposure(敏感資料外洩)

**檢查重點**:
- 將敏感資訊記錄到日誌中
- 透過 HTTP(非加密)傳輸資料
- 將機密資訊寫死在程式碼中
- 回傳過於詳細的錯誤訊息

**有漏洞的寫法**:
```java
// Logging sensitive data
logger.info("User password: " + password);

// Hardcoded secrets
String apiKey = "sk_live_1234567890abcdef";

// Detailed error messages
catch (Exception e) {
    return "Database error: " + e.getMessage();
}
```

**安全的寫法**:
```java
// Mask sensitive data in logs
logger.info("User authenticated: " + username);

// Use environment variables
String apiKey = System.getenv("API_KEY");

// Generic error messages for users
catch (Exception e) {
    logger.error("Database error", e); // Log details internally
    return "An error occurred. Please try again later.";
}
```

### 4. XML External Entities(XXE)

**檢查重點**:
- XML 解析器未防範 XXE 攻擊
- 處理不受信任的 XML 資料

**有漏洞的寫法**:
```java
DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
DocumentBuilder builder = factory.newDocumentBuilder();
Document doc = builder.parse(userProvidedXml);
```

**安全的寫法**:
```java
DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
factory.setFeature("http://xml.org/sax/features/external-general-entities", false);
factory.setFeature("http://xml.org/sax/features/external-parameter-entities", false);
DocumentBuilder builder = factory.newDocumentBuilder();
Document doc = builder.parse(userProvidedXml);
```

### 5. Broken Access Control(存取控制失效)

**檢查重點**:
- 缺少授權檢查
- 不安全的直接物件參照(insecure direct object references,IDOR)
- 路徑穿越(path traversal)漏洞
- CORS 設定錯誤

**有漏洞的寫法**:
```java
// No authorization check
@GetMapping("/users/{id}")
public User getUser(@PathVariable Long id) {
    return userRepository.findById(id);
}

// Path traversal
File file = new File("/uploads/" + filename);
```

**安全的寫法**:
```java
// Check authorization
@GetMapping("/users/{id}")
public User getUser(@PathVariable Long id, Principal principal) {
    User currentUser = getCurrentUser(principal);
    if (!currentUser.canAccess(id)) {
        throw new AccessDeniedException("Unauthorized");
    }
    return userRepository.findById(id);
}

// Validate and sanitize file paths
Path basePath = Paths.get("/uploads").toAbsolutePath().normalize();
Path filePath = basePath.resolve(filename).normalize();
if (!filePath.startsWith(basePath)) {
    throw new SecurityException("Invalid file path");
}
```

### 6. Security Misconfiguration(安全性設定錯誤)

**檢查重點**:
- 正式環境開啟 debug 模式
- 使用預設帳密
- 啟用不必要的功能
- 缺少安全性標頭(security headers)
- 過於詳細的錯誤訊息

**有漏洞的寫法**:
```yaml
# application.yml
spring:
  profiles:
    active: dev
debug: true
```

**安全的寫法**:
```yaml
# application-prod.yml
spring:
  profiles:
    active: prod
debug: false

# Add security headers
server:
  servlet:
    session:
      cookie:
        secure: true
        http-only: true
```

### 7. Cross-Site Scripting(XSS,跨站腳本攻擊)

**檢查重點**:
- HTML 中含有未經轉義(escape)的使用者輸入
- 使用 innerHTML 處理使用者資料
- 危險的樣板(template)渲染方式

**有漏洞的寫法**:
```javascript
// Reflected XSS
document.getElementById('greeting').innerHTML =
    "Hello " + userInput;

// DOM-based XSS
element.innerHTML = location.hash.substring(1);
```

**安全的寫法**:
```javascript
// Escape user input
document.getElementById('greeting').textContent =
    "Hello " + userInput;

// Use safe methods
const div = document.createElement('div');
div.textContent = userInput;
element.appendChild(div);
```

### 8. Insecure Deserialization(不安全的反序列化)

**檢查重點**:
- 反序列化不受信任的資料
- 使用有漏洞的序列化函式庫

**有漏洞的寫法**:
```java
ObjectInputStream ois = new ObjectInputStream(userInputStream);
Object obj = ois.readObject(); // Dangerous!
```

**安全的寫法**:
```java
// Use safe alternatives like JSON
ObjectMapper mapper = new ObjectMapper();
MyObject obj = mapper.readValue(jsonString, MyObject.class);

// If ObjectInputStream required, validate class types
ObjectInputStream ois = new ObjectInputStream(userInputStream) {
    @Override
    protected Class<?> resolveClass(ObjectStreamClass desc)
            throws IOException, ClassNotFoundException {
        if (!desc.getName().equals("com.example.SafeClass")) {
            throw new InvalidClassException("Unauthorized deserialization");
        }
        return super.resolveClass(desc);
    }
};
```

### 9. Using Components with Known Vulnerabilities(使用含已知漏洞的元件)

**檢查重點**:
- 過時的相依套件(dependencies)
- 未修補的函式庫
- 有安全公告(security advisories)的相依套件

**檢查方式**:
```bash
# Maven
mvn versions:display-dependency-updates
mvn dependency-check:check

# npm
npm audit

# Python
pip-audit
```

**建議**:
- 隨時更新相依套件
- 持續關注安全公告
- 在 CI/CD 中使用相依套件掃描工具
- 移除未使用的相依套件

### 10. Insufficient Logging and Monitoring(日誌記錄與監控不足)

**檢查重點**:
- 沒有針對安全事件記錄稽核日誌(audit log)
- 沒有追蹤登入失敗紀錄
- 對可疑活動沒有告警機制

**有漏洞的寫法**:
```java
@PostMapping("/login")
public void login(String username, String password) {
    if (authenticate(username, password)) {
        // Login successful
    }
    // No logging
}
```

**安全的寫法**:
```java
@PostMapping("/login")
public void login(String username, String password, HttpServletRequest request) {
    boolean success = authenticate(username, password);

    if (success) {
        auditLog.info("Successful login: user={}, ip={}",
            username, request.getRemoteAddr());
    } else {
        auditLog.warn("Failed login attempt: user={}, ip={}",
            username, request.getRemoteAddr());
        failedLoginTracker.record(username, request.getRemoteAddr());
    }
}
```

## 其他安全性檢查項目

### Cryptography(加密機制)

**檢查重點**:
- 使用弱加密演算法(MD5、SHA1、DES)
- 加密金鑰寫死在程式碼中
- 缺少初始化向量(initialization vector)
- 使用強度不足的亂數產生器

**有漏洞的寫法**:
```java
MessageDigest md = MessageDigest.getInstance("MD5");
Random random = new Random();
byte[] key = "hardcodedkey1234".getBytes();
```

**安全的寫法**:
```java
MessageDigest md = MessageDigest.getInstance("SHA-256");
SecureRandom random = new SecureRandom();
byte[] key = loadKeyFromSecureStorage();
```

### API Security(API 安全性)

**檢查重點**:
- 缺少流量限制(rate limiting)
- API 沒有認證機制
- 過度暴露資料
- 缺少輸入驗證

**安全實務做法**:
```java
@RestController
@RequestMapping("/api/v1")
public class UserController {

    // Rate limiting
    @RateLimiter(name = "userApi")
    @GetMapping("/users")
    public Page<UserDto> getUsers(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size,
            Principal principal) {

        // Validate input
        if (size > 100) {
            throw new IllegalArgumentException("Page size too large");
        }

        // Return only necessary fields
        return userService.findAll(page, size)
            .map(this::toDto);
    }
}
```

## 安全性審查檢查清單

審查程式碼時,請檢查:

- [ ] 所有使用者輸入都有做輸入驗證
- [ ] 所有使用者可控制的資料都有做輸出編碼(output encoding)
- [ ] 所有資料庫存取都使用參數化查詢(parameterized queries)
- [ ] 所有受保護資源都有認證機制
- [ ] 存取資源前有做授權檢查
- [ ] 密碼以安全方式儲存(bcrypt、Argon2)
- [ ] 所有資料傳輸都使用 HTTPS
- [ ] 設定安全性標頭(CSP、X-Frame-Options 等)
- [ ] 錯誤處理不會洩漏資訊
- [ ] 記錄與安全性相關的事件
- [ ] 公開 API 有流量限制
- [ ] 會改變狀態的操作有 CSRF 防護
- [ ] 相依套件已更新,不含已知漏洞
- [ ] 機密資訊儲存在環境變數或 vault 中
- [ ] 妥善的 session 管理與逾時機制

## 回報安全性問題

記錄安全性發現時:

```markdown
### [CRITICAL] SQL Injection in User Search

**Location**: UserController.java:45

**Issue**: User input is concatenated directly into SQL query, allowing SQL injection attacks.

**Vulnerable Code**:
```java
String query = "SELECT * FROM users WHERE name LIKE '%" + searchTerm + "%'";
```

**Impact**: Attackers can execute arbitrary SQL, potentially accessing all database data or modifying records.

**Recommendation**: Use parameterized queries with PreparedStatement.

**Fixed Code**:
```java
String query = "SELECT * FROM users WHERE name LIKE ?";
PreparedStatement stmt = connection.prepareStatement(query);
stmt.setString(1, "%" + searchTerm + "%");
```

**Severity**: Critical
**CVSS Score**: 9.8 (Critical)
**Remediation Priority**: Immediate
```

## 這個 Skill 何時會啟用

這個 skill 會在以下情況自動啟用:
- 審查程式碼中的安全漏洞
- 執行安全性稽核
- 分析認證/授權相關程式碼
- 檢查 OWASP Top 10 漏洞
- 詢問關於安全程式撰寫實務的問題
- 審查 API 安全性
- 分析加密實作
