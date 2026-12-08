-- Clean reset for customer table
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Users (Gym Owner & Clients + Intake Profile & Privacy Flag)
CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  full_name VARCHAR(150) NOT NULL,
  role ENUM('OWNER', 'CLIENT') NOT NULL DEFAULT 'CLIENT',
  fitness_level ENUM('BEGINNER', 'INTERMEDIATE', 'ADVANCED') DEFAULT 'BEGINNER',
  intake_notes TEXT,
  share_milestones BOOLEAN NOT NULL DEFAULT FALSE
) ENGINE=InnoDB;
