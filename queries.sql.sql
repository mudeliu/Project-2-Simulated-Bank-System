-- 查询1：用户账户余额汇总（多表JOIN）
SELECT u.username, a.account_type, a.balance
FROM users u
JOIN accounts a ON u.user_id = a.user_id
ORDER BY u.username;

-- 查询2：交易历史（JOIN账户和交易，GROUP BY汇总）
SELECT a.account_id, a.account_type, SUM(t.amount) AS total_transactions
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
GROUP BY a.account_id;

-- 查询3：异常检测（大额提款，>1000）

SELECT u.username, t.trans_id, t.amount, t.trans_date
FROM users u
JOIN accounts a ON u.user_id = a.user_id
JOIN transactions t ON a.account_id = t.account_id
WHERE t.trans_type = 'WITHDRAWAL' AND t.amount >= 1000;
-- 查询4：用户总资产（聚合 + JOIN）
SELECT u.username, SUM(a.balance) AS total_balance
FROM users u
JOIN accounts a ON u.user_id = a.user_id
GROUP BY u.username
HAVING total_balance > 5000;  -- 过滤高资产用户

-- 查询5：时间范围交易分析（性能用索引）
SELECT * FROM transactions
WHERE trans_date >= DATE_SUB(CURRENT_DATE, INTERVAL 1 MONTH)
ORDER BY trans_date DESC;