#!/bin/bash
# PreToolUse Hook:寫入檔案前做安全性驗證
#
# 這個 hook 會在 Write/Edit 操作之前執行,檢查常見的
# 安全性問題,例如寫死在程式碼裡的機密資訊。
#
# 在 ~/.claude/settings.json 裡的設定方式:
# {
#   "hooks": {
#     "preToolUse": {
#       "Write": "~/.claude/hooks/security-validator.sh",
#       "Edit": "~/.claude/hooks/security-validator.sh"
#     }
#   }
# }

FILE_PATH="$1"
CONTENT="${2:-}"  # 內容可能會以第二個參數傳入

# 沒有指定檔案就跳過
if [ -z "$FILE_PATH" ]; then
    exit 0
fi

# 如果沒有內容,就用暫存檔存放
TEMP_FILE=""
if [ -z "$CONTENT" ] && [ -f "$FILE_PATH" ]; then
    TEMP_FILE="$FILE_PATH"
elif [ -n "$CONTENT" ]; then
    TEMP_FILE=$(mktemp)
    echo "$CONTENT" > "$TEMP_FILE"
else
    # 沒有內容可以檢查
    exit 0
fi

# 安全性檢查
VIOLATIONS=()

# 檢查 1:寫死在程式碼裡的機密資訊樣式
if grep -qiE "(password|passwd|pwd|secret|api[_-]?key|token|auth)['\"]?\s*[=:]\s*['\"][^'\"]{8,}" "$TEMP_FILE" 2>/dev/null; then
    # 如果標記為安全,就放行
    if ! grep -q "# pragma: allowlist secret" "$TEMP_FILE"; then
        VIOLATIONS+=("⚠️  偵測到疑似寫死的機密資訊")
    fi
fi

# 檢查 2:AWS/雲端憑證
if grep -qE "(AKIA|aws_access_key_id|aws_secret_access_key)" "$TEMP_FILE" 2>/dev/null; then
    VIOLATIONS+=("🔒 偵測到 AWS 憑證")
fi

# 檢查 3:私鑰
if grep -q "BEGIN.*PRIVATE KEY" "$TEMP_FILE" 2>/dev/null; then
    VIOLATIONS+=("🔑 偵測到私鑰")
fi

# 檢查 4:含密碼的資料庫連線字串
if grep -qiE "(mysql|postgres|mongodb)://[^:]+:[^@]+@" "$TEMP_FILE" 2>/dev/null; then
    VIOLATIONS+=("🗄️  偵測到含密碼的資料庫連線字串")
fi

# 檢查 5:JWT token
if grep -qE "eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\." "$TEMP_FILE" 2>/dev/null; then
    VIOLATIONS+=("🎫 偵測到 JWT token")
fi

# 檢查 6:常見的 base64 編碼機密資訊樣式
if grep -qE "secret.*=.*['\"][A-Za-z0-9+/]{40,}={0,2}['\"]" "$TEMP_FILE" 2>/dev/null; then
    VIOLATIONS+=("🔐 偵測到 base64 編碼的機密資訊樣式")
fi

# 如果有建立暫存檔,就清掉
if [ -n "$CONTENT" ]; then
    rm -f "$TEMP_FILE"
fi

# 回報檢查結果
if [ ${#VIOLATIONS[@]} -gt 0 ]; then
    echo "❌ 安全性驗證失敗:$FILE_PATH"
    echo ""
    echo "偵測到以下安全性問題:"
    for violation in "${VIOLATIONS[@]}"; do
        echo "  $violation"
    done
    echo ""
    echo "建議做法:"
    echo "  1. 改用環境變數:os.getenv('SECRET_KEY')"
    echo "  2. 改用版本控制之外的設定檔"
    echo "  3. 使用機密資訊管理工具:AWS Secrets Manager、HashiCorp Vault"
    echo "  4. 如果這是誤判,加上 '# pragma: allowlist secret'"
    echo ""
    echo "如果仍要繼續進行,請暫時移除這個 hook,或先解決上述問題。"

    # 阻擋這次操作
    exit 1
fi

# 所有檢查都通過
exit 0
