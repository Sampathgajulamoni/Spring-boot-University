CREATE TABLE IF NOT EXISTS professor (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    department VARCHAR(255)
);


CREATE TABLE IF NOT EXISTS course (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    credits INTEGER,
    professorId INTEGER,
    FOREIGN KEY(professorId) REFERENCES professor(id)
);

CREATE TABLE IF NOT EXISTS student (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS course_student (
    studentId INTEGER,
    courseId INTEGER,
    PRIMARY KEY (studentId, courseId),
    FOREIGN KEY(studentId) REFERENCES student(id),
    FOREIGN KEY(courseId) REFERENCES course(id)

);

