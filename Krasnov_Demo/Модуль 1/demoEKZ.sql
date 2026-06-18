-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3307
-- Время создания: Июн 18 2026 г., 18:57
-- Версия сервера: 5.7.39
-- Версия PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `demoEKZ`
--

-- --------------------------------------------------------

--
-- Структура таблицы `Customer`
--

CREATE TABLE `Customer` (
  `customer_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inn` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_salesman` tinyint(1) DEFAULT '0',
  `is_buyer` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Структура таблицы `CustomerOrder`
--

CREATE TABLE `CustomerOrder` (
  `order_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_date` date NOT NULL,
  `customer_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `executor_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_amount` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `CustomerOrder`
--

INSERT INTO `CustomerOrder` (`order_id`, `order_date`, `customer_id`, `executor_id`, `total_amount`) VALUES
('ORD-000002', '2025-06-06', '000000010', '000000001', '2488.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Material`
--

CREATE TABLE `Material` (
  `material_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `current_price` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Material`
--

INSERT INTO `Material` (`material_id`, `name`, `unit`, `current_price`) VALUES
('MAT-000001', 'Молоко нормализованное', 'кг', '40.00'),
('MAT-000002', 'Закваска сметанная', 'кг', '10.00');

-- --------------------------------------------------------

--
-- Структура таблицы `OrderItem`
--

CREATE TABLE `OrderItem` (
  `order_item_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `price_at_order` decimal(12,2) NOT NULL,
  `total` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `OrderItem`
--

INSERT INTO `OrderItem` (`order_item_id`, `order_id`, `product_id`, `quantity`, `price_at_order`, `total`) VALUES
('OI-000001', 'ORD-000002', 'PRD-000002', '12.00', '80.00', '960.00'),
('OI-000002', 'ORD-000002', 'PRD-000003', '9.00', '82.00', '738.00'),
('OI-000003', 'ORD-000002', 'PRD-000004', '10.00', '79.00', '790.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Product`
--

CREATE TABLE `Product` (
  `product_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `current_price` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Product`
--

INSERT INTO `Product` (`product_id`, `name`, `unit`, `current_price`) VALUES
('PRD-000001', 'Сметана классическая 15% 540г.', 'шт', '89.00'),
('PRD-000002', 'Кефир 2,5% 900г.', 'шт', '80.00'),
('PRD-000003', 'Кефир 3,2% 900г.', 'шт', '82.00'),
('PRD-000004', 'Молоко 2,5% 900г.', 'шт', '70.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Production`
--

CREATE TABLE `Production` (
  `production_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `production_date` date NOT NULL,
  `specification_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_quantity` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Production`
--

INSERT INTO `Production` (`production_id`, `production_date`, `specification_id`, `product_id`, `product_quantity`) VALUES
('PRD-000001', '2025-06-09', 'SPEC-000001', 'PRD-000001', '1.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Specification`
--

CREATE TABLE `Specification` (
  `specification_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `manufacturer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Specification`
--

INSERT INTO `Specification` (`specification_id`, `name`, `product_id`, `manufacturer`) VALUES
('SPEC-000001', 'Основная Сметана 15%', 'PRD-000001', 'ООО Молочный комбинат \"Полесье\"');

-- --------------------------------------------------------

--
-- Структура таблицы `SpecificationMaterial`
--

CREATE TABLE `SpecificationMaterial` (
  `specification_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `material_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` decimal(12,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `SpecificationMaterial`
--

INSERT INTO `SpecificationMaterial` (`specification_id`, `material_id`, `quantity`) VALUES
('SPEC-000001', 'MAT-000001', '0.9000'),
('SPEC-000001', 'MAT-000002', '0.0700');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `Customer`
--
ALTER TABLE `Customer`
  ADD PRIMARY KEY (`customer_id`);

--
-- Индексы таблицы `CustomerOrder`
--
ALTER TABLE `CustomerOrder`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `idx_order_customer` (`customer_id`),
  ADD KEY `idx_order_executor` (`executor_id`);

--
-- Индексы таблицы `Material`
--
ALTER TABLE `Material`
  ADD PRIMARY KEY (`material_id`);

--
-- Индексы таблицы `OrderItem`
--
ALTER TABLE `OrderItem`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `idx_orderitem_order` (`order_id`),
  ADD KEY `idx_orderitem_product` (`product_id`);

--
-- Индексы таблицы `Product`
--
ALTER TABLE `Product`
  ADD PRIMARY KEY (`product_id`);

--
-- Индексы таблицы `Production`
--
ALTER TABLE `Production`
  ADD PRIMARY KEY (`production_id`),
  ADD KEY `idx_production_spec` (`specification_id`),
  ADD KEY `idx_production_product` (`product_id`);

--
-- Индексы таблицы `Specification`
--
ALTER TABLE `Specification`
  ADD PRIMARY KEY (`specification_id`),
  ADD KEY `fk_spec_product` (`product_id`);

--
-- Индексы таблицы `SpecificationMaterial`
--
ALTER TABLE `SpecificationMaterial`
  ADD PRIMARY KEY (`specification_id`,`material_id`),
  ADD KEY `idx_specmat_spec` (`specification_id`),
  ADD KEY `idx_specmat_material` (`material_id`);

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `CustomerOrder`
--
ALTER TABLE `CustomerOrder`
  ADD CONSTRAINT `fk_order_customer` FOREIGN KEY (`customer_id`) REFERENCES `Customer` (`customer_id`),
  ADD CONSTRAINT `fk_order_executor` FOREIGN KEY (`executor_id`) REFERENCES `Customer` (`customer_id`);

--
-- Ограничения внешнего ключа таблицы `OrderItem`
--
ALTER TABLE `OrderItem`
  ADD CONSTRAINT `fk_orderitem_order` FOREIGN KEY (`order_id`) REFERENCES `CustomerOrder` (`order_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_orderitem_product` FOREIGN KEY (`product_id`) REFERENCES `Product` (`product_id`);

--
-- Ограничения внешнего ключа таблицы `Production`
--
ALTER TABLE `Production`
  ADD CONSTRAINT `fk_production_product` FOREIGN KEY (`product_id`) REFERENCES `Product` (`product_id`),
  ADD CONSTRAINT `fk_production_spec` FOREIGN KEY (`specification_id`) REFERENCES `Specification` (`specification_id`);

--
-- Ограничения внешнего ключа таблицы `Specification`
--
ALTER TABLE `Specification`
  ADD CONSTRAINT `fk_spec_product` FOREIGN KEY (`product_id`) REFERENCES `Product` (`product_id`);

--
-- Ограничения внешнего ключа таблицы `SpecificationMaterial`
--
ALTER TABLE `SpecificationMaterial`
  ADD CONSTRAINT `fk_specmat_material` FOREIGN KEY (`material_id`) REFERENCES `Material` (`material_id`),
  ADD CONSTRAINT `fk_specmat_spec` FOREIGN KEY (`specification_id`) REFERENCES `Specification` (`specification_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
