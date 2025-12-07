-- db/seed.sql
-- Seed data for ERP System (MySQL) - 15+ rows per table
-- Run after schema creation with FOREIGN_KEY_CHECKS = 0 if needed

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE `marks_grades`;
TRUNCATE TABLE `exams`;
TRUNCATE TABLE `student_subject_enrollments`;
TRUNCATE TABLE `placement_records`;
TRUNCATE TABLE `alumni_master`;
TRUNCATE TABLE `placement_stats`;
TRUNCATE TABLE `student_profiles`;
TRUNCATE TABLE `faculty_profiles`;
TRUNCATE TABLE `departments`;
TRUNCATE TABLE `courses`;
TRUNCATE TABLE `subjects`;
TRUNCATE TABLE `users`;

-- =========================================
-- 1. Users (20 rows - Students + Faculty + Admin)
-- =========================================
INSERT INTO `users` (`username`, `email`, `first_name`, `last_name`, `password_hash`, `is_staff`, `is_active`) VALUES
('admin', 'admin@college.edu', 'Admin', 'User', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('principal', 'principal@college.edu', 'Dr. Rajesh', 'Kumar', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('hod_cse', 'hod.cse@college.edu', 'Dr. Anjali', 'Sharma', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('hod_eee', 'hod.eee@college.edu', 'Prof. Vijay', 'Singh', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('hod_mech', 'hod.mech@college.edu', 'Dr. Priya', 'Patel', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('faculty001', 'faculty1@college.edu', 'Amit', 'Gupta', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('faculty002', 'faculty2@college.edu', 'Sneha', 'Rao', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('faculty003', 'faculty3@college.edu', 'Rahul', 'Mehta', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('faculty004', 'faculty4@college.edu', 'Neha', 'Verma', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('faculty005', 'faculty5@college.edu', 'Karan', 'Jain', 'pbkdf2_sha256$390000$abc$hash==', 1, 1),
('student2021_001', 'stu21_001@college.edu', 'Riya', 'Sharma', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2021_002', 'stu21_002@college.edu', 'Arjun', 'Patel', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2021_003', 'stu21_003@college.edu', 'Priya', 'Singh', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2022_001', 'stu22_001@college.edu', 'Vikram', 'Reddy', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2022_002', 'stu22_002@college.edu', 'Anita', 'Das', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2022_003', 'stu22_003@college.edu', 'Suresh', 'Kumar', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2023_001', 'stu23_001@college.edu', 'Meera', 'Nair', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2023_002', 'stu23_002@college.edu', 'Rohan', 'Bhatia', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2023_003', 'stu23_003@college.edu', 'Divya', 'Malhotra', 'pbkdf2_sha256$390000$abc$hash==', 0, 1),
('student2024_001', 'stu24_001@college.edu', 'Akash', 'Yadav', 'pbkdf2_sha256$390000$abc$hash==', 0, 1);

-- =========================================
-- 2. Departments (5 rows)
-- =========================================
INSERT INTO `departments` (`name`, `code`) VALUES
('Computer Science & Engineering', 'CSE'),
('Electrical & Electronics Engineering', 'EEE'),
('Mechanical Engineering', 'MECH'),
('Civil Engineering', 'CIVIL'),
('Electronics & Communication', 'ECE');

-- =========================================
-- 3. Faculty Profiles (10 rows)
-- =========================================
INSERT INTO `faculty_profiles` (`user_id`, `employee_id`, `designation`, `department_id`, `is_hod`, `joining_date`) VALUES
(2, 'EMP001', 'PRINCIPAL', NULL, 0, '2015-01-15'),
(3, 'EMP002', 'PROFESSOR', 1, 1, '2010-06-01'),
(4, 'EMP003', 'PROFESSOR', 2, 1, '2008-08-15'),
(5, 'EMP004', 'PROFESSOR', 3, 1, '2012-03-20'),
(6, 'EMP005', 'ASSOC_PROF', 1, 0, '2018-07-10'),
(7, 'EMP006', 'ASST_PROF', 1, 0, '2020-01-15'),
(8, 'EMP007', 'ASST_PROF', 2, 0, '2019-09-01'),
(9, 'EMP008', 'LECTURER', 3, 0, '2021-02-20'),
(10, 'EMP009', 'ASST_PROF', 4, 0, '2020-11-15'),
(11, 'EMP010', 'LECTURER', 5, 0, '2022-04-01');

-- Update department heads
UPDATE `departments` SET `head_faculty_id` = 2 WHERE `department_id` = 1;
UPDATE `departments` SET `head_faculty_id` = 3 WHERE `department_id` = 2;
UPDATE `departments` SET `head_faculty_id` = 4 WHERE `department_id` = 3;
UPDATE `departments` SET `head_faculty_id` = 9 WHERE `department_id` = 4;
UPDATE `departments` SET `head_faculty_id` = 11 WHERE `department_id` = 5;

-- =========================================
-- 4. Student Profiles (15 rows)
-- =========================================
INSERT INTO `student_profiles` (`user_id`, `roll_number`, `department_id`, `batch_year`, `current_semester`, `mentor_id`) VALUES
(12, 'CSE21A001', 1, 2021, 8, 6),
(13, 'CSE21A002', 1, 2021, 8, 6),
(14, 'CSE21A003', 1, 2021, 8, 7),
(15, 'CSE22A001', 1, 2022, 6, 7),
(16, 'CSE22A002', 1, 2022, 6, 6),
(17, 'EEE22A001', 2, 2022, 6, 8),
(18, 'MECH23A001', 3, 2023, 4, 9),
(19, 'MECH23A002', 3, 2023, 4, 9),
(20, 'CIVIL23A001', 4, 2023, 4, 10),
(21, 'ECE23A001', 5, 2023, 4, 11),
(22, 'CSE24A001', 1, 2024, 2, 6),
(23, 'CSE24A002', 1, 2024, 2, 7),
(24, 'EEE24A001', 2, 2024, 2, 8),
(25, 'MECH24A001', 3, 2024, 2, 9),
(26, 'CIVIL24A001', 4, 2024, 2, 10);

-- =========================================
-- 5. Courses (8 rows)
-- =========================================
INSERT INTO `courses` (`course_id`, `course_code`, `course_name`, `department_id`, `duration_years`, `total_credits`, `intake_capacity`) VALUES
('course-bscse-001', 'BSCSE', 'B.Tech Computer Science & Engineering', 1, 4, 160, 60),
('course-bsit-002', 'BSIT', 'B.Tech Information Technology', 1, 4, 160, 30),
('course-bsee-003', 'BSEE', 'B.Tech Electrical & Electronics Engg', 2, 4, 160, 45),
('course-bsme-004', 'BSME', 'B.Tech Mechanical Engineering', 3, 4, 160, 50),
('course-bsce-005', 'BSCE', 'B.Tech Civil Engineering', 4, 4, 160, 40),
('course-bsece-006', 'BSECE', 'B.Tech Electronics & Communication', 5, 4, 160, 55),
('course-mscse-007', 'MSCSE', 'M.Tech Computer Science', 1, 2, 80, 25),
('course-msme-008', 'MSME', 'M.Tech Machine Design', 3, 2, 80, 20);

-- =========================================
-- 6. Subjects (20 rows)
-- =========================================
INSERT INTO `subjects` (`subject_id`, `subject_code`, `subject_name`, `course_id`, `department_id`, `semester`, `credits`, `max_internal`, `max_external`) VALUES
('subj-cse101-001', 'CSE101', 'Programming Fundamentals', 'course-bscse-001', 1, 1, 4.0, 25, 75),
('subj-cse102-002', 'CSE102', 'Data Structures', 'course-bscse-001', 1, 2, 4.0, 25, 75),
('subj-cse201-003', 'CSE201', 'Database Systems', 'course-bscse-001', 1, 3, 4.0, 25, 75),
('subj-cse202-004', 'CSE202', 'Operating Systems', 'course-bscse-001', 1, 4, 4.0, 25, 75),
('subj-cse301-005', 'CSE301', 'Software Engineering', 'course-bscse-001', 1, 5, 4.0, 25, 75),
('subj-cse302-006', 'CSE302', 'Web Technologies', 'course-bscse-001', 1, 6, 4.0, 25, 75),
('subj-math101-007', 'MATH101', 'Engineering Mathematics I', 'course-bscse-001', 1, 1, 3.0, 25, 75),
('subj-phy101-008', 'PHY101', 'Engineering Physics', 'course-bscse-001', 1, 1, 3.0, 25, 75),
('subj-eee101-009', 'EEE101', 'Basic Electrical Engg', 'course-bscse-001', 2, 2, 3.0, 25, 75),
('subj-mech101-010', 'MECH101', 'Engineering Mechanics', 'course-bsme-004', 3, 1, 4.0, 25, 75),
('subj-mech102-011', 'MECH102', 'Thermodynamics', 'course-bsme-004', 3, 2, 4.0, 25, 75),
('subj-civil101-012', 'CIVIL101', 'Building Materials', 'course-bsce-005', 4, 3, 4.0, 25, 75),
('subj-ece101-013', 'ECE101', 'Digital Electronics', 'course-bsece-006', 5, 3, 4.0, 25, 75),
('subj-ece102-014', 'ECE102', 'Signals & Systems', 'course-bsece-006', 5, 4, 4.0, 25, 75),
('subj-cse401-015', 'CSE401', 'Machine Learning', 'course-bscse-001', 1, 7, 4.0, 25, 75),
('subj-cse402-016', 'CSE402', 'Cloud Computing', 'course-bscse-001', 1, 8, 4.0, 25, 75),
('subj-it101-017', 'IT101', 'Computer Networks', 'course-bsit-002', 1, 5, 4.0, 25, 75),
('subj-ee101-018', 'EE101', 'Power Systems', 'course-bsee-003', 2, 5, 4.0, 25, 75),
('subj-me101-019', 'ME101', 'Manufacturing Technology', 'course-bsme-004', 3, 5, 4.0, 25, 75),
('subj-ce101-020', 'CE101', 'Structural Analysis', 'course-bsce-005', 4, 5, 4.0, 25, 75);

-- =========================================
-- 7. Student Subject Enrollments (20 rows)
-- =========================================
INSERT INTO `student_subject_enrollments` (`student_id`, `subject_id`, `enrollment_semester`, `batch_year`) VALUES
(1, 'subj-cse301-005', 5, 2021),
(1, 'subj-cse302-006', 6, 2021),
(2, 'subj-cse301-005', 5, 2021),
(2, 'subj-cse302-006', 6, 2021),
(3, 'subj-cse201-003', 3, 2021),
(3, 'subj-cse202-004', 4, 2021),
(4, 'subj-cse201-003', 3, 2022),
(4, 'subj-cse202-004', 4, 2022),
(5, 'subj-cse101-001', 1, 2022),
(5, 'subj-cse102-002', 2, 2022),
(6, 'subj-cse101-001', 1, 2022),
(7, 'subj-mech101-010', 1, 2022),
(8, 'subj-mech101-010', 1, 2023),
(9, 'subj-mech102-011', 2, 2023),
(10, 'subj-ece101-013', 3, 2023),
(11, 'subj-cse101-001', 1, 2024),
(12, 'subj-cse101-001', 1, 2024),
(13, 'subj-eee101-009', 2, 2024),
(14, 'subj-mech101-010', 1, 2024),
(15, 'subj-civil101-012', 3, 2024);

-- =========================================
-- 8. Exams (15 rows)
-- =========================================
INSERT INTO `exams` (`exam_code`, `exam_name`, `exam_type`, `max_marks`, `subject_id`, `semester`, `exam_date`) VALUES
('INT-CSE301-001', 'CSE301 Internal Exam', 'INTERNAL', 25, 'subj-cse301-005', 5, '2024-11-15'),
('EXT-CSE301-002', 'CSE301 Semester End', 'EXTERNAL', 75, 'subj-cse301-005', 5, '2024-12-10'),
('INT-CSE302-003', 'CSE302 Internal', 'INTERNAL', 25, 'subj-cse302-006', 6, '2025-04-20'),
('EXT-CSE302-004', 'CSE302 Semester End', 'EXTERNAL', 75, 'subj-cse302-006', 6, '2025-05-15'),
('INT-CSE201-005', 'CSE201 Internal', 'INTERNAL', 25, 'subj-cse201-003', 3, '2023-11-10'),
('EXT-CSE201-006', 'CSE201 Semester End', 'EXTERNAL', 75, 'subj-cse201-003', 3, '2023-12-05'),
('INT-MECH101-007', 'MECH101 Internal', 'INTERNAL', 25, 'subj-mech101-010', 1, '2024-10-15'),
('EXT-MECH101-008', 'MECH101 Semester End', 'EXTERNAL', 75, 'subj-mech101-010', 1, '2024-11-20'),
('INT-EEE101-009', 'EEE101 Internal', 'INTERNAL', 25, 'subj-eee101-009', 2, '2024-03-25'),
('EXT-EEE101-010', 'EEE101 Semester End', 'EXTERNAL', 75, 'subj-eee101-009', 2, '2024-04-20'),
('INT-CSE101-011', 'CSE101 Internal', 'INTERNAL', 25, 'subj-cse101-001', 1, '2024-10-05'),
('EXT-CSE101-012', 'CSE101 Semester End', 'EXTERNAL', 75, 'subj-cse101-001', 1, '2024-11-10'),
('SUP-CSE301-013', 'CSE301 Supplementary', 'SUPPLEMENTARY', 100, 'subj-cse301-005', 5, '2025-01-15'),
('INT-MATH101-014', 'MATH101 Internal', 'INTERNAL', 25, 'subj-math101-007', 1, '2024-09-30'),
('EXT-MATH101-015', 'MATH101 Semester End', 'EXTERNAL', 75, 'subj-math101-007', 1, '2024-11-05');

-- =========================================
-- 9. Marks & Grades (20 rows)
-- =========================================
INSERT INTO `marks_grades` (`student_id`, `exam_id`, `marks_obtained`, `grade`, `percentage`, `is_passed`) VALUES
(1, 1, 22.50, 'A', 90.00, 1),
(1, 2, 68.75, 'A', 91.67, 1),
(2, 1, 20.00, 'B+', 80.00, 1),
(2, 2, 62.50, 'A-', 83.33, 1),
(3, 5, 18.75, 'B', 75.00, 1),
(3, 6, 58.25, 'B+', 77.67, 1),
(4, 5, 21.25, 'A-', 85.00, 1),
(4, 6, 65.00, 'A', 86.67, 1),
(5, 11, 23.75, 'A', 95.00, 1),
(5, 12, 70.50, 'A+', 94.00, 1),
(6, 11, 19.50, 'B+', 78.00, 1),
(7, 7, 17.25, 'B', 69.00, 1),
(7, 8, 55.75, 'B', 74.33, 1),
(8, 7, 20.00, 'B+', 80.00, 1),
(9, 9, 16.50, 'C+', 66.00, 1),
(10, 13, 15.00, 'C', 60.00, 1),
(11, 11, 24.25, 'A+', 97.00, 1),
(12, 11, 22.00, 'A', 88.00, 1),
(13, 9, 18.75, 'B', 75.00, 1),
(14, 7, 19.50, 'B+', 78.00, 1);

-- =========================================
-- 10. Placement Records (10 rows)
-- =========================================
INSERT INTO `placement_records` (`student_id`, `company_name`, `job_role`, `ctc_offered`, `offer_letter_date`, `joining_date`, `status`) VALUES
(1, 'TCS', 'Software Engineer', 720000.00, '2025-06-15', '2025-08-01', 'JOINED'),
(2, 'Infosys', 'Associate Consultant', 650000.00, '2025-06-20', '2025-08-15', 'OFFER_ACCEPTED'),
(3, 'Wipro', 'Software Developer', 600000.00, '2025-06-25', NULL, 'SELECTED'),
(4, 'Accenture', 'Full Stack Developer', 850000.00, '2025-06-10', '2025-08-05', 'JOINED'),
(5, 'Cognizant', 'Frontend Developer', 580000.00, '2025-07-01', NULL, 'SELECTED'),
(15, 'Microsoft', 'Software Engineer II', 2500000.00, '2024-12-15', '2025-02-01', 'JOINED'),
(16, 'Google', 'Software Engineer', 3200000.00, '2024-12-10', '2025-01-15', 'JOINED');

-- =========================================
-- 11. Placement Stats (8 rows)
-- =========================================
INSERT INTO `placement_stats` (`batch_year`, `department_id`, `total_students`, `placed_students`, `placement_percentage`, `avg_ctc`, `highest_ctc`) VALUES
(2021, 1, 45, 38, 84.44, 750000.00, 2500000.00),
(2022, 1, 50, 42, 84.00, 820000.00, 3200000.00),
(2022, 2, 40, 32, 80.00, 680000.00, 1500000.00),
(2023, 3, 48, 35, 72.92, 620000.00, 1200000.00),
(2023, 4, 35, 25, 71.43, 580000.00, 950000.00),
(2024, 1, 55, 28, 50.91, 780000.00, 2800000.00),
(2024, 5, 52, 40, 76.92, 710000.00, 2200000.00),
(2020, 1, 42, 36, 85.71, 690000.00, 1800000.00);

-- =========================================
-- 12. Alumni Master (10 rows)
-- =========================================
INSERT INTO `alumni_master` (`student_id`, `graduation_year`, `current_organization`, `current_designation`, `current_ctc`, `contact_email`) VALUES
(1, 2025, 'TCS', 'Senior Software Engineer', 1200000.00, 'riya.sharma@tcs.com'),
(2, 2025, 'Infosys', 'Tech Lead', 1500000.00, 'arjun.patel@infosys.com'),
(3, 2024, 'Amazon', 'Software Development Engineer', 2800000.00, 'priya.singh@amazon.com'),
(4, 2025, 'Flipkart', 'Backend Engineer', 2200000.00, 'vikram.reddy@flipkart.com'),
(5, 2024, 'Paytm', 'Full Stack Developer', 1400000.00, 'anita.das@paytm.com'),
(6, 2023, 'Microsoft', 'Senior SDE', 4500000.00, 'suresh.kumar@microsoft.com'),
(7, 2024, 'Bosch', 'Design Engineer', 950000.00, 'meera.nair@bosch.com'),
(8, 2023, 'L&T', 'Civil Engineer', 850000.00, 'rohan.bhatia@L&T.com'),
(9, 2022, 'Siemens', 'Project Engineer', 1100000.00, 'divya.malhotra@siemens.com'),
(10, 2023, 'Qualcomm', 'Verification Engineer', 1800000.00, 'akash.yadav@qualcomm.com');

SET FOREIGN_KEY_CHECKS = 1;
