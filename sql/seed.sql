-- Sample seed file with 40 candidates and one evaluation each
-- Generated as an example; you can regenerate with `node scripts/generate_candidates.js`

START TRANSACTION;
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE rankings;
TRUNCATE TABLE evaluations;
TRUNCATE TABLE candidates;

INSERT INTO candidates (id, name, experience_years, skills) VALUES (1, 'Olivia Johnson', 9, 'team leadership, sustainability compliance, process optimization');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (2, 'Liam Smith', 11, 'recycling processes, maintenance, safety');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (3, 'Emma Williams', 6, 'quality control, data analysis, recycling processes');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (4, 'Noah Brown', 14, 'logistics, automation, process optimization');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (5, 'Ava Jones', 7, 'sustainability compliance, team leadership, safety');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (6, 'William Garcia', 5, 'maintenance, quality control, recycling processes');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (7, 'Sophia Miller', 12, 'process optimization, automation, data analysis');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (8, 'James Davis', 8, 'safety, logistics, team leadership');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (9, 'Isabella Rodriguez', 10, 'recycling processes, sustainability compliance, quality control');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (10, 'Benjamin Martinez', 4, 'maintenance, logistics, process optimization');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (11, 'Mia Hernandez', 13, 'team leadership, data analysis, sustainability compliance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (12, 'Elijah Lopez', 3, 'automation, recycling processes, maintenance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (13, 'Charlotte Gonzalez', 15, 'quality control, team leadership, safety');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (14, 'Lucas Wilson', 9, 'logistics, process optimization, recycling processes');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (15, 'Amelia Anderson', 6, 'sustainability compliance, data analysis, quality control');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (16, 'Henry Thomas', 17, 'team leadership, maintenance, automation');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (17, 'Harper Taylor', 2, 'recycling processes, safety, logistics');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (18, 'Alexander Moore', 18, 'process optimization, data analysis, sustainability compliance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (19, 'Evelyn Jackson', 5, 'quality control, maintenance, team leadership');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (20, 'Michael Martin', 20, 'automation, logistics, recycling processes');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (21, 'Abigail Lee', 7, 'sustainability compliance, process optimization, data analysis');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (22, 'Daniel Perez', 4, 'maintenance, safety, quality control');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (23, 'Elizabeth Thompson', 16, 'team leadership, logistics, sustainability compliance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (24, 'Matthew White', 8, 'recycling processes, automation, process optimization');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (25, 'Sofia Harris', 10, 'data analysis, quality control, team leadership');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (26, 'Jackson Sanchez', 14, 'logistics, maintenance, recycling processes');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (27, 'Victoria Clark', 9, 'sustainability compliance, automation, process optimization');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (28, 'Aiden Ramirez', 6, 'safety, team leadership, data analysis');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (29, 'Zoe Lewis', 11, 'recycling processes, quality control, sustainability compliance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (30, 'Logan Robinson', 13, 'process optimization, maintenance, automation');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (31, 'Luna Walker', 5, 'team leadership, logistics, quality control');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (32, 'Owen Young', 12, 'recycling processes, data analysis, sustainability compliance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (33, 'Hannah Allen', 7, 'process optimization, safety, maintenance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (34, 'Wyatt King', 15, 'automation, quality control, team leadership');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (35, 'Emily Wright', 4, 'sustainability compliance, logistics, recycling processes');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (36, 'Sebastian Scott', 10, 'data analysis, process optimization, maintenance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (37, 'Scarlett Torres', 3, 'quality control, safety, team leadership');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (38, 'Mateo Nguyen', 8, 'recycling processes, automation, sustainability compliance');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (39, 'Aria Hill', 6, 'process optimization, logistics, data analysis');
INSERT INTO candidates (id, name, experience_years, skills) VALUES (40, 'David Flores', 19, 'maintenance, quality control, team leadership');

-- evaluations (one per candidate)
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (1, 82, 77, 88, 82.33);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (2, 75, 69, 72, 72.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (3, 90, 85, 87, 87.33);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (4, 68, 70, 65, 67.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (5, 78, 82, 80, 80.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (6, 70, 72, 68, 70.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (7, 92, 88, 90, 90.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (8, 65, 60, 63, 62.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (9, 85, 90, 88, 87.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (10, 60, 58, 62, 60.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (11, 88, 85, 86, 86.33);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (12, 72, 70, 75, 72.33);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (13, 95, 92, 94, 93.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (14, 79, 76, 78, 77.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (15, 81, 84, 80, 81.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (16, 90, 88, 89, 89.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (17, 58, 55, 60, 57.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (18, 93, 91, 95, 93.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (19, 74, 72, 73, 73.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (20, 96, 94, 95, 95.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (21, 80, 79, 82, 80.33);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (22, 63, 60, 62, 61.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (23, 87, 85, 86, 86.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (24, 76, 74, 75, 75.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (25, 84, 83, 85, 84.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (26, 70, 68, 72, 70.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (27, 91, 89, 90, 90.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (28, 66, 64, 67, 65.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (29, 88, 90, 89, 89.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (30, 92, 91, 93, 92.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (31, 71, 69, 70, 70.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (32, 85, 86, 84, 85.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (33, 68, 65, 67, 66.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (34, 94, 92, 93, 93.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (35, 77, 75, 76, 76.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (36, 83, 82, 81, 82.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (37, 62, 60, 63, 61.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (38, 89, 87, 90, 88.67);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (39, 78, 80, 79, 79.00);
INSERT INTO evaluations (candidate_id, crisis_score, sustainability_score, motivation_score, avg_score) VALUES (40, 91, 90, 92, 91.00);

CALL recompute_rankings();
SET FOREIGN_KEY_CHECKS = 1;
COMMIT;

-- End of seed
