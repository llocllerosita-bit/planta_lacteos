-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-12-2026 a las 19:40:33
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
-- Base de datos: `planta_lacteos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `tipo` varchar(15) NOT NULL DEFAULT 'minorista',
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `nombre`, `documento`, `tipo`, `telefono`, `direccion`, `created_at`, `updated_at`) VALUES
(2, 'Supermercado El Ahorro', '20123456781', 'mayorista', '933692639', 'Arequipa', '2026-11-26 19:52:33', '2026-11-26 19:52:33'),
(3, 'Restaurante La Campiña', '20234567892', 'mayorista', '944738458', 'Arequipa', '2026-11-26 19:52:33', '2026-11-26 19:52:33'),
(4, 'Panadería San José', '10567890123', 'minorista', '935268402', 'Arequipa', '2026-11-26 19:52:33', '2026-11-26 19:52:33'),
(6, 'Minimarket Ana', '10678901234', 'minorista', '920246667', 'Arequipa', '2026-11-26 19:52:33', '2026-11-26 19:52:33'),
(7, 'Pizzería Il Forno', '20456789014', 'mayorista', '960164947', 'Arequipa', '2026-11-26 19:52:33', '2026-11-26 19:52:33'),
(9, 'luna', '60236124', 'minorista', '987688975', 'espinar', '2026-11-27 03:14:01', '2026-11-27 03:14:01'),
(10, 'luna', '87654321', 'minorista', '987653612', 'espinar', '2026-12-03 08:59:59', '2026-12-03 08:59:59');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_ventas`
--

CREATE TABLE `detalle_ventas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `venta_id` bigint(20) UNSIGNED NOT NULL,
  `producto_id` bigint(20) UNSIGNED NOT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `detalle_ventas`
--

INSERT INTO `detalle_ventas` (`id`, `venta_id`, `producto_id`, `cantidad`, `precio_unitario`, `subtotal`, `created_at`, `updated_at`) VALUES
(14, 14, 2, 1.00, 18.00, 18.00, '2026-12-03 09:00:31', '2026-12-03 09:00:31'),
(15, 15, 2, 1.00, 18.00, 18.00, '2026-12-11 21:29:49', '2026-12-11 21:29:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_19_000001_create_roles_table', 1),
(5, '2026_11_19_000002_create_proveedores_table', 1),
(6, '2026_11_19_000003_create_productos_table', 1),
(7, '2026_11_19_000004_create_recepciones_leche_table', 1),
(8, '2026_11_19_000005_create_producciones_table', 1),
(9, '2026_11_19_000006_create_clientes_table', 1),
(10, '2026_11_19_000007_create_ventas_table', 1),
(11, '2026_11_19_000008_create_movimientos_inventario_table', 1),
(12, '2026_11_19_000009_create_empleados_table', 1),
(13, '2026_11_24_000001_add_precio_litro_to_proveedores_table', 1),
(14, '2026_11_26_000001_hacer_temperatura_opcional_en_recepciones', 1),
(15, '2026_11_26_000002_renombrar_queso_fresco_a_pasteurizado', 1),
(16, '2026_11_26_000003_eliminar_tabla_empleados', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientos_inventario`
--

