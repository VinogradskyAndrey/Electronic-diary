CREATE TABLE Users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    nickname VARCHAR(50) UNIQUE,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    birth_date DATE,
    gender ENUM('male', 'female', 'other')
);

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE CourseMembers (
    course_id INT,
    user_id INT,
    role ENUM('owner', 'teacher', 'student'),
    PRIMARY KEY (user_id, course_id),
    FOREIGN KEY (user_id) REFERENCES Users(id),
    FOREIGN KEY (course_id) REFERENCES Courses(id)
);

CREATE TABLE CourseGroups (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE CourseGroupItems (
    course_group_id INT,
    course_id INT,
    PRIMARY KEY (course_group_id, course_id),
    FOREIGN KEY (course_group_id) REFERENCES CourseGroups(id),
    FOREIGN KEY (course_id) REFERENCES Courses(id)
);

CREATE TABLE TaskGroups (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES Courses(id)
);

CREATE TABLE Tasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    description TEXT,
    due_date DATE,
    course_id INT,
    task_group_id INT,
    teacher_id INT,
    FOREIGN KEY (course_id) REFERENCES Courses(id),
    FOREIGN KEY (task_group_id) REFERENCES TaskGroups(id),
    FOREIGN KEY (teacher_id) REFERENCES Users(id)
);

CREATE TABLE CompletedTasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    task_id INT,
    student_id INT,
    completed_at DATETIME,
    content TEXT,
    FOREIGN KEY (task_id) REFERENCES Tasks(id),
    FOREIGN KEY (student_id) REFERENCES Users(id)
);

CREATE TABLE Grades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    completed_task_id INT,
    teacher_id INT,
    grade_type VARCHAR(50),
    value INT,
    created_at DATETIME,
    FOREIGN KEY (completed_task_id) REFERENCES CompletedTasks(id),
    FOREIGN KEY (teacher_id) REFERENCES Users(id)
);