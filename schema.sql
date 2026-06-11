CREATE DATABASE IF NOT EXISTS fitness_tracker_db;
USE fitness_tracker_db;

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE
);

CREATE TABLE IF NOT EXISTS user_fitness_profile (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNIQUE,
    height DECIMAL(5,2),
    weight DECIMAL(5,2),
    goal VARCHAR(255),
    activity_level VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS tracking_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    date DATE NOT NULL,
    duration INT NOT NULL,
    calories_burned DECIMAL(6,2) NOT NULL,
    steps_count INT,
    heart_rate_avg INT,
    tracking_type VARCHAR(50) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
