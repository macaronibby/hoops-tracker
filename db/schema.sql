CREATE DATABASE IF NOT EXISTS hoops_tracker
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE hoops_tracker;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  email VARCHAR(120) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS sessions (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT UNSIGNED NOT NULL,
  session_date DATE NOT NULL,
  focus_area VARCHAR(80) NOT NULL DEFAULT 'general',
  notes TEXT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_sessions_user
    FOREIGN KEY (user_id) REFERENCES users (id)
    ON DELETE CASCADE,
  INDEX idx_sessions_user_date (user_id, session_date)
);

CREATE TABLE IF NOT EXISTS workout_entries (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  session_id BIGINT UNSIGNED NOT NULL,
  drill_name VARCHAR(120) NOT NULL,
  shots_made INT UNSIGNED NULL,
  shots_attempted INT UNSIGNED NULL,
  three_pointers_made INT UNSIGNED NULL,
  three_pointers_attempted INT UNSIGNED NULL,
  free_throws_made INT UNSIGNED NULL,
  free_throws_attempted INT UNSIGNED NULL,
  duration_minutes INT UNSIGNED NULL,
  sort_order INT UNSIGNED NOT NULL DEFAULT 0,
  CONSTRAINT fk_entries_session
    FOREIGN KEY (session_id) REFERENCES sessions (id)
    ON DELETE CASCADE,
  INDEX idx_entries_session (session_id)
);

CREATE TABLE IF NOT EXISTS games (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT UNSIGNED NOT NULL,
  game_date DATE NOT NULL,
  opponent VARCHAR(120) NOT NULL,
  team_score INT UNSIGNED NULL,
  opponent_score INT UNSIGNED NULL,
  result ENUM('W', 'L', 'OT') NULL,
  minutes_played INT UNSIGNED NULL,
  points INT UNSIGNED NULL,
  rebounds INT UNSIGNED NULL,
  assists INT UNSIGNED NULL,
  steals INT UNSIGNED NULL,
  blocks INT UNSIGNED NULL,
  turnovers INT UNSIGNED NULL,
  shots_made INT UNSIGNED NULL,
  shots_attempted INT UNSIGNED NULL,
  three_pointers_made INT UNSIGNED NULL,
  three_pointers_attempted INT UNSIGNED NULL,
  notes TEXT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_games_user
    FOREIGN KEY (user_id) REFERENCES users (id)
    ON DELETE CASCADE,
  INDEX idx_games_user_date (user_id, game_date)
);