CREATE database b3_ss2;
USE b3_ss2;

CREATE TABLE Student (
	student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(50)
);

CREATE TABLE Subject (
	subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(50),
    credits INT CHECK (credits > 0)
);

CREATE TABLE Enrollment (
  student_id   VARCHAR(10) NOT NULL,
  subject_id   VARCHAR(10) NOT NULL,
  enroll_date  DATE NOT NULL,            

  PRIMARY KEY (student_id, subject_id),   

  FOREIGN KEY (student_id) REFERENCES Student(student_id),
  FOREIGN KEY (subject_id)  REFERENCES Subject(subject_id)
);
