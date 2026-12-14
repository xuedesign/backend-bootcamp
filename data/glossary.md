這一頁不用解鎖。課文裡每個新詞第一次出現時也會用一句話解釋；這裡是總表，方便你回頭查。

先記一件最容易搞混的事。**本機**是你這台電腦。**雲端**是 Cloudflare 上、別人用網址打得開的那一份。加上 `--local` 的指令只改電腦裡的練習檔，不會建立雲端資料庫，也不會把雲端資料庫下載下來。D1 的指令沒加旗標時，預設也是本機；只有加了 `--remote` 才會動到雲端。

## 路徑三個符號

路徑就是「檔案住在哪裡」的地址。終端機不會幫你看畫面，你要用地址告訴它。

| 寫法 | 意思 | 補充 |
| --- | --- | --- |
| `~/` | 你的家目錄，也就是這台電腦登入帳號的主資料夾 | 不是整個電腦，也不是網站的根目錄 |
| `./` | 現在所在的這一層資料夾。`./src/index.js` 就是「這裡面的 src」 | 可以省略不寫 |
| `../` | 上一層資料夾。`cd ..` 就是回到上一層 | 可以連續寫，例如 `../../` |

`~/guestbook` 是家目錄裡一個叫 guestbook 的資料夾。它不是網址，也不是 Cloudflare 上的東西。

## 術語小辭典

### 終端機

用打字下命令的那個視窗。VS Code、Cursor 裡的 Terminal，或 macOS 的「終端機」，都算。它不是瀏覽器，也不是檔案總管。

停掉正在跑的程式：按 `Ctrl` 與 `C`（macOS 的終端機也是 Control，不是 Command）。這不是「複製」。複製在終端機裡通常是選取文字後用 `Command` 與 `C`。

### 指令

你在終端機打的一行字，按 Enter 之後電腦就去做。

### 旗標

指令後面以 `--` 開頭的開關，用來改這一行的行為。`--local` 與 `--remote` 就是旗標。它只是改變這一行指令的行為，本身不是另一個指令。

### 資料夾與檔案

資料夾用來分類存放檔案。指令要在「對的資料夾」裡下。Wrangler 的指令要站在有 `wrangler.jsonc` 的那一層，不是這門課倉庫的最外層。

### Worker

一段「有人來問就回答」的程式，跑在 Cloudflare 上。你不用自己顧一台整天開著的伺服器。開發時，Wrangler 會在你的電腦先模擬一份。

### wrangler.jsonc

這個 Worker 專案的設定檔。名字、進入點、綁定（binding）都寫在這裡。Wrangler 找不到它，就會說 `No configuration file found`。那代表你站錯資料夾，不是帳號壞了。

### 綁定（binding）

設定檔幫某個資源取的名字，也就是程式裡用來稱呼這個資源的名字。套用這門課的餐廳比喻：綁定是廚房對冰箱（D1）的稱呼。D1 的綁定若叫 `DB`，程式裡就寫 `env.DB`，就是叫「DB 那台冰箱」。程式不寫資料庫網址。

### env

Worker 執行時，Cloudflare 交給你的程式的物件，裡面放著所有綁定與環境變數。`env.DB` 是 D1 資料庫，`env.PEPPER` 是秘密胡椒。`env` 裡的內容在本機與雲端可以不同，讀法一樣。

### 環境變數

依「這是本機還是雲端」而可以換成不同值的設定，程式用 `env.名字` 讀，不必把值直接寫死在程式裡。非機密的值放 `wrangler.jsonc` 的 `vars`。機密不放這裡。

### 秘密（secret）

不能進 Git 的值，例如密碼雜湊用的胡椒。本機寫在 `.dev.vars`。雲端用 `wrangler secret put` 放進 Cloudflare。程式仍用 `env.名字` 讀。

### D1

Cloudflare 上的 SQL 資料庫，語法走 SQLite。適合留言、名單、型錄這種一列一列的資料。它不是一個你用檔案總管下載下來的檔案。

### SQLite 與 .sqlite

