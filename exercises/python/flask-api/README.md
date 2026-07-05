# flask-example

一個用 [Flask](http://flask.pocoo.org/) 框架開發的極簡網頁應用程式。

主要目的是介紹如何用 Flask 實作網頁應用程式的核心元素,包括

- URL Building(網址建構)

- 用 Session 做認證

- Template 樣板與樣板繼承(Template Inheritance)

- 錯誤處理

- 與 *Bootstrap* 整合

- 與資料庫(SQLite)互動

- 呼叫靜態資源

想了解更多 Flask 基礎知識,可以參考 [Tutorialspoint 上的教學](https://www.tutorialspoint.com/flask/)。


## 執行方式

- 步驟 1:確認你已經裝好 Python

- 步驟 2:安裝相依套件:`pip install -r requirements.txt`

- 步驟 3:切換到這個 App 的目錄,執行 `python app.py`



## 關於這個玩具 App 的細節

這個玩具 App 裡有三個分頁

- **Public(公開)**:這個頁面任何人都能存取,不管有沒有登入。

- **Private(私人)**:只有已登入的使用者才能存取這個頁面。否則使用者會看到 401 錯誤頁面。

- **Admin Page(管理頁面)**:只有以「Admin」身分登入的使用者才能開啟這個部分。在這個分頁裡,管理員可以管理帳號(列出、刪除,或新增)。


系統預先設定了幾組測試帳號,像是 ***admin***(密碼:admin)、***test***(密碼:123456)等等。以 ***admin*** 登入後,你也可以刪除或新增帳號。



## 參考資料

- http://flask.pocoo.org/

- https://www.tutorialspoint.com/flask/



## 圖片來源
Image private.jpg: https://commons.wikimedia.org/wiki/File:(315-365)_Locked_(6149414678).jpg

Image public.jpg: https://commons.wikimedia.org/wiki/File:Drown%3F!_(131380682).jpg