CREATE TABLE `movimientos_inventario` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `item` varchar(15) NOT NULL,
  `producto_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tipo` varchar(10) NOT NULL,
  `concepto` varchar(30) NOT NULL,
  `cantidad` decimal(12,2) NOT NULL,
  `referencia_type` varchar(255) DEFAULT NULL,
  `referencia_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `fecha` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `movimientos_inventario`
--

INSERT INTO `movimientos_inventario` (`id`, `item`, `producto_id`, `tipo`, `concepto`, `cantidad`, `referencia_type`, `referencia_id`, `user_id`, `fecha`, `created_at`, `updated_at`) VALUES
(178, 'leche', NULL, 'entrada', 'recepcion', 23.00, 'App\\Models\\RecepcionLeche', 117, 1, '2026-12-03 02:52:52', '2026-12-03 07:52:52', '2026-12-03 07:52:52'),
(179, 'leche', NULL, 'entrada', 'recepcion', 20.00, 'App\\Models\\RecepcionLeche', 118, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(180, 'leche', NULL, 'entrada', 'recepcion', 23.00, 'App\\Models\\RecepcionLeche', 119, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(181, 'leche', NULL, 'entrada', 'recepcion', 14.00, 'App\\Models\\RecepcionLeche', 120, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(182, 'leche', NULL, 'entrada', 'recepcion', 27.00, 'App\\Models\\RecepcionLeche', 121, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(183, 'leche', NULL, 'entrada', 'recepcion', 19.00, 'App\\Models\\RecepcionLeche', 122, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(184, 'leche', NULL, 'entrada', 'recepcion', 15.00, 'App\\Models\\RecepcionLeche', 123, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(185, 'leche', NULL, 'entrada', 'recepcion', 12.00, 'App\\Models\\RecepcionLeche', 124, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(186, 'leche', NULL, 'entrada', 'recepcion', 10.00, 'App\\Models\\RecepcionLeche', 125, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(187, 'leche', NULL, 'entrada', 'recepcion', 40.00, 'App\\Models\\RecepcionLeche', 126, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(188, 'leche', NULL, 'entrada', 'recepcion', 56.00, 'App\\Models\\RecepcionLeche', 127, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(189, 'leche', NULL, 'entrada', 'recepcion', 12.00, 'App\\Models\\RecepcionLeche', 128, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(190, 'leche', NULL, 'entrada', 'recepcion', 20.00, 'App\\Models\\RecepcionLeche', 129, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(191, 'leche', NULL, 'entrada', 'recepcion', 30.00, 'App\\Models\\RecepcionLeche', 130, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(192, 'leche', NULL, 'entrada', 'recepcion', 11.81, 'App\\Models\\RecepcionLeche', 131, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(193, 'leche', NULL, 'entrada', 'recepcion', 28.00, 'App\\Models\\RecepcionLeche', 132, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(194, 'leche', NULL, 'entrada', 'recepcion', 40.00, 'App\\Models\\RecepcionLeche', 133, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(195, 'leche', NULL, 'entrada', 'recepcion', 23.00, 'App\\Models\\RecepcionLeche', 134, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(196, 'leche', NULL, 'entrada', 'recepcion', 10.00, 'App\\Models\\RecepcionLeche', 135, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(197, 'leche', NULL, 'entrada', 'recepcion', 25.00, 'App\\Models\\RecepcionLeche', 136, 1, '2026-12-03 03:12:08', '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(204, 'leche', NULL, 'salida', 'produccion', 286.00, 'App\\Models\\Produccion', 33, 1, '2026-12-03 03:55:15', '2026-12-03 08:55:15', '2026-12-03 08:55:15'),
(205, 'producto', 1, 'entrada', 'produccion', 26.00, 'App\\Models\\Produccion', 33, 1, '2026-12-03 03:55:15', '2026-12-03 08:55:15', '2026-12-03 08:55:15'),
(206, 'leche', NULL, 'salida', 'produccion', 150.00, 'App\\Models\\Produccion', 34, 1, '2026-12-03 03:56:13', '2026-12-03 08:56:13', '2026-12-03 08:56:13'),
(207, 'producto', 2, 'entrada', 'produccion', 15.00, 'App\\Models\\Produccion', 34, 1, '2026-12-03 03:56:13', '2026-12-03 08:56:13', '2026-12-03 08:56:13'),
(208, 'leche', NULL, 'salida', 'produccion', 22.00, 'App\\Models\\Produccion', 35, 1, '2026-12-03 03:56:41', '2026-12-03 08:56:41', '2026-12-03 08:56:41'),
(209, 'producto', 1, 'entrada', 'produccion', 2.00, 'App\\Models\\Produccion', 35, 1, '2026-12-03 03:56:41', '2026-12-03 08:56:41', '2026-12-03 08:56:41'),
(210, 'producto', 2, 'salida', 'venta', 1.00, 'App\\Models\\Venta', 14, 1, '2026-12-03 04:00:31', '2026-12-03 09:00:31', '2026-12-03 09:00:31'),
(211, 'leche', NULL, 'entrada', 'recepcion', 100.00, 'App\\Models\\RecepcionLeche', 137, 1, '2026-12-11 16:27:06', '2026-12-11 21:27:06', '2026-12-11 21:27:06'),
(212, 'leche', NULL, 'salida', 'produccion', 100.81, 'App\\Models\\Produccion', 36, 1, '2026-12-11 16:28:22', '2026-12-11 21:28:22', '2026-12-11 21:28:22'),
(213, 'producto', 2, 'entrada', 'produccion', 10.00, 'App\\Models\\Produccion', 36, 1, '2026-12-11 16:28:22', '2026-12-11 21:28:22', '2026-12-11 21:28:22'),
(214, 'producto', 2, 'salida', 'venta', 1.00, 'App\\Models\\Venta', 15, 1, '2026-12-11 16:29:49', '2026-12-11 21:29:49', '2026-12-11 21:29:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producciones`
--

