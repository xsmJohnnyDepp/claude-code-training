# Pixoo64 Hooks:Claude Code 的環境顯示器

這個範例把一台 Divoom Pixoo64 顯示器,跟 Claude Code 的生命週期事件串接起來:

- **黃色 + 「INPUT?」**:當 Claude 卡住、正在等你核准使用某個工具時。
- **綠色 + 「DONE」**(閃爍 3 秒):當 Claude 完成一次回應時,接著自動切回你原本的天氣/Faces 頻道。

這是 `Notification` 和 `Stop` 這兩個 hook 事件很乾淨的示範——兩者都是純粹的生命週期反應型 hook,模型完全不會參與其中。Claude Code 的 harness 觸發 shell 指令;shell 指令再打到一個本機的 HTTP API,透過你的區網跟裝置溝通。

## 你需要準備的東西

- 一台跟你電腦在同一個區網裡的 **Divoom Pixoo64**(需要知道它的 IP 位址)。
- 執行中的 **Docker Desktop**。
- 已安裝的 **Claude Code**。
- 幾分鐘的時間。

## 步驟 1 —— 執行 Pixoo REST server

這台顯示器講的是 Divoom 自家的專屬 HTTP 協定。我們用開源的 `pixoo-rest` 這個 Flask 包裝器,幫它包出一個乾淨的 REST API。

```bash
git clone https://github.com/4ch1m/pixoo-rest.git
cd pixoo-rest
cp .env.example .env
```

編輯 `.env`,至少要設定:

- `PIXOO_HOST` —— 你的 Pixoo64 在區網內的 IP 位址(可以在 Divoom App 裡找到:裝置設定 → 裝置資訊)。
- `PORT` —— API 監聽的主機連接埠。預設是 `5000`,但在 macOS Monterey 以後的版本,5000 埠常常已經被 AirPlay Receiver 佔用。改用 `5001` 來避開衝突:

```
PORT=5001
```

接著用分離模式啟動,讓終端機可以繼續使用:

```bash
docker compose up -d
```

驗證看看:

```bash
docker ps --filter name=pixoo-rest
curl -s -m 2 -o /dev/null -w "API HTTP %{http_code}\n" http://localhost:5001/apidocs/
```

要看到 `HTTP 200` 才對。這個容器的 `restart: unless-stopped` 政策,代表只要 Docker Desktop 有設定成開機自動啟動,重開機後它也會自動恢復。

## 步驟 2 —— 安裝 hook 腳本

在這個目錄底下執行:

```bash
mkdir -p ~/.claude/hooks
cp pixoo-waiting.sh pixoo-done.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/pixoo-waiting.sh ~/.claude/hooks/pixoo-done.sh
```

直接手動測試看看(裝置應該會先閃黃燈,再閃綠燈):

```bash
bash ~/.claude/hooks/pixoo-waiting.sh
sleep 2
bash ~/.claude/hooks/pixoo-done.sh
```

如果你的 REST server 用的不是 `5001` 這個埠,執行前先 export `PIXOO_REST`,或者直接修改每個腳本開頭的預設值:

```bash
PIXOO_REST=http://localhost:5000 bash ~/.claude/hooks/pixoo-done.sh
```

## 步驟 3 —— 合併 hook 設定

打開 `~/.claude/settings.json`,把 `settings-snippet.json` 裡的內容合併進 `hooks` 這個物件裡。如果你已經註冊了其他 hook,請**新增**這些項目——不要整個取代掉原本的內容。

Claude Code 對每個事件預期的格式,是一個由 `{ matcher, hooks: [...] }` 區塊組成的陣列。針對同一個事件再加一個區塊,會跟既有的區塊並存——只要各自的 matcher 條件符合,兩邊都會觸發。

儲存之後,重新啟動 Claude Code(或開啟一個新的 session),它才會套用這些變更。

## 步驟 4 —— 實際試試看

1. 在一個權限模式**不是** `bypassPermissions` 的專案裡開啟 Claude Code——你需要真正的權限詢問畫面才能示範。最簡單的方式是用預設模式執行:

   ```bash
   claude --permission-mode=default
   ```

2. 請 Claude 做一件需要呼叫工具的事(例如「列出這裡的檔案」)。當 Claude 跳出權限詢問時,Pixoo 會亮起黃色的「INPUT?」。

3. 核准這個動作。Claude 開始回應。回應一結束,Pixoo 就會閃爍綠色的「DONE」,3 秒後自動切回你原本的天氣畫面。

## 設計筆記(值得在課堂上講解)

這些 hook 裡有幾個決策值得說明,因為每一個都示範了一個可以類推應用的模式。

### 為什麼只用 `permission_prompt`,不用 `idle_prompt`

`Notification` 事件有好幾種 matcher 值。看起來相關的有兩種:

- `permission_prompt` —— Claude *卡住*,正在等你核准某個工具呼叫。
- `idle_prompt` —— Claude 完成了一次回應,而你已經安靜了一陣子。

這個範例最初的版本兩種都比對。結果很不理想:Pixoo 會在任何對話停頓時突然變黃,完全看不出原因,而且除非你打點什麼東西,否則沒辦法讓它消失。這個 hook 也沒有自動還原機制,因為對真正的權限詢問來說,你*希望*這個指示燈能一直亮著,直到你回應為止。

