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

-- 3. Workouts (Assigned Client Plans + Warm-Up Clusters, Recovery Tiers & Set Types)
CREATE TABLE workouts (
    workout_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    exercise_id INT NOT NULL,
    cluster_name VARCHAR(100) NOT NULL, -- e.g., 'Warm-Up', 'Dynamic Warm-Up', 'Power', 'Strength Cluster 1'
    recovery_tier ENUM('HIGH', 'LOW', 'ANY') NOT NULL DEFAULT 'ANY',
    set_type ENUM('REGULAR', 'WARMUP', 'FAILURE', 'DROP_SET') NOT NULL DEFAULT 'REGULAR',
    target_sets TINYINT UNSIGNED NOT NULL,
    target_reps VARCHAR(50) NOT NULL, -- Supports '8', '10 mins', or 'AMRAP'
    FOREIGN KEY (client_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (exercise_id) REFERENCES exercises(exercise_id) ON DELETE RESTRICT
) ENGINE=InnoDB;
