CREATE database b2_ss2;
USE b2_ss2;

CREATE TABLE Student (
	student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(50)
);

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,   
    subject_name VARCHAR(50),              
    credits INT CHECK (credits > 0)        
);
