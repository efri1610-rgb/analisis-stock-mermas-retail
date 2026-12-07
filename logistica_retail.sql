-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 07-12-2026 a las 18:50:18
-- Versión del servidor: 10.11.19-MariaDB
-- Versión de PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `logistica_retail`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mermas`
--

CREATE TABLE `mermas` (
  `id_merma` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `unidades_perdidas` int(11) NOT NULL,
  `motivo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mermas`
--

INSERT INTO `mermas` (`id_merma`, `id_producto`, `fecha`, `unidades_perdidas`, `motivo`) VALUES
(1, 1, '2026-12-02', 2, 'Rotura en almacén'),
(2, 5, '2026-12-03', 6, 'Caducidad'),
(3, 2, '2026-12-04', 3, 'Golpe en picking'),
(4, 6, '2026-12-05', 1, 'Embalaje dañado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `categoria` varchar(50) NOT NULL,
  `stock_actual` int(11) NOT NULL,
  `stock_minimo` int(11) NOT NULL,
  `coste_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `categoria`, `stock_actual`, `stock_minimo`, `coste_unitario`) VALUES
(1, 'Aceite de Oliva Virgen Extra 1L', 'Alimentación', 18, 25, 6.50),
(2, 'Leche Entera Brick 1L (Pack 6)', 'Lácteos', 45, 30, 4.80),
(3, 'Detergente Líquido 3L', 'Limpieza', 8, 15, 7.20),
(4, 'Arroz Redondo 1kg', 'Alimentación', 60, 40, 1.15),
(5, 'Yogur Natural Pack 4', 'Lácteos', 12, 20, 1.40),
(6, 'Papel Higiénico 12 Rollos', 'Celulosa', 10, 20, 3.90),
(7, 'Café Molido Natural 250g', 'Desayunos', 32, 25, 2.60),
(8, 'Tomate Frito Brick 400g', 'Conservas', 50, 35, 0.85);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas_diarias`
--

CREATE TABLE `ventas_diarias` (
  `id_venta` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `unidades_vendidas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas_diarias`
--

INSERT INTO `ventas_diarias` (`id_venta`, `id_producto`, `fecha`, `unidades_vendidas`) VALUES
(1, 1, '2026-12-01', 12),
(2, 2, '2026-12-01', 20),
(3, 3, '2026-12-01', 7),
(4, 4, '2026-12-02', 15),
(5, 5, '2026-12-02', 18),
(6, 6, '2026-12-02', 14),
(7, 1, '2026-12-03', 10),
(8, 7, '2026-12-03', 9),
(9, 8, '2026-12-03', 22);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `mermas`
--
ALTER TABLE `mermas`
  ADD PRIMARY KEY (`id_merma`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `ventas_diarias`
--
ALTER TABLE `ventas_diarias`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `id_producto` (`id_producto`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `mermas`
--
ALTER TABLE `mermas`
  MODIFY `id_merma` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `ventas_diarias`
--
ALTER TABLE `ventas_diarias`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `mermas`
--
ALTER TABLE `mermas`
  ADD CONSTRAINT `mermas_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `ventas_diarias`
--
ALTER TABLE `ventas_diarias`
  ADD CONSTRAINT `ventas_diarias_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
