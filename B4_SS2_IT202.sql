CREATE database b4_ss2;
USE b4_ss2;

CREATE TABLE Teacher (
    teacher_id VARCHAR(10) PRIMARY KEY,  
    full_name  VARCHAR(50),              
    email      VARCHAR(100) UNIQUE       
);

ALTER TABLE Subject
ADD teacher_id VARCHAR(10);

ALTER TABLE Subject
ADD FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id);
