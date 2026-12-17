CREATE TABLE IF NOT EXISTS cards (
  card_no INTEGER PRIMARY KEY,
  shop_name TEXT NOT NULL DEFAULT '',
  shop_type TEXT NOT NULL DEFAULT '',
  good_tags TEXT NOT NULL DEFAULT '[]',
  bad_tags TEXT NOT NULL DEFAULT '[]',
  review_link TEXT NOT NULL DEFAULT '',
  active INTEGER NOT NULL DEFAULT 0 CHECK (active IN (0, 1)),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS stats (
  card_no INTEGER NOT NULL REFERENCES cards(card_no),
  day TEXT NOT NULL,
  scans INTEGER NOT NULL DEFAULT 0,
  google_clicks INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (card_no, day)
);

CREATE TABLE IF NOT EXISTS ai_limits (
  limit_key TEXT NOT NULL,
  day TEXT NOT NULL,
  uses INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (limit_key, day)
);

CREATE TABLE IF NOT EXISTS sessions (
  token_hash TEXT PRIMARY KEY,
  csrf_token TEXT NOT NULL,
  expires_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS login_attempts (
  ip_hash TEXT PRIMARY KEY,
  attempts INTEGER NOT NULL DEFAULT 0,
  window_start INTEGER NOT NULL
);

INSERT OR IGNORE INTO cards (card_no) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
