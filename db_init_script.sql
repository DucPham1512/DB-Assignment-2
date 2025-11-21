-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema lsw
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema lsw
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `lsw` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `lsw` ;

-- -----------------------------------------------------
-- Table `lsw`.`user`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`user` (
  `User_id` INT NOT NULL AUTO_INCREMENT,
  `Fname` VARCHAR(50) NOT NULL,
  `Mname` VARCHAR(50) NULL DEFAULT NULL,
  `Lname` VARCHAR(50) NOT NULL,
  `Mail` VARCHAR(100) NOT NULL,
  `Password` VARCHAR(255) NOT NULL,
  `Bdate` DATE NULL DEFAULT NULL,
  `Registration_date` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`User_id`),
  UNIQUE INDEX `Mail` (`Mail` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`teacher`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`teacher` (
  `User_id` INT NOT NULL,
  `Start_date` DATE NULL DEFAULT NULL,
  `Salary` DECIMAL(10,2) NULL DEFAULT NULL,
  `Qualification` VARCHAR(100) NULL DEFAULT NULL,
  PRIMARY KEY (`User_id`),
  CONSTRAINT `fk_teacher_user`
    FOREIGN KEY (`User_id`)
    REFERENCES `lsw`.`user` (`User_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`resource`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`resource` (
  `Resource_id` INT NOT NULL AUTO_INCREMENT,
  `Title` VARCHAR(200) NOT NULL,
  `Upload_date` DATETIME NULL DEFAULT NULL,
  `Description` TEXT NULL DEFAULT NULL,
  `Upload_by` INT NOT NULL,
  PRIMARY KEY (`Resource_id`),
  INDEX `fk_resource_teacher` (`Upload_by` ASC) VISIBLE,
  CONSTRAINT `fk_resource_teacher`
    FOREIGN KEY (`Upload_by`)
    REFERENCES `lsw`.`teacher` (`User_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`assignment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`assignment` (
  `Assignment_id` INT NOT NULL,
  `Due_date` DATE NULL DEFAULT NULL,
  `Percentile` INT NULL DEFAULT NULL,
  `Format` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`Assignment_id`),
  CONSTRAINT `fk_assignment_resource`
    FOREIGN KEY (`Assignment_id`)
    REFERENCES `lsw`.`resource` (`Resource_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`student`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`student` (
  `User_id` INT NOT NULL,
  `Major` VARCHAR(100) NULL DEFAULT NULL,
  `Year` INT NULL DEFAULT NULL,
  PRIMARY KEY (`User_id`),
  CONSTRAINT `fk_student_user`
    FOREIGN KEY (`User_id`)
    REFERENCES `lsw`.`user` (`User_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`assign_to`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`assign_to` (
  `Stu_id` INT NOT NULL,
  `Assignment_id` INT NOT NULL,
  `Grade` DECIMAL(5,2) NULL DEFAULT NULL,
  PRIMARY KEY (`Stu_id`, `Assignment_id`),
  INDEX `fk_assignto_assignment` (`Assignment_id` ASC) VISIBLE,
  CONSTRAINT `fk_assignto_assignment`
    FOREIGN KEY (`Assignment_id`)
    REFERENCES `lsw`.`assignment` (`Assignment_id`),
  CONSTRAINT `fk_assignto_student`
    FOREIGN KEY (`Stu_id`)
    REFERENCES `lsw`.`student` (`User_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- -----------------------------------------------------
-- Table `lsw`.`school_admin`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`school_admin` (
  `User_id` INT NOT NULL,
  PRIMARY KEY (`User_id`),
  CONSTRAINT `fk_admin_user`
    FOREIGN KEY (`User_id`)
    REFERENCES `lsw`.`user` (`User_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`course`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`course` (
  `Course_id` INT NOT NULL AUTO_INCREMENT,
  `Course_name` VARCHAR(100) NOT NULL,
  `Credit` INT NOT NULL,
  `Description` TEXT NULL DEFAULT NULL,
  `Created_by` INT NOT NULL,
  PRIMARY KEY (`Course_id`),
  INDEX `fk_course_admin` (`Created_by` ASC) VISIBLE,
  CONSTRAINT `fk_course_admin`
    FOREIGN KEY (`Created_by`)
    REFERENCES `lsw`.`school_admin` (`User_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`room`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`room` (
  `Room_id` INT NOT NULL,
  `Capacity` INT NOT NULL,
  PRIMARY KEY (`Room_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`class`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`class` (
  `Course_id` INT NOT NULL,
  `Class_no` INT NOT NULL,
  `Start_time` TIME NULL DEFAULT NULL,
  `End_time` TIME NULL DEFAULT NULL,
  `Day_of_week` VARCHAR(15) NULL DEFAULT NULL,
  `Lecturer` INT NOT NULL,
  `Room_no` INT NULL,
  PRIMARY KEY (`Course_id`, `Class_no`),
  INDEX `idx_class_course` (`Course_id`),
  INDEX `fk_class_teacher` (`Lecturer`),
  INDEX `fk_class_room` (`Room_no`),
  CONSTRAINT `fk_class_course`
    FOREIGN KEY (`Course_id`)
    REFERENCES `lsw`.`course` (`Course_id`),
  CONSTRAINT `fk_class_room`
    FOREIGN KEY (`Room_no`)
    REFERENCES `lsw`.`room` (`Room_id`),
  CONSTRAINT `fk_class_teacher`
    FOREIGN KEY (`Lecturer`)
    REFERENCES `lsw`.`teacher` (`User_id`)
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;



-- -----------------------------------------------------
-- Table `lsw`.`attend`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`attend` (
  `Stu_id` INT NOT NULL,
  `Course_id` INT NOT NULL,
  `Class_no` INT NOT NULL,
  `Present` INT NULL DEFAULT '0',
  `Absent` INT NULL DEFAULT '0',
  PRIMARY KEY (`Stu_id`, `Course_id`, `Class_no`),

  -- Indexes
  INDEX `idx_attend_student` (`Stu_id`),
  INDEX `idx_attend_class` (`Course_id`, `Class_no`),

  -- Foreign keys
  CONSTRAINT `fk_attend_class`
    FOREIGN KEY (`Course_id`, `Class_no`)
    REFERENCES `lsw`.`class` (`Course_id`, `Class_no`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

  CONSTRAINT `fk_attend_student`
    FOREIGN KEY (`Stu_id`)
    REFERENCES `lsw`.`student` (`User_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- -----------------------------------------------------
-- Table `lsw`.`belong_to`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`belong_to` (
  `Resource_id` INT NOT NULL,
  `Course_id`  INT NOT NULL,
  `Class_no`   INT NOT NULL,

  PRIMARY KEY (`Resource_id`, `Course_id`, `Class_no`),

  -- Indexes
  INDEX `idx_belong_class` (`Course_id`, `Class_no`),
  INDEX `idx_belong_resource` (`Resource_id`),

  -- FK: belong_to → class (weak entity PK = (Course_id, Class_no))
  CONSTRAINT `fk_belong_class`
    FOREIGN KEY (`Course_id`, `Class_no`)
    REFERENCES `lsw`.`class` (`Course_id`, `Class_no`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

  -- FK: belong_to → resource
  CONSTRAINT `fk_belong_resource`
    FOREIGN KEY (`Resource_id`)
    REFERENCES `lsw`.`resource` (`Resource_id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE
)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;



-- -----------------------------------------------------
-- Table `lsw`.`material`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`material` (
  `Mat_id` INT NOT NULL,
  `Author` VARCHAR(100) NULL DEFAULT NULL,
  `File_type` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`Mat_id`),
  CONSTRAINT `fk_material_resource`
    FOREIGN KEY (`Mat_id`)
    REFERENCES `lsw`.`resource` (`Resource_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`modify`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`modify` (
  `Course_id` INT NOT NULL,
  `Admin_id` INT NOT NULL,
  PRIMARY KEY (`Course_id`, `Admin_id`),
  INDEX `fk_modify_admin` (`Admin_id` ASC) VISIBLE,
  CONSTRAINT `fk_modify_admin`
    FOREIGN KEY (`Admin_id`)
    REFERENCES `lsw`.`school_admin` (`User_id`),
  CONSTRAINT `fk_modify_course`
    FOREIGN KEY (`Course_id`)
    REFERENCES `lsw`.`course` (`Course_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`phone_number`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`phone_number` (
  `User_id` INT NOT NULL,
  `Phone` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`User_id`, `Phone`),
  CONSTRAINT `fk_phone_user`
    FOREIGN KEY (`User_id`)
    REFERENCES `lsw`.`user` (`User_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`prerequisite`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`prerequisite` (
  `Prerequisite_id` INT NOT NULL,
  `Course_id` INT NOT NULL,
  PRIMARY KEY (`Prerequisite_id`, `Course_id`),
  INDEX `fk_prereq_course` (`Course_id` ASC) VISIBLE,
  CONSTRAINT `fk_prereq_course`
    FOREIGN KEY (`Course_id`)
    REFERENCES `lsw`.`course` (`Course_id`),
  CONSTRAINT `fk_prereq_required`
    FOREIGN KEY (`Prerequisite_id`)
    REFERENCES `lsw`.`course` (`Course_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `lsw`.`tutor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `lsw`.`tutor` (
  `Stu_id` INT NOT NULL,
  `Tutor_id` INT NOT NULL,
  PRIMARY KEY (`Stu_id`, `Tutor_id`),
  INDEX `fk_tutor_teacher_idx` (`Tutor_id` ASC) VISIBLE,
  CONSTRAINT `fk_tutor_student`
    FOREIGN KEY (`Stu_id`)
    REFERENCES `lsw`.`student` (`User_id`),
  CONSTRAINT `fk_tutor_teacher`
    FOREIGN KEY (`Tutor_id`)
    REFERENCES `lsw`.`student` (`User_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

DELIMITER $$

DROP TRIGGER IF EXISTS trg_assign_to_before_insert $$
CREATE TRIGGER trg_assign_to_before_insert
BEFORE INSERT ON assign_to
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM belong_to b
        JOIN attend a
          ON a.Course_id = b.Course_id
         AND a.Class_no  = b.Class_no
         AND a.Stu_id    = NEW.Stu_id
        WHERE b.Resource_id = NEW.Assignment_id
    ) THEN 
    SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Hello';

    END IF;
END$$


DROP TRIGGER IF EXISTS trg_assign_to_before_update $$
CREATE TRIGGER trg_assign_to_before_update
BEFORE UPDATE ON assign_to
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM belong_to b
        JOIN attend a
          ON a.Course_id = b.Course_id
         AND a.Class_no  = b.Class_no
         AND a.Stu_id    = NEW.Stu_id
        WHERE b.Resource_id = NEW.Assignment_id
    ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Hello';
    END IF;
END$$

DELIMITER ;



SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
