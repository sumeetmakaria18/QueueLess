use queueless_db;
CREATE TABLE businesses(
business_id INT auto_increment PRIMARY KEY,
business_name VARCHAR(100) NOT NULL,
business_category VARCHAR(100) NOT NULL,
email varchar(100) NOT NULL UNIQUE,
phone_number VARCHAR(20) NOT NULL ,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
business_status ENUM("ACTIVE","INACTIVE") DEFAULT "ACTIVE" NOT NULL
) ENGINE = InnoDB;
