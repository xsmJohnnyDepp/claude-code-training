#!/usr/bin/env bash
#
# Hook:SubagentStart → 在整個 Agent Team 上強制執行 token 預算
#
# 在 ~/.claude/settings.json 裡的設定方式:
#   "SubagentStart": [{
#     "type": "command",
#     "command": "~/.claude/hooks/subagent-budget-check.sh"
#   }]
#
# 這個 hook 會拿一個持續累計的計數器(一個記錄目前累計花費的檔案),
# 跟一個可設定的上限做比較。如果啟動一個新的 subagent 會讓整個團隊
# 超出 token 預算,這個 hook 就會以非 0 的代碼結束——這會**阻擋**
# subagent 的啟動。
#
# 需要的環境變數(附合理的預設值):
#   CLAUDE_TEAM_BUDGET_TOKENS —— 上限(預設:250000)
#   CLAUDE_TEAM_SPEND_FILE    —— 計數器檔案路徑(預設:~/.claude/team-spend)

set -euo pipefail

budget="${CLAUDE_TEAM_BUDGET_TOKENS:-250000}"
spend_file="${CLAUDE_TEAM_SPEND_FILE:-$HOME/.claude/team-spend}"

current=0
[[ -f "$spend_file" ]] && current=$(cat "$spend_file")

# 估計這個 subagent 最壞情況下的花費。請依你的實際工作量調整。
estimated_max=20000
projected=$((current + estimated_max))

if (( projected > budget )); then
  cat <<EOF >&2
subagent-budget-check: BLOCKED — projected spend $projected tokens would exceed
budget $budget. Current cumulative spend: $current. Increase CLAUDE_TEAM_BUDGET_TOKENS
or reset $spend_file to allow more work.
EOF
  exit 1
fi

# Allow launch. Reserve the estimate so concurrent launches don't double-spend.
echo "$projected" > "$spend_file"
echo "subagent-budget-check: OK — projected $projected of $budget tokens"
