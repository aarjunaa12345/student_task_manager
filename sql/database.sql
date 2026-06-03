use student_task_manager;

show tables;

select * from student;
CREATE TABLE IF NOT EXISTS
  `students` (
    `student_id` int PRIMARY KEY AUTO_INCREMENT,
    `first_name` varchar(100),
    `last_name` varchar(100),
    `gender` varchar(20),
    `mobile_number` varchar(20),
    `email` varchar(100),
    `course_name` varchar(100),
    `admission_date` date
  );

insert into students (
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date
)
value(
'paras',
'waghmare',
'male',
'9767878798',
'paras02@gmail.com',
'BBA',
curdate()
);

CREATE TABLE attendance
(
	attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(20),
    FOREIGN KEY (student_id)
    REFERENCES student(student_id)
    );
    
    SHOW TABLES;
    
    DESCRIBE attendance;
    DESCRIBE student;
    
    USE student_task_manager;
    
    CREATE TABLE tasks
    (
		task_id INT PRIMARY KEY AUTO_INCREMENT,
        task_name VARCHAR(200),
        task_description TEXT,
        maximum_marks INT 
        );
        
	INSERT INTO tasks
    (
		task_name,
        task_description,
        maximum_marks
        )
	VALUES
    (
		'Python Assignment',
        'Basic Python Practice',
        100
	);
    
        
CREATE TABLE
  `student_tasks` (
    `student_task_id` INT PRIMARY KEY AUTO_INCREMENT,
    `student_id` INT,
    `task_id` INT,
    `obtained_marks` INT,
    `submission_date` DATE,
    FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`),
    FOREIGN KEY (`task_id`) REFERENCES `tasks` (`task_id`)
  );

show tables;

SELECT * FROM tasks;

ALTER TABLE student_tasks
ADD COLUMN submission_status VARCHAR(50);

ALTER TABLE student_tasks
ADD COLUMN remark TEXT;

SELECT * FROM student_tasks;
DESCRIBE student;
SELECT * FROM report;
SELECT * FROM student_tasks;
	INSERT INTO tasks
    (
		task_name,
        task_description,
        maximum_marks
        )
	VALUES
    (
		'Java',
        'java basic',
        100
	);
    	INSERT INTO tasks
    (
		task_name,
        task_description,
        maximum_marks
        )
	VALUES
    (
		'HTML',
        'Basic HTML Practice',
        100
	);
    
    USE student_task_manager;

CREATE TABLE users
(
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR (100),
    full_name VARCHAR(200)
);
    
    INSERT INTO users
    (
		username,
        password,
        full_name
	)
    VALUES
    (
		'arjuna',
        'arjuna1226',
        'System Administrator'
	);