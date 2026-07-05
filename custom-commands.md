# Skills and Custom Commands(Skills 與自訂指令)

> **從 Claude Code 2.1 版起,自訂指令已經併入 skills 機制。**
> 一個放在 `.claude/commands/deploy.md` 的檔案,和一個放在 `.claude/skills/deploy/SKILL.md` 的 skill,兩者都會建立 `/deploy` 指令,行為也一樣。既有的 `.claude/commands/` 檔案仍然可以正常運作——但**新的工作建議優先使用 skills**。

這份文件展示 Claude Code 可重複使用的工作流程自動化。新內容主要教 **skills**;較舊的 `.claude/commands/` 形式放在文末,作為向下相容的參考。

---

## 為什麼要用 Skills(而不是只用 commands)

Skills 帶來了純指令檔做不到的能力:

- **目錄結構** —— 一個 skill 是一個資料夾(`SKILL.md` 加上相關的樣板、腳本、範例),而不是單一檔案。
- **用 frontmatter 控制行為** —— 呼叫規則(`disable-model-invocation`、`user-invocable`)、每個 skill 各自的工具權限(`allowed-tools`)、在獨立分岔的 subagent 中執行(`context: fork`)、依路徑觸發(`paths`)。
- **自動載入** —— 當 skill 的 `description` 跟對話內容相符時,Claude 就會載入它,不需要明確輸入 `/skill-name`。
- **即時偵測變更** —— 新增或編輯一個 skill,在目前的 session 中馬上生效。
- **參數代換** —— 跟 commands 一樣支援 `$ARGUMENTS`、`$0`、`$1` 這類參數代換。

如果 command 和 skill 同名,**skill 優先**。

### Skill 的存放位置與優先順序

`Enterprise > Personal > Project`(企業層級 > 個人層級 > 專案層級)。Plugin 裡的 skill 會另外套用命名空間。

| 範圍(Scope) | 路徑 |
| ----------- | --------------------------------------------- |
| Enterprise(企業)  | managed settings                              |
| Personal(個人)   | `~/.claude/skills/<skill-name>/SKILL.md`      |
| Project(專案)    | `.claude/skills/<skill-name>/SKILL.md`        |
| Plugin      | `<plugin>/skills/<skill-name>/SKILL.md`       |

---

## Skill 的解剖結構

```
~/.claude/skills/my-skill/
├── SKILL.md          # 必要:附有 YAML frontmatter 的操作說明
├── templates/        # 選用:可重複使用的樣板
├── scripts/          # 選用:輔助用的腳本
└── reference/        # 選用:文件、schema、範例
```

最精簡的 `SKILL.md`:

```markdown
---
name: docs
description: Update README.md and CLAUDE.md to reflect the current state of the project.
---

Update both the README.md and CLAUDE.md files as appropriate.
If either file does not exist, create it. Generate the
CLAUDE.md file as though the user invoked the `/init` task.
```

### 常用的 frontmatter 欄位

| 欄位                       | 作用                                                                  |
| --------------------------- | ----------------------------------------------------------------------------- |
| `name`                      | Skill 的名稱(如果 `user-invocable` 為 true,會變成對應的 slash command) |
| `description`               | Claude 用來判斷這個 skill 是否相關的依據——請仔細撰寫    |
| `user-invocable`            | 設為 `true` 時,會開放 `/<name>` 讓使用者明確呼叫                          |
| `disable-model-invocation`  | 設為 `true` 時,這個 skill 只能被明確呼叫(不會自動載入)         |
| `allowed-tools`             | 這個 skill 可以使用的工具白名單(例如 `Read, Edit, Bash`)              |
| `context: fork`             | 在分岔出去的 subagent 中執行,不會污染到主對話的 context                 |
| `paths`                     | glob 樣式,當討論到符合的檔案時就觸發這個 skill                        |
| `model`                     | 強制指定這個 skill 使用的模型(例如高難度工作用 `opus`)            |
| `effort`                    | `low | medium | high` —— 控制推理深度                               |

