CREATE DATABASE IF NOT EXISTS thuc_hanh_sql;
USE thuc_hanh_sql;

DROP TABLE IF EXISTS DangKy;
DROP TABLE IF EXISTS MonHoc;
DROP TABLE IF EXISTS SinhVien;

CREATE TABLE SinhVien (
  student_id    VARCHAR(10)  NOT NULL,
  full_name     VARCHAR(50)  NOT NULL,
  date_of_birth DATE         NOT NULL,
  gender        VARCHAR(10)  NULL,
  email         VARCHAR(100) NOT NULL,
  class_name    VARCHAR(50)  NULL,

  PRIMARY KEY (student_id)
);

CREATE TABLE MonHoc (
  subject_id   VARCHAR(10) NOT NULL,
  subject_name VARCHAR(50) NOT NULL,
  credits      INT         NOT NULL DEFAULT 1,

  PRIMARY KEY (subject_id)
);

CREATE TABLE DangKy (
  student_id VARCHAR(10) NOT NULL,
  subject_id VARCHAR(10) NOT NULL,
  regist     DATE        NOT NULL,
  semester   INT         NOT NULL,

  PRIMARY KEY (student_id, subject_id),

  FOREIGN KEY (student_id) REFERENCES SinhVien(student_id),
  FOREIGN KEY (subject_id) REFERENCES MonHoc(subject_id)
);

-- Cột lưu số điện thoại
ALTER TABLE SinhVien
ADD phone VARCHAR(15);

-- Email không được trùng nhau
ALTER TABLE SinhVien
ADD CONSTRAINT uq_sinhvien_email UNIQUE (email);

-- Đổi semester sang dạng chuỗi 
ALTER TABLE DangKy
MODIFY semester VARCHAR(10) NOT NULL;

-- Số tín chỉ phải > 0
ALTER TABLE MonHoc
ADD CONSTRAINT ck_monhoc_credits CHECK (credits > 0);

-- Xóa class_name vì gây lặp dữ liệu nên tách bảng LopHoc để chuẩn hóa
ALTER TABLE SinhVien
DROP COLUMN class_name;
