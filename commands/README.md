# 舊版 `.claude/commands/`(保留供對照)

這個目錄以前用來存放專案的自訂 slash command。從 Claude Code 2.1 版起,**自訂指令已經併入 skills 機制**——現代化、建議使用的形式放在 `../skills/`。

我們刻意在這裡保留一筆(`docs.md`),讓學生可以對照*舊*形式與*新*形式,並確認舊版的 `.claude/commands/` 檔案仍然可以正常運作。其他指令都已經搬到 skills:

| 舊版(`.claude/commands/`)      | 新版(`.claude/skills/<name>/SKILL.md`) |
| ------------------------------ | -------------------------------------- |
| `modernize-java.md`            | `skills/modernize-java/`               |
| `onboard.md`                   | `skills/onboard/`                      |
| `security-review.md`           | `skills/security-review/`              |
| `spring-controller.md`         | `skills/spring-controller/`            |
| `spring-service.md`            | `skills/spring-service/`               |

新版的 skill 形式多了純指令檔做不到的能力——用 frontmatter 做 `paths` 觸發、`allowed-tools` 限縮工具範圍、`context: fork` 執行方式、只能明確呼叫的 `disable-model-invocation`,以及跟舊形式相同的 `$ARGUMENTS` 參數代換。

如果 command 和 skill 同名,skill 優先。

完整的 skills 說明請見 `../custom-commands.md`。
