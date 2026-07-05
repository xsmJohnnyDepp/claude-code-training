#!/usr/bin/env bash
#
# Hook:PostToolUseFailure → 擷取失敗情境供後續排查
#
# 在 ~/.claude/settings.json 裡的設定方式:
#   "PostToolUseFailure": [{
#     "type": "command",
#     "command": "~/.claude/hooks/post-failure-reporter.sh",
#     "if": "Bash(**) | Edit(**) | Write(**)"
#   }]
#
# 把工具名稱、輸入內容、錯誤訊息寫成一筆排查紀錄,放在 .claude/failures/ 底下。
# 輸出內容會被當作使用者訊息回傳給 Claude——可以用這個把它導向一個復原策略。

set -euo pipefail

payload=$(cat)
tool=$(jq -r '.tool // "unknown"' <<< "$payload")
input=$(jq -c '.input // {}' <<< "$payload")
error=$(jq -r '.error // "no error message"' <<< "$payload")

# 這筆失敗紀錄要寫在哪裡。
failures_dir="${PWD}/.claude/failures"
mkdir -p "$failures_dir"
timestamp=$(date -u +"%Y-%m-%dT%H-%M-%SZ")
record="$failures_dir/${timestamp}-${tool}.json"

jq -n \
  --arg tool "$tool" \
  --arg ts "$timestamp" \
  --arg error "$error" \
  --argjson input "$input" \
  '{tool: $tool, timestamp: $ts, error: $error, input: $input}' \
  > "$record"

# 輸出到 stdout 的內容,會變成 Claude 下一輪看到的使用者訊息。
cat <<EOF
Failure recorded at $record.
Last tool: $tool
Error: $error

Consider: read the failure record, identify the root cause, and propose a recovery plan
before retrying the same call.
EOF
