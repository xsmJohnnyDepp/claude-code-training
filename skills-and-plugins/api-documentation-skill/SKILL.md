---
name: API Documentation Generator
description: Generate comprehensive, professional API documentation following industry best practices
---

# API 文件撰寫指引

在產生 API 文件時,要建立清楚、完整、對開發者友善的文件。

## 文件結構

每份 API 文件都應該包含:

1. **Overview(總覽)** - API 的用途、目標使用者
2. **Authentication(認證)** - 如何進行認證(API keys、OAuth、JWT)
3. **Base URL(基礎網址)** - 根端點的 URL
4. **Endpoints(端點)** - 詳細的端點文件
5. **Request/Response Examples(請求/回應範例)** - 真實可運作的範例
6. **Error Codes(錯誤碼)** - 完整的錯誤參考表
7. **Rate Limiting(流量限制)** - 使用限制與配額
8. **Versioning(版本控管)** - API 版本策略
9. **Changelog(變更紀錄)** - 版本歷史

## 端點文件格式

每個端點都要記錄以下內容:

```markdown
### GET /api/v1/users/{id}

Retrieves a single user by their unique identifier.

**Authentication Required**: Yes (Bearer token)

**Path Parameters**:
- `id` (integer, required): The unique user identifier

**Query Parameters**:
- `include` (string, optional): Comma-separated list of related resources to include
  - Options: `orders`, `preferences`, `address`
  - Example: `include=orders,preferences`

**Request Headers**:
- `Authorization: Bearer <token>` (required)
- `Accept: application/json` (optional, default)

**Success Response** (200 OK):
```json
{
  "id": 123,
  "name": "John Doe",
  "email": "john@example.com",
  "created_at": "2024-01-15T10:30:00Z",
  "orders": [
    {
      "id": 456,
      "total": 99.99,
      "status": "completed"
    }
  ]
}
```

**Error Responses**:
- `401 Unauthorized`: Missing or invalid authentication token
- `404 Not Found`: User with specified ID doesn't exist
- `429 Too Many Requests`: Rate limit exceeded

**Example Request**:
```bash
curl -X GET "https://api.example.com/api/v1/users/123?include=orders" \
  -H "Authorization: Bearer your-token-here" \
  -H "Accept: application/json"
```
```

## 最佳實務

### 1. 使用清楚易懂的語言
- 站在初次接觸你的 API 的開發者角度撰寫
- 除非是業界通用術語,否則避免使用行話
- 說明「為什麼」,而不只是「是什麼」

### 2. 提供可運作的範例
- 範例中使用貼近真實情境的資料
- 包含完整的請求/回應循環
- 展示常見的使用情境與模式

### 3. 記錄邊界情況(Edge Cases)
- 缺少可選欄位時會發生什麼事?
- null 值如何處理?
- 驗證規則是什麼?

### 4. 錯誤文件
- 列出所有可能的錯誤碼
- 說明每個錯誤發生的原因
- 說明如何解決常見錯誤

```markdown
## Error Codes

| Code | Message | Description | Resolution |
|------|---------|-------------|------------|
| 400 | Bad Request | Invalid request syntax or parameters | Check request body against schema |
| 401 | Unauthorized | Missing or invalid authentication | Include valid Bearer token in Authorization header |
| 403 | Forbidden | Authenticated but lacking permissions | Contact admin to verify account permissions |
| 404 | Not Found | Resource doesn't exist | Verify the resource ID is correct |
| 422 | Unprocessable Entity | Validation failed | Review validation errors in response body |
| 429 | Too Many Requests | Rate limit exceeded | Wait before retrying; check X-RateLimit-Reset header |
| 500 | Internal Server Error | Server-side error occurred | Retry request; contact support if persists |
```

### 5. 認證範例

如果支援多種認證方式,全部都要展示出來:

```markdown
## Authentication

### Bearer Token (Recommended)
```bash
curl -H "Authorization: Bearer your-token-here" \
  https://api.example.com/api/v1/users
