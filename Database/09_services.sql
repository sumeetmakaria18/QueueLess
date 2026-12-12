USE queueless_db;
CREATE TABLE services(
service_id INT AUTO_INCREMENT PRIMARY KEY,
department_id INT NOT NULL,
service_name VARCHAR(100) NOT NULL,
UNIQUE(department_id,service_name),
estimated_duration INT NOT NULL CHECK (estimated_duration > 0),
service_status ENUM("ACTIVE","INACTIVE") DEFAULT "ACTIVE" NOT NULL,
FOREIGN KEY (department_id)
REFERENCES departments(department_id)
) ENGINE = InnoDB;

