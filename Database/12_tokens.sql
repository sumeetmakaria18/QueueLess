USE queueless_db;
CREATE TABLE tokens(
token_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
service_id INT NOT NULL,
token_number INT NOT NULL,
booking_date DATE NOT NULL,
UNIQUE(service_id,token_number,booking_date),
token_status ENUM("BOOKED","WAITING","SERVING","COMPLETED","CANCELLED","NO_SHOW") DEFAULT "BOOKED" NOT NULL,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user_id)
REFERENCES users(user_id),
FOREIGN KEY (service_id)
REFERENCES services(service_id)
) ENGINE = InnoDB;


