CREATE database b5_ss2;
USE b5_ss2;
CREATE TABLE Score (
    student_id VARCHAR(10),       
    subject_id VARCHAR(10),        
    mid_score  FLOAT CHECK (mid_score BETWEEN 0 AND 10),  
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);
