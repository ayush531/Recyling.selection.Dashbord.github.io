-- MySQL-compatible schema for Recycling Production Line Manager Selection System

DROP TABLE IF EXISTS `rankings`;
DROP TABLE IF EXISTS `evaluations`;
DROP TABLE IF EXISTS `candidates`;

CREATE TABLE `candidates` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `experience_years` INT NOT NULL,
  `skills` TEXT NOT NULL,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `evaluations` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `candidate_id` INT UNSIGNED NOT NULL,
  `crisis_score` TINYINT UNSIGNED NOT NULL,
  `sustainability_score` TINYINT UNSIGNED NOT NULL,
  `motivation_score` TINYINT UNSIGNED NOT NULL,
  `avg_score` DECIMAL(5,2) NOT NULL,
  `evaluated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  FOREIGN KEY (`candidate_id`) REFERENCES `candidates`(`id`) ON DELETE CASCADE,
  INDEX `idx_candidate` (`candidate_id`),
  INDEX `idx_avg_score` (`avg_score`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `rankings` (
  `candidate_id` INT UNSIGNED NOT NULL,
  `rank` INT UNSIGNED NOT NULL,
  `score` DECIMAL(5,2) NOT NULL,
  `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`candidate_id`),
  FOREIGN KEY (`candidate_id`) REFERENCES `candidates`(`id`) ON DELETE CASCADE,
  INDEX `idx_rank` (`rank`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Stored procedure to recompute rankings based on average scores across evaluations
DELIMITER $$
CREATE PROCEDURE `recompute_rankings`()
BEGIN
  DELETE FROM `rankings`;

  INSERT INTO `rankings` (`candidate_id`, `rank`, `score`, `updated_at`)
  SELECT
    t.candidate_id,
    @r := @r + 1 AS `rank`,
    t.avg_score AS `score`,
    NOW()
  FROM (
    SELECT candidate_id, ROUND(AVG((crisis_score + sustainability_score + motivation_score)/3),2) AS avg_score
    FROM evaluations
    GROUP BY candidate_id
  ) t, (SELECT @r := 0) r
  ORDER BY t.avg_score DESC;
END$$
DELIMITER ;

-- Trigger to recompute rankings after insert or update on evaluations
DROP TRIGGER IF EXISTS trg_eval_after_insert;
DROP TRIGGER IF EXISTS trg_eval_after_update;

DELIMITER $$
CREATE TRIGGER trg_eval_after_insert
AFTER INSERT ON `evaluations`
FOR EACH ROW
BEGIN
  CALL recompute_rankings();
END$$

CREATE TRIGGER trg_eval_after_update
AFTER UPDATE ON `evaluations`
FOR EACH ROW
BEGIN
  CALL recompute_rankings();
END$$
DELIMITER ;

-- Note: For bulk imports, consider running `CALL recompute_rankings();` after all inserts to avoid repeated work.
