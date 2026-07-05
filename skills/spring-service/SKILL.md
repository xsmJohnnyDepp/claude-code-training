---
name: spring-service
description: Generate a Spring Boot service class for a named entity with constructor injection, logging, exception handling, and unit tests. Invoke as /spring-service <Entity>.
paths:
  - "**/*.java"
user-invocable: true
---

# Spring Service 產生器

產生一個 `$ARGUMENTS`Service,包含:

- `@Service` 註解
- 對 `$ARGUMENTS`Repository 使用建構子注入(不要用欄位式的 `@Autowired`)
- CRUD 方法:`findAll()`、`findById(id)`、`create(request)`、`update(id, request)`、`delete(id)`
- 找不到指定 id 時拋出領域例外(例如 `EntityNotFoundException`);如果有 `@ControllerAdvice`,就讓它轉換成對應的 HTTP 回應
- 在關鍵節點加上 SLF4J 日誌——寫入操作記 entry、驗證被拒記 warn、讀取操作記 debug
- 用 JUnit 5 + Mockito 寫單元測試,適當使用 `@MockitoBean` 和 `@MockitoSpyBean`
- 使用現代化的 Java 寫法(DTO 用 record、pattern matching、可讀性允許時用 `var`)

## 限制條件

- 配合既有專案的套件配置方式
- 如果專案本來沒用 `Lombok`,就不要引入它
- 如果專案有用 MapStruct,就產生對應的 mapper 介面;否則直接寫在程式碼裡做轉換
- 測試至少要涵蓋每個寫入方法的正常路徑、找不到資料的情況,以及至少一種驗證/邊界情況

**用法:** `/spring-service User` → `UserService`、`UserServiceTest`
