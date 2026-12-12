USE queueless_db;
CREATE TABLE departments(
department_id INT AUTO_INCREMENT PRIMARY KEY,
branch_id INT NOT NULL,
department_name VARCHAR(100) NOT NULL,
UNIQUE(branch_id, department_name),
description VARCHAR(200) ,
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
department_status ENUM("ACTIVE","INACTIVE") DEFAULT "ACTIVE" NOT NULL,
FOREIGN KEY(branch_id)
REFERENCES branches(branch_id)
) ENGINE = InnoDB;