**教訓:matcher 的比對條件應該反映語意上的意圖,而不是「聽起來很像的事件」就放在一起處理。** `permission_prompt` 的意思是「我卡住了,快理我」。`idle_prompt` 的意思是「我閒著沒事」。把兩者一視同仁,做出來的 hook 反而會對 Claude 的實際狀態說謊。

### 為什麼 `Stop` 每一輪都會觸發(以及那個 3 秒後自動還原的設計)

`Stop` 是每一輪(per-turn)觸發,不是每個 session 觸發一次。Claude 的每一次回應都會觸發它。沒有另外一個「對話結束」的事件;如果你需要這種事件,得自己在 `Stop` 之上做防手震(debounce)之類的機制。

對一個環境提示燈來說,這樣其實沒問題——*前提是*顯示時間要短。如果持續亮綠燈 30 秒,在一來一往的對話過程中畫面會被它佔滿。3 秒的長度剛好夠讓人注意到,又能在下一次回應之前及時消失。

### 為什麼先 `push_immediately=false` 再 `push_immediately=true`

Pixoo REST API 在每次繪製呼叫時,都提供一個 `push_immediately` 表單參數。把填色操作設成 `false`、文字操作設成 `true`,可以把兩個操作合併成一次畫面更新。如果不這樣做,你會先看到一閃沒有文字的黃色畫面,然後文字才出現——一個雖小但看得出來的破綻。

**教訓:** 當裝置 API 支援批次提交時,就該用它。使用者能感受到的品質差異,遠大於實作上多花的成本。

### 為什麼自動還原要用 `nohup ... & disown`

`pixoo-done.sh` 會排程一個 `sleep 3 && curl ...` 在背景執行,然後就結束。單純寫 `( sleep 3 && curl ... ) &` 大多數時候是可以運作的,但如果 Claude Code 在逾時時把這個 hook 的行程群組(process group)整個砍掉,這個背景子 shell 也會跟著一起被砍。加上 `nohup` 和 `disown`,可以讓它完全脫離這個 hook 的行程群組,這樣即使父行程被砍掉,自動還原的動作依然能可靠地觸發。

**教訓:** 當一個 hook 產生的工作需要在 hook 本身結束之後還能存活,就要明確地把它脫離出去。單純的 `&` 是不夠的。

### 如果 REST server 掛掉會怎樣

每個 `curl` 都用了 `-m 3`(最長等待 3 秒),並把輸出導向 `/dev/null`。這些腳本一律 `exit 0`。如果 REST server 連不上:

- 在 `localhost` 上,核心(kernel)會在幾毫秒內就拒絕這個連線——不需要等待。
- 兩個 `curl` 呼叫都會靜默失敗。
- 腳本會在不到 20 毫秒內以 0 結束。
- Claude Code 看到的是一次乾淨、快速的 hook 執行。什麼都不會浮現,什麼都不會被卡住。

**教訓:** 環境顯示類的 hook 應該要能無聲無息地失敗。它們是裝飾性質的,不是關鍵路徑。裝置沒亮起來不算是值得打斷工作流程的錯誤。

## 疑難排解

| 症狀 | 第一件該檢查的事 |
|---|---|
| Pixoo 完全沒反應 | `docker ps`——容器有在跑嗎? |
| API 從 `/apidocs/` 回傳非 200 | REST server 有啟動,但 `.env` 裡的 Pixoo IP 可能寫錯了——去 Divoom App 確認一下。 |
| 黃色「INPUT?」有出現,但沒有綠色「DONE」 | `Stop` 這個 hook 可能沒有註冊成功;重新檢查 `settings.json`。 |
| 權限詢問畫面完全不會觸發黃燈 | 你可能是在 `bypassPermissions` 模式下——試試看 `claude --permission-mode=default`。 |
| Pixoo 卡在綠色不變 | 那個 3 秒後自動還原的行程被砍掉了。跑 `curl -X PUT http://localhost:5001/channel/0` 清除畫面,然後檢查你的 `pixoo-done.sh` 裡有沒有 `nohup`/`disown`。 |

## 這個目錄裡的檔案

- `pixoo-waiting.sh` —— 在 `permission_prompt` 通知時執行。
- `pixoo-done.sh` —— 在 `Stop` 事件時執行;3 秒後自動還原。
- `settings-snippet.json` —— 要合併進 `~/.claude/settings.json` 的最小 `hooks` 區塊。
- `README.md` —— 這份檔案。

## 這個範例在整個 hooks 生態系裡的定位

這個範例示範的是 **lifecycle-reaction(生命週期反應)** 這一類 hook:harness 事件觸發純粹裝飾性質的副作用,完全不涉及模型。可以拿來跟以下幾種對照:

- **驗證型 hook**(例如 `check-coverage.sh`)—— 檢查工具參數、可以直接擋下操作的 `PreToolUse` hook。
- **自動格式化 hook**(例如 `pre-edit-formatter.sh`)—— 在模型寫入檔案後負責修正的 `PostToolUse` hook。
- **外部同步 hook**(例如 `task-to-linear.sh`)—— 把 Claude 的狀態鏡射同步到另一個系統的 `TaskCreated` hook。

這四種類別都用同樣的設定結構;差別只在腳本內容,以及選用哪個事件。
