---
name: Spring Boot Best Practices
description: Generate Spring Boot components following modern Java best practices and team conventions
---

# Spring Boot 程式碼產生指引

在產生或審查 Spring Boot 程式碼時,請遵循以下最佳實務:

## 依賴注入(Dependency Injection)

- **使用建構子注入(constructor injection)**,絕對不要使用 `@Autowired` 的欄位注入(field injection)
- 將注入的欄位標示為 `private final`
- 適當情況下,交由 Lombok 的 `@RequiredArgsConstructor` 產生建構子

```java
// Good
@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;
    private final EmailService emailService;
}

// Avoid
@Service
public class UserService {
    @Autowired
    private UserRepository userRepository; // Field injection - avoid
}
```

## 套件結構(Package Structure)

遵循標準的 Spring Boot 分層方式:
```
com.example.project/
├── controller/       # REST endpoints, @RestController
├── service/          # Business logic, @Service
├── repository/       # Data access, extends JpaRepository
├── model/            # JPA entities, @Entity
├── dto/              # Data transfer objects
├── config/           # Configuration classes, @Configuration
└── exception/        # Custom exceptions and @ControllerAdvice
```

## REST Controllers

- 使用正確的 HTTP 方法(GET、POST、PUT、DELETE、PATCH)
- 回傳 `ResponseEntity<T>` 以明確標示狀態碼
- 使用 `@Valid` 驗證請求主體(request body)
- 在路徑中加入 API 版本號(例如 `/api/v1/users`)

```java
@RestController
@RequestMapping("/api/v1/users")
@RequiredArgsConstructor
public class UserController {
    private final UserService userService;

    @GetMapping("/{id}")
    public ResponseEntity<UserDto> getUser(@PathVariable Long id) {
        return userService.findById(id)
            .map(ResponseEntity::ok)
            .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<UserDto> createUser(@Valid @RequestBody CreateUserRequest request) {
        UserDto created = userService.create(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }
}
```

## Service 層

- 讓 service 專注於商業邏輯
- 針對可能不存在的結果使用 `Optional<T>`
- 違反商業規則時,拋出自訂例外(exception)
- 在需要的地方加上 `@Transactional`

```java
@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository userRepository;

    public Optional<User> findById(Long id) {
        return userRepository.findById(id);
    }

    @Transactional
    public User create(CreateUserRequest request) {
        if (userRepository.existsByEmail(request.getEmail())) {
            throw new UserAlreadyExistsException(request.getEmail());
        }
        User user = new User(request.getName(), request.getEmail());
        return userRepository.save(user);
    }
}
```

## JPA Entities

- 使用 `@Entity` 和 `@Table` annotation
- 加上 `@Id` 並指定產生策略(generation strategy)
- 使用 Lombok annotation:`@Data`、`@NoArgsConstructor`、`@AllArgsConstructor`
- 使用正確的關聯 annotation,如 `@OneToMany`、`@ManyToOne` 等

```java
@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false, unique = true)
    private String email;

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
    private List<Order> orders = new ArrayList<>();
}
```

## 測試需求

每產生一個元件,都要包含以下測試:

1. **Controller 測試** - 使用 `@WebMvcTest` 和 MockMvc
2. **Service 測試** - 使用 `@ExtendWith(MockitoExtension.class)` 搭配 mock
3. **Repository 測試** - 使用 `@DataJpaTest` 搭配測試資料庫
4. **整合測試(Integration Tests)** - 使用 `@SpringBootTest` 測試端到端(end-to-end)情境

```java
@WebMvcTest(UserController.class)
class UserControllerTest {
    @Autowired
    private MockMvc mockMvc;

    @MockBean
    private UserService userService;

    @Test
    void getUser_WhenExists_ReturnsUser() throws Exception {
        // Arrange
        UserDto user = new UserDto(1L, "John Doe", "john@example.com");
        when(userService.findById(1L)).thenReturn(Optional.of(user));

        // Act & Assert
        mockMvc.perform(get("/api/v1/users/1"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.name").value("John Doe"));
    }
}
```

## 文件撰寫

- 為公開方法(public method)撰寫完整的 JavaDoc
- 加入 `@param`、`@return`、`@throws` 標籤(tags)
- 記錄商業規則與假設條件
- 針對 REST 端點使用 OpenAPI/Swagger annotation

```java
/**
 * Creates a new user in the system.
 *
 * @param request the user creation request containing name and email
 * @return the created user with generated ID
 * @throws UserAlreadyExistsException if a user with the email already exists
 */
@Transactional
public User create(CreateUserRequest request) {
    // implementation
}
```

## 錯誤處理

- 建立繼承自 RuntimeException 的自訂例外類別
- 使用 `@ControllerAdvice` 做全域例外處理
- 回傳正確的 HTTP 狀態碼並附上錯誤詳情

```java
@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(UserNotFoundException.class)
    public ResponseEntity<ErrorResponse> handleUserNotFound(UserNotFoundException ex) {
        ErrorResponse error = new ErrorResponse(
            HttpStatus.NOT_FOUND.value(),
            ex.getMessage()
        );
        return ResponseEntity.status(HttpStatus.NOT_FOUND).body(error);
    }
}
```

## 設定(Configuration)

- 優先使用 `application.yml`,而非 `application.properties`
- 將設定值外部化(externalize)
- 使用 Spring profile 管理不同環境的設定

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/mydb
    username: ${DB_USERNAME}
    password: ${DB_PASSWORD}
  jpa:
    hibernate:
      ddl-auto: validate
    show-sql: false
```

## 這個 Skill 何時會啟用

這個 skill 會在以下情況自動啟用:
- 產生 Spring Boot controller、service 或 repository
- 建立 JPA entity 或 DTO
- 撰寫 Spring Boot 測試
- 審查現有的 Spring Boot 程式碼
- 詢問關於 Spring Boot 最佳實務的問題
