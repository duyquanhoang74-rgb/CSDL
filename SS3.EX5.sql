
CREATE TABLE IF NOT EXISTS Users (
user_id INT PRIMARY KEY,
username VARCHAR(100) UNIQUE,
user_password VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
user_status VARCHAR(100) DEFAULT('active')
);

ALTER TABLE Users
ADD CHECK (user_status IN ('active', 'inactive'));

DROP TABLE Users;