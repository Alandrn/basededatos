-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-11-2025 a las 22:25:39
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `utpn`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumno`
--

CREATE TABLE `alumno` (
  `matricula` int(11) NOT NULL,
  `carrera` varchar(100) NOT NULL,
  `semestre` tinyint(3) UNSIGNED DEFAULT NULL,
  `promedio` decimal(4,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumno`
--

INSERT INTO `alumno` (`matricula`, `carrera`, `semestre`, `promedio`) VALUES
(24310065, 'TRM41', 4, 10.00),
(24310099, 'TRM41', 4, 10.00),
(24310104, 'TRM41', 4, 8.00),
(24310112, 'TRM41', 4, 10.00),
(24310116, 'TRM41', 4, 10.00),
(24310129, 'TRM41', 4, 10.00),
(24310258, 'TRM41', 4, 10.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datos_personales`
--

CREATE TABLE `datos_personales` (
  `matricula` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellidos` varchar(150) NOT NULL,
  `contacto_emergencia` varchar(100) DEFAULT NULL,
  `telefono_emergencia` varchar(20) DEFAULT NULL,
  `papeles` enum('Entregados','Pendientes','Incompletos') DEFAULT 'Pendientes',
  `direccion` varchar(255) DEFAULT NULL,
  `correo_personal` varchar(150) DEFAULT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `datos_personales`
--

INSERT INTO `datos_personales` (`matricula`, `nombre`, `apellidos`, `contacto_emergencia`, `telefono_emergencia`, `papeles`, `direccion`, `correo_personal`, `password`, `fecha_registro`) VALUES
(24310065, 'Sonia Ricarda', 'Martinez Berumen', '6567864524', '6567865213', 'Pendientes', 'Pueblito', 'soniab@gmail.com', 0x3d0eb6c59c44237c37a10ad12f5b88b3, '2025-10-23 16:01:28'),
(24310099, 'Guadalupe', 'Mendoza Herrera', '6567891211', '6565436473', 'Pendientes', 'Franjas del rey', 'lupita@gmail.com', 0x858f3d5efcb27e8b564c01f2f42726e5, '2025-10-23 16:00:02'),
(24310104, 'Mario', 'Hernandez Perez', '6561234567', '6563214567', 'Pendientes', 'Anapra city', 'Mariohdz@gmail.com', 0x9467fcf35f49d2c051325a06648a2ff1, '2025-10-23 15:54:16'),
(24310112, 'Aline ', 'Gonzalez Madriles', '6561324759', '6564321518', 'Pendientes', 'La Montada', 'Alinne@gmail.com', 0x47b01ddab2691d54be1270aa968f83a2, '2025-10-23 15:56:38'),
(24310116, 'Santiago ', 'Gonzalez Coba', '6569874564', '6563457542', 'Pendientes', 'Anapra city', 'santiago@gmail.com', 0x69bae5cd192dc9085099706962eb1706, '2025-10-23 15:56:38'),
(24310129, 'Alan Adan', 'Duran Velasquez', '6564603026', '6563297972', 'Pendientes', 'Ramon Aranda 185', 'duranvalan@gmail.com', 0x49f5c96a2acad4edafa892d4862b4f0d, '2025-10-23 15:54:16'),
(24310258, 'Laisha Nayeli', 'Martinez Vidaña', '6561214354', '6560987431', 'Pendientes', 'Navojoa 0164', 'Laisha@gmail.com', 0x0002ae7241fd17421273b4535fda88f7, '2025-10-23 16:00:02');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumno`
--
ALTER TABLE `alumno`
  ADD PRIMARY KEY (`matricula`);

--
-- Indices de la tabla `datos_personales`
--
ALTER TABLE `datos_personales`
  ADD PRIMARY KEY (`matricula`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `datos_personales`
--
ALTER TABLE `datos_personales`
  MODIFY `matricula` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24310259;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alumno`
--
ALTER TABLE `alumno`
  ADD CONSTRAINT `alumno_ibfk_1` FOREIGN KEY (`matricula`) REFERENCES `datos_personales` (`matricula`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
