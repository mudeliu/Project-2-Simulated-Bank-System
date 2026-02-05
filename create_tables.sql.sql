-- 创建数据库（如果不存在）
CREATE DATABASE IF NOT EXISTS bank_system_db;
USE bank_system_db;
-- 用户表
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE())
);

-- 账户表（与用户关联，一用户多账户）
CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    account_type ENUM('SAVINGS', 'CHECKING', 'INVESTMENT') NOT NULL,
    balance DECIMAL(15, 2) DEFAULT 0.00,
    open_date DATE DEFAULT (CURRENT_DATE()),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 交易表（与账户关联，一账户多交易）
CREATE TABLE transactions (
    trans_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    trans_type ENUM('DEPOSIT', 'WITHDRAWAL', 'TRANSFER') NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    trans_date DATETIME DEFAULT (CURRENT_TIMESTAMP()),
    description VARCHAR(255),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id) ON DELETE CASCADE
);

-- 添加索引优化查询
CREATE INDEX idx_user_id ON accounts(user_id);
CREATE INDEX idx_trans_date ON transactions(trans_date);