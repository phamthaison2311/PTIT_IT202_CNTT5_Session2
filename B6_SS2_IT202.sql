CREATE DATABASE IF NOT EXISTS b6_ss2;
USE b6_ss2;

DROP TABLE IF EXISTS Score;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Teacher;
DROP TABLE IF EXISTS Class;

CREATE TABLE Class (
  class_id    VARCHAR(10)  PRIMARY KEY,
  class_name  VARCHAR(50)  NOT NULL,
  school_year INT          NOT NULL,
  CHECK (school_year >= 2000)
);

CREATE TABLE Student (
  student_id    VARCHAR(10)  PRIMARY KEY,
  full_name     VARCHAR(50)  NOT NULL,
  date_of_birth DATE         NOT NULL,
  class_id      VARCHAR(10)  NOT NULL,
  FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

CREATE TABLE Teacher (
  teacher_id VARCHAR(10)  PRIMARY KEY,
  full_name  VARCHAR(50)  NOT NULL,
  email      VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Subject (
  subject_id   VARCHAR(10)  PRIMARY KEY,
  subject_name VARCHAR(50)  NOT NULL,
  credits      INT          NOT NULL,
  teacher_id   VARCHAR(10)  NOT NULL,

  CHECK (credits > 0),
  FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
  student_id  VARCHAR(10) NOT NULL,
  subject_id  VARCHAR(10) NOT NULL,
  enroll_date DATE        NOT NULL,

  PRIMARY KEY (student_id, subject_id),

  FOREIGN KEY (student_id) REFERENCES Student(student_id),
  FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

CREATE TABLE Score (
  student_id  VARCHAR(10) NOT NULL,
  subject_id  VARCHAR(10) NOT NULL,
  mid_score   FLOAT       NOT NULL,
  final_score FLOAT       NOT NULL,

  CHECK (mid_score BETWEEN 0 AND 10),
  CHECK (final_score BETWEEN 0 AND 10),

  PRIMARY KEY (student_id, subject_id),

  FOREIGN KEY (student_id, subject_id)
    REFERENCES Enrollment(student_id, subject_id)
);
