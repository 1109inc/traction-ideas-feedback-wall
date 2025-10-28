-- -- Drop old tables if re-importing
-- DROP TABLE IF EXISTS votes_log;
-- DROP TABLE IF EXISTS suggestions;
-- DROP TABLE IF EXISTS users;

-- USERS
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,  -- bcrypt
  role ENUM('admin','user') NOT NULL DEFAULT 'user',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- SUGGESTIONS
CREATE TABLE suggestions (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT NOT NULL,                  -- owner
  title VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  category ENUM('Feature','Design','Bug','Idea') NOT NULL,
  votes INT NOT NULL DEFAULT 0,
  status ENUM('Open','Resolved') NOT NULL DEFAULT 'Open',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL,
  CONSTRAINT fk_sugg_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- (Recommended) VOTES LOG to prevent duplicate votes
CREATE TABLE votes_log (
  id INT PRIMARY KEY AUTO_INCREMENT,
  suggestion_id INT NOT NULL,
  voter_user_id INT NULL,                -- if logged in
  voter_fingerprint VARCHAR(64) NULL,    -- if guest: hash(IP+UA+session)
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uniq_user_vote (suggestion_id, voter_user_id),
  UNIQUE KEY uniq_fp_vote (suggestion_id, voter_fingerprint),
  FOREIGN KEY (suggestion_id) REFERENCES suggestions(id) ON DELETE CASCADE
);
