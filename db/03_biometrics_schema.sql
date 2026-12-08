-- Clean reset for biometrics table
DROP TABLE IF EXISTS exercise_logs;

-- 4. ExerciseLogs (Historical Timeseries Performance + Set Type & Notes)
CREATE TABLE exercise_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    exercise_id INT NOT NULL,
    performed_date DATE NOT NULL,
    hrv_score DECIMAL(5,2),
    recovery_score TINYINT UNSIGNED,
    set_type ENUM('REGULAR', 'WARMUP', 'FAILURE', 'DROP_SET') NOT NULL DEFAULT 'REGULAR',
    sets_completed TINYINT UNSIGNED NOT NULL,
    reps_completed SMALLINT UNSIGNED NOT NULL,
    weight_used DECIMAL(6,2) DEFAULT 0.00,
    notes VARCHAR(255),
    INDEX idx_client_exercise_date (client_id, exercise_id, performed_date),
    FOREIGN KEY (client_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (exercise_id) REFERENCES exercises(exercise_id) ON DELETE RESTRICT
) ENGINE=InnoDB;
