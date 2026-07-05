#!/bin/bash
# PreToolUse Hook:在重大操作前用 git 自動備份
#
# 在有風險的操作之前先建立一個 git stash,方便之後輕鬆回復。
#
# 在 ~/.claude/settings.json 裡的設定方式:
# {
#   "hooks": {
#     "preToolUse": {
#       "Edit": "~/.claude/hooks/git-auto-backup.sh",
#       "Write": "~/.claude/hooks/git-auto-backup.sh"
#     }
#   }
# }

# 只有在 git repository 裡才執行
if ! git rev-parse --git-dir &> /dev/null; then
    exit 0
fi

# 檢查是否有變更需要 stash
if ! git diff-index --quiet HEAD -- 2>/dev/null; then
    TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
    STASH_MSG="claude-code-auto-backup-$TIMESTAMP"

    echo "📦 建立 git 備份:$STASH_MSG"

    # 連未追蹤的檔案一起建立 stash
    git stash push -u -m "$STASH_MSG" &>/dev/null

    if [ $? -eq 0 ]; then
        echo "✓ 備份建立成功"
        echo "   還原方式:git stash apply stash@{0}"
    else
        echo "⚠️  備份建立失敗(仍會繼續進行)"
    fi
fi

# 一律讓操作繼續進行
exit 0