SQLite 是一種把整個資料庫放在單一檔案裡的做法。本機練習時，Wrangler 會在專案的 `.wrangler/state/v3/d1/` 裡放一個 `.sqlite` 檔。那個檔就是本機的 D1 資料庫。

### .wrangler

Wrangler 在專案裡自己產生的本機工作區，本機的 D1、KV、R2 資料都在 `.wrangler/state/v3/` 底下。它不是雲端，也不該提交到 Git。刪掉它只會清掉你電腦上的練習資料。

### schema

表格的格式規定：有哪些表、哪些欄位、哪一欄必填。它還不是客人的留言，只規定每一列要有哪些欄位。

### 資料表、欄位、列

資料表是一整張表。欄位是直的標題（作者、內容）。列是橫的一筆（Ada 的那則留言）。試算表也是同樣的結構：直的是欄，橫的是一筆紀錄。

### 主鍵

一列獨一無二的編號，用來指明「就是這一筆」。名字可以重複，主鍵的編號不行。

### migration（遷移檔）

改表格結構的 `.sql` 檔，放在 `migrations/`。套用這門課的餐廳比喻：遷移檔是冰箱的層架配置圖，只寫層架怎麼擺，本身不存資料，也不是資料庫。第一份建立表，以後要加欄位就新增下一份，不要修改已經套用過的舊檔。這門課的遷移檔是 `0001_create_messages.sql` 和 `0002_users_and_messages.sql`。

### SQL

對資料庫下的指令。`SELECT` 是讀，`INSERT` 是新增，`UPDATE` 是改，`DELETE` 是刪。資料庫會照字面執行：你沒寫「只限某一列」（`WHERE`），`UPDATE` 或 `DELETE` 就會作用在整張表。

### prepared statement（預備語句）

先把 SQL 句子寫好，要放使用者輸入的地方用 `?` 留空，客人的字用 `bind` 另外送進去。資料庫會把填進去的內容當成一個值，不會當成 SQL 語法，所以客人改不了句子本身。

### SQL injection（SQL 注入）

客人把 SQL 混進輸入，讓原本的句子改意思，例如讀出或刪掉不該碰的資料。防護是用問號與 `bind`，不是自己把引號拿掉碰運氣。

### 本機與 --local

只影響你電腦裡的練習資料庫，也就是 `.wrangler/state/v3/d1/` 裡的 SQLite 檔。網站訪客看不到。適合每天練習。沒加旗標時預設也是本機。

### 雲端與 --remote

影響 Cloudflare 上那顆正式（或至少是線上）資料庫。佈署出去的 Worker 讀的是這一顆。只有加了 `--remote` 才會動到雲端；學習時不要手滑打成 `--remote`。

### CRUD

四個動作的縮寫：建立、讀取、更新、刪除。客戶的產品型錄、聯絡名單、最新消息，後台幾乎都是這四件事。

### CORS

瀏覽器的規則：網頁與 API 的網址來源不同時，要伺服器回覆「允許這個來源」，網頁才讀得到回應。終端機的 `curl` 沒有這道規則。

### KV

鍵值儲存（key-value）：用一個鍵（名字）存一段值，之後用同一個鍵取回來。適合登入權杖（session）這種「一串亂數對一位使用者」的資料。不適合要 JOIN 或複雜條件查詢的資料，那種資料放 D1。

### R2

Cloudflare 的檔案儲存。圖片、匯出的 JSON 備份放這裡，放在稱為桶（bucket）的容器裡。它不是拿來下 `SELECT ... WHERE` 的資料庫。

### 登入權杖（session）與 token

權杖（token）是登入成功後發出的一長串猜不中的亂數，放在瀏覽器的 `HttpOnly` cookie 裡。登入權杖（session）是伺服器上記下的「這把權杖目前對應哪一位使用者」。權杖可以作廢（登出），不必修改密碼。

### 雜湊、鹽、胡椒

