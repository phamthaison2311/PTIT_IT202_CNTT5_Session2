CREATE database b1_ss2;
USE b1_ss2;

CREATE TABLE Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(50),
    school_year INT
);

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(50),
    date_of_birth DATE,
    class_id VARCHAR(10),
    FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

