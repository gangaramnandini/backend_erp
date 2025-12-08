-- Database Schema for ERP System (MySQL)
-- Based on NAAC/NIRF Django Models (ERP + Academics + Profiles)
-- No Education table as requested

SET FOREIGN_KEY_CHECKS = 0;

-- Institutions table
CREATE TABLE `institutions` (
  `institution_id` INT AUTO_INCREMENT PRIMARY KEY,
  `institution_name` VARCHAR(100) UNIQUE NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `is_active` TINYINT(1) DEFAULT 1,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ERP Tokens table
CREATE TABLE `erp_tokens` (
  `token_id` INT AUTO_INCREMENT PRIMARY KEY,
  `integration_id` VARCHAR(100) UNIQUE NOT NULL,
  `access_token` TEXT NOT NULL,
  `institution_id` INT NOT NULL,
  `expires_at` DATETIME NOT NULL,
  `revoked` TINYINT(1) DEFAULT 0,
  `last_used` TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`institution_id`) REFERENCES `institutions`(`institution_id`) ON DELETE CASCADE
);



-- =========================================
-- 1. Users (Mock for AUTH_USER_MODEL)
-- =========================================



DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
    `user_id` INT AUTO_INCREMENT PRIMARY KEY,
    `username` VARCHAR(150) UNIQUE NOT NULL,
    `email` VARCHAR(254) UNIQUE NOT NULL,
    `first_name` VARCHAR(150),
    `last_name` VARCHAR(150),
    `password_hash` VARCHAR(128),
    `is_staff` TINYINT(1) DEFAULT 0,
    `is_active` TINYINT(1) DEFAULT 1,
    `date_joined` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 2. Departments (academics.Department)