CREATE TABLE `producciones` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `producto_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lote` varchar(30) NOT NULL,
  `fecha` date NOT NULL,
  `litros_usados` decimal(10,2) NOT NULL,
  `cantidad_producida` decimal(10,2) NOT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `producciones`
--

INSERT INTO `producciones` (`id`, `producto_id`, `user_id`, `lote`, `fecha`, `litros_usados`, `cantidad_producida`, `observaciones`, `created_at`, `updated_at`) VALUES
(33, 1, 1, 'L-20261203-001', '2026-12-03', 286.00, 26.00, NULL, '2026-12-03 08:55:15', '2026-12-03 08:55:15'),
(34, 2, 1, 'L-20261203-002', '2026-12-03', 150.00, 15.00, NULL, '2026-12-03 08:56:13', '2026-12-03 08:56:13'),
(35, 1, 1, 'L-20261203-003', '2026-12-03', 22.00, 2.00, NULL, '2026-12-03 08:56:41', '2026-12-03 08:56:41'),
(36, 2, 1, 'L-20261211-001', '2026-12-11', 100.81, 10.00, NULL, '2026-12-11 21:28:22', '2026-12-11 21:28:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `tipo` varchar(30) NOT NULL,
  `unidad` varchar(15) NOT NULL DEFAULT 'unidad',
  `litros_por_unidad` decimal(8,2) NOT NULL,
  `precio_venta` decimal(10,2) NOT NULL,
  `stock_actual` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stock_minimo` decimal(12,2) NOT NULL DEFAULT 0.00,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `tipo`, `unidad`, `litros_por_unidad`, `precio_venta`, `stock_actual`, `stock_minimo`, `activo`, `created_at`, `updated_at`) VALUES
(1, 'Queso pastorizado', 'queso pastorizado', 'kg', 11.00, 22.00, 28.00, 2.00, 1, '2026-11-26 19:52:33', '2026-12-03 08:56:41'),
(2, 'Queso paria', 'queso paria', 'kg', 10.00, 18.00, 23.00, 2.00, 1, '2026-11-26 19:52:33', '2026-12-11 21:29:49');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `zona` varchar(255) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `precio_litro` decimal(8,2) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id`, `nombre`, `documento`, `telefono`, `zona`, `direccion`, `precio_litro`, `activo`, `created_at`, `updated_at`) VALUES
(1, 'Juan Quispe Mamani', '40100200', '954000000', 'Comunidad Huarca', 'Sector 1, Yura', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:47:13'),
(2, 'María Condori Huanca', '40100337', '954007919', 'Comunidad Huarca', 'Sector 2, Characato', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:48:32'),
(3, 'Pedro Apaza Flores', '40100474', '954015838', 'Comunidad Huarca', 'Sector 3, Cayma', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:49:36'),
(4, 'Rosa Choque Ticona', '40100611', '954023757', 'Comunidad Huarca', 'Sector 4, Socabaya', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:50:36'),
(5, 'Luis Mamani Colque', '40100748', '954031676', 'Comunidad Huarca', 'Sector 5, Chiguata', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:48:20'),
(6, 'Ana Ccori Vilca', '87654321', '954039595', 'Comunidad Huarca', 'Huarca', 1.30, 1, '2026-11-26 19:52:33', '2026-11-26 20:01:49'),
(7, 'Carlos Huamán Paredes', '40101022', '954047514', 'Comunidad Huarca', 'Sector 7, Tiabaya', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:45:55'),
(8, 'Julia Yucra Sucso', '40101159', '954055433', 'Comunidad Huarca', 'Sector 8, La Joya', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:48:00'),
(9, 'Miguel Cutipa Llanos', '40101296', '954063352', 'Comunidad Huarca', 'Sector 9, Yura', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:49:17'),
(10, 'Elena Pari Zea', '40101433', '954071271', 'Comunidad Huarca', 'Sector 10, Characato', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:46:16'),
(11, 'Jorge Calla Nina', '40101570', '954079190', 'Comunidad Huarca', 'Sector 11, Cayma', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:46:48'),
(12, 'Sofía Humpiri Cáceres', '40101707', '954087109', 'Comunidad Huarca', 'Sector 12, Socabaya', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:50:45'),
(13, 'Víctor Ramos Anccori', '40101844', '954095028', 'Comunidad Huarca', 'Sector 13, Chiguata', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:50:54'),
(14, 'Lucía Turpo Mendoza', '40101981', '954102947', 'Comunidad Huarca', 'Sector 14, Uchumayo', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:48:11'),
(15, 'Raúl Vilca Quenta', '40102118', '954110866', 'Comunidad Huarca', 'Sector 15, Tiabaya', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:49:45'),
(16, 'Carmen Salas Rivera', '40102255', '954118785', 'Comunidad Huarca', 'Sector 16, La Joya', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:46:04'),
(17, 'Hugo Ccama Ponce', '40102392', '954126704', 'Comunidad Huarca', 'Sector 17, Yura', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:46:24'),
(18, 'Isabel Larico Tapia', '40102529', '954134623', 'Comunidad Huarca', 'Sector 18, Characato', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:46:34'),
(19, 'Mario Cahuana Ortiz', '40102666', '954142542', 'Comunidad Huarca', 'Sector 19, Cayma', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:48:49'),
(20, 'Paola Valdivia Cruz', '40102803', '954150461', 'Comunidad Huarca', 'Sector 20, Socabaya', 1.30, 1, '2026-11-26 19:52:33', '2026-12-03 07:49:27');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recepciones_leche`
--

CREATE TABLE `recepciones_leche` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `proveedor_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `fecha` datetime NOT NULL,
  `litros` decimal(10,2) NOT NULL,
  `grasa` decimal(4,2) NOT NULL,
  `acidez` decimal(4,1) NOT NULL,
  `temperatura` decimal(4,1) DEFAULT NULL,
  `precio_litro` decimal(8,2) NOT NULL,
  `total` decimal(12,2) NOT NULL,
  `estado` varchar(15) NOT NULL,
  `motivo_rechazo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recepciones_leche`
--

INSERT INTO `recepciones_leche` (`id`, `proveedor_id`, `user_id`, `fecha`, `litros`, `grasa`, `acidez`, `temperatura`, `precio_litro`, `total`, `estado`, `motivo_rechazo`, `created_at`, `updated_at`) VALUES
(117, 6, 1, '2026-12-03 06:00:00', 23.00, 2.80, 15.0, NULL, 1.30, 29.90, 'aceptada', NULL, '2026-12-03 07:52:52', '2026-12-03 07:52:52'),
(118, 7, 1, '2026-12-03 06:00:00', 20.00, 2.80, 15.0, NULL, 1.30, 26.00, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(119, 16, 1, '2026-12-03 06:00:00', 23.00, 2.90, 16.0, NULL, 1.30, 29.90, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(120, 10, 1, '2026-12-03 06:00:00', 14.00, 2.80, 15.0, NULL, 1.30, 18.20, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(121, 17, 1, '2026-12-03 06:00:00', 27.00, 2.80, 15.0, NULL, 1.30, 35.10, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(122, 18, 1, '2026-12-03 06:00:00', 19.00, 2.80, 15.0, NULL, 1.30, 24.70, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(123, 11, 1, '2026-12-03 06:00:00', 15.00, 2.80, 15.0, NULL, 1.30, 19.50, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(124, 1, 1, '2026-12-03 06:00:00', 12.00, 2.80, 15.0, NULL, 1.30, 15.60, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(125, 8, 1, '2026-12-03 06:00:00', 10.00, 2.90, 17.0, NULL, 1.30, 13.00, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(126, 14, 1, '2026-12-03 06:00:00', 40.00, 2.80, 16.0, NULL, 1.30, 52.00, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(127, 5, 1, '2026-12-03 06:00:00', 56.00, 2.90, 15.0, NULL, 1.30, 72.80, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(128, 2, 1, '2026-12-03 06:00:00', 12.00, 2.80, 15.0, NULL, 1.30, 15.60, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(129, 19, 1, '2026-12-03 06:00:00', 20.00, 2.80, 15.0, NULL, 1.30, 26.00, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(130, 9, 1, '2026-12-03 06:00:00', 30.00, 2.90, 16.0, NULL, 1.30, 39.00, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(131, 20, 1, '2026-12-03 06:00:00', 11.81, 2.80, 15.0, NULL, 1.30, 15.35, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(132, 3, 1, '2026-12-03 06:00:00', 28.00, 2.80, 16.0, NULL, 1.30, 36.40, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(133, 15, 1, '2026-12-03 06:00:00', 40.00, 2.90, 16.0, NULL, 1.30, 52.00, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(134, 4, 1, '2026-12-03 06:00:00', 23.00, 2.80, 15.0, NULL, 1.30, 29.90, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(135, 12, 1, '2026-12-03 06:00:00', 10.00, 2.90, 15.0, NULL, 1.30, 13.00, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(136, 13, 1, '2026-12-03 06:00:00', 25.00, 2.80, 16.0, NULL, 1.30, 32.50, 'aceptada', NULL, '2026-12-03 08:12:08', '2026-12-03 08:12:08'),
(137, 6, 1, '2026-12-11 06:00:00', 100.00, 2.80, 15.0, NULL, 1.30, 130.00, 'aceptada', NULL, '2026-12-11 21:27:06', '2026-12-11 21:27:06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `descripcion` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `nombre`, `descripcion`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Administrador: acceso total, reportes y anulaciones', '2026-11-26 19:52:32', '2026-11-26 19:52:32'),
(2, 'recepcion', 'Encargado de acopio: proveedores y recepción de leche', '2026-11-26 19:52:32', '2026-11-26 19:52:32'),
(3, 'produccion', 'Encargado de producción: productos y lotes', '2026-11-26 19:52:32', '2026-11-26 19:52:32'),
(4, 'ventas', 'Vendedor: clientes y ventas', '2026-11-26 19:52:32', '2026-11-26 19:52:32');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('vP4GdIrIeGg2ds5B8FbOwlniPshIqIiK2ACjKwDu', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36 Avast/156.0.0.0', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSGFZaFFXTlp4SUU2NzNGZzAyeWFiUUpnOU83aFQyejBkVEdXZ2VoSiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm9kdWNjaW9uZXMiO3M6NToicm91dGUiO3M6MTg6InByb2R1Y2Npb25lcy5pbmRleCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjM5YWRhMmQ2ODY4ZDk0Mjk5NmQ5ZWVjZTJmNzFhYWZjZTUxNmUyZDU3NjAyNjM3NTkyYWY3YTNiZmEzMWEyMjQiO30=', 1797006665);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role_id`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrador', 'admin@lacteos.test', NULL, '$2y$12$NAMM/fgOrc/S4sM7INyVIuM2ouRYzTy2MrfpAluwGyB6ySb7Vb9lK', 1, NULL, '2026-11-26 19:52:32', '2026-11-26 19:52:32'),
(2, 'Encargado Acopio', 'recepcion@lacteos.test', NULL, '$2y$12$dPgHEhSNoCvQkJYhVN.4q.06RO4Yg/8Abhn7QTcvzXKETLo9tdKXy', 2, NULL, '2026-11-26 19:52:33', '2026-11-26 19:52:33'),
(3, 'Jefe Producción', 'produccion@lacteos.test', NULL, '$2y$12$SypJaNidN0jLlnpoXekksOhJc8J5YN8d1XVo5eswwLmYL3IMHQl5O', 3, NULL, '2026-11-26 19:52:33', '2026-11-26 19:52:33'),
(4, 'Vendedor', 'ventas@lacteos.test', NULL, '$2y$12$1L5LnGDkHoEdMFAkHe49r.33P.jZ0hq1H9dp5IsZ/ejUNxd6HmcPq', 4, NULL, '2026-11-26 19:52:33', '2026-11-26 19:52:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cliente_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `fecha` datetime NOT NULL,
  `total` decimal(12,2) NOT NULL DEFAULT 0.00,
  `estado` varchar(15) NOT NULL DEFAULT 'completada',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id`, `cliente_id`, `user_id`, `fecha`, `total`, `estado`, `created_at`, `updated_at`) VALUES
(14, 9, 1, '2026-12-03 04:00:31', 18.00, 'completada', '2026-12-03 09:00:31', '2026-12-03 09:00:31'),
(15, 4, 1, '2026-12-11 16:29:49', 18.00, 'completada', '2026-12-11 21:29:49', '2026-12-11 21:29:49');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clientes_documento_unique` (`documento`);

--
-- Indices de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `detalle_ventas_venta_id_foreign` (`venta_id`),
  ADD KEY `detalle_ventas_producto_id_foreign` (`producto_id`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `movimientos_inventario_producto_id_foreign` (`producto_id`),
  ADD KEY `movimientos_inventario_referencia_type_referencia_id_index` (`referencia_type`,`referencia_id`),
  ADD KEY `movimientos_inventario_user_id_foreign` (`user_id`),
  ADD KEY `movimientos_inventario_item_producto_id_index` (`item`,`producto_id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `producciones`
--
ALTER TABLE `producciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `producciones_lote_unique` (`lote`),
  ADD KEY `producciones_producto_id_foreign` (`producto_id`),
  ADD KEY `producciones_user_id_foreign` (`user_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `proveedores_documento_unique` (`documento`);

--
-- Indices de la tabla `recepciones_leche`
--
ALTER TABLE `recepciones_leche`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recepciones_leche_proveedor_id_foreign` (`proveedor_id`),
  ADD KEY `recepciones_leche_user_id_foreign` (`user_id`),
  ADD KEY `recepciones_leche_fecha_proveedor_id_index` (`fecha`,`proveedor_id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_nombre_unique` (`nombre`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ventas_cliente_id_foreign` (`cliente_id`),
  ADD KEY `ventas_user_id_foreign` (`user_id`),
  ADD KEY `ventas_fecha_index` (`fecha`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=215;

--
-- AUTO_INCREMENT de la tabla `producciones`
--
ALTER TABLE `producciones`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `recepciones_leche`
--
ALTER TABLE `recepciones_leche`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=138;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_ventas`
--
ALTER TABLE `detalle_ventas`
  ADD CONSTRAINT `detalle_ventas_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `detalle_ventas_venta_id_foreign` FOREIGN KEY (`venta_id`) REFERENCES `ventas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `movimientos_inventario`
--
ALTER TABLE `movimientos_inventario`
  ADD CONSTRAINT `movimientos_inventario_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `movimientos_inventario_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Filtros para la tabla `producciones`
--
ALTER TABLE `producciones`
  ADD CONSTRAINT `producciones_producto_id_foreign` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`),
  ADD CONSTRAINT `producciones_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Filtros para la tabla `recepciones_leche`
--
ALTER TABLE `recepciones_leche`
  ADD CONSTRAINT `recepciones_leche_proveedor_id_foreign` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`),
  ADD CONSTRAINT `recepciones_leche_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Filtros para la tabla `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_cliente_id_foreign` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `ventas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
