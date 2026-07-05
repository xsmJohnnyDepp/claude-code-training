#!/bin/bash
# PreToolUse Hook:關鍵操作前先執行測試
#
# 在 commit 或重大檔案變更之前先跑一次專案測試,及早抓出問題。
# 可以設定成測試失敗時直接阻擋操作。
#
# 在 ~/.claude/settings.json 裡的設定方式:
# {
#   "hooks": {
#     "preToolUse": {
#       "Bash(git commit*)": "~/.claude/hooks/test-runner-hook.sh"
#     }
#   }
# }

# 設定
BLOCK_ON_FAILURE=true  # 設為 false 則只警告、不阻擋
RUN_FULL_SUITE=false   # 設為 true 執行全部測試,false 則只跑快速測試

echo "🧪 正在 commit 前執行測試..."

# 判斷專案類型,執行對應的測試
if [ -f "pom.xml" ]; then
    # Maven 專案
    if [ "$RUN_FULL_SUITE" = true ]; then
        echo "正在執行完整的 Maven 測試套件..."
        ./mvnw test
    else
        echo "正在執行快速 Maven 測試..."
        ./mvnw test -Dtest="*Test" -DfailIfNoTests=false
    fi
    TEST_RESULT=$?

elif [ -f "build.gradle" ] || [ -f "build.gradle.kts" ]; then
    # Gradle 專案
    if [ "$RUN_FULL_SUITE" = true ]; then
        echo "正在執行完整的 Gradle 測試套件..."
        ./gradlew test
    else
        echo "正在執行快速 Gradle 測試..."
        ./gradlew test --tests "*Test"
    fi
    TEST_RESULT=$?

elif [ -f "package.json" ]; then
    # Node.js 專案
    if command -v npm &> /dev/null; then
        if [ "$RUN_FULL_SUITE" = true ]; then
            echo "正在執行完整的 npm 測試套件..."
            npm test
        else
            echo "正在執行快速 npm 測試..."
            npm test -- --maxWorkers=50%
        fi
        TEST_RESULT=$?
    fi

elif [ -f "requirements.txt" ] || [ -f "setup.py" ] || [ -f "pyproject.toml" ]; then
    # Python 專案
    if command -v pytest &> /dev/null; then
        if [ "$RUN_FULL_SUITE" = true ]; then
            echo "正在執行完整的 pytest 套件..."
            pytest
        else
            echo "正在執行快速 pytest 測試..."
            pytest -m "not slow"
        fi
        TEST_RESULT=$?
    elif command -v python &> /dev/null; then
        echo "正在執行 Python unittest..."
        python -m unittest discover
        TEST_RESULT=$?
    fi

elif [ -f "Cargo.toml" ]; then
    # Rust 專案
    if [ "$RUN_FULL_SUITE" = true ]; then
        echo "正在執行完整的 Rust 測試套件..."
        cargo test
    else
        echo "正在執行快速 Rust 測試..."
        cargo test --lib
    fi
    TEST_RESULT=$?

elif [ -f "go.mod" ]; then
    # Go 專案
    if [ "$RUN_FULL_SUITE" = true ]; then
        echo "正在執行完整的 Go 測試套件..."
        go test ./...
    else
        echo "正在執行快速 Go 測試..."
        go test -short ./...
    fi
    TEST_RESULT=$?

else
    echo "ℹ️  沒有偵測到已知的測試框架,跳過測試"
    exit 0
fi

# 檢查測試結果
if [ $TEST_RESULT -eq 0 ]; then
    echo "✅ 所有測試都通過了!"
    exit 0
else
    echo ""
    echo "❌ 測試失敗!"
    echo ""

    if [ "$BLOCK_ON_FAILURE" = true ]; then
        echo "🚫 在測試通過之前阻擋這次操作"
        echo ""
        echo "可以選擇:"
        echo "  1. 修好失敗的測試"
        echo "  2. 在 ~/.claude/settings.json 裡暫時停用這個 hook"
        echo "  3. 把這個腳本裡的 BLOCK_ON_FAILURE 設為 false,改為只警告"
        echo ""
        exit 1
    else
        echo "⚠️  警告:儘管測試失敗,仍繼續進行"
        echo ""
        exit 0
    fi
fi
