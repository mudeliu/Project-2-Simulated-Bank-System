-- 插入用户
INSERT INTO users (username, full_name, email) VALUES 
('wander_user', 'Wander Example', 'wander@example.com'),
('test_user', 'Test Person', 'test@example.com');

-- 插入账户
INSERT INTO accounts (user_id, account_type, balance) VALUES 
(1, 'SAVINGS', 5000.00),
(1, 'CHECKING', 2000.00),
(2, 'INVESTMENT', 10000.00);

-- 插入交易
INSERT INTO transactions (account_id, trans_type, amount, description) VALUES 
(1, 'DEPOSIT', 1000.00, 'Salary deposit'),
(1, 'WITHDRAWAL', 200.00, 'ATM withdrawal'),
(2, 'TRANSFER', 500.00, 'Transfer to savings'),
(3, 'DEPOSIT', 2000.00, 'Investment fund'),
(1, 'WITHDRAWAL', 300.00, 'Online purchase');