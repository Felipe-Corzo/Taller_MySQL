-- Adminer 5.4.2 MySQL 8.0.45 dump

SET NAMES utf8;
SET time_zone = '+00:00';
SET foreign_key_checks = 0;
SET sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

SET NAMES utf8mb4;

DROP TABLE IF EXISTS `consulta`;
CREATE TABLE `consulta` (
  `id_consulta` int NOT NULL,
  `fecha_consulta` date NOT NULL,
  `motivo_consulta` varchar(200) DEFAULT NULL,
  `diagnostico` varchar(200) DEFAULT NULL,
  `cedula_medico` int NOT NULL,
  `cedula` int NOT NULL,
  PRIMARY KEY (`id_consulta`),
  KEY `fk_con_medico` (`cedula_medico`),
  KEY `fk_con_paciente` (`cedula`),
  CONSTRAINT `fk_con_medico` FOREIGN KEY (`cedula_medico`) REFERENCES `medico` (`cedula_medico`),
  CONSTRAINT `fk_con_paciente` FOREIGN KEY (`cedula`) REFERENCES `paciente` (`cedula`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO `consulta` (`id_consulta`, `fecha_consulta`, `motivo_consulta`, `diagnostico`, `cedula_medico`, `cedula`) VALUES
(1,	'2024-01-05',	'Dolor de cabeza persistente',	'Migraña tensional',	10003,	20001),
(2,	'2024-01-12',	'Fiebre alta y tos seca',	'Infección respiratoria aguda',	10001,	20002),
(3,	'2024-01-18',	'Dolor en el pecho al caminar',	'Angina estable',	10002,	20003),
(4,	'2024-02-03',	'Erupción cutánea en el brazo',	'Dermatitis de contacto',	10005,	20004),
(5,	'2024-02-14',	'Control prenatal rutinario',	'Embarazo de 20 semanas sin novedad',	10006,	20005),
(6,	'2024-02-20',	'Dolor articular en rodilla derecha',	'Osteoartritis leve',	10007,	20006),
(7,	'2024-03-01',	'Visión borrosa desde hace una semana',	'Miopía moderada',	10008,	20007),
(8,	'2024-03-10',	'Tristeza profunda y falta de sueño',	'Episodio depresivo mayor',	10010,	20008),
(9,	'2024-03-22',	'Aumento de glucosa en sangre',	'Diabetes mellitus tipo 2',	10011,	20009),
(10,	'2024-04-04',	'Dolor abdominal recurrente',	'Gastritis crónica',	10012,	20010),
(11,	'2024-04-15',	'Tos con flema de tres semanas',	'Bronquitis crónica',	10013,	20011),
(12,	'2024-04-28',	'Dificultad para orinar',	'Hiperplasia prostática benigna',	10014,	20012),
(13,	'2024-05-07',	'Dolor en articulaciones de manos',	'Artritis reumatoide temprana',	10015,	20013),
(14,	'2024-05-19',	'Fiebre y manchas rojas en el cuerpo',	'Dengue clásico',	10016,	20014),
(15,	'2024-06-02',	'Cansancio extremo y palidez',	'Anemia ferropénica',	10017,	20015),
(16,	'2024-06-11',	'Inflamación de pies y tobillos',	'Insuficiencia renal crónica leve',	10018,	20016),
(17,	'2024-06-25',	'Dolor en hipocondrio derecho',	'Colelitiasis',	10019,	20017),
(18,	'2024-07-08',	'Palpitaciones y mareo',	'Taquicardia supraventricular',	10002,	20018),
(19,	'2024-07-17',	'Chequeo general anual',	'Paciente en buen estado de salud',	10001,	20019),
(20,	'2024-07-30',	'Lesión en masa palpable en el cuello',	'Adenopatía reactiva — estudio pendiente',	10009,	20020);

DROP TABLE IF EXISTS `especialidad`;
CREATE TABLE `especialidad` (
  `id_especialidad` int NOT NULL,
  `nombre_especialidad` varchar(100) NOT NULL,
  PRIMARY KEY (`id_especialidad`));

INSERT INTO `especialidad` (`id_especialidad`, `nombre_especialidad`) VALUES
(1,	'Medicina General'),
(2,	'Cardiología'),
(3,	'Neurología'),
(4,	'Pediatría'),
(5,	'Dermatología'),
(6,	'Ginecología'),
(7,	'Ortopedia'),
(8,	'Oftalmología'),
(9,	'Oncología'),
(10,	'Psiquiatría'),
(11,	'Endocrinología'),
(12,	'Gastroenterología'),
(13,	'Neumología'),
(14,	'Urología'),
(15,	'Reumatología'),
(16,	'Infectología'),
(17,	'Hematología'),
(18,	'Nefrología'),
(19,	'Cirugía General'),
(20,	'Medicina de Urgencias');

DROP TABLE IF EXISTS `medico`;
CREATE TABLE `medico` (
  `cedula_medico` int NOT NULL,
  `numero_tarjeta` int NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `correo` varchar(100) NOT NULL,
  PRIMARY KEY (`cedula_medico`),
  UNIQUE KEY `uq_medico` (`numero_tarjeta`)
);

INSERT INTO `medico` (`cedula_medico`, `numero_tarjeta`, `nombre`, `apellido`, `correo`) VALUES
(10001,	50001,	'Carlos',	'Ramírez',	'c.ramirez@clinica.com'),
(10002,	50002,	'Lucía',	'Torres',	'l.torres@clinica.com'),
(10003,	50003,	'Andrés',	'Gómez',	'a.gomez@clinica.com'),
(10004,	50004,	'Valentina',	'Herrera',	'v.herrera@clinica.com'),
(10005,	50005,	'Felipe',	'Morales',	'f.morales@clinica.com'),
(10006,	50006,	'Natalia',	'Jiménez',	'n.jimenez@clinica.com'),
(10007,	50007,	'Diego',	'Vargas',	'd.vargas@clinica.com'),
(10008,	50008,	'Camila',	'Reyes',	'c.reyes@clinica.com'),
(10009,	50009,	'Sebastián',	'Castro',	's.castro@clinica.com'),
(10010,	50010,	'Paula',	'Mendoza',	'p.mendoza@clinica.com'),
(10011,	50011,	'Jorge',	'Ríos',	'j.rios@clinica.com'),
(10012,	50012,	'Mónica',	'Salcedo',	'm.salcedo@clinica.com'),
(10013,	50013,	'Ricardo',	'Peña',	'r.pena@clinica.com'),
(10014,	50014,	'Adriana',	'López',	'a.lopez@clinica.com'),
(10015,	50015,	'Miguel',	'Fuentes',	'm.fuentes@clinica.com'),
(10016,	50016,	'Sandra',	'Navarro',	's.navarro@clinica.com'),
(10017,	50017,	'Julián',	'Bermúdez',	'j.bermudez@clinica.com'),
(10018,	50018,	'Paola',	'Cárdenas',	'p.cardenas@clinica.com'),
(10019,	50019,	'Esteban',	'Gutiérrez',	'e.gutierrez@clinica.com'),
(10020,	50020,	'Daniela',	'Arce',	'd.arce@clinica.com');

DROP TABLE IF EXISTS `medico_especialidad`;
CREATE TABLE `medico_especialidad` (
  `cedula_medico` int NOT NULL,
  `id_especialidad` int NOT NULL,
  PRIMARY KEY (`cedula_medico`,`id_especialidad`),
  KEY `fk_me_especialidad` (`id_especialidad`),
  CONSTRAINT `fk_me_especialidad` FOREIGN KEY (`id_especialidad`) REFERENCES `especialidad` (`id_especialidad`),
  CONSTRAINT `fk_me_medico` FOREIGN KEY (`cedula_medico`) REFERENCES `medico` (`cedula_medico`)
);

INSERT INTO `medico_especialidad` (`cedula_medico`, `id_especialidad`) VALUES
(10001,	1),
(10015,	1),
(10002,	2),
(10011,	2),
(10003,	3),
(10004,	4),
(10005,	5),
(10006,	6),
(10007,	7),
(10008,	8),
(10009,	9),
(10017,	9),
(10003,	10),
(10010,	10),
(10011,	11),
(10012,	12),
(10013,	13),
(10014,	14),
(10015,	15),
(10005,	16),
(10016,	16),
(10009,	17),
(10017,	17),
(10018,	18),
(10002,	19),
(10007,	19),
(10019,	19),
(10001,	20),
(10013,	20),
(10020,	20);

DROP TABLE IF EXISTS `paciente`;
CREATE TABLE `paciente` (
  `cedula` int NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `telefono` bigint DEFAULT NULL,
  PRIMARY KEY (`cedula`)
);

INSERT INTO `paciente` (`cedula`, `nombre`, `apellido`, `correo`, `telefono`) VALUES
(20001,	'Ana',	'Martínez',	'ana.martinez@mail.com',	3101234567),
(20002,	'Luis',	'García',	'luis.garcia@mail.com',	3119876543),
(20003,	'Sofía',	'Pérez',	'sofia.perez@mail.com',	3201122334),
(20004,	'Tomás',	'Ruiz',	'tomas.ruiz@mail.com',	3154455667),
(20005,	'Isabella',	'Cruz',	'isabella.cruz@mail.com',	3173344556),
(20006,	'Mateo',	'Ramos',	'mateo.ramos@mail.com',	3187766554),
(20007,	'Valeria',	'Díaz',	'valeria.diaz@mail.com',	3009988776),
(20008,	'Samuel',	'Mora',	'samuel.mora@mail.com',	3124433221),
(20009,	'Emma',	'Silva',	'emma.silva@mail.com',	3138877665),
(20010,	'Daniel',	'Ortega',	'daniel.ortega@mail.com',	3162233445),
(20011,	'Laura',	'Vega',	'laura.vega@mail.com',	3176655443),
(20012,	'Nicolás',	'Rojas',	'nicolas.rojas@mail.com',	3191122334),
(20013,	'Gabriela',	'Vargas',	'gabriela.vargas@mail.com',	3012244556),
(20014,	'Alejandro',	'Ávila',	'alejandro.avila@mail.com',	3126677889),
(20015,	'Manuela',	'Soto',	'manuela.soto@mail.com',	3141199008),
(20016,	'Simón',	'Pardo',	'simon.pardo@mail.com',	3155588907),
(20017,	'Mariana',	'León',	'mariana.leon@mail.com',	3169977806),
(20018,	'Camilo',	'Bravo',	'camilo.bravo@mail.com',	3184466705),
(20019,	'Fernanda',	'Huertas',	'fernanda.huertas@mail.com',	3198855604),
(20020,	'Santiago',	'Montes',	'santiago.montes@mail.com',	3023344503);

-- 2026-03-27 01:10:14 UTC
