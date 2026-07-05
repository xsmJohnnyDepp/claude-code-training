#!/bin/bash
# PreToolUse Hook:編輯前自動格式化檔案
#
# 這個 hook 會在 Edit 工具執行之前先跑,依照專案標準
# 自動格式化該檔案。
#
# 在 ~/.claude/settings.json 裡的設定方式:
# {
#   "hooks": {
#     "preToolUse": {
#       "Edit": "~/.claude/hooks/pre-edit-formatter.sh"
#     }
#   }
# }

# 從 Edit 工具的參數取得檔案路徑
# Claude Code 會把工具的參數傳給 hook
FILE_PATH="$1"

if [ -z "$FILE_PATH" ]; then
    echo "沒有提供檔案路徑"
    exit 0
fi

# 檔案不存在就跳過
if [ ! -f "$FILE_PATH" ]; then
    exit 0
fi

# 判斷檔案類型,套用對應的格式化工具
case "$FILE_PATH" in
    *.java)
        # 如果有 google-java-format 就用它格式化 Java 檔案
        if command -v google-java-format &> /dev/null; then
            echo "正在格式化 Java 檔案:$FILE_PATH"
            google-java-format --replace "$FILE_PATH"
        elif [ -f "mvnw" ]; then
            echo "用 Maven 格式化 Java 檔案:$FILE_PATH"
            ./mvnw spotless:apply -Dspotless.apply.skip=false &>/dev/null || true
        fi
        ;;
    *.py)
        # 如果有 black 就用它格式化 Python 檔案
        if command -v black &> /dev/null; then
            echo "正在格式化 Python 檔案:$FILE_PATH"
            black "$FILE_PATH" --quiet
        elif command -v autopep8 &> /dev/null; then
            echo "用 autopep8 格式化 Python 檔案:$FILE_PATH"
            autopep8 --in-place "$FILE_PATH"
        fi
        ;;
    *.js|*.ts|*.jsx|*.tsx)
        # 如果有 prettier 就用它格式化 JavaScript/TypeScript
        if command -v prettier &> /dev/null; then
            echo "用 Prettier 格式化:$FILE_PATH"
            prettier --write "$FILE_PATH" --log-level silent
        elif [ -f "node_modules/.bin/prettier" ]; then
            echo "用本機的 Prettier 格式化:$FILE_PATH"
            ./node_modules/.bin/prettier --write "$FILE_PATH" --log-level silent
        fi
        ;;
    *.go)
        # 用 gofmt 格式化 Go 檔案
        if command -v gofmt &> /dev/null; then
            echo "正在格式化 Go 檔案:$FILE_PATH"
            gofmt -w "$FILE_PATH"
        fi
        ;;
    *.rs)
        # 用 rustfmt 格式化 Rust 檔案
        if command -v rustfmt &> /dev/null; then
            echo "正在格式化 Rust 檔案:$FILE_PATH"
            rustfmt "$FILE_PATH"
        fi
        ;;
esac

# 一律允許這次編輯繼續進行
exit 0
