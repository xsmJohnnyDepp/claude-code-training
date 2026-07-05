# `skills/` —— 這個專案實際在用的 skills

這些 skill 是從舊版的 `.claude/commands/` 形式遷移過來的。它們是這個專案推薦、可以直接複製使用的自動化工具——把它們安裝到 `~/.claude/skills/`(個人)或 `.claude/skills/`(專案)就能使用。

## 這個目錄裡的 Skills

| Skill                | 展示的能力                                                |
| -------------------- | ----------------------------------------------------------- |
| `modernize-java/`    | 依 `*.java` 觸發的 `paths`、`effort: medium`            |
| `onboard/`           | `context: fork`(乾淨的主 context)、`model: opus`       |
| `security-review/`   | `allowed-tools`(唯讀)、`disable-model-invocation`     |
| `spring-controller/` | `$ARGUMENTS` 參數代換 + `paths`(Java 與建置檔案)    |
| `spring-service/`    | `$ARGUMENTS` 參數代換 + `paths`                         |

每一份 `SKILL.md` 都刻意用來展示**不同的 frontmatter 能力**——依序讀過一輪,就等於把整個 skill 系統導覽了一遍。

## 安裝方式

```bash
# 個人層級(套用到你所有的專案)
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/

# 專案層級(透過這個 repo 的設定跟團隊共享)
mkdir -p .claude/skills
cp -r skills/* .claude/skills/
```

Skills 支援熱重載——編輯 `SKILL.md` 之後,變更會在目前的 session 中馬上生效。

## 這個 repo 裡的相關目錄

- `commands/` —— **舊版** `.claude/commands/` 形式,保留一個向下相容的範例(`docs.md`)。
- `skills-and-plugins/` —— 另一個獨立的**教學用範例庫**,用於 Lab 6(api-documentation-skill、spring-boot-skill、security-review-skill,以及一個 plugin 範例)。

完整說明請見 `../custom-commands.md`。
