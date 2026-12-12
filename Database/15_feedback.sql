USE queueless_db;
CREATE TABLE feedback(
feedback_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
token_id INT UNIQUE NOT NULL,
rating TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
comment VARCHAR(500) ,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user_id)
REFERENCES users(user_id),
FOREIGN KEY (token_id)
REFERENCES tokens(token_id)
) ENGINE = InnoDB;