雜湊（hash）是把密碼經過一套固定的計算，變成一串看不出原樣的字：同樣的輸入得到同樣的結果，但不能從結果還原成原本的密碼。鹽（salt）是每位使用者各自的一組隨機字串，跟密碼一起算雜湊，存在資料庫。胡椒（pepper）是整個網站共用的秘密字串，放在 secret，不放進資料庫。

### 佈署

把程式從你的電腦交到 Cloudflare，讓別人用網址打得開。`wrangler deploy` 是佈署上線。`wrangler dev` 只是在本機練習。

### Headless CMS

只負責內容、不負責版面的後台。它提供的是 JSON 資料，版面由你的 Pug 與 Scss 決定。適合客戶自己改最新消息。要登入、要檢查是不是本人的功能，仍用 Worker 與 D1。

### webhook 與 Deploy Hook

事情發生時，由系統主動送出一筆請求。Pages 的 Deploy Hook 是一組網址，CMS 一發布就對它 `POST`，網站就重新建置。這組網址本身就是權限，不要放進 Git 或前端。

## 指令小辭典

下面每一道都假設你已經打開終端機。Wrangler 相關的指令，幾乎都要在**有 `wrangler.jsonc` 的資料夾**執行。這門課倉庫的最外層只有 `data/`、`src/`、`examples/`，沒有那份設定。站在那裡會看到 `No configuration file found`。

先用 `pwd` 看自己在哪，用 `ls` 確認看得到 `wrangler.jsonc`，再下下一道指令。

### pwd

印出你現在所在的資料夾路徑。不修改任何檔案，不上雲。

預期看到一條路徑。你要確認結尾是專案名稱，例如 `03-guestbook-d1`，而不是倉庫最外層的 `backend-bootcamp`。

### ls

列出目前這一層有哪些檔案和資料夾。不修改任何檔案。

預期看到檔名。要跑 Wrangler 時，清單裡要有 `wrangler.jsonc`。Windows 的 PowerShell 也可以用 `dir`。

### cd

切換到另一個資料夾。`cd examples/03-guestbook-d1` 是從現在這裡，走進 examples 再走進那個專案。`cd ~/guestbook-d1` 是走進家目錄裡的那個資料夾。只改變「你站在哪」，不改檔案內容。

`cd ..` 的 `..` 是上一層。

走錯了沒關係。再 `pwd` 一次。

### mkdir

做一個新資料夾。`mkdir node-hello` 會在你現在所在的資料夾做一個叫 node-hello 的空資料夾。只改本機。雲端沒有這件事。

### cp

複製檔案。`cp .dev.vars.example .dev.vars` 是把範例秘密檔複製成你自己的 `.dev.vars`。原件還在。只改本機。

### cp -R

複製整個資料夾（裡面的檔案一起走）。`-R` 是 recursive，意思是連資料夾裡面的內容一起複製。

```bash
cp -R examples/03-guestbook-d1 ~/guestbook-d1
```

這行在倉庫最外層執行。它把範例複製到家目錄。不改雲端。複製完要 `cd ~/guestbook-d1`，再 `npm install`。

### rm

刪除本機的檔案。終端機通常沒有「復原」。這門課只在一種情況用它：你確定 `pwd` 在練習專案裡、`ls` 看得到 `wrangler.jsonc`，然後刪掉本機的練習資料：

```bash
rm -r .wrangler
```

`-r` 表示連資料夾裡面一起刪。`.wrangler` 是相對路徑，指「我腳下這層的 .wrangler」。它不會刪 Cloudflare 上的資料庫。不要在家目錄或不認識的路徑下執行。

### node

用 Node.js 跑一支 JavaScript。`node hello.js` 是在終端機跑檔案，不是用瀏覽器打開。`node -v` 只印版本，例如 `v22` 開頭。不改雲端。

### npm

Node 的套件管理工具。它讀 `package.json`，知道這個專案需要哪些套件。

### npx

先在這個專案的 `node_modules` 找工具來跑；沒有的話可能暫時下載。你不必先把 Wrangler 裝進整個電腦。

### npm init -y