---

## 展示用的 Skills

以下每一個都放在這個 repo 的 `skills/<name>/SKILL.md` 底下。把想用的目錄複製到 `~/.claude/skills/`(個人)或 `.claude/skills/`(專案)就能使用。

### `/docs` —— 文件產生器
更新 README.md 與 CLAUDE.md,反映專案目前的最新狀態。適合在功能分支結尾時使用。

### `/security-review` —— 程式碼安全性審查
掃描變更的檔案(或整個專案),找出 SQL injection、XSS、認證/授權漏洞、輸入驗證不足、敏感資料外洩、不安全的加密方式等問題。在這個 repo 裡是依路徑觸發。

### `/onboard` —— 程式碼庫導覽產生器
分析專案結構,產生 `CODEBASE.md` 以及一份 Slidev 格式的 `PRESENTATION.md`,方便新加入的團隊成員快速上手。

### `/modernize-java` —— Java 現代化
把 Java 程式碼更新成 record、switch expression、pattern matching、virtual thread、sealed class、text block,以及現代化的 collection factory 寫法。依 `*.java` 路徑觸發。

### `/spring-controller <Entity>` —— Spring REST Controller 產生器
產生一個 `<Entity>Controller`,包含 CRUD 端點、DTO、驗證、OpenAPI 文件,以及整合測試。

### `/spring-service <Entity>` —— Spring Service 產生器
產生一個 `<Entity>Service`,包含建構子注入、日誌記錄、例外處理,以及用 `@MockitoBean` / `@MockitoSpyBean` 寫的單元測試。

---

## 快速設定

```bash
# 個人層級:讓所有專案都能使用這些 skills
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/

# 專案層級:透過 repo 跟團隊共享 skills
mkdir -p .claude/skills
cp -r skills/* .claude/skills/
```

Skills 支援熱重載——編輯 `SKILL.md` 之後,變更會在目前的 session 中馬上生效。

---

## 最佳實踐

1. **仔細撰寫 `description`** —— 這是 Claude 用來比對、判斷這個 skill 是否相關的依據。描述太模糊就不會自動載入。
2. **謹慎限縮工具範圍** —— 用 `allowed-tools` 讓 skill 執行起來更安全,也更容易推敲它會做什麼。
3. **雜訊多的工作用 `context: fork`** —— 例如重構、大範圍審查,或任何原本會一口氣塞進對話 5000 行內容的工作。
4. **用 `paths` 依路徑觸發相關性** —— 例如 `paths: ["src/**/*.java"]` 可以避免 Java 現代化的 skill 在 Python 檔案上被誤觸發。
5. **讓 `SKILL.md` 保持精簡** —— Claude 會在相關時才載入它。把大量的參考資料放進 `reference/`,再從 `SKILL.md` 連結過去。

---

## 向下相容:`.claude/commands/`

純指令檔的形式仍然可以使用,但有一個限制:除了參數代換以外,它做不到 skills 能做的其他事。適合用在極簡單的單行指令,或是相容 2026 年之前寫的舊教材。

```markdown
# .claude/commands/fix.md
Fix issue #$ARGUMENTS — investigate, propose a plan, then implement.
```

用法:`/fix 1234`(專案層級)或 `/user:fix 1234`(個人指令需要加上 `user:` 前綴)。

這個 repo 在 `commands/` 底下保留了**一個**舊版指令(`docs.md`),讓學生可以對照新舊兩種形式。其餘的都已經搬到 `skills/` 底下。

---

## 與課程 Lab 的整合

- **Lab 5**:針對舊有程式碼重構的練習目標,使用 `/modernize-java` 和 `/security-review` 這兩個 skill。
- **Lab 6**:打造一個自訂 skill(附上限縮工具範圍、比對路徑的 frontmatter),並跟一行式的 `.claude/commands/` 項目做對比。
- **Java 示範**:針對 `certificate-service` 這個練習專案,使用 `/spring-controller` 與 `/spring-service`。
