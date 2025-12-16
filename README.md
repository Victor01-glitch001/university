Create a detailed and well-structured Entity–Relationship Diagram (ERD) for a University Management System. The ERD should follow proper relational database design rules (1NF, 2NF, 3NF) and include clearly defined entities, primary keys (PK), foreign keys (FK), cardinalities, and relationships.

Include the following entities and attributes:

1. STUDENT
   - student_id (PK)
   - first_name
   - last_name
   - date_of_birth
   - gender
   - email
   - phone
   - department_id (FK)

2. DEPARTMENT
   - department_id (PK)
   - department_name
   - faculty_id (FK)

3. FACULTY
   - faculty_id (PK)
   - faculty_name

4. COURSE
   - course_id (PK)
   - course_title
   - credit_unit
   - department_id (FK)
   - lecturer_id (FK)

5. LECTURER
   - lecturer_id (PK)
   - first_name
   - last_name
   - email
   - phone
   - department_id (FK)

6. ENROLLMENT
   - enrollment_id (PK)
   - student_id (FK)
   - course_id (FK)
   - semester
   - session
   - grade

7. CLASSROOM
   - classroom_id (PK)
   - building_name
   - capacity

8. COURSE_SCHEDULE
   - schedule_id (PK)
   - course_id (FK)
   - lecturer_id (FK)
   - classroom_id (FK)
   - day
   - time

Relationship Requirements:
- A department offers many courses.
- A faculty oversees many departments.
- Students belong to one department.
- Lecturers belong to one department.
- A course is taught by one lecturer.
- Students enroll in many courses (many-to-many via ENROLLMENT).
- Courses can have multiple schedules.
- Classrooms host multiple scheduled classes.

Use crow’s foot notation and show all cardinalities clearly.
Make the diagram clean, evenly spaced, and easy to understand.
