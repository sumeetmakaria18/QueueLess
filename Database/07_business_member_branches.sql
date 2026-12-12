USE queueless_db;
CREATE TABLE business_member_branches(
assignment_id INT AUTO_INCREMENT PRIMARY KEY,
member_id INT NOT NULL,
branch_id INT NOT NULL,
UNIQUE(member_id,branch_id),
assigned_at DATETIME DEFAULT CURRENT_TIMESTAMP,
assignment_status ENUM("ACTIVE","INACTIVE") DEFAULT "ACTIVE" NOT NULL,
FOREIGN KEY (member_id)
REFERENCES business_members(member_id),
FOREIGN KEY (branch_id)
REFERENCES branches(branch_id)
) ENGINE = InnoDB;
