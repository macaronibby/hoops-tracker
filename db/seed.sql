USE hoops_tracker;

INSERT INTO users (id, username, email, password_hash)
VALUES (
  1,
  'hooper_dev',
  'dev@example.com',
  '$2a$10$examplehashplaceholderforlocaldevonly1234567890'
)
ON DUPLICATE KEY UPDATE
  username = VALUES(username),
  email = VALUES(email);

INSERT INTO sessions (id, user_id, session_date, focus_area, notes)
VALUES
  (1, 1, '2026-11-24', 'shooting', 'Catch-and-shoot and off-dribble pull-ups'),
  (2, 1, '2026-11-25', 'ball_handling', 'Pace control and finishing through contact')
ON DUPLICATE KEY UPDATE
  session_date = VALUES(session_date),
  focus_area = VALUES(focus_area),
  notes = VALUES(notes);

INSERT INTO workout_entries (
  id,
  session_id,
  drill_name,
  shots_made,
  shots_attempted,
  three_pointers_made,
  three_pointers_attempted,
  free_throws_made,
  free_throws_attempted,
  duration_minutes,
  sort_order
)
VALUES
  (1, 1, 'Corner Three Catch-and-Shoot', 34, 50, 34, 50, NULL, NULL, 20, 1),
  (2, 1, 'Pull-Up Jumpers Off Dribble', 22, 35, 6, 12, NULL, NULL, 15, 2),
  (3, 1, 'Game-Speed Free Throws', NULL, NULL, NULL, NULL, 18, 22, 10, 3),
  (4, 2, 'Two-Ball Pound Dribble & Cone Finishing', 14, 20, NULL, NULL, NULL, NULL, 25, 1)
ON DUPLICATE KEY UPDATE
  session_id = VALUES(session_id),
  drill_name = VALUES(drill_name),
  shots_made = VALUES(shots_made),
  shots_attempted = VALUES(shots_attempted),
  three_pointers_made = VALUES(three_pointers_made),
  three_pointers_attempted = VALUES(three_pointers_attempted),
  free_throws_made = VALUES(free_throws_made),
  free_throws_attempted = VALUES(free_throws_attempted),
  duration_minutes = VALUES(duration_minutes),
  sort_order = VALUES(sort_order);

INSERT INTO games (
  id,
  user_id,
  game_date,
  opponent,
  team_score,
  opponent_score,
  result,
  minutes_played,
  points,
  rebounds,
  assists,
  steals,
  blocks,
  turnovers,
  shots_made,
  shots_attempted,
  three_pointers_made,
  three_pointers_attempted,
  notes
)
VALUES (
  1,
  1,
  '2026-11-22',
  'Northside Falcons',
  78,
  71,
  'W',
  28,
  16,
  6,
  5,
  2,
  1,
  3,
  6,
  13,
  2,
  6,
  'Strong second-half spacing and transition passes'
)
ON DUPLICATE KEY UPDATE
  game_date = VALUES(game_date),
  opponent = VALUES(opponent),
  team_score = VALUES(team_score),
  opponent_score = VALUES(opponent_score),
  result = VALUES(result),
  minutes_played = VALUES(minutes_played),
  points = VALUES(points),
  rebounds = VALUES(rebounds),
  assists = VALUES(assists),
  steals = VALUES(steals),
  blocks = VALUES(blocks),
  turnovers = VALUES(turnovers),
  shots_made = VALUES(shots_made),
  shots_attempted = VALUES(shots_attempted),
  three_pointers_made = VALUES(three_pointers_made),
  three_pointers_attempted = VALUES(three_pointers_attempted),
  notes = VALUES(notes);