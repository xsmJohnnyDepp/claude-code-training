---
name: security-review
description: Read-only security audit of code for SQL injection, XSS, auth/authz flaws, input validation gaps, sensitive data exposure, and insecure cryptography. Surfaces findings without modifying code.
allowed-tools:
  - Read
  - Grep
  - Glob
disable-model-invocation: true
user-invocable: true
---

# 程式碼安全性審查

這個 skill **只能明確呼叫**(`disable-model-invocation: true`),而且是**唯讀**的(`allowed-tools` 只涵蓋讀取與搜尋,不能編輯)。它只負責找出問題——修復是另一個獨立、需要刻意執行的步驟。

## 要檢查的類別

- **Injection(注入攻擊)**:SQL、NoSQL、作業系統指令、LDAP、XPath、樣板引擎
- **XSS**:reflected、stored、DOM-based;留意編碼情境(HTML 內文 vs. 屬性 vs. JS 情境)
- **AuthN / AuthZ(認證/授權)**:缺少檢查、物件層級授權漏洞(broken object-level authorization)、權限提升
- **輸入驗證**:信任邊界、型別混淆、反序列化
- **敏感資料外洩**:寫在程式碼裡的機密資訊、日誌裡的 token、錯誤回應裡的個資、脆弱的雜湊演算法
- **加密**:寫死的金鑰、ECB 模式、脆弱的演算法(用於安全用途的 MD5/SHA-1)、缺乏隨機性的 IV

## 輸出格式

針對每一項發現,回報:

1. **檔案與行號**(用 Path:Line 格式,方便使用者直接跳轉)
2. **嚴重程度**(critical / high / medium / low / informational)
3. **問題出在哪裡**
4. **實際攻擊情境會是什麼樣子**
5. **建議的修復方向**(不是實際修改程式碼——那是另一個獨立的 skill)

依嚴重程度分組呈現發現結果。不要對程式碼裡看不到的問題做臆測;如果某項檢查需要你沒有的執行期(runtime)資訊,就直接說明。
