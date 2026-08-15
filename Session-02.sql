-- SESSION 2 

CREATE DATABASE foodie_app;   
USE foodie_app;   
CREATE TABLE restaurants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    cuisine VARCHAR(50),
    rating DECIMAL(3, 2),
    location VARCHAR(100)
);   

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);   

CREATE TABLE test_error (
    id INT PRIMARY KEY
    name TEXTUAL(50)  -- Missing comma above, and 'TEXTUAL' is invalid
);   
CREATE TABLE test_error (
    id INT PRIMARY KEY,
    name varchar(50)  -- Missing comma above, and 'TEXTUAL' is invalid
);
