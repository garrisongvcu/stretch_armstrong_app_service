-- Clean reset for exercise tables
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS workouts;
DROP TABLE IF EXISTS exercises;
SET FOREIGN_KEY_CHECKS = 1;

-- 2. Exercises (Master Catalog + Pictorial Demos)
CREATE TABLE exercises (
    exercise_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    instructions TEXT,
    media_url VARCHAR(512)
) ENGINE=InnoDB;
