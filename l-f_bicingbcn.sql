drop SCHEMA IF EXISTS `L-F_BicingBCN`;
CREATE SCHEMA IF NOT EXISTS `L-F_BicingBCN`;
USE `L-F_BicingBCN`;

-- -----------------------------------------------------
-- Table `BICICLETA`
-- -----------------------------------------------------
CREATE TABLE `BICICLETA` (
  `Matricula` INT NOT NULL AUTO_INCREMENT,
  `Electrica` TINYINT NOT NULL,
  `FechaCompra` DATE NOT NULL,
  `FechaRevision` DATE NULL,
  `Mantenimiento` TINYINT NULL,
  `EnTransporte` TINYINT NULL,
  PRIMARY KEY (`Matricula`))
ENGINE = InnoDB;


 -- FOREIGN KEY (salesman_id) REFERENCES employees(employee_id) ON DELETE CASCADE
-- -----------------------------------------------------
-- Table `APARCAMIENTO`
-- -----------------------------------------------------
CREATE TABLE `APARCAMIENTO` (
  `idAparcamineto` INT NOT NULL AUTO_INCREMENT,
  `Direccion` VARCHAR(100) NOT NULL,
  `PlazasMecanicas` INT NOT NULL,
  `PlazasElectricas` INT NOT NULL,
  `OcupadasElectricas` INT NOT NULL,
  `OcupadasMecanicas` INT NOT NULL,
  PRIMARY KEY (`idAparcamineto`))
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`TALLER`
-- -----------------------------------------------------
CREATE TABLE `TALLER` (
  `idTaller` INT NOT NULL AUTO_INCREMENT,
  `Direccion` VARCHAR(100) NOT NULL,
  `Capacidad` INT NOT NULL,
  `Revision` INT NOT NULL,
  PRIMARY KEY (`idTaller`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`REVISION`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `REVISION` (
  `idRevision` INT NOT NULL AUTO_INCREMENT,
  `BICICLETA_Matricula` INT NOT NULL,
  `TALLER_idTaller` INT NOT NULL,
  `FechaEntrada` datetime NOT NULL,
  `FechaSalida` datetime NOT NULL,
  PRIMARY KEY (`idRevision`),
  FOREIGN KEY (BICICLETA_Matricula) REFERENCES BICICLETA(Matricula) ON DELETE CASCADE)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`TRANSPORTE_TECNICO`
-- -----------------------------------------------------
CREATE TABLE `TRANSPORTE_TECNICO` (
  `idTransporte` INT NOT NULL AUTO_INCREMENT,
  `Matrricula` VARCHAR(12) NOT NULL,
  `Capacidad` INT NOT NULL,
  `ubicacionActual` VARCHAR(100) NOT NULL,
  `Ocupadas` INT NULL,
  PRIMARY KEY (`idTransporte`))
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`BICICLETAS_APARCADAS`
-- -----------------------------------------------------
CREATE TABLE `BICICLETAS_APARCADAS` (
  `BICICLETA_Matricula` INT NOT NULL,
  `APARCAMIENTO_idAparcamineto` INT NOT NULL,
  PRIMARY KEY (`BICICLETA_Matricula`, `APARCAMIENTO_idAparcamineto`),
FOREIGN KEY (BICICLETA_Matricula) REFERENCES BICICLETA(Matricula) ON DELETE CASCADE,
FOREIGN KEY (APARCAMIENTO_idAparcamineto) REFERENCES APARCAMIENTO(idAparcamineto) ON DELETE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`USUARIO`
-- -----------------------------------------------------
CREATE TABLE `USUARIO` (
  `idUsuario` INT NOT NULL AUTO_INCREMENT,
  `Nombre` VARCHAR(45) NOT NULL,
  `apellidoPrimero` VARCHAR(45) NOT NULL,
  `apellidoSegundo` VARCHAR(45) NULL,
  `TipoDocumento` CHAR(3) NOT NULL,
  `Documento` VARCHAR(15) NOT NULL,
  `eMail` VARCHAR(255) NOT NULL,
  `Telefono` VARCHAR(15) NOT NULL,
  `Password` VARCHAR(10) NOT NULL,
  `FechaNacimiento` DATE NOT NULL,
  `TarjetaBancaria` VARCHAR(20) NOT NULL,
  `FechaCaducidad` DATE NOT NULL,
  `cvv` CHAR(3),
  PRIMARY KEY (`idUsuario`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`TARIFA`
-- -----------------------------------------------------
CREATE TABLE `TARIFA` (
  `idTarifa` INT NOT NULL AUTO_INCREMENT,
  `Nombre` VARCHAR(45) NOT NULL,
  `PrecioAnual` FLOAT NOT NULL,
  `PrecioMecanica30Minutos` FLOAT NULL,
  `PrecioElectrica30Minutos` FLOAT NULL,
  `PrecioMecanica2Horas` FLOAT NULL,
  `PrecioElectrica2Horas` FLOAT NULL,
  `PrecioMecanicaMas2Horas` FLOAT NULL,
  `PrecioElectricaMas2Horas` FLOAT NULL,
  PRIMARY KEY (`idTarifa`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`FACTURA`
-- -----------------------------------------------------
CREATE TABLE `FACTURA` (
  `numeroFactura` INT NOT NULL AUTO_INCREMENT,
  `FechaInicio` datetime NOT NULL,
  `FechaFinal` datetime NOT NULL,
  `horasTotal` time NOT NULL,
  `Importe` FLOAT NOT NULL,
  `TARIFA_idTarifa` INT NOT NULL,
  `USUARIO_idUsuario` INT NOT NULL,
  `BICICLETA_Matricula` INT NOT NULL,
   `idAparcaminetoInicial` INT NOT NULL,
  `idAparcaminetoFinal` INT NOT NULL,
   PRIMARY KEY (`numeroFactura`),
  FOREIGN KEY (`BICICLETA_Matricula`) REFERENCES `BICICLETA`(`Matricula`) ON DELETE CASCADE,
  FOREIGN KEY (`USUARIO_idUsuario`) REFERENCES `USUARIO`(`idUsuario`) ON DELETE CASCADE,
  FOREIGN KEY (`TARIFA_idTarifa`) REFERENCES `TARIFA`(`idTarifa`) ON DELETE CASCADE,
  FOREIGN KEY (`idAparcaminetoFinal`) REFERENCES `APARCAMIENTO`(`idAparcamineto`) ON DELETE CASCADE,
  FOREIGN KEY (`idAparcaminetoInicial`) REFERENCES `APARCAMIENTO`(`idAparcamineto`) ON DELETE CASCADE
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `mydb`.`CONTRATOS`
-- -----------------------------------------------------
CREATE TABLE `CONTRATOS` (
  `idContrato` INT NOT NULL AUTO_INCREMENT,
  `USUARIO_idUsuario` INT NOT NULL,
  `TARIFA_idTarifa` INT NOT NULL,
  `FechaInicio` DATE NOT NULL,
  `FechaFinal` DATE NOT NULL,
  PRIMARY KEY (`idContrato`),
  FOREIGN KEY (USUARIO_idUsuario) REFERENCES USUARIO(idUsuario) ON DELETE CASCADE,
  FOREIGN KEY (`TARIFA_idTarifa`) REFERENCES `TARIFA`(`idTarifa`) ON DELETE CASCADE)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `mydb`.`LOGISTICA`
-- -----------------------------------------------------
CREATE TABLE`LOGISTICA` (
  `TRANSPORTE_TECNICO_idTransporte` INT NOT NULL,
  `APARCAMIENTO_idAparcamineto` INT NOT NULL,
  `BICICLETA_Matricula` INT NOT NULL,
  `idTaller` INT NULL,
  PRIMARY KEY (`TRANSPORTE_TECNICO_idTransporte`, `APARCAMIENTO_idAparcamineto`, `BICICLETA_Matricula`),
  FOREIGN KEY (BICICLETA_Matricula) REFERENCES BICICLETA(Matricula) ON DELETE CASCADE,
  FOREIGN KEY (APARCAMIENTO_idAparcamineto) REFERENCES APARCAMIENTO(idAparcamineto) ON DELETE CASCADE,
  FOREIGN KEY (TRANSPORTE_TECNICO_idTransporte) REFERENCES TRANSPORTE_TECNICO(idTransporte) ON DELETE CASCADE
  )
ENGINE = InnoDB;



INSERT INTO `BICICLETA` (`Matricula`, `Electrica`, `FechaCompra`, `FechaRevision`, `Mantenimiento`, `EnTransporte`) VALUES (DEFAULT, false, '2024-01-01', '2024-12-31', false, true);
INSERT INTO `BICICLETA` (`Matricula`, `Electrica`, `FechaCompra`, `FechaRevision`, `Mantenimiento`, `EnTransporte`) VALUES (DEFAULT, false, '2024-01-01', '2024-12-31', false, false);
INSERT INTO `BICICLETA` (`Matricula`, `Electrica`, `FechaCompra`, `FechaRevision`, `Mantenimiento`, `EnTransporte`) VALUES (DEFAULT, true, '2024-12-31', '2024-10-22', true, false);
INSERT INTO `BICICLETA` (`Matricula`, `Electrica`, `FechaCompra`, `FechaRevision`, `Mantenimiento`, `EnTransporte`) VALUES (DEFAULT, true, '2024-12-31', '2025-12-31', false, false);


INSERT INTO `APARCAMIENTO` (`idAparcamineto`, `Direccion`, `PlazasMecanicas`, `PlazasElectricas`, `OcupadasElectricas`, `OcupadasMecanicas`) VALUES (DEFAULT, 'Direccion_1', 10, 10, 5, 5);
INSERT INTO `APARCAMIENTO` (`idAparcamineto`, `Direccion`, `PlazasMecanicas`, `PlazasElectricas`, `OcupadasElectricas`, `OcupadasMecanicas`) VALUES (DEFAULT, 'Direccion_2', 15, 15, 10, 10);


INSERT INTO `TALLER` (`idTaller`, `Direccion`, `Capacidad`, `Revision`) VALUES (DEFAULT, 'Direccion_1', 10, 5);
INSERT INTO `TALLER` (`idTaller`, `Direccion`, `Capacidad`, `Revision`) VALUES (DEFAULT, 'Direccion_2', 10, 2);


INSERT INTO `REVISION` (`idRevision`, `BICICLETA_Matricula`, `TALLER_idTaller`, `FechaEntrada`, `FechaSalida`) VALUES (DEFAULT, 3, 1, '2025-11-01', '2025-11-10');


INSERT INTO `TRANSPORTE_TECNICO` (`idTransporte`, `Matrricula`, `Capacidad`, `Ocupadas`) VALUES (DEFAULT, 'E123456', 10, 5);


INSERT INTO `USUARIO` (`idUsuario`, `Nombre`, `apellidoPrimero`, `apellidoSegundo`, `TipoDocumento`, `Documento`, `eMail`, `Telefono`, `Password`, `FechaNacimiento`, `TarjetaBancaria`, `FechaCaducidad`, `cvv`) VALUES (DEFAULT, 'Nombre_1', 'Apellido_Primero_1', 'Apellido_Segundo_1', 'DNI', 'V123456789E', 'email1@gmail.com', '600000001', 'Pass_1', '01/01/2000', '123456789', '01/01/2026', 001);
INSERT INTO `USUARIO` (`idUsuario`, `Nombre`, `apellidoPrimero`, `apellidoSegundo`, `TipoDocumento`, `Documento`, `eMail`, `Telefono`, `Password`, `FechaNacimiento`, `TarjetaBancaria`, `FechaCaducidad`, `cvv`) VALUES (DEFAULT, 'Nombre_2', 'Apellido_Primero_2', NULL, 'NIE', 'Y123456789A', 'email2@gmail.com', '600000002', 'Pass_2', '01/02/2000', '987654321', '01/01/2026', 002);
INSERT INTO `USUARIO` (`idUsuario`, `Nombre`, `apellidoPrimero`, `apellidoSegundo`, `TipoDocumento`, `Documento`, `eMail`, `Telefono`, `Password`, `FechaNacimiento`, `TarjetaBancaria`, `FechaCaducidad`, `cvv`) VALUES (DEFAULT, 'Nombre_3', 'Apellido_Primero_3', NULL, 'PAS', 'AA123456789', 'email3@gmail.com', '600000003', 'Pass_3', '01/02/2000', '123789456', '01/01/2026', 003);


INSERT INTO `TARIFA` (`idTarifa`, `Nombre`, `PrecioAnual`, `PrecioMecanica30Minutos`, `PrecioElectrica30Minutos`, `PrecioMecanica2Horas`, `PrecioElectrica2Horas`, `PrecioMecanicaMas2Horas`, `PrecioElectricaMas2Horas`) VALUES (DEFAULT, 'tarifa_1', 50, 10, 20, 15, 30, 40, 60);

INSERT INTO `factura`(`numeroFactura`, `FechaInicio`, `FechaFinal`, `horasTotal`, `Importe`, `TARIFA_idTarifa`, `USUARIO_idUsuario`, `BICICLETA_Matricula`,`idAparcaminetoInicial`, `idAparcaminetoFinal`) VALUES (DEFAULT,'2025-10-06 09:00:00','2025-10-06 10:30:00','1:30:00','15','1','1','1','1','2');
INSERT INTO `factura`(`numeroFactura`, `FechaInicio`, `FechaFinal`, `horasTotal`, `Importe`, `TARIFA_idTarifa`, `USUARIO_idUsuario`, `BICICLETA_Matricula`,`idAparcaminetoInicial`, `idAparcaminetoFinal`) VALUES (DEFAULT,'2025-10-06 19:00:00','2025-10-06 19:25:00','00:25:00','10','1','2','2','2','1');
INSERT INTO `factura`(`numeroFactura`, `FechaInicio`, `FechaFinal`, `horasTotal`, `Importe`, `TARIFA_idTarifa`, `USUARIO_idUsuario`, `BICICLETA_Matricula`,`idAparcaminetoInicial`, `idAparcaminetoFinal`) VALUES (DEFAULT,'2025-10-11 09:00:00','2025-10-11 12:30:00','03:30:00','60','1','3','3','1','2');
INSERT INTO `factura`(`numeroFactura`, `FechaInicio`, `FechaFinal`, `horasTotal`, `Importe`, `TARIFA_idTarifa`, `USUARIO_idUsuario`, `BICICLETA_Matricula`,`idAparcaminetoInicial`, `idAparcaminetoFinal`) VALUES (DEFAULT,'2025-10-12 09:00:00','2025-10-12 10:30:00','1:30:00','30','1','1','4','1','2');
INSERT INTO `factura`(`numeroFactura`, `FechaInicio`, `FechaFinal`, `horasTotal`, `Importe`, `TARIFA_idTarifa`, `USUARIO_idUsuario`, `BICICLETA_Matricula`,`idAparcaminetoInicial`, `idAparcaminetoFinal`) VALUES (DEFAULT,'2025-10-13 09:00:00','2025-10-13 10:30:00','1:30:00','30','1','2','2','1','2');
INSERT INTO `factura`(`numeroFactura`, `FechaInicio`, `FechaFinal`, `horasTotal`, `Importe`, `TARIFA_idTarifa`, `USUARIO_idUsuario`, `BICICLETA_Matricula`,`idAparcaminetoInicial`, `idAparcaminetoFinal`) VALUES (DEFAULT,'2025-10-14 09:00:00','2025-10-14 10:30:00','1:30:00','30','1','3','3','2','1');


INSERT INTO `CONTRATOS` (`idContrato`, `USUARIO_idUsuario`, `TARIFA_idTarifa`, `FechaInicio`, `FechaFinal`) VALUES (DEFAULT, 1, 1, '2025-01-01', '2025-12-31');
INSERT INTO `CONTRATOS` (`idContrato`, `USUARIO_idUsuario`, `TARIFA_idTarifa`, `FechaInicio`, `FechaFinal`) VALUES (DEFAULT, 2, 1, '2025-01-01', '2025-12-31');
INSERT INTO `CONTRATOS` (`idContrato`, `USUARIO_idUsuario`, `TARIFA_idTarifa`, `FechaInicio`, `FechaFinal`) VALUES (DEFAULT, 3, 1, '2025-01-01', '2025-12-31');


INSERT INTO `LOGISTICA` (`TRANSPORTE_TECNICO_idTransporte`, `APARCAMIENTO_idAparcamineto`, `BICICLETA_Matricula`, `idTaller`) VALUES (1, 1, 1, 1);