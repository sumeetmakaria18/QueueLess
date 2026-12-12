USE queueless_db;
CREATE TABLE business_hours(
business_hours_id INT AUTO_INCREMENT PRIMARY KEY,
branch_id INT NOT NULL,
day_of_week VARCHAR(10) NOT NULL CHECK (day_of_week IN (
    'MONDAY', 'TUESDAY', 'WEDNESDAY',
    'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY'
)),
UNIQUE(branch_id,day_of_week),
open_time  TIME ,
close_time TIME,
is_closed BOOLEAN NOT NULL DEFAULT False ,
FOREIGN KEY (branch_id)
REFERENCES branches(branch_id),
CONSTRAINT chk_business_hours CHECK (
    (is_closed = TRUE AND open_time IS NULL AND close_time IS NULL)
    OR
    (is_closed = FALSE AND open_time IS NOT NULL
     AND close_time IS NOT NULL AND close_time > open_time)
)
) ENGINE = InnoDB;