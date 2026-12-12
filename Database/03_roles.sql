use queueless_db;
CREATE TABLE roles(
role_id INT AUTO_INCREMENT PRIMARY KEY,
role_name VARCHAR(100) NOT NULL UNIQUE,
description VARCHAR(500) 
) ENGINE = InnoDB;

INSERT INTO roles(role_name,description) VALUES
("CUSTOMER","Customer who books and manages tokens"),
("ADMIN","Business owner who manages operations"),
("STAFF","Staff member who manages assigned queues");