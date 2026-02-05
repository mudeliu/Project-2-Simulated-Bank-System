-- 过程1：简单存款（更新余额 + 插入交易）
DELIMITER //
CREATE PROCEDURE Deposit(IN acct_id INT, IN amt DECIMAL(10,2), IN trans_desc VARCHAR(255))
BEGIN
    UPDATE accounts SET balance = balance + amt WHERE account_id = acct_id;
    INSERT INTO transactions (account_id, trans_type, amount, description) 
    VALUES (acct_id, 'DEPOSIT', amt, trans_desc);
END //
DELIMITER ;

-- 过程2：转账（从一个账户到另一个，检查余额，涉及多表）
DELIMITER //
CREATE PROCEDURE Transfer(IN from_acct_id INT, IN to_acct_id INT, IN amt DECIMAL(10,2), IN trans_desc VARCHAR(255))
BEGIN
    DECLARE from_balance DECIMAL(15,2);
    
    -- 检查余额
    SELECT balance INTO from_balance FROM accounts WHERE account_id = from_acct_id;
    IF from_balance < amt THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient balance';
    ELSE
        -- 更新余额
        UPDATE accounts SET balance = balance - amt WHERE account_id = from_acct_id;
        UPDATE accounts SET balance = balance + amt WHERE account_id = to_acct_id;
        
        -- 插入交易记录
        INSERT INTO transactions (account_id, trans_type, amount, description) 
        VALUES (from_acct_id, 'TRANSFER', -amt, CONCAT('Transfer out: ', trans_desc));
        INSERT INTO transactions (account_id, trans_type, amount, description) 
        VALUES (to_acct_id, 'TRANSFER', amt, CONCAT('Transfer in: ', trans_desc));
    END IF;
END //
DELIMITER ;