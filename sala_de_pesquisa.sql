-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema sala_de_pesquisa
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema sala_de_pesquisa
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `sala_de_pesquisa` DEFAULT CHARACTER SET utf8 ;
USE `sala_de_pesquisa` ;

-- -----------------------------------------------------
-- Table `sala_de_pesquisa`.`orientadores`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sala_de_pesquisa`.`orientadores` (
  `orientadoresID` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `email` VARCHAR(250) NOT NULL,
  `senha` VARCHAR(60) NOT NULL,
  PRIMARY KEY (`orientadoresID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `sala_de_pesquisa`.`salaDeAula`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sala_de_pesquisa`.`salaDeAula` (
  `salaDeAula` INT NOT NULL AUTO_INCREMENT,
  `turma` VARCHAR(250) NULL,
  `dataCriacao` DATE NULL,
  `areaTematica` VARCHAR(250) NULL,
  `orientadores_orientadoresID` INT NOT NULL,
  PRIMARY KEY (`salaDeAula`),
  INDEX `fk_salaDeAula_orientadores_idx` (`orientadores_orientadoresID` ASC) ,
  CONSTRAINT `fk_salaDeAula_orientadores`
    FOREIGN KEY (`orientadores_orientadoresID`)
    REFERENCES `sala_de_pesquisa`.`orientadores` (`orientadoresID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `sala_de_pesquisa`.`alunos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sala_de_pesquisa`.`alunos` (
  `alunosID` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `email` VARCHAR(250) NOT NULL,
  `senha` VARCHAR(60) NOT NULL,
  PRIMARY KEY (`alunosID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `sala_de_pesquisa`.`projetos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sala_de_pesquisa`.`projetos` (
  `projetosID` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(250) NULL,
  `descricao` VARCHAR(250) NULL,
  `dataInicio` DATE NULL,
  `dataFim` DATE NULL,
  `status` VARCHAR(60) NULL,
  `arquivo` VARCHAR(250) NULL,
  `salaDeAula_salaDeAula` INT NOT NULL,
  `alunos_alunosID` INT NOT NULL,
  PRIMARY KEY (`projetosID`),
  INDEX `fk_projetos_salaDeAula1_idx` (`salaDeAula_salaDeAula` ASC) ,
  INDEX `fk_projetos_alunos1_idx` (`alunos_alunosID` ASC) ,
  CONSTRAINT `fk_projetos_salaDeAula1`
    FOREIGN KEY (`salaDeAula_salaDeAula`)
    REFERENCES `sala_de_pesquisa`.`salaDeAula` (`salaDeAula`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_projetos_alunos1`
    FOREIGN KEY (`alunos_alunosID`)
    REFERENCES `sala_de_pesquisa`.`alunos` (`alunosID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `sala_de_pesquisa`.`feedback`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `sala_de_pesquisa`.`feedback` (
  `feedbackID` INT NOT NULL AUTO_INCREMENT,
  `descricao` VARCHAR(250) NULL,
  `nota` FLOAT NULL,
  `orientadores_orientadoresID` INT NOT NULL,
  `projetos_projetosID` INT NOT NULL,
  PRIMARY KEY (`feedbackID`, `projetos_projetosID`),
  INDEX `fk_feedback_orientadores1_idx` (`orientadores_orientadoresID` ASC) ,
  INDEX `fk_feedback_projetos1_idx` (`projetos_projetosID` ASC) ,
  CONSTRAINT `fk_feedback_orientadores1`
    FOREIGN KEY (`orientadores_orientadoresID`)
    REFERENCES `sala_de_pesquisa`.`orientadores` (`orientadoresID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_feedback_projetos1`
    FOREIGN KEY (`projetos_projetosID`)
    REFERENCES `sala_de_pesquisa`.`projetos` (`projetosID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
