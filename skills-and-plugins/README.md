# Skills and Plugins —— 教學用範例庫

這個目錄包含篇幅較大、更偏教學導向的 skill 範例與 plugin 設定,用於課程 Lab 6。它們設計來讓你**閱讀、討論,並複製**作為自己作品的起點。

如果要找這個專案*自己實際在用*的 skill(從 `.claude/commands/` 遷移過來的那批),請改看 `../skills/`。

## 目錄結構

```
skills-and-plugins/
├── README.md                           # 這份檔案
├── spring-boot-skill/                  # 範例:Java Spring Boot 產生器
│   └── SKILL.md
├── api-documentation-skill/            # 範例:API 文件產生器
│   └── SKILL.md
├── security-review-skill/              # 範例:符合 OWASP 的安全性分析
│   └── SKILL.md
├── osquery-plugin/                     # Lab 6 Part B 的參考 plugin
│   ├── .claude-plugin/plugin.json     #   (skill → plugin 的完整說明)
│   ├── skills/osquery/SKILL.md
│   └── README.md
└── plugin-examples/                    # 較大型的 plugin 範例(多元件組合)
    └── team-standards-plugin.md
```

## 什麼是 Skills?

**Skills** 用可持久保存、可重複使用的領域知識來擴充 Claude。從 Claude Code 2.1 版起,**自訂 slash command 已經併入 skills 機制**——較舊的 `.claude/commands/` 形式仍然可以運作,但建議使用 skills,因為它多了以下能力:

- 目錄結構(操作說明旁邊可以放樣板、腳本、參考檔案)
- 用 frontmatter 設定 `allowed-tools`、`context: fork`、`paths`、`disable-model-invocation`、`user-invocable`、`model`、`effort`
- 當 `description` 跟對話內容相符時自動載入
- 支援熱重載——編輯後立即生效

如果 command 和 skill 同名,skill 優先。優先順序是 `Enterprise > Personal > Project`(企業 > 個人 > 專案);plugin 裡的 skill 會另外套用命名空間。

## 什麼是 Plugins?

**Plugins**(Claude Code 2.0.12 版以上)是可安裝的套件,可以打包:

- 一個或多個 Skills
- Slash commands(舊版 `.claude/commands/` 形式)
- Hook 腳本
- MCP server 設定
- Output styles

Plugins 是團隊用來在多個 repo 之間發佈一整套一致自動化工具的做法。

## 使用這些範例

### 安裝一個 skill

```bash
# 個人安裝——套用到你所有的專案
cp -r spring-boot-skill ~/.claude/skills/

# 專案安裝——透過 repo 跟團隊共享
mkdir -p .claude/skills
cp -r spring-boot-skill .claude/skills/
```

當 skill 的 `description` 跟對話內容相符時,它會自動啟用;如果它的 frontmatter 有設定 `user-invocable: true`,你也可以明確地呼叫它。

### Plugin 開發

`plugin-examples/` 目錄展示了如何為團隊發佈設計 plugin 結構。

## Lab 練習

在 Lab 6 Part B,學生會:

1. 認識**決策階梯**:prompt → skill → plugin → MCP/hook
2. 打造一個包裝 CLI 工具(`osqueryi`)的 skill——這個包裝(wrapper)模式
3. 把這個 skill 包裝成一個 plugin,並用 `claude --plugin-dir` 測試
4. 討論一個 plugin 何時該進一步擴充(MCP、hooks、marketplace)

參考實作:`osquery-plugin/`(單一 skill 的 plugin)以及
`plugin-examples/team-standards-plugin.md`(多元件組合的 plugin)。

## 資源

- [Agent Skills 文件](https://code.claude.com/docs/en/skills.md)
- [Plugin 系統指南](https://github.com/anthropics/claude-code/blob/main/CHANGELOG.md#plugin-system)
