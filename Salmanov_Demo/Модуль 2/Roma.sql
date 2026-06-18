-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3307
-- Время создания: Июн 18 2026 г., 21:53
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
-- База данных: `Roma`
--

-- --------------------------------------------------------

--
-- Структура таблицы `Customer`
--

CREATE TABLE `Customer` (
  `id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `inn` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `addres` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salesman` tinyint(1) DEFAULT '0',
  `buyer` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Customer`
--

INSERT INTO `Customer` (`id`, `name`, `inn`, `addres`, `phone`, `salesman`, `buyer`) VALUES
('000000001', '\"ООО \\\"Поставка\\\"\"', NULL, '\"г.Пятигорск\"', '\"+79198634592\"', 0, 0),
('000000002', 'ООО \\\"Поставка', '', '\"г.Пятигорск\"', '+79198634592', 0, 0),
('CUST-001', 'ООО \"Поставка\"', '', 'г.Пятигорск', '+79198634592', 1, 1),
('CUST-002', 'ООО \"Кинотеатр Квант\"', '26320045123', 'г. Железноводск, ул. Мира, 123', '+79884581555', 1, 0),
('CUST-003', 'ООО \"Ромашка\"', '4140784214', 'г. Омск, ул. Строителей, 294', '+79882584546', 0, 1),
('CUST-008', 'ООО \"Новый JDTO\"', '26320045111', 'г. Железноводсу', '+79884581555', 1, 0),
('CUST-009', 'ООО \"Ипподром\"', '5874045632', 'г. Уфа, ул. Набережная,  37', '+79627486389', 1, 1),
('CUST-010', 'ООО \"Ассоль\"', '2629011278', 'г. Калуга, ул. Пушкина, 94', '+79184572398', 0, 1);

-- --------------------------------------------------------

--
-- Структура таблицы `Manufacturing`
--

CREATE TABLE `Manufacturing` (
  `manuf_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prod_date` date NOT NULL,
  `spec_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prod_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `made_qty` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Manufacturing`
--

INSERT INTO `Manufacturing` (`manuf_id`, `prod_date`, `spec_code`, `prod_id`, `made_qty`) VALUES
('MAN-0001', '2025-06-09', 'SPEC-001', 'PRD-001', '1.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Materials`
--

CREATE TABLE `Materials` (
  `mat_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mat_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `measure_unit` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Materials`
--

INSERT INTO `Materials` (`mat_code`, `mat_name`, `measure_unit`, `unit_price`) VALUES
('MAT-0001', 'Молоко нормализованное', 'кг', '40.00'),
('MAT-0002', 'Закваска сметанная', 'кг', '10.00');

-- --------------------------------------------------------

--
-- Структура таблицы `OrderDetails`
--

CREATE TABLE `OrderDetails` (
  `detail_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prod_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qty` decimal(12,2) NOT NULL,
  `price_at_moment` decimal(12,2) NOT NULL,
  `line_total` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `OrderDetails`
--

INSERT INTO `OrderDetails` (`detail_id`, `order_id`, `prod_code`, `qty`, `price_at_moment`, `line_total`) VALUES
('DET-0001', 'ORD-0002', 'PRD-002', '12.00', '80.00', '960.00'),
('DET-0002', 'ORD-0002', 'PRD-003', '9.00', '82.00', '738.00'),
('DET-0003', 'ORD-0002', 'PRD-004', '10.00', '79.00', '790.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Orders`
--

CREATE TABLE `Orders` (
  `order_num` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_dt` date NOT NULL,
  `buyer_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `executor_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_sum` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Orders`
--

INSERT INTO `Orders` (`order_num`, `order_dt`, `buyer_id`, `executor_id`, `total_sum`) VALUES
('ORD-0002', '2025-06-06', 'CUST-010', 'CUST-001', '2488.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Products`
--

CREATE TABLE `Products` (
  `prod_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prod_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `measure` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `current_price` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Products`
--

INSERT INTO `Products` (`prod_id`, `prod_name`, `measure`, `current_price`) VALUES
('PRD-001', 'Сметана классическая 15% 540г.', 'шт', '89.00'),
('PRD-002', 'Кефир 2,5% 900г.', 'шт', '80.00'),
('PRD-003', 'Кефир 3,2% 900г.', 'шт', '82.00'),
('PRD-004', 'Молоко 2,5% 900г.', 'шт', '70.00');

-- --------------------------------------------------------

--
-- Структура таблицы `Specifications`
--

CREATE TABLE `Specifications` (
  `spec_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `spec_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_product` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `maker` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `Specifications`
--

INSERT INTO `Specifications` (`spec_id`, `spec_name`, `target_product`, `maker`) VALUES
('SPEC-001', 'Основная Сметана 15%', 'PRD-001', 'ООО Молочный комбинат \"Полесье\"');

-- --------------------------------------------------------

--
-- Структура таблицы `SpecMaterials`
--

CREATE TABLE `SpecMaterials` (
  `spec_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mat_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `need_qty` decimal(12,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `SpecMaterials`
--

INSERT INTO `SpecMaterials` (`spec_id`, `mat_id`, `need_qty`) VALUES
('SPEC-001', 'MAT-0001', '0.9000'),
('SPEC-001', 'MAT-0002', '0.0700');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `Customer`
--
ALTER TABLE `Customer`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `Manufacturing`
--
ALTER TABLE `Manufacturing`
  ADD PRIMARY KEY (`manuf_id`),
  ADD KEY `idx_manuf_spec` (`spec_code`),
  ADD KEY `idx_manuf_prod` (`prod_id`);

--
-- Индексы таблицы `Materials`
--
ALTER TABLE `Materials`
  ADD PRIMARY KEY (`mat_code`);

--
-- Индексы таблицы `OrderDetails`
--
ALTER TABLE `OrderDetails`
  ADD PRIMARY KEY (`detail_id`),
  ADD KEY `idx_detail_order` (`order_id`),
  ADD KEY `idx_detail_product` (`prod_code`);

--
-- Индексы таблицы `Orders`
--
ALTER TABLE `Orders`
  ADD PRIMARY KEY (`order_num`),
  ADD KEY `idx_buyer` (`buyer_id`),
  ADD KEY `idx_executor` (`executor_id`);

--
-- Индексы таблицы `Products`
--
ALTER TABLE `Products`
  ADD PRIMARY KEY (`prod_id`);

--
-- Индексы таблицы `Specifications`
--
ALTER TABLE `Specifications`
  ADD PRIMARY KEY (`spec_id`),
  ADD KEY `fk_spec_prod` (`target_product`);

--
-- Индексы таблицы `SpecMaterials`
--
ALTER TABLE `SpecMaterials`
  ADD PRIMARY KEY (`spec_id`,`mat_id`),
  ADD KEY `idx_specmat_spec` (`spec_id`),
  ADD KEY `idx_specmat_mat` (`mat_id`);

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `Manufacturing`
--
ALTER TABLE `Manufacturing`
  ADD CONSTRAINT `fk_manuf_product` FOREIGN KEY (`prod_id`) REFERENCES `Products` (`prod_id`),
  ADD CONSTRAINT `fk_manuf_spec` FOREIGN KEY (`spec_code`) REFERENCES `Specifications` (`spec_id`);

--
-- Ограничения внешнего ключа таблицы `OrderDetails`
--
ALTER TABLE `OrderDetails`
  ADD CONSTRAINT `fk_detail_order` FOREIGN KEY (`order_id`) REFERENCES `Orders` (`order_num`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_detail_product` FOREIGN KEY (`prod_code`) REFERENCES `Products` (`prod_id`);

--
-- Ограничения внешнего ключа таблицы `Orders`
--
ALTER TABLE `Orders`
  ADD CONSTRAINT `fk_order_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `Customer` (`id`),
  ADD CONSTRAINT `fk_order_executor` FOREIGN KEY (`executor_id`) REFERENCES `Customer` (`id`);

--
-- Ограничения внешнего ключа таблицы `Specifications`
--
ALTER TABLE `Specifications`
  ADD CONSTRAINT `fk_spec_product` FOREIGN KEY (`target_product`) REFERENCES `Products` (`prod_id`);

--
-- Ограничения внешнего ключа таблицы `SpecMaterials`
--
ALTER TABLE `SpecMaterials`
  ADD CONSTRAINT `fk_specmat_material` FOREIGN KEY (`mat_id`) REFERENCES `Materials` (`mat_code`),
  ADD CONSTRAINT `fk_specmat_spec` FOREIGN KEY (`spec_id`) REFERENCES `Specifications` (`spec_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
