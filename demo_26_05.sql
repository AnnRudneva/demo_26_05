-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Ноя 13 2025 г., 15:17
-- Версия сервера: 8.0.30
-- Версия PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `demo_26_05`
--

DELIMITER $$
--
-- Функции
--
CREATE DEFINER=`root`@`%` FUNCTION `count_material` (`product` INT, `material` INT, `number` INT, `p1` DECIMAL(6,2), `p2` DECIMAL(6,2)) RETURNS DECIMAL(6,2)  begin
declare pr,mat,res decimal(6,2);

select koef from product_type where id = product into pr;
select brak from material_type where id = material into mat;
select pr * p1 * p2 *(1 + mat) * number into res;
return res;
end$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Структура таблицы `material`
--

CREATE TABLE `material` (
  `id` int NOT NULL,
  `name` text,
  `type_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `material_type`
--

CREATE TABLE `material_type` (
  `id` int NOT NULL,
  `name` text,
  `brak` decimal(6,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `material_type`
--

INSERT INTO `material_type` (`id`, `name`, `brak`) VALUES
(2, 'Тип материала 1', '0.00'),
(3, 'Тип материала 2', '0.01'),
(4, 'Тип материала 3', '0.00'),
(5, 'Тип материала 4', '0.01'),
(6, 'Тип материала 5', '0.00');

-- --------------------------------------------------------

--
-- Структура таблицы `orders`
--

CREATE TABLE `orders` (
  `id` int NOT NULL,
  `product_id` int DEFAULT NULL,
  `partner_id` int DEFAULT NULL,
  `number` int DEFAULT NULL,
  `sale_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `orders`
--

INSERT INTO `orders` (`id`, `product_id`, `partner_id`, `number`, `sale_date`) VALUES
(1, 1, 1, 15500, '2023-03-23'),
(2, 3, 1, 12350, '2023-12-18'),
(3, 4, 1, 37400, '2024-06-07'),
(4, 2, 2, 35000, '2022-12-02'),
(5, 5, 2, 1250, '2023-05-17'),
(6, 3, 2, 1000, '2024-06-07'),
(7, 1, 2, 7550, '2024-07-01'),
(8, 1, 3, 7250, '2023-01-22'),
(9, 2, 3, 2500, '2024-07-05'),
(10, 4, 4, 59050, '2023-03-20'),
(11, 3, 4, 37200, '2024-03-12'),
(12, 5, 4, 4500, '2024-05-14'),
(13, 3, 5, 50000, '2023-09-19'),
(14, 4, 5, 670000, '2023-11-10'),
(15, 1, 5, 35000, '2024-04-15'),
(16, 2, 5, 25000, '2024-06-12');

-- --------------------------------------------------------

--
-- Структура таблицы `partner`
--

CREATE TABLE `partner` (
  `id` int NOT NULL,
  `type_id` int DEFAULT NULL,
  `name` text,
  `director` text,
  `email` text,
  `phone` text,
  `address` text,
  `inn` text,
  `rating` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `partner`
--

INSERT INTO `partner` (`id`, `type_id`, `name`, `director`, `email`, `phone`, `address`, `inn`, `rating`) VALUES
(1, 1, 'База Строитель', 'Иванова Александра Ивановна', 'aleksandraivanova@ml.ru', '493 123 45 67', '652050, Кемеровская область, город Юрга, ул. Лесная, 15', '2222455179', 7),
(2, 2, 'Паркет 29', 'Петров Василий Петрович', 'vppetrov@vl.ru', '987 123 56 78', '164500, Архангельская область, город Северодвинск, ул. Строителей, 18', '3333888520', 7),
(3, 3, 'Стройсервис', 'Соловьев Андрей Николаевич', 'ansolovev@st.ru', '812 223 32 00', '188910, Ленинградская область, город Приморск, ул. Парковая, 21', '4440391035', 7),
(4, 4, 'Ремонт и отделка', 'Воробьева Екатерина Валерьевна', 'ekaterina.vorobeva@ml.ru', '444 222 33 11', '143960, Московская область, город Реутов, ул. Свободы, 51', '1111520857', 5),
(5, 1, 'МонтажПро', 'Степанов Степан Сергеевич', '912 888 33 33', '912 888 33 33', '309500, Белгородская область, город Старый Оскол, ул. Рабочая, 122', '5552431140', 20),
(6, 2, 'Ruda', 'Руднева Анна Алексеевна', '79037830924', '79037830924', 'лялялля', NULL, 23),
(9, 1, 'loverepublic', 'таркова Татьяна Игоревна', '79037829056', '79037829056', 'авиапарк', NULL, 2);

-- --------------------------------------------------------

--
-- Структура таблицы `patner_type`
--

CREATE TABLE `patner_type` (
  `id` int NOT NULL,
  `name` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `patner_type`
--

INSERT INTO `patner_type` (`id`, `name`) VALUES
(1, 'ЗАО'),
(2, 'ООО'),
(3, 'ПАО'),
(4, 'ОАО');

-- --------------------------------------------------------

--
-- Структура таблицы `product`
--

CREATE TABLE `product` (
  `id` int NOT NULL,
  `type_id` int DEFAULT NULL,
  `name` text,
  `article` text,
  `min_pricec` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `product`
--

INSERT INTO `product` (`id`, `type_id`, `name`, `article`, `min_pricec`) VALUES
(1, 4, 'Паркетная доска Ясень темный однополосная 14 мм', '8758385', '4456.90'),
(2, 4, 'Инженерная доска Дуб Французская елка однополосная 12 мм', '8858958', '7330.99'),
(3, 2, 'Ламинат Дуб дымчато-белый 33 класс 12 мм', '7750282', '1799.33'),
(4, 2, 'Ламинат Дуб серый 32 класс 8 мм с фаской', '7028748', '3890.41'),
(5, 5, 'Пробковое напольное клеевое покрытие 32 класс 4 мм', '5012543', '5450.59');

-- --------------------------------------------------------

--
-- Структура таблицы `product_type`
--

CREATE TABLE `product_type` (
  `id` int NOT NULL,
  `name` text,
  `koef` decimal(6,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `product_type`
--

INSERT INTO `product_type` (`id`, `name`, `koef`) VALUES
(2, 'Ламинат', '2.35'),
(3, 'Массивная доска', '5.15'),
(4, 'Паркетная доска', '4.34'),
(5, 'Пробковое покрытие', '1.50');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `material`
--
ALTER TABLE `material`
  ADD PRIMARY KEY (`id`),
  ADD KEY `type_id` (`type_id`);

--
-- Индексы таблицы `material_type`
--
ALTER TABLE `material_type`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `partner_id` (`partner_id`);

--
-- Индексы таблицы `partner`
--
ALTER TABLE `partner`
  ADD PRIMARY KEY (`id`),
  ADD KEY `type_id` (`type_id`);

--
-- Индексы таблицы `patner_type`
--
ALTER TABLE `patner_type`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `type_id` (`type_id`);

--
-- Индексы таблицы `product_type`
--
ALTER TABLE `product_type`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `material`
--
ALTER TABLE `material`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `material_type`
--
ALTER TABLE `material_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT для таблицы `partner`
--
ALTER TABLE `partner`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT для таблицы `patner_type`
--
ALTER TABLE `patner_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `product`
--
ALTER TABLE `product`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `product_type`
--
ALTER TABLE `product_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `material`
--
ALTER TABLE `material`
  ADD CONSTRAINT `material_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `material_type` (`id`);

--
-- Ограничения внешнего ключа таблицы `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`partner_id`) REFERENCES `partner` (`id`);

--
-- Ограничения внешнего ключа таблицы `partner`
--
ALTER TABLE `partner`
  ADD CONSTRAINT `partner_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `patner_type` (`id`);

--
-- Ограничения внешнего ключа таблицы `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `product_type` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
