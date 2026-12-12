USE queueless_db;
CREATE TABLE branches(
branch_id INT AUTO_INCREMENT PRIMARY KEY,
business_id INT NOT NULL,
branch_name VARCHAR(100)  NOT NULL,
UNIQUE(business_id, branch_name),
address VARCHAR(200) NOT NULL,
city VARCHAR(100) NOT NULL,
state VARCHAR(100) NOT NULL,
pincode VARCHAR(10) NOT NULL,
contact_number VARCHAR(20) NOT NULL,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
branch_status ENUM("ACTIVE","INACTIVE") DEFAULT "ACTIVE" NOT NULL,
FOREIGN KEY(business_id)
REFERENCES businesses(business_id)
) ENGINE = InnoDB;
