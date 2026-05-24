CREATE DATABASE buoi02_btvn02;
USE buoi02_btvn02;
CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL
);
CREATE TABLE Subject (
    SubjectID VARCHAR(10) PRIMARY KEY,
    SubjectName VARCHAR(50) UNIQUE,
    Credits INT CHECK (Credits > 0)
);