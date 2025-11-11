CREATE DATABASE feed_app;

USE feed_app;



CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  subscribed TINYINT(1) DEFAULT 1,
  group_id INT DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (group_id) REFERENCES groups(id) ON DELETE SET NULL
);


CREATE TABLE admins (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL
);

INSERT INTO admins (username, password)
VALUES ('admin', '$2b$10$9q1qZTzA1T6K.Z3U1mFGNOBsyH98M6LO8EEu1A7MOPMYZrz5b8Izu');

select *
from users;

select *
from admins;