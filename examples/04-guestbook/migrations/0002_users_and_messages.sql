-- 0002：把留言改成「用編號指向使用者」，並保留 w3 已經存好的留言。
-- 做法是：建新表、把舊資料搬過去、換掉舊表。這是因為 SQLite 不能直接把
-- 既有的 author 文字欄位，改成指向使用者表的編號欄位。

-- 1. 使用者表。
CREATE TABLE users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  salt TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

-- 2. 舊留言的每個 author 名字，各建一個使用者。
--    密碼欄位填 '!'，不可能算出這個值，所以這些帳號無法登入；
--    也因為名字已被佔用，別人不能再註冊同名帳號。
INSERT INTO users (username, password_hash, salt)
SELECT DISTINCT author, '!', '!' FROM messages;

-- 3. 新的留言表：用 user_id 指向 users(id)，不再存 author 文字。
CREATE TABLE messages_new (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL,
  body TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  FOREIGN KEY (user_id) REFERENCES users(id)
);

-- 4. 把舊留言搬進新表：編號、內容、時間原樣保留，作者名字換成使用者編號。
INSERT INTO messages_new (id, user_id, body, created_at)
SELECT messages.id, users.id, messages.body, messages.created_at
FROM messages
JOIN users ON users.username = messages.author;

-- 5. 丟掉舊表，把新表改名叫 messages。
DROP TABLE messages;
ALTER TABLE messages_new RENAME TO messages;

-- 6. 為常用來排序的欄位加索引。
CREATE INDEX idx_messages_created_at ON messages (created_at);
