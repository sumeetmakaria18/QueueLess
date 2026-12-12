USE queueless_db;
CREATE TABLE business_members(
member_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
role_id INT NOT NULL,
business_id INT NOT NULL,
UNIQUE(user_id, business_id),
joined_at DATETIME DEFAULT CURRENT_TIMESTAMP ,
member_status ENUM("ACTIVE","INACTIVE") DEFAULT "ACTIVE" NOT NULL,
FOREIGN KEY(user_id)
REFERENCES users (user_id),
FOREIGN KEY(role_id)
REFERENCES roles(role_id),
FOREIGN KEY (business_id)
REFERENCES businesses(business_id)
) ENGINE = InnoDB;


