---
name: spring-controller
description: Generate a Spring REST controller for a named entity with CRUD endpoints, validation, OpenAPI documentation, and integration tests. Invoke as /spring-controller <Entity>.
paths:
  - "**/*.java"
  - "pom.xml"
  - "build.gradle*"
user-invocable: true
---

# Spring REST Controller 產生器

產生一個 `$ARGUMENTS`Controller,包含以下內容:

- `@RestController` 和 `@RequestMapping("/api/$ARGUMENTS")`(小寫複數形式)
- 搭配正確 HTTP 動詞與狀態碼的 CRUD 端點:
  - `GET /api/$ARGUMENTS` —— 列表(含分頁參數)
  - `GET /api/$ARGUMENTS/{id}` —— 取得單筆(找不到回傳 404)
  - `POST /api/$ARGUMENTS` —— 建立(201 + Location header)
  - `PUT /api/$ARGUMENTS/{id}` —— 更新(200 或 404)
  - `DELETE /api/$ARGUMENTS/{id}` —— 刪除(204)
- `$ARGUMENTS` 專用的請求與回應 DTO(不要直接暴露 JPA entity)
- 在請求 DTO 上加上 `@Valid` 與 Jakarta 驗證註解
- OpenAPI 註解(`@Operation`、`@ApiResponses`)
- 用 `@SpringBootTest` + `MockMvc` 寫整合測試,涵蓋正常路徑、驗證失敗,以及 404 情況

## 慣例

- 用建構子注入(不要用欄位式的 `@Autowired`)
- 回傳型別用 ResponseEntity,讓 HTTP 狀態碼明確可見
- 如果專案已有 `@ControllerAdvice`,就沿用既有的例外處理器
- 配合既有 controller 的套件配置方式

**用法:** `/spring-controller User` → `UserController`、`UserRequest`、`UserResponse`、`UserControllerIntegrationTest`
