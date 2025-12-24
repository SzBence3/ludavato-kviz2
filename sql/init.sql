-- SQL script to initialize the database schema for a quiz application for a MYSQL database

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(20) DEFAULT 'user' -- 'admin' | 'user'
);

CREATE TABLE quizzes (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    FOREIGN KEY (created_by) REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'unready', -- 'unready' | 'ready' | 'active' | 'completed'
    current_round INT DEFAULT -1,
    next_round TIMESTAMP DEFAULT NULL
);

CREATE TABLE topics (
    id AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id),
    name VARCHAR(50) NOT NULL,
    display_name TEXT
);

CREATE TABLE questions (
    id SERIAL PRIMARY KEY,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id),
    FOREIGN KEY (topic_id) REFERENCES topics(id),
    
    question_text TEXT NOT NULL,
    question_type VARCHAR(20) NOT NULL, -- e.g., 'multiple_choice', 'true_false', 'short_answer'
    correct_answer TEXT NOT NULL,
    weight FLOAT DEFAULT 1.0,
    answer_options TEXT DEFAULT NULL,-- for multiple choice questions in JSON FORMAT
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    round_id INT DEFAULT NULL
);

CREATE TABLE groups (
    id AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id),
    name VARCHAR(50) NOT NULL,
    display_name TEXT
);

CREATE TABLE contestants(
    id AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id),
    FOREIGN KEY (topic_id) REFERENCES topics(id),
    FOREIGN KEY (group_id) REFERENCES groups(id),
    username VARCHAR(50) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    display_name TEXT
);

CREATE TABLE answers (
    id AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (question_id) REFERENCES questions(id),
    FOREIGN KEY (contestant_id) REFERENCES contestants(id),
    FOREIGN KEY (group_id) REFERENCES groups(id),
    FOREIGN KEY (topic_id) REFERENCES topics(id),
    answer_text TEXT NOT NULL,
    is_correct BOOLEAN DEFAULT FALSE,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    score FLOAT
);

CREATE TABLE weights (
    id AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY (question_id) REFERENCES questions(id),
    FOREIGN KEY (group_id) REFERENCES groups(id),
    score_if_correct FLOAT NOT NULL,
    score_if_incorrect FLOAT NOT NULL
);