-- =========================================
DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments` (
    `department_id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(100) UNIQUE NOT NULL,
    `code` VARCHAR(20) UNIQUE NOT NULL,
    `head_faculty_id` INT NULL, -- OneToOne to faculty_profiles (FK added after table exists)
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 3. Faculty Profiles (profiles.FacultyProfile)
-- =========================================
DROP TABLE IF EXISTS `faculty_profiles`;
CREATE TABLE `faculty_profiles` (
    `profile_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT UNIQUE NOT NULL,
    `employee_id` VARCHAR(50) UNIQUE NOT NULL,
    `designation` ENUM('PROFESSOR', 'ASSOC_PROF', 'ASST_PROF', 'LECTURER', 'LAB_INSTRUCTOR', 'PRINCIPAL')
        DEFAULT 'ASST_PROF',
    `department_id` INT NULL,
    `is_hod` TINYINT(1) DEFAULT 0,
    `joining_date` DATE NULL,
    CONSTRAINT `fk_faculty_user`
        FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE CASCADE,
    CONSTRAINT `fk_faculty_department`
        FOREIGN KEY (`department_id`) REFERENCES `departments`(`department_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Link Department.head to FacultyProfile (OneToOne)
ALTER TABLE `departments`
    ADD CONSTRAINT `fk_department_head_faculty`
        FOREIGN KEY (`head_faculty_id`) REFERENCES `faculty_profiles`(`profile_id`) ON DELETE SET NULL,
    ADD UNIQUE KEY `uq_department_head_faculty` (`head_faculty_id`);

-- =========================================
-- 4. Student Profiles (profiles.StudentProfile)
-- =========================================
DROP TABLE IF EXISTS `student_profiles`;
CREATE TABLE `student_profiles` (
    `profile_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT UNIQUE NOT NULL,
    `roll_number` VARCHAR(50) UNIQUE NOT NULL,
    `department_id` INT NULL,
    `batch_year` INT NOT NULL COMMENT 'e.g. 2024',
    `current_semester` INT DEFAULT 1,
    `mentor_id` INT NULL,
    CONSTRAINT `fk_student_user`
        FOREIGN KEY (`user_id`) REFERENCES `users`(`user_id`) ON DELETE CASCADE,
    CONSTRAINT `fk_student_department`
        FOREIGN KEY (`department_id`) REFERENCES `departments`(`department_id`) ON DELETE SET NULL,
    CONSTRAINT `fk_student_mentor`
        FOREIGN KEY (`mentor_id`) REFERENCES `faculty_profiles`(`profile_id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 5. Courses (erp.Course) - Academic Programs
-- =========================================
DROP TABLE IF EXISTS `courses`;
CREATE TABLE `courses` (
    `course_id` VARCHAR(36) PRIMARY KEY, -- UUID/string PK
    `course_code` VARCHAR(20) UNIQUE NOT NULL,
    `course_name` VARCHAR(255) NOT NULL,
    `department_id` INT NOT NULL,
    `duration_years` SMALLINT UNSIGNED DEFAULT 4,
    `total_credits` INT UNSIGNED DEFAULT 160,
    `intake_capacity` INT UNSIGNED DEFAULT 60,
    `is_active` TINYINT(1) DEFAULT 1,
    CONSTRAINT `fk_course_department`
        FOREIGN KEY (`department_id`) REFERENCES `departments`(`department_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 6. Subjects (erp.Subject)
-- =========================================
DROP TABLE IF EXISTS `subjects`;
CREATE TABLE `subjects` (
    `subject_id` VARCHAR(36) PRIMARY KEY, -- UUID/string PK
    `subject_code` VARCHAR(20) UNIQUE NOT NULL,
    `subject_name` VARCHAR(255) NOT NULL,
    `course_id` VARCHAR(36) NOT NULL,
    `department_id` INT NOT NULL,
    `semester` SMALLINT UNSIGNED NOT NULL,
    `credits` DECIMAL(3,1) DEFAULT 4.0,
    `max_internal` INT UNSIGNED DEFAULT 25,
    `max_external` INT UNSIGNED DEFAULT 75,
    `total_marks` INT UNSIGNED DEFAULT 100,
    `is_active` TINYINT(1) DEFAULT 1,
    CONSTRAINT `fk_subject_course`
        FOREIGN KEY (`course_id`) REFERENCES `courses`(`course_id`) ON DELETE CASCADE,
    CONSTRAINT `fk_subject_department`
        FOREIGN KEY (`department_id`) REFERENCES `departments`(`department_id`) ON DELETE CASCADE,
    CONSTRAINT `unique_subject_course_dept_sem`
        UNIQUE (`course_id`, `department_id`, `subject_code`, `semester`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 7. Student Subject Enrollments (erp.StudentSubjectEnrollment)
-- =========================================
DROP TABLE IF EXISTS `student_subject_enrollments`;
CREATE TABLE `student_subject_enrollments` (
    `enrollment_id` INT AUTO_INCREMENT PRIMARY KEY,
    `student_id` INT NOT NULL,
    `subject_id` VARCHAR(36) NOT NULL,
    `enrollment_semester` SMALLINT UNSIGNED NOT NULL,
    `batch_year` INT NOT NULL,
    `enrollment_date` DATE DEFAULT (CURRENT_DATE),
    `is_active` TINYINT(1) DEFAULT 1,
    CONSTRAINT `fk_enrollment_student`
        FOREIGN KEY (`student_id`) REFERENCES `student_profiles`(`profile_id`) ON DELETE CASCADE,
    CONSTRAINT `fk_enrollment_subject`
        FOREIGN KEY (`subject_id`) REFERENCES `subjects`(`subject_id`) ON DELETE CASCADE,
    CONSTRAINT `unique_enrollment`
        UNIQUE (`student_id`, `subject_id`, `enrollment_semester`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 8. Exams (erp.Exam)
-- =========================================
DROP TABLE IF EXISTS `exams`;
CREATE TABLE `exams` (
    `exam_id` INT AUTO_INCREMENT PRIMARY KEY,
    `exam_code` VARCHAR(20) UNIQUE NOT NULL,
    `exam_name` VARCHAR(100) NOT NULL,
    `exam_type` ENUM('INTERNAL', 'EXTERNAL', 'SUPPLEMENTARY') NOT NULL,
    `max_marks` INT UNSIGNED NOT NULL,
    `subject_id` VARCHAR(36) NOT NULL,
    `semester` SMALLINT UNSIGNED NOT NULL,
    `exam_date` DATE NOT NULL,
    CONSTRAINT `fk_exam_subject`
        FOREIGN KEY (`subject_id`) REFERENCES `subjects`(`subject_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 9. Marks & Grades (erp.MarksGrades)
-- =========================================
DROP TABLE IF EXISTS `marks_grades`;
CREATE TABLE `marks_grades` (
    `marks_id` INT AUTO_INCREMENT PRIMARY KEY,
    `student_id` INT NOT NULL,
    `exam_id` INT NOT NULL,
    `marks_obtained` DECIMAL(6,2) NOT NULL,
    `grade` VARCHAR(5),
    `percentage` DECIMAL(5,2),
    `is_passed` TINYINT(1) DEFAULT 0,
    `entered_date` DATE DEFAULT (CURRENT_DATE),
    CONSTRAINT `fk_marks_student`
        FOREIGN KEY (`student_id`) REFERENCES `student_profiles`(`profile_id`) ON DELETE CASCADE,
    CONSTRAINT `fk_marks_exam`
        FOREIGN KEY (`exam_id`) REFERENCES `exams`(`exam_id`) ON DELETE CASCADE,
    CONSTRAINT `unique_marks`
        UNIQUE (`student_id`, `exam_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 10. Placement Records (erp.PlacementRecords)
-- =========================================
DROP TABLE IF EXISTS `placement_records`;
CREATE TABLE `placement_records` (
    `record_id` INT AUTO_INCREMENT PRIMARY KEY,
    `student_id` INT NOT NULL,
    `company_name` VARCHAR(255) NOT NULL,
    `job_role` VARCHAR(255) NOT NULL,
    `ctc_offered` DECIMAL(10,2) NOT NULL,
    `offer_letter_date` DATE,
    `joining_date` DATE,
    `status` ENUM('SELECTED', 'OFFER_ACCEPTED', 'JOINED', 'REJECTED') NOT NULL,
    CONSTRAINT `fk_placement_student`
        FOREIGN KEY (`student_id`) REFERENCES `student_profiles`(`profile_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 11. Placement Stats (erp.PlacementStats)
-- =========================================
DROP TABLE IF EXISTS `placement_stats`;
CREATE TABLE `placement_stats` (
    `stat_id` INT AUTO_INCREMENT PRIMARY KEY,
    `batch_year` INT NOT NULL,
    `department_id` INT NOT NULL,
    `total_students` INT UNSIGNED NOT NULL,
    `placed_students` INT UNSIGNED NOT NULL,
    `placement_percentage` DECIMAL(5,2) NOT NULL,
    `avg_ctc` DECIMAL(10,2),
    `highest_ctc` DECIMAL(10,2),
    CONSTRAINT `fk_placement_stats_department`
        FOREIGN KEY (`department_id`) REFERENCES `departments`(`department_id`) ON DELETE CASCADE,
    CONSTRAINT `unique_stat`
        UNIQUE (`batch_year`, `department_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =========================================
-- 12. Alumni Master (erp.AlumniMaster)
-- =========================================
DROP TABLE IF EXISTS `alumni_master`;
CREATE TABLE `alumni_master` (
    `alumni_id` INT AUTO_INCREMENT PRIMARY KEY,
    `student_id` INT UNIQUE NOT NULL,
    `graduation_year` INT NOT NULL,
    `current_organization` VARCHAR(255),
    `current_designation` VARCHAR(255),
    `current_ctc` DECIMAL(10,2),
    `contact_email` VARCHAR(254),
    `is_active_alumni` TINYINT(1) DEFAULT 1,
    CONSTRAINT `fk_alumni_student`
        FOREIGN KEY (`student_id`) REFERENCES `student_profiles`(`profile_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS = 1;
