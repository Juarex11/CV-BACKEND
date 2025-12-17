-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 17-12-2025 a las 23:47:31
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
-- Base de datos: `delivery`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `administrador`
--

CREATE TABLE `administrador` (
  `id_admin` int(11) NOT NULL,
  `nombre` varchar(300) NOT NULL,
  `email` varchar(300) NOT NULL,
  `contrasena` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `administrador`
--

INSERT INTO `administrador` (`id_admin`, `nombre`, `email`, `contrasena`) VALUES
(1, 'Admin adrian', 'rjuarez@juarextech.com', '$2y$12$cLvjFYzjYDjNgZ/r8aw9quBWZYBpu2RkiA85gKezm.Eaiqf4fVaWe');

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
-- Estructura de tabla para la tabla `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre`, `descripcion`, `imagen_url`, `estado`) VALUES
(1, 'Hamburguesas', 'Las mejores hamburguesas de la ciudad', 'storage/images/categorias/hamburguesas_20251017_144044.png', 1),
(2, 'Combos', 'Nuestros combos incluyen hamburguesa, papas y bebida de tu elección', 'storage/images/categorias/combos_20251104_022252.png', 1),
(3, 'Complemento', 'Acompaña tu hamburguesa con papas, aros de cebolla o nuggets', 'storage/images/categorias/complementos_20251108_181955.png', 1),
(4, 'Pollo', 'Ricas hamburguesas de pollo', 'storage/images/categorias/pollo_20251023_040233.png', 1),
(5, 'Menus', 'Ven por los menús del dia', 'storage/images/categorias/menus_20251023_040431.png', 1),
(44, 'Postres', 'postres', 'storage/images/categorias/postres_20251031_070613.jpeg', 1),
(45, 'PARA COMPARTIR', 'Hamburguesas especiales, preparadas al estilo de la casa con un toque picante', 'storage/images/categorias/para_compartir_20251215_202629.png', 1),
(50, 'admin', '123', 'storage/images/categorias/admin_20251215_210953.png', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cupon`
--

CREATE TABLE `cupon` (
  `id_cupon` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `tipo` enum('porcentaje','monto') NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1,
  `cantidad_total` int(11) DEFAULT 0,
  `cantidad_usada` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cupon`
--

INSERT INTO `cupon` (`id_cupon`, `codigo`, `tipo`, `valor`, `id_categoria`, `id_producto`, `fecha_inicio`, `fecha_fin`, `estado`, `cantidad_total`, `cantidad_usada`) VALUES
(16, 'PRUEBA2029', 'monto', 12.00, 1, 58, '2024-12-12', '2027-12-15', 1, 90, 0),
(24, 'adrian123', 'porcentaje', 12.00, 4, NULL, '2025-11-03', '2025-11-29', 1, 12, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id_detalle_pedido` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `id_cupon_aplicado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_pedido`
--

INSERT INTO `detalle_pedido` (`id_detalle_pedido`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`, `id_cupon_aplicado`) VALUES
(2, 2, 24, 2, 5.90, 5.90, NULL),
(5, 4, 24, 2, 5.90, 5.90, NULL),
(7, 5, 24, 2, 5.90, 5.90, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `ubicacion` varchar(255) NOT NULL,
  `horario` varchar(100) NOT NULL,
  `tiktok_url` varchar(255) DEFAULT NULL,
  `facebook_url` varchar(255) DEFAULT NULL,
  `instagram_url` varchar(255) DEFAULT NULL,
  `video_pres_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id`, `nombre`, `telefono`, `ubicacion`, `horario`, `tiktok_url`, `facebook_url`, `instagram_url`, `video_pres_url`) VALUES
(1, 'Bembos Peru', '981031225', 'Calle 9, Los Jazmines, Callao, Lima Metropolitana, Callao, 07036, Perú', 'Lunes a Domingo: 11:00 a.m. - 12:00 p.m.', 'https://www.tiktok.com/@bembosperu', 'https://www.facebook.com/BembosOficial', 'https://www.instagram.com/bembosoficial/', NULL);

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
(4, '2025_09_04_211012_create_personal_access_tokens_table', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `negocio`
--

CREATE TABLE `negocio` (
  `id_negocio` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `celular` varchar(20) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `foto_url` varchar(255) DEFAULT NULL,
  `costo_delivery` decimal(8,2) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `negocio`
--

INSERT INTO `negocio` (`id_negocio`, `nombre`, `descripcion`, `celular`, `direccion`, `foto_url`, `costo_delivery`, `estado`) VALUES
(5, 'Restaurante el Sabor', '123', '987654321', 'Av Lima', 'storage/images/negocios/restaurante_el_sabor_1765890792.jpg', 7.00, 1);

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
-- Estructura de tabla para la tabla `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` int(11) NOT NULL,
  `nom_cliente` varchar(100) DEFAULT NULL,
  `telef_cliente` char(9) DEFAULT NULL,
  `direccion_envio` varchar(255) DEFAULT NULL,
  `mesa` int(11) DEFAULT NULL,
  `observaciones` varchar(255) DEFAULT NULL,
  `metodo_pago` varchar(100) NOT NULL,
  `fecha_pedido` datetime DEFAULT current_timestamp(),
  `estado_pedido` enum('pendiente','pagado','cancelado') DEFAULT 'pendiente',
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `id_carrito` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `nom_cliente`, `telef_cliente`, `direccion_envio`, `mesa`, `observaciones`, `metodo_pago`, `fecha_pedido`, `estado_pedido`, `total`, `id_carrito`) VALUES
(1, 'Julio Albornoz', '987654321', 'Av. Siempre Viva 123', NULL, 'Sin cebolla', 'efectivo', '2025-09-23 19:29:28', 'pendiente', 44.02, 2),
(2, 'Juan', '12345689', 'Av. callao casa verde', NULL, 'con cebolla', 'yape', '2025-09-25 16:32:32', 'pendiente', 25.80, 7),
(3, 'luis', '12345689', NULL, 2, 'con cebolla', 'yape', '2025-09-25 19:08:37', 'pendiente', 19.90, 8),
(4, 'Carlos Perez', '912345678', NULL, 5, 'Con bastante hielo', 'tarjeta', '2025-09-25 19:14:02', 'pendiente', 25.80, 9),
(5, 'marcos', '12345689', 'Av. callao casa verde', NULL, 'con cebolla', 'yape', '2025-09-25 19:25:52', 'pendiente', 25.80, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `politicas`
--

CREATE TABLE `politicas` (
  `id_politicas` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `descripcion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `politicas`
--

INSERT INTO `politicas` (`id_politicas`, `titulo`, `descripcion`) VALUES
(1, 'Nuestras Políticas', '<h2><strong>Bienvenido(a) a PRUEBA.</strong></h2><p>Al acceder o utilizar nuestro sitio web, aplicación móvil o cualquiera de nuestros servicios digitales, usted acepta cumplir con los siguientes Términos y Condiciones de Uso. Le recomendamos leerlos detenidamente antes de continuar.</p><p><br></p><p><br></p><p><strong> 1. ACEPTACIÓN DE LOS TÉRMINOS</strong></p><p>El uso de nuestros servicios implica la aceptación plena y sin reservas de estos Términos y Condiciones. Si no está de acuerdo con alguna parte, no deberá usar nuestros servicios.</p><p><br></p><p><strong> 2. SERVICIOS OFRECIDOS</strong></p><p>Ofrecemos productos de comida rápida, bebidas y complementos, los cuales pueden ser adquiridos:</p><p>- En nuestros locales físicos.</p><p>- A través de nuestra página web o aplicación móvil.</p><p>- Por servicios de entrega a domicilio (propios o de terceros asociados).</p><p>La disponibilidad de productos puede variar según ubicación, horario y existencias.</p><p><br></p><p><strong> 3. REGISTRO Y DATOS PERSONALES</strong></p><p>Para realizar pedidos en línea, es posible que se requiera crear una cuenta o proporcionar información de contacto.</p><p>Usted se compromete a:</p><p>- Brindar datos veraces, completos y actualizados.</p><p>- Mantener la confidencialidad de su cuenta y contraseña.</p><p>- Notificarnos cualquier uso no autorizado de su cuenta.</p><p>El tratamiento de sus datos personales se regula conforme a nuestra Política de Privacidad.</p><p><br></p><p><strong> 4. PRECIOS Y MÉTODOS DE PAGO</strong></p><p>Todos los precios están expresados en soles e incluyen los impuestos aplicables, salvo que se indique lo contrario.</p><p>Los métodos de pago disponibles pueden incluir:</p><p>- Efectivo (en tienda o contra entrega).</p><p>- Tarjetas de crédito o débito.</p><p>- Plataformas digitales autorizadas (Yape, Plin).</p><p>Nos reservamos el derecho de modificar los precios en cualquier momento, sin previo aviso.</p><p><br></p><p><strong> 5. PEDIDOS Y ENTREGAS</strong></p><p>- Los tiempos de entrega son aproximados y pueden variar según la ubicación o el tráfico.</p><p>- En caso de no disponibilidad de un producto, se le notificará para ofrecerle una alternativa o el reembolso correspondiente.</p><p>- Usted se compromete a recibir el pedido en el lugar y hora acordados.</p><p><br></p><p><strong> 6. CAMBIOS, DEVOLUCIONES Y RECLAMACIONES</strong></p><p>Por motivos de salubridad, no se aceptan devoluciones de alimentos una vez entregados, salvo que el producto esté en mal estado o no corresponda con lo solicitado.</p><p>En ese caso, podrá comunicarse con nuestro servicio al cliente en un plazo máximo de 24 horas desde la recepción del pedido.</p><p><br></p><p><strong> 7. PROMOCIONES Y CUPONES</strong></p><p>Las promociones, descuentos o cupones están sujetos a las condiciones específicas de cada campaña y no son acumulables.</p><p>Podrán tener una fecha de vigencia limitada o aplicarse solo en determinadas ubicaciones o canales de venta.</p><p><br></p><p><strong> 8. PROPIEDAD INTELECTUAL</strong></p><p>Todo el contenido del sitio o aplicación, incluyendo textos, logotipos, imágenes, menús, diseños y software, es propiedad exclusiva de Bembos Perú o de sus respectivos titulares.</p><p>Queda prohibida su reproducción, modificación o distribución sin autorización expresa.</p><p><br></p><p><strong> 9. RESPONSABILIDAD</strong></p><p>No garantizamos que el sitio web o la aplicación estén libres de errores, interrupciones o virus.</p><p>[Nombre de la cadena] no se responsabiliza por:</p><p>- Fallos técnicos en la conexión o plataformas de pago.</p><p>- Retrasos o errores causados por terceros (repartidores externos, proveedores, etc.).</p><p>- Daños derivados del uso indebido del sitio o aplicación.</p><p><br></p><p><strong> 10. MODIFICACIONES DE LOS TÉRMINOS</strong></p><p>Podemos actualizar estos Términos y Condiciones en cualquier momento. Las modificaciones entrarán en vigor desde su publicación en el sitio web o aplicación.</p><p><br></p><p><strong> 11. LEGISLACIÓN APLICABLE Y JURISDICCIÓN</strong></p><p>Estos Términos y Condiciones se rigen por las leyes de Perú.</p><p>Cualquier controversia será resuelta ante los tribunales competentes de dicha jurisdicción.</p><p><br></p><p><strong> 12. CONTACTO</strong></p><p>Si tiene dudas, comentarios o reclamos, puede contactarnos a través de:</p><p>Correo: [correo@empresa.com]</p><p>Teléfono: [número de atención al cliente]</p><p>Dirección: [Dirección del local principal o matriz]</p>');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `producto`
--

CREATE TABLE `producto` (
  `id_producto` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1,
  `id_negocio` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `producto`
--

INSERT INTO `producto` (`id_producto`, `id_categoria`, `nombre`, `precio`, `imagen_url`, `descripcion`, `estado`, `id_negocio`) VALUES
(1, 1, 'Hamburguesa Clásica', 17.90, 'storage/images/productos/hamburguesa_clasica_20251205_223527.png', 'Hamburguesa a la parrilla, lechuga, tomate y mayonesas.', 1, 5),
(19, 3, 'Papas Fritas Medianas', 6.90, 'storage/images/productos/papas_fritas_medianas_20251022_233943.jpg', '¡Prueba nuestras crujientes Papas Fritas Medianas! Perfectas para acompañar tu hamburguesa favorita o disfrutar como snack.', 1, 5),
(24, 4, 'Coca Cola Sabor Original (500ml)', 5.90, 'storage/images/productos/coca_cola_sabor_original_500ml_20251023_150926.png', 'Acompaña tu comida con una refrescante Coca Cola de 500ml. ¡El sabor original que todos aman!', 1, NULL),
(25, 4, 'Coca Cola Sin Azúcar (550ml)', 5.90, 'storage/images/productos/coca_cola_sin_azucar_550ml_20251023_151612.png', 'Disfruta del sabor de Coca Cola sin azúcar en una botella de 500ml. ¡La opción perfecta para cuidar tu salud!', 1, NULL),
(57, 1, 'Hamburguesa Parrillera', 23.00, 'storage/images/productos/hamburguesa_parrillera_20251022_211908.png', 'Hamburguesa a la parrilla, chorizo a la parrilla, chimichurri, tomate, mayonesa y mostaza', 1, NULL),
(58, 1, 'Hamburguesa La Carretillera', 23.90, 'storage/images/productos/hamburguesa_la_carretillera_20251022_212006.png', 'Deliciosa hamburguesa de carne a la parrilla con pollo deshilachado, salsa tártara y papitas al hilo', 1, NULL),
(59, 2, 'Combo Royal', 27.80, 'images/productos/1764950316_1.jpg', 'Pide tu Combo Royal y participa automáticamente por uno de los 10 pases para caminar con Shakira en su concierto. Aplica TyC', 1, NULL),
(60, 1, 'Hamburguesa Mayonesa', 33.00, 'storage/images/productos/hamburguesa_mayonesa_20251030_175041.jpeg', 'Hamburguesa con mucha Mayonesa', 1, NULL),
(61, 1, 'Hamburguesa con Ketchup', 23.00, 'storage/images/productos/hamburguesa_con_ketchup_20251030_175221.jpeg', 'Hamburguesa con Ketchup rojo', 1, NULL),
(62, 2, 'Combo Hamburguesa + Gaseosa y Papas', 44.00, 'storage/images/productos/combo_hamburguesa_gaseosa_y_papas_20251030_175402.jpeg', 'Deliciosa hamburguesa con papas +a gaseosa , inperdible!!', 1, NULL),
(63, 3, 'Ensalada de Lentejas y Menta', 12.00, 'storage/images/productos/ensalada_de_lentejas_y_menta_20251030_175545.jpeg', 'Deliciosa ensalada de lentejas con menta , delicioso para acompañar!!', 1, NULL),
(64, 3, 'Hamburguesa con pollo CRUJIENTE!', 44.00, 'storage/images/productos/hamburguesa_con_ploo_crujiente_20251030_175654.jpeg', 'pollo hecho en casa y hamburguesa casera', 1, NULL),
(65, 4, 'Hamburguesa con pollo y Huevo', 27.00, 'storage/images/productos/hamburguesa_con_pollo_y_huevo_20251030_175824.jpeg', 'pollo + huevo. Una exelente combinacion!', 1, NULL),
(66, 5, 'Pollo ala PLANCHA ejecutivo', 39.00, 'storage/images/productos/pollo_ala_plancha_ejecutivo_20251030_180103.jpeg', 'Delicioso y saludable plato pollo ala plancha', 1, NULL),
(67, 5, 'Aji de Gallina', 46.00, 'storage/images/productos/aji_de_gallina_20251030_180320.jpeg', 'Extra de Aji de gallina muy delicioso!', 1, NULL),
(68, 5, 'Sopa de CHORO y Langostinos', 50.00, 'storage/images/productos/sopa_de_choro_y_langostinos_20251030_180507.jpeg', 'Deliciosa sopa de choro para chuparse los dedos!', 1, NULL),
(69, 1, 'Hamburguesa con Chorizo', 33.00, 'storage/images/productos/hamburguesa_con_chorizo_20251030_180723.jpeg', 'Deliciosa hamburguesa con chorizo y Queso!', 1, NULL),
(71, 1, 'Hamburguesa con Mostaza y MIEL', 29.00, 'storage/images/productos/hamburguesa_con_mostaza_y_miel_20251030_181148.jpeg', 'para disfrutar en familia!', 1, NULL),
(72, 4, 'Hamburguesa con pollo Empanizado', 32.00, 'storage/images/productos/hamburguesa_con_pollo_empanizado_20251030_181328.jpeg', 'Perfecto para una tarde deliciosa!!', 1, NULL),
(73, 3, 'Ensalada con pollo', 12.00, 'storage/images/productos/ensalada_con_pollo_20251030_181614.jpeg', 'ensalada para acompañar', 1, NULL),
(74, 3, 'Ensalada de verduras y Brocoli', 15.00, 'storage/images/productos/ensalada_de_verduras_y_brocoli_20251030_181747.jpeg', 'ensalada para acompañar', 1, NULL),
(75, 3, 'Ensalada Griega', 14.00, 'storage/images/productos/ensalada_griega_20251030_181918.jpeg', 'ensalada con verduras y aceituna', 1, NULL),
(83, 1, 'Hamburguesa con mayonesa', 23.00, 'storage/images/productos/hamburguesa_con_mayonesa_20251031_192131.jpeg', 'Hamburguesa acompañado con ensalada', 1, NULL),
(84, 44, 'pie de manzana', 40.00, 'storage/images/productos/pie_de_manzana_20251031_192338.jpeg', 'pie de manzana', 1, NULL),
(86, 3, 'Ensaladas  de palta', 12.00, 'storage/images/productos/ensaladas_de_palta_20251031_201441.jpg', 'Ensalada de palta acompañado de tomate y cebolla', 1, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recursos_empresa`
--

CREATE TABLE `recursos_empresa` (
  `id_recurso` int(11) NOT NULL,
  `logo_url` varchar(255) DEFAULT NULL,
  `portada_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `recursos_empresa`
--

INSERT INTO `recursos_empresa` (`id_recurso`, `logo_url`, `portada_url`) VALUES
(1, 'storage/images/empresa/logo_diseno_sin_titulo_11_20251215_202552.png', 'storage/images/empresa/portada_maxresdefault_20251017_220632.jpg');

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

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `terminos`
--

CREATE TABLE `terminos` (
  `id_terminos` int(11) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `descripcion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `terminos`
--

INSERT INTO `terminos` (`id_terminos`, `titulo`, `descripcion`) VALUES
(1, 'Términos y Condiciones', '<p>Última actualización: Octubre 2025</p><p><br></p><p><strong>ACEPTACIÓN DE LOS TÉRMINOS</strong></p><p>Al utilizar nuestros servicios, confirmas que eres mayor de 18 años y que entiendes y aceptas estas condiciones. Si no estás de acuerdo con alguna parte, por favor no utilices la plataforma.</p><p><br></p><p><strong>SERVICIOS OFRECIDOS</strong></p><p>Ofrecemos productos alimenticios preparados, bebidas y combos disponibles para compra en línea, para consumo en tienda, retiro en mostrador o entrega a domicilio, según la disponibilidad de cada local. Nos reservamos el derecho de modificar, limitar o suspender temporalmente los servicios sin previo aviso, por mantenimiento o razones operativas.</p><p><br></p><p><strong>PEDIDOS Y PAGOS</strong></p><p>1. Los pedidos se confirman únicamente una vez que el pago ha sido procesado correctamente.</p><p>2. Los precios incluyen los impuestos de ley y pueden variar sin previo aviso.</p><p>3. En caso de cancelación por falta de stock o error en el sistema, se realizará la devolución del dinero por el mismo medio de pago utilizado.</p><p>4. Los métodos de pago aceptados se encuentran especificados en la plataforma al momento de hacer tu pedido.</p><p><br></p><p><strong>TIEMPOS DE ENTREGA</strong></p><p>Los tiempos de entrega pueden variar según la ubicación, tráfico, condiciones climáticas o disponibilidad del personal. [Nombre de la cadena] se esfuerza por entregar tus productos en el menor tiempo posible, pero no se responsabiliza por retrasos fuera de su control.</p><p><br></p><p><strong>POLÍTICA DE DEVOLUCIONES Y RECLAMOS</strong></p><p>Por tratarse de productos alimenticios perecibles, no se aceptan devoluciones una vez entregado el pedido. En caso de recibir un pedido incorrecto, incompleto o en mal estado, el cliente debe comunicarse con nuestro centro de atención dentro de los 30 minutos posteriores a la entrega para evaluar la situación y ofrecer una solución (reposición, cupón o reembolso parcial, según corresponda).</p><p><br></p><p><strong>PROMOCIONES Y CUPONES</strong></p><p>1. Los cupones y promociones son personales, de uso único y no acumulables con otras ofertas, salvo que se indique expresamente lo contrario.</p><p>2. Cada promoción tiene una fecha de vigencia y condiciones específicas que deben ser respetadas.</p><p>3. Nos reservamos el derecho de cancelar promociones en caso de detectar uso indebido o fraude.</p><p><br></p><p><strong>PROPIEDAD INTELECTUAL</strong></p><p>Todo el contenido de nuestra página web, aplicación y materiales promocionales (logotipos, imágenes, nombres comerciales y textos) es propiedad de [Nombre de la cadena de comida rápida] y está protegido por las leyes de propiedad intelectual. Queda prohibido su uso o reproducción sin autorización escrita.</p><p><br></p><p><strong>PROTECCIÓN DE DATOS PERSONALES</strong></p><p>La información que nos brindas será tratada conforme a nuestra Política de Privacidad, garantizando la seguridad y confidencialidad de tus datos. No compartimos información personal con terceros sin tu consentimiento, salvo por requerimientos legales o de entrega del pedido.</p><p><br></p><p><strong>MODIFICACIONES DE LOS TÉRMINOS</strong></p><p>Nos reservamos el derecho de actualizar o modificar estos Términos y Condiciones en cualquier momento. Las modificaciones serán efectivas desde su publicación en la plataforma.</p><p><br></p><p><strong>CONTACTO</strong></p><p>Si tienes dudas, reclamos o sugerencias, puedes comunicarte con nosotros a través de:</p><p>📧 correo@tuempresa.com</p><p>📞 (01) 123-4567</p><p>🕒 Horario de atención: Lunes a Domingo de 10:00 a.m. a 10:00 p.m.</p>');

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
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `administrador`
--
ALTER TABLE `administrador`
  ADD PRIMARY KEY (`id_admin`);

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indices de la tabla `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `cupon`
--
ALTER TABLE `cupon`
  ADD PRIMARY KEY (`id_cupon`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `id_producto` (`id_producto`),
  ADD KEY `fk_cupon_categoria` (`id_categoria`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id_detalle_pedido`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`),
  ADD KEY `fk_detalle_cupon` (`id_cupon_aplicado`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`);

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
-- Indices de la tabla `negocio`
--
ALTER TABLE `negocio`
  ADD PRIMARY KEY (`id_negocio`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `fk_pedido_carrito` (`id_carrito`);

--
-- Indices de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indices de la tabla `politicas`
--
ALTER TABLE `politicas`
  ADD PRIMARY KEY (`id_politicas`);

--
-- Indices de la tabla `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`),
  ADD KEY `fk_producto_negocio` (`id_negocio`);

--
-- Indices de la tabla `recursos_empresa`
--
ALTER TABLE `recursos_empresa`
  ADD PRIMARY KEY (`id_recurso`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `terminos`
--
ALTER TABLE `terminos`
  ADD PRIMARY KEY (`id_terminos`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `administrador`
--
ALTER TABLE `administrador`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT de la tabla `cupon`
--
ALTER TABLE `cupon`
  MODIFY `id_cupon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id_detalle_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `negocio`
--
ALTER TABLE `negocio`
  MODIFY `id_negocio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `pedido`
--
ALTER TABLE `pedido`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `politicas`
--
ALTER TABLE `politicas`
  MODIFY `id_politicas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `producto`
--
ALTER TABLE `producto`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT de la tabla `recursos_empresa`
--
ALTER TABLE `recursos_empresa`
  MODIFY `id_recurso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `terminos`
--
ALTER TABLE `terminos`
  MODIFY `id_terminos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cupon`
--
ALTER TABLE `cupon`
  ADD CONSTRAINT `cupon_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  ADD CONSTRAINT `fk_cupon_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`);

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_detalle_cupon` FOREIGN KEY (`id_cupon_aplicado`) REFERENCES `cupon` (`id_cupon`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `fk_producto_negocio` FOREIGN KEY (`id_negocio`) REFERENCES `negocio` (`id_negocio`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
