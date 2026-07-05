# Weather App

這是一個用 Flask 和 OpenWeather API 打造的天氣網頁應用程式,可以顯示任何城市的天氣預報。我設計了一個簡潔的介面,讓使用者更容易找到相關資訊。所有 HTML、CSS、Python 程式碼都是從零開始寫的,CSS 也透過 CSS grid、flexbox、media query 針對手機和桌面做了最佳化。

## 上手起步

### 先備條件
- Python 3.8 以上版本
- 一組 OpenWeather API key(免費——到 [openweathermap.org](https://openweathermap.org/api) 註冊)

### 安裝方式
Clone 這個 repo,接著建立並啟用虛擬環境:

```bash
python -m venv venv
source venv/bin/activate      # Windows 上用:venv\Scripts\activate
```

安裝相依套件:

```bash
pip install -r requirements.txt
```

### 環境設定
這個 App 會從環境變數讀取你的 OpenWeather API key。在專案根目錄建立一個 `.env` 檔案:

```
OWM_API_KEY=your-key-here
```

把 `your-key-here` 換成你 [OpenWeather 帳戶](https://home.openweathermap.org/api_keys)裡的金鑰。`.env` 檔案會在啟動時透過 `python-dotenv` 自動載入。

### 本機執行
用以下指令啟動 App:

```bash
python main.py
```

這會在 `http://127.0.0.1:5000` 啟動 Flask 內建的開發伺服器(已啟用 debug 模式)。在搜尋表單裡輸入城市名稱,即可查看該城市的天氣預報。

### 正式環境部署
內附的 `Procfile` 會用 [gunicorn](https://gunicorn.org/) 執行這個 App:

```
web: gunicorn main:app
```

部署到正式環境或主機代管環境時,請用 gunicorn(而不是 Flask 的開發伺服器)。

## 截圖(桌面版)
<img src="/screenshots/weather_app_desktop_home_page_screenshot.png">
<img src="/screenshots/weather_app_desktop_forecast_page_screenshot.png">
<img src="/screenshots/weather_app_desktop_error_page_screenshot.png">

## 截圖(行動版)
<img src="/screenshots/weather_app_iphone_forecast_page_screenshot.png" style="width:400px;"> <img src="/screenshots/weather_app_iphone_home_page_screenshot.png" style="width:400px;">

## 心得反思
不靠教學文件、從零開始打造一個 Python 專案讓我學到很多,而我之所以能實作出這個 App 的核心功能(取得並顯示天氣資料),要歸功於我在 Angela Yu 的 Python 訓練營裡做過的 API 相關練習。在部署這個網頁應用程式的過程中,我學到了 git 與版本控制,也學到如何用 .env 把 API key 存成環境變數,以及 .gitignore 的用途。這個專案有時候讓人很挫折、也很複雜,但我在解決每一個問題的過程中,都以開發者的身分成長了不少。舉例來說,我一開始很難讓這個網站做出響應式設計,因為我發現 Chrome 瀏覽器工具裡的行動裝置檢視模式不完全準確。因此,部署上線後,這個網站在手機上呈現的樣子並不是我預期或想要的效果。所以我改用一個叫 Responsively 的免費桌面應用程式,它提供多種裝置的檢視畫面,讓我能改善我的 CSS。另外,我在把頁尾固定在頁面底部時也遇到困難,參考了[這篇資源](https://stackoverflow.com/questions/51683107/making-a-footer-stay-at-the-bottom-of-the-page-both-in-mobile-view-and-desktop-v)才調整好我的 CSS。

如果重新做一次這個專案,我會做幾個調整。我會消除元素之間的間距,讓網站在 iPad 上也能呈現得很漂亮。這次我也不太確定該怎麼在維持流暢 UI/UX 設計的同時,為這個 App 加入更多功能,未來我很想試試看。例如,我可以加一個選項,讓使用者可以指定他輸入的城市屬於哪個國家(如果有多個國家共用同一個城市名稱的話)。我也可以在五天預報裡顯示每天的最低與最高溫度,而不是只顯示中午的溫度(我知道這不太能準確反映整體氣溫)。另外,啟用定位偵測功能也會很有用,讓使用者可以用自己精確的座標取得更準確的天氣資料,而不用依賴 OpenWeather 提供的地理編碼 API。

## 實用資源
- [OpenWeather API 文件](https://openweathermap.org/api/one-call-3)
- [Flexbox 指南](https://css-tricks.com/snippets/css/a-guide-to-flexbox/)
- [CSS Grid 完整指南](https://css-tricks.com/snippets/css/complete-guide-grid/)
- [StackOverflow:在 CSS Grid 中置中的貼文](https://stackoverflow.com/questions/45536537/centering-in-css-grid)
- [Youtube 影片:用 Flask 搜尋部落格文章](https://www.youtube.com/watch?v=kmtZTo-_gJY)
- [文章:用 Flask 取得 HTML 表單資料](https://www.geeksforgeeks.org/retrieving-html-from-data-using-flask/)
- [StackOverflow:打造 Flask App 搜尋列的貼文](https://stackoverflow.com/questions/39960942/flask-app-search-bar)
- [文章:把 API key 存成環境變數](https://jonathansoma.com/lede/foundations-2019/classes/apis/keeping-api-keys-secret/)
– [StackOverflow:在 Heroku 上儲存 API key 的貼文](https://stackoverflow.com/questions/71593743/storing-api-key-in-heroku)
- [讓頁尾在手機版與桌面版都固定在頁面底部](https://stackoverflow.com/questions/51683107/making-a-footer-stay-at-the-bottom-of-the-page-both-in-mobile-view-and-desktop-v)

## 圖片來源
- [首頁背景圖片](https://unsplash.com/photos/2KXEb_8G5vo)
- [錯誤頁面桌面版背景圖片](https://unsplash.com/photos/U-Kty6HxcQc)

### 圖示
- <a target="_blank" href="https://icons8.com/icon/pLiaaoa41R9n/wind">Wind</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/37802/thermometer">Thermometer</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/99328/clouds">Clouds</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/101829/rain">Rain</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/67657/fog">Fog</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/hXkspV0LTEoE/snow">Snow</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/G3xS4dQTvswX/rainy-weather">Rainy Weather</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/101843/storm">Storm</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/59878/search">Search</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/39789/chevron-left">Chevron Left</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/99362/summer">Summer</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
- <a target="_blank" href="https://icons8.com/icon/akbaie9da2Be/tornado">Tornado</a> icon by <a target="_blank" href="https://icons8.com">Icons8</a>