```

### API Key (Legacy)
```bash
curl -H "X-API-Key: your-api-key" \
  https://api.example.com/api/v1/users
```

### OAuth 2.0
```bash
# First, obtain access token
curl -X POST https://api.example.com/oauth/token \
  -d "grant_type=client_credentials" \
  -d "client_id=your-client-id" \
  -d "client_secret=your-client-secret"

# Then use in requests
curl -H "Authorization: Bearer access-token" \
  https://api.example.com/api/v1/users
```
```

## 多語言程式碼範例

提供常見程式語言的範例:

```markdown
### Python
```python
import requests

headers = {
    'Authorization': 'Bearer your-token-here',
    'Content-Type': 'application/json'
}

response = requests.get(
    'https://api.example.com/api/v1/users/123',
    headers=headers
)

user = response.json()
print(f"User: {user['name']}")
```

### JavaScript
```javascript
const response = await fetch('https://api.example.com/api/v1/users/123', {
  headers: {
    'Authorization': 'Bearer your-token-here',
    'Content-Type': 'application/json'
  }
});

const user = await response.json();
console.log(`User: ${user.name}`);
```

### Java
```java
HttpClient client = HttpClient.newHttpClient();
HttpRequest request = HttpRequest.newBuilder()
    .uri(URI.create("https://api.example.com/api/v1/users/123"))
    .header("Authorization", "Bearer your-token-here")
    .GET()
    .build();

HttpResponse<String> response = client.send(request,
    HttpResponse.BodyHandlers.ofString());

System.out.println(response.body());
```
```

## OpenAPI/Swagger 整合

在合適的情況下,加入 OpenAPI 規格說明:

```yaml
openapi: 3.0.0
info:
  title: User Management API
  version: 1.0.0
  description: RESTful API for managing user accounts

paths:
  /api/v1/users/{id}:
    get:
      summary: Get user by ID
      parameters:
        - name: id
          in: path
          required: true
          schema:
            type: integer
      responses:
        '200':
          description: User found
          content:
            application/json:
              schema:
                $ref: '#/components/schemas/User'
        '404':
          description: User not found
```

## 互動式文件

推薦以下互動式文件工具:
- **Swagger UI** - 互動式 API 探索工具
- **Redoc** - 簡潔、響應式的 API 文件
- **Postman Collections** - 可分享的請求集合
- **API Blueprint** - 以 Markdown 為基礎的 API 文件

## 版本控管文件

清楚記錄版本歷史:

```markdown
## Changelog

### v2.0.0 (2024-03-01)
**Breaking Changes**:
- `GET /users` now requires authentication
- Removed deprecated `username` field; use `email` instead

**New Features**:
- Added `PATCH /users/{id}` for partial updates
- New query parameter `sort` for ordering results

**Bug Fixes**:
- Fixed pagination issue with `limit` > 100

### v1.5.0 (2024-02-01)
**New Features**:
- Added bulk user creation endpoint `POST /users/bulk`
```

## 流量限制文件

要明確標示流量限制:

```markdown
## Rate Limits

| Tier | Requests/Hour | Requests/Day |
|------|--------------|--------------|
| Free | 100 | 1,000 |
| Pro | 1,000 | 10,000 |
| Enterprise | Unlimited | Unlimited |

**Rate Limit Headers**:
- `X-RateLimit-Limit`: Maximum requests allowed
- `X-RateLimit-Remaining`: Requests remaining in current window
- `X-RateLimit-Reset`: Unix timestamp when limit resets

When rate limited, you'll receive a `429 Too Many Requests` response:
```json
{
  "error": "Rate limit exceeded",
  "retry_after": 3600
}
```
```

## 這個 Skill 何時會啟用

這個 skill 會在以下情況自動啟用:
- 產生 REST API 文件
- 為 API 專案建立 README 檔案
- 撰寫 OpenAPI/Swagger 規格
- 為 GraphQL API 撰寫文件
- 建立開發者導入指南(onboarding guides)
- 詢問關於 API 文件最佳實務的問題
