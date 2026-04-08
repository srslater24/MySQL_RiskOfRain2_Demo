-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema ror2_survivors
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema ror2_survivors
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `ror2_survivors` DEFAULT CHARACTER SET utf8 ;
USE `ror2_survivors` ;

-- -----------------------------------------------------
-- Table `ror2_survivors`.`survivor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ror2_survivors`.`survivor` (
  `survivor_id` INT NOT NULL,
  `survivor_name` VARCHAR(20) NOT NULL,
  `survivor_desc` VARCHAR(150) NOT NULL,
  PRIMARY KEY (`survivor_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ror2_survivors`.`ability`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ror2_survivors`.`ability` (
  `ability_id` INT NOT NULL,
  `ability_name` VARCHAR(20) NOT NULL,
  `ability_desc` VARCHAR(150) NOT NULL,
  `ability_slot` INT NOT NULL,
  `ability_proc_coefficient` FLOAT NULL,
  `ability_cooldown` FLOAT NULL,
  `survivor_id` INT NOT NULL,
  PRIMARY KEY (`ability_id`),
  INDEX `fk_ability_survivor_idx` (`survivor_id` ASC) VISIBLE,
  CONSTRAINT `fk_ability_survivor`
    FOREIGN KEY (`survivor_id`)
    REFERENCES `ror2_survivors`.`survivor` (`survivor_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
