CREATE TABLE Faculty(
	fac_id VARCHAR(10) PRIMARY KEY NOT NULL,
	fac_name VARCHAR(20) NOT NULL, 
	no_of_dept INT);

CREATE TABLE Department(
	dept_id VARCHAR(10) PRIMARY KEY NOT NULL,
	dept_name VARCHAR(30) NOT NULL,
	no_of_students INT,
	head_of_dept VARCHAR(50),
	fac_id VARCHAR(10) FOREIGN KEY REFERENCES Faculty(fac_id)
	);

CREATE TABLE Course(
	course_id VARCHAR(10) PRIMARY KEY NOT NULL,
	course_name VARCHAR(50) NOT NULL,
	credit_unit INT);

CREATE TABLE Professor(
	prof_id VARCHAR(10) PRIMARY KEY NOT NULL,
	prof_name VARCHAR(50) NOT NULL,
	prof_address VARCHAR(100),
	email VARCHAR(50),
	phone_no VARCHAR(11)
	);
	
CREATE TABLE Offer(
	offer_id VARCHAR(10) PRIMARY KEY NOT NULL,
	dept_id VARCHAR(10) FOREIGN KEY REFERENCES Department(dept_id),
	course_id VARCHAR(10) FOREIGN KEY REFERENCES Course (course_id),
	no_of_students INT);

CREATE TABLE Teach(
	teach_id VARCHAR(10) PRIMARY KEY NOT NULL,
	course_id VARCHAR(10) FOREIGN KEY REFERENCES Course (course_id),
	prof_id VARCHAR(10) FOREIGN KEY REFERENCES Professor (prof_id),
	lecture_hall VARCHAR(50),
	start_time TIME,
	end_time TIME);


SELECT * FROM Faculty;
SELECT * FROM Department;
SELECT * FROM Course;
SELECT * FROM Professor;
SELECT * FROM Offer;
SELECT * FROM Teach;


INSERT INTO Faculty
VALUES
('FAC111', 'Social Science', 5),
('FAC112', 'Engineering', 5),
('FAC113', 'Applied Science', 6),
('FAC114', 'Arts', 7);


INSERT INTO Department
VALUES
('EC101', 'Economics',35, 'Chukwuebuka Phillip', 'FAC111'),
('EN102', 'Civil Engineering', 20, 'Folarin Adebowale', 'FAC112'),
('TH103', 'Theatre Art', 78, 'Felicity Greene', 'FAC114'),
('ENG104', 'English language', 50, 'Pierre Jean', 'FAC114'),
('MICR105', 'Microbiology', 37, 'Mallam Shehu Musa', 'FAC113'),
('PSY106', 'Psychology', 45, 'Idris Garba', 'FAC111');

INSERT INTO COURSE
VALUES
('ECO111', 'Introduction to Economics', 2),
('ECO112', 'Statistics for Economics', 2),
('PSY113', 'Introduction to Psychology', 3),
('ENG312', 'Phonetics', 4),
('CIV211', 'Strength of Materials', 3),
('MAS213', 'Journalism', 3),
('BIO313', 'Human Reproduction', 6);

INSERT INTO Professor
VALUES
('PROF1', 'Prof Chidi Enwerem', 'Enugu', 'donchidibaba12@gmail.com', '11222330000'),
('PROF2', 'Prof Madison Clement', 'Plateau', 'maddyclement@gmail.com', '00001234667'),
('PROF3', 'Prof Tina Keon', 'Bayelsa', 'tinakk224@gmail.com', '11111333123'),
('PROF4', 'Prof Maduka Emeka', 'Abuja', 'madukaemeks123@gmail.com', '00001234567'),
('PROF5', 'Prof Daniel John', 'Akure', 'dannyjohns@gmail.com', '33332225908');

INSERT INTO Offer
VALUES
('OFF111', 'EC101', 'EC0111', 15),
('OFF112', 'ENG104', 'ENG312', 12),
('OFF113', 'MICR105', 'BIO313', 10);

INSERT INTO Teach 
VALUES 
('TEA101', 'ECO111', 'PROF3', 'Shehu hall', '10:00:00', '12:00:00'),
('TEA102', 'BIO313', 'PROF1', 'Azikiwe hall', '08:45:00', '10:15:00'),
('TEA103', 'ENG312', 'PROF5', 'Awolowo hall', '14:00:00', '16:00:00');