做出一份新的 `package.json`。`-y` 是 yes，全部用預設值，不要一直問你。只在你想當專案的那個空資料夾執行。只改本機，多一個清單檔。

### npm install

照 `package.json` 把工具買進 `node_modules`，並寫下鎖定版本的 lock 檔。在有 `package.json` 的資料夾執行。只改本機。預期最後看到類似沒有錯誤、可以再打指令的提示字元。

`npm install cowsay` 則是多買一個名叫 cowsay 的套件，並把名字寫進清單。

### npm start

去 `package.json` 的 `scripts.start` 找那一行並執行。這門課的 Worker 比較常用 `npm run dev`。

### npm run dev

去 `scripts.dev` 找那一行。本課的範例把它定義成 `wrangler dev`，所以效果是在本機開練習網站。不上雲。預期看到本機網址，多半是 `http://localhost:8787`。那不是客戶看得到的網址。

按 `Ctrl` 與 `C` 停掉。

若看到找不到 `dev` 腳本，或 `No configuration file found`，先 `pwd`。你大概不在專案資料夾。

### npm run build

跑建置腳本，把網站編成靜態檔（這門課網站會得到 `dist/`）。它不會佈署網站，也不會啟動一個一直開著的伺服器。Pages 在雲端建置時也是跑這一類指令。

### npm create cloudflare@latest

請 npm 下載「建立 Cloudflare 專案」的工具並立刻跑。畫面會問專案名稱與範本。在你想放新專案的**上一層**執行（它會自己做一個新資料夾）。選 Hello World、JavaScript。若問要不要立刻佈署，先不要。

預期看到一串問題，最後多一個專案資料夾。那是本機檔案。你還沒有公開網站，除非你自己選了佈署。

### npx serve

在**放著 index.html 的那個資料夾**開一個很小的靜態網站，讓瀏覽器用 `http://localhost` 打開。不要用檔案總管直接點 HTML，那種網址是 `file://`，`fetch` 常常會失敗。

不上雲，不改你的檔案。預期印出一個 `http://` 網址。看完按 `Ctrl` 與 `C`。

### curl

從終端機送一筆 HTTP 請求，不必開瀏覽器。`-i` 連狀態碼一起印。`-H` 加一個標頭。`-d` 是送出的本文。

它打的是你寫的那個網址。打 `http://localhost:8787` 就是打本機練習站，不是打雲端。瀏覽器才有的 CORS 限制，`curl` 沒有。

### npx wrangler dev

在有 `wrangler.jsonc` 的資料夾執行。在你的電腦模擬 Worker。不上雲。

- `npx`：執行這個專案裡安裝好的 Wrangler。
- `wrangler`：Cloudflare 的指令列工具。
- `dev`：開發模式，在本機模擬 Worker。

預期看到本機網址。改程式存檔後它通常會自己重載。`No configuration file found` 就是站錯資料夾。

### npx wrangler deploy

把程式交到 Cloudflare，線上那一版會更新。這是佈署上線，不是本機練習。在專案資料夾執行。需要已經登入 Cloudflare。

預期看到一個 `workers.dev` 網址（或你綁的網域）。那個網址別人才打得開。

程式上去了，不代表資料庫的表也上去了。表要另外用 `--remote` 套用遷移。

### npx wrangler d1 create guestbook-db

在 Cloudflare **建立一顆雲端資料庫**，名字叫 `guestbook-db`。它不會把資料庫下載到你的電腦。

- `d1`：切到資料庫功能。
- `create`：新建。
- `guestbook-db`：你取的資料庫名字。

預期看到 `Successfully created DB`，以及一段要加進設定檔的 `d1_databases` 內容，裡面有一組 `database_id`。接著 Wrangler 會問 `Would you like Wrangler to add it on your behalf?`（要不要幫你寫進設定檔）。這門課請輸入 `n` 再按 Enter，自己把 `database_id` 換進 `wrangler.jsonc`，綁定名字維持 `DB`。沒有帳號時可以先跳過，本機練習用設定檔裡的占位 id 加上 `--local` 即可。

