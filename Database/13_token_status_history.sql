USE queueless_db;
CREATE TABLE token_status_history(
history_id INT AUTO_INCREMENT PRIMARY KEY,
token_id INT NOT NULL,
old_status ENUM(
'BOOKED',
'WAITING',
'SERVING',
'COMPLETED',
'CANCELLED',
'NO_SHOW'
) DEFAULT NULL,
new_status ENUM('BOOKED',
'WAITING',
'SERVING',
'COMPLETED',
'CANCELLED',
'NO_SHOW') NOT NULL,
changed_by INT ,
changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
note VARCHAR(100),
FOREIGN KEY (token_id)
REFERENCES tokens(token_id),
FOREIGN KEY (changed_by)
REFERENCES users(user_id)
) ENGINE = InnoDB;