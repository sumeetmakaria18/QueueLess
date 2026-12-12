USE Queueless_db;
CREATE TABLE business_breaks(
break_id INT AUTO_INCREMENT PRIMARY KEY,
business_hours_id INT NOT NULL,
break_name VARCHAR(100) NOT NULL,
UNIQUE(business_hours_id,break_name),
break_start TIME NOT NULL,
break_end TIME NOT NULL,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY(business_hours_id)
REFERENCES business_hours(business_hours_id),
CONSTRAINT chk_business_break CHECK(
break_end > break_start)
) ENGINE = InnoDB;