### npx wrangler d1 migrations create guestbook-db create_messages

在專案裡**新增一份空的遷移檔**，名稱類似 `migrations/0001_create_messages.sql`。它不改資料庫，不上雲。你要自己把建表 SQL 貼進那個檔。

- `migrations`：處理遷移檔，遷移檔不是資料庫。
- `create`：新增一份空的遷移檔。
- 最後一個字是檔名的題目，不是 SQL。

預期看到 Successfully created Migration，以及檔案路徑。接著用編輯器打開那個 `.sql`。

### npx wrangler d1 migrations apply guestbook-db --local

把還沒套用過的遷移檔，執行到**本機**的資料庫（`.wrangler/state/v3/d1/` 裡的 SQLite 檔）。雲端那顆不會被改，也不會被下載。

- `apply`：把還沒套用過的遷移檔真正執行到資料庫上。
- `guestbook-db`：資料庫名字，對應設定檔的 `database_name`，不是綁定名字 `DB`。
- `--local`：只做在電腦裡的 `.sqlite`。

在有 `wrangler.jsonc` 的資料夾執行。預期會問你要不要繼續，輸入 `y` 再按 Enter。成功後，`.wrangler` 裡會有本機資料庫。再跑一次時，已做過的檔不應再重建表。

`No configuration file found`：站錯資料夾。`no such table` 若出現在下一步，多半是這道還沒成功。

### npx wrangler d1 migrations apply guestbook-db --remote

與上一道相同，但對象是**雲端**那顆 D1。佈署前才做。同樣會問你要不要繼續。打 `y` 之前，確認你真的要改線上的表。

它仍不會把雲端資料庫下載下來。它是把 `migrations/` 資料夾裡的遷移檔，送到雲端執行。

### npx wrangler d1 execute guestbook-db --local --command

對本機資料庫**立刻跑一句 SQL**。這句話寫在 `--command` 後面的引號裡，不會變成一個遷移檔。

```bash
npx wrangler d1 execute guestbook-db --local --command "SELECT * FROM messages;"
```

- `execute`：執行你臨時給的句子。
- `--command`：後面引號裡就是那句 SQL。

只加 `--local` 就只查本機 `.sqlite`。預期看到 JSON，裡面有 `results`。空的清單是 `[]`，代表表在，但是沒有列。那不是失敗。

把 `--local` 換成 `--remote` 就會改到或讀到雲端。學習時先看清楚旗標。

### npx wrangler secret put PEPPER

把名為 `PEPPER` 的秘密放進 **Cloudflare 上的這個 Worker**。終端機會另問你值，不要把值寫在這行後面，否則會留在指令歷史。

這道指令會做出新版本並立刻佈署。學習時，本機請改用 `.dev.vars`，先不要對真實帳號執行，除非你確定要更新線上那一版。

### npx wrangler kv namespace create SESSIONS

在 Cloudflare **建立一個雲端 KV 空間**。預期印出一組 `id`，接著 Wrangler 會問 `Would you like Wrangler to add it on your behalf?`（要不要幫你寫進設定檔）。這門課請輸入 `n` 再按 Enter，自己把 id 寫進 `wrangler.jsonc` 的 `kv_namespaces`。本機 `wrangler dev` 仍用本機模擬，但設定裡要有這個綁定。

### npx wrangler r2 bucket create guestbook-backups

在 Cloudflare **建立一個雲端 R2 桶**（存放一組檔案的容器），名字是 `guestbook-backups`。預期印出建立成功的訊息，接著 Wrangler 會問 `Would you like Wrangler to add it on your behalf?`（要不要幫你寫進設定檔）。這門課請輸入 `n` 再按 Enter，自己確認 `wrangler.jsonc` 的 `r2_buckets` 裡 `binding` 是 `BACKUPS`、`bucket_name` 是 `guestbook-backups`。這不是資料庫。

### npx wrangler tail

即時顯示**已經佈署的** Worker 近期紀錄。本機練習的紀錄直接看跑 `wrangler dev` 的那個終端機即可，不必用這道。
