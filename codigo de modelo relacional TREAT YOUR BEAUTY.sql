-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema TREAT_YOUR_BEAUTY
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema TREAT_YOUR_BEAUTY
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `TREAT_YOUR_BEAUTY` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
USE `TREAT_YOUR_BEAUTY` ;

-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CLIENTES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CLIENTES` (
  `id_cliente` INT NOT NULL AUTO_INCREMENT,
  `documento` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `apellido` VARCHAR(45) NOT NULL,
  `correo` VARCHAR(100) NOT NULL,
  `telefono` BIGINT(13) NOT NULL,
  `direccion` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE INDEX `documento_UNIQUE` (`documento` ASC) VISIBLE,
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE,
  UNIQUE INDEX `telefono_UNIQUE` (`telefono` ASC) VISIBLE,
  UNIQUE INDEX `direccion_UNIQUE` (`direccion` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CATEGORIAS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CATEGORIAS` (
  `id_categoria` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_categoria`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`PROFESIONALES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`PROFESIONALES` (
  `id_profesional` INT NOT NULL AUTO_INCREMENT,
  `documento` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `apellido` VARCHAR(45) NOT NULL,
  `correo` VARCHAR(100) NOT NULL,
  `telefono` BIGINT(13) NOT NULL,
  PRIMARY KEY (`id_profesional`),
  UNIQUE INDEX `documento_UNIQUE` (`documento` ASC) VISIBLE,
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE,
  UNIQUE INDEX `telefono_UNIQUE` (`telefono` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`SERVICIOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`SERVICIOS` (
  `id_servicio` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `descripcion` TEXT NULL,
  `CATEGORIAS_id_categoria` INT NOT NULL,
  `PROFESIONALES_id_profesional` INT NOT NULL,
  PRIMARY KEY (`id_servicio`),
  INDEX `fk_SERVICIOS_CATEGORIAS1_idx` (`CATEGORIAS_id_categoria` ASC) VISIBLE,
  INDEX `fk_SERVICIOS_PROFESIONALES1_idx` (`PROFESIONALES_id_profesional` ASC) VISIBLE,
  CONSTRAINT `fk_SERVICIOS_CATEGORIAS1`
    FOREIGN KEY (`CATEGORIAS_id_categoria`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`CATEGORIAS` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_SERVICIOS_PROFESIONALES1`
    FOREIGN KEY (`PROFESIONALES_id_profesional`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`PROFESIONALES` (`id_profesional`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`ESPECIALIDADES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`ESPECIALIDADES` (
  `id_especialidad` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(45) NOT NULL,
  `descripcion` TEXT NULL,
  PRIMARY KEY (`id_especialidad`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CALIFICACIONES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CALIFICACIONES` (
  `id_calificacion` INT NOT NULL AUTO_INCREMENT,
  `puntaje` DECIMAL NOT NULL,
  `fecha` DATE NOT NULL,
  `comentario` VARCHAR(100) NULL,
  PRIMARY KEY (`id_calificacion`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`ESTABLECIMIENTOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`ESTABLECIMIENTOS` (
  `id_establecimiento` INT NOT NULL AUTO_INCREMENT,
  `NIT` INT NOT NULL,
  `nombre_comercial` VARCHAR(90) NOT NULL,
  `direccion` VARCHAR(45) NOT NULL,
  `telefono` BIGINT(13) NOT NULL,
  PRIMARY KEY (`id_establecimiento`),
  UNIQUE INDEX `NIT_UNIQUE` (`NIT` ASC) VISIBLE,
  UNIQUE INDEX `direccion_UNIQUE` (`direccion` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`DOMICILIOS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`DOMICILIOS` (
  `id_domicilio` INT NOT NULL AUTO_INCREMENT,
  `direccion` VARCHAR(45) NOT NULL,
  `barrio` VARCHAR(45) NOT NULL,
  `ciudad` VARCHAR(45) NOT NULL,
  `referencias` TEXT NOT NULL,
  PRIMARY KEY (`id_domicilio`),
  UNIQUE INDEX `direccion_UNIQUE` (`direccion` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CITAS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CITAS` (
  `id_cita` INT NOT NULL AUTO_INCREMENT,
  `fecha` DATE NOT NULL,
  `hora` TIME NOT NULL,
  `ubicacion` VARCHAR(45) NOT NULL,
  `estado` ENUM('DISPONIBLE', 'NODISPONIBLE') NOT NULL,
  `PROFESIONALES_id_profesional` INT NOT NULL,
  `ESTABLECIMIENTOS_id_establecimiento` INT NOT NULL,
  `DOMICILIOS_id_domicilio` INT NOT NULL,
  PRIMARY KEY (`id_cita`),
  INDEX `fk_CITAS_PROFESIONALES1_idx` (`PROFESIONALES_id_profesional` ASC) VISIBLE,
  INDEX `fk_CITAS_ESTABLECIMIENTOS1_idx` (`ESTABLECIMIENTOS_id_establecimiento` ASC) VISIBLE,
  INDEX `fk_CITAS_DOMICILIOS1_idx` (`DOMICILIOS_id_domicilio` ASC) VISIBLE,
  CONSTRAINT `fk_CITAS_PROFESIONALES1`
    FOREIGN KEY (`PROFESIONALES_id_profesional`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`PROFESIONALES` (`id_profesional`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CITAS_ESTABLECIMIENTOS1`
    FOREIGN KEY (`ESTABLECIMIENTOS_id_establecimiento`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`ESTABLECIMIENTOS` (`id_establecimiento`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CITAS_DOMICILIOS1`
    FOREIGN KEY (`DOMICILIOS_id_domicilio`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`DOMICILIOS` (`id_domicilio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CLIENTE_has_CATEGORIA`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CLIENTE_has_CATEGORIA` (
  `CLIENTES_id_cliente` INT NOT NULL,
  `CATEGORIA_id_categoria` INT NOT NULL,
  PRIMARY KEY (`CLIENTES_id_cliente`, `CATEGORIA_id_categoria`),
  INDEX `fk_CLIENTE_has_CATEGORIA_CATEGORIA1_idx` (`CATEGORIA_id_categoria` ASC) VISIBLE,
  INDEX `fk_CLIENTE_has_CATEGORIA_CLIENTE_idx` (`CLIENTES_id_cliente` ASC) VISIBLE,
  CONSTRAINT `fk_CLIENTE_has_CATEGORIA_CLIENTE`
    FOREIGN KEY (`CLIENTES_id_cliente`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`CLIENTES` (`id_cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CLIENTE_has_CATEGORIA_CATEGORIA1`
    FOREIGN KEY (`CATEGORIA_id_categoria`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`CATEGORIAS` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`ESPECIALIDAD_has_PROFESIONAL`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`ESPECIALIDAD_has_PROFESIONAL` (
  `ESPECIALIDAD_id_especialidad` INT NOT NULL,
  `PROFESIONAL_id_profesional` INT NOT NULL,
  PRIMARY KEY (`ESPECIALIDAD_id_especialidad`, `PROFESIONAL_id_profesional`),
  INDEX `fk_ESPECIALIDAD_has_PROFESIONAL_PROFESIONAL1_idx` (`PROFESIONAL_id_profesional` ASC) VISIBLE,
  INDEX `fk_ESPECIALIDAD_has_PROFESIONAL_ESPECIALIDAD1_idx` (`ESPECIALIDAD_id_especialidad` ASC) VISIBLE,
  CONSTRAINT `fk_ESPECIALIDAD_has_PROFESIONAL_ESPECIALIDAD1`
    FOREIGN KEY (`ESPECIALIDAD_id_especialidad`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`ESPECIALIDADES` (`id_especialidad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ESPECIALIDAD_has_PROFESIONAL_PROFESIONAL1`
    FOREIGN KEY (`PROFESIONAL_id_profesional`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`PROFESIONALES` (`id_profesional`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CALIFICACION_has_PROFESIONAL`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CALIFICACION_has_PROFESIONAL` (
  `CALIFICACION_id_calificacion` INT NOT NULL,
  `PROFESIONAL_id_profesional` INT NOT NULL,
  PRIMARY KEY (`CALIFICACION_id_calificacion`, `PROFESIONAL_id_profesional`),
  INDEX `fk_CALIFICACION_has_PROFESIONAL_PROFESIONAL1_idx` (`PROFESIONAL_id_profesional` ASC) VISIBLE,
  INDEX `fk_CALIFICACION_has_PROFESIONAL_CALIFICACION1_idx` (`CALIFICACION_id_calificacion` ASC) VISIBLE,
  CONSTRAINT `fk_CALIFICACION_has_PROFESIONAL_CALIFICACION1`
    FOREIGN KEY (`CALIFICACION_id_calificacion`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`CALIFICACIONES` (`id_calificacion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CALIFICACION_has_PROFESIONAL_PROFESIONAL1`
    FOREIGN KEY (`PROFESIONAL_id_profesional`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`PROFESIONALES` (`id_profesional`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CLIENTES_has_CATEGORIAS`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CLIENTES_has_CATEGORIAS` (
  `CLIENTES_id_cliente` INT NOT NULL,
  `CATEGORIAS_id_categoria` INT NOT NULL,
  PRIMARY KEY (`CLIENTES_id_cliente`, `CATEGORIAS_id_categoria`),
  INDEX `fk_CLIENTES_has_CATEGORIAS_CATEGORIAS1_idx` (`CATEGORIAS_id_categoria` ASC) VISIBLE,
  INDEX `fk_CLIENTES_has_CATEGORIAS_CLIENTES1_idx` (`CLIENTES_id_cliente` ASC) VISIBLE,
  CONSTRAINT `fk_CLIENTES_has_CATEGORIAS_CLIENTES1`
    FOREIGN KEY (`CLIENTES_id_cliente`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`CLIENTES` (`id_cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CLIENTES_has_CATEGORIAS_CATEGORIAS1`
    FOREIGN KEY (`CATEGORIAS_id_categoria`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`CATEGORIAS` (`id_categoria`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`ESPECIALIDADES_has_PROFESIONALES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`ESPECIALIDADES_has_PROFESIONALES` (
  `ESPECIALIDADES_id_especialidad` INT NOT NULL,
  `PROFESIONALES_id_profesional` INT NOT NULL,
  PRIMARY KEY (`ESPECIALIDADES_id_especialidad`, `PROFESIONALES_id_profesional`),
  INDEX `fk_ESPECIALIDADES_has_PROFESIONALES_PROFESIONALES1_idx` (`PROFESIONALES_id_profesional` ASC) VISIBLE,
  INDEX `fk_ESPECIALIDADES_has_PROFESIONALES_ESPECIALIDADES1_idx` (`ESPECIALIDADES_id_especialidad` ASC) VISIBLE,
  CONSTRAINT `fk_ESPECIALIDADES_has_PROFESIONALES_ESPECIALIDADES1`
    FOREIGN KEY (`ESPECIALIDADES_id_especialidad`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`ESPECIALIDADES` (`id_especialidad`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_ESPECIALIDADES_has_PROFESIONALES_PROFESIONALES1`
    FOREIGN KEY (`PROFESIONALES_id_profesional`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`PROFESIONALES` (`id_profesional`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `TREAT_YOUR_BEAUTY`.`CALIFICACIONES_has_PROFESIONALES`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `TREAT_YOUR_BEAUTY`.`CALIFICACIONES_has_PROFESIONALES` (
  `CALIFICACIONES_id_calificacion` INT NOT NULL,
  `PROFESIONALES_id_profesional` INT NOT NULL,
  PRIMARY KEY (`CALIFICACIONES_id_calificacion`, `PROFESIONALES_id_profesional`),
  INDEX `fk_CALIFICACIONES_has_PROFESIONALES_PROFESIONALES1_idx` (`PROFESIONALES_id_profesional` ASC) VISIBLE,
  INDEX `fk_CALIFICACIONES_has_PROFESIONALES_CALIFICACIONES1_idx` (`CALIFICACIONES_id_calificacion` ASC) VISIBLE,
  CONSTRAINT `fk_CALIFICACIONES_has_PROFESIONALES_CALIFICACIONES1`
    FOREIGN KEY (`CALIFICACIONES_id_calificacion`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`CALIFICACIONES` (`id_calificacion`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CALIFICACIONES_has_PROFESIONALES_PROFESIONALES1`
    FOREIGN KEY (`PROFESIONALES_id_profesional`)
    REFERENCES `TREAT_YOUR_BEAUTY`.`PROFESIONALES` (`id_profesional`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
