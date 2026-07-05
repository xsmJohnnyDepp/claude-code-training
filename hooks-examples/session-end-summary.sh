#!/bin/bash
# Session End Hook:產生 session 活動摘要
#
# 這個 hook 會在 Claude Code session 結束時執行,建立一份
# 這次 session 完成了哪些工作的摘要。
#
# 在 ~/.claude/settings.json 裡的設定方式:
# {
#   "hooks": {
#     "sessionEnd": "~/.claude/hooks/session-end-summary.sh"
#   }
# }

# 取得 session 目錄(由 Claude Code 設定)
SESSION_DIR="${CLAUDE_SESSION_DIR:-.}"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
SUMMARY_FILE="${SESSION_DIR}/.claude/session-summaries/${TIMESTAMP}.md"

# 摘要目錄不存在就建立
mkdir -p "$(dirname "$SUMMARY_FILE")"

# 產生摘要
cat > "$SUMMARY_FILE" << EOF
# Claude Code Session 摘要
**日期**: $(date +"%Y-%m-%d %H:%M:%S")
**時長**: ${CLAUDE_SESSION_DURATION:-Unknown}
**工作目錄**: $(pwd)

## 修改的檔案
EOF

# 列出這次 session(最近一小時)修改的檔案
if command -v git &> /dev/null; then
    echo "" >> "$SUMMARY_FILE"
    git status --short >> "$SUMMARY_FILE" 2>/dev/null || echo "沒有偵測到 git 變更" >> "$SUMMARY_FILE"
fi

# 如果有的話,加上 git log
if command -v git &> /dev/null && git rev-parse --git-dir &> /dev/null; then
    echo -e "\n## 這次 Session 的 Commit" >> "$SUMMARY_FILE"
    git log --oneline --since="1 hour ago" >> "$SUMMARY_FILE" 2>/dev/null || echo "最近一小時沒有 commit" >> "$SUMMARY_FILE"
fi

# 統計工具使用次數(如果有紀錄的話)
echo -e "\n## Session 統計數據" >> "$SUMMARY_FILE"
echo "- Repository 裡的檔案數:$(find . -type f | wc -l)" >> "$SUMMARY_FILE"
echo "- 程式碼行數:$(find . -name "*.java" -o -name "*.py" -o -name "*.js" -o -name "*.ts" | xargs wc -l 2>/dev/null | tail -1 || echo '0')" >> "$SUMMARY_FILE"

# 通知使用者
echo "✓ Session 摘要已儲存至:$SUMMARY_FILE"

# 選用:在編輯器裡打開這份摘要
# code "$SUMMARY_FILE" || vi "$SUMMARY_FILE"

exit 0
