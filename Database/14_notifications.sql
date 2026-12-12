USE queueless_db;
CREATE TABLE notifications(
notification_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
token_id INT ,
title VARCHAR(150) NOT NULL,
message VARCHAR(500) NOT NULL,
notification_type ENUM("TOKEN_BOOKED","TOKEN_UPDATED","TOKEN_COMPLETED","GENERAL") NOT NULL,
is_read BOOLEAN NOT NULL DEFAULT False,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user_id)
REFERENCES users(user_id),
FOREIGN KEY (token_id)
REFERENCES tokens(token_id)
) ENGINE = InnoDB;
