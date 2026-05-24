CREATE DATABASE buoi02_btvn03;
USE buoi02_btvn03;

CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL
);

CREATE TABLE Subject (
    SubjectID VARCHAR(10) PRIMARY KEY,
    SubjectName VARCHAR(50),
    Credits INT CHECK (Credits > 0)
);

CREATE TABLE Enrollment (
    StudentID VARCHAR(10),
    SubjectID VARCHAR(10),
    EnrollDate DATE,
    PRIMARY KEY (StudentID, SubjectID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);