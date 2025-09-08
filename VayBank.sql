-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Сен 08 2025 г., 10:30
-- Версия сервера: 5.7.39
-- Версия PHP: 7.4.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `vaybank`
--

-- --------------------------------------------------------

--
-- Структура таблицы `accounts`
--

CREATE TABLE `accounts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `account_type_id` int(11) NOT NULL,
  `account_number` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `balance` decimal(15,2) DEFAULT '0.00',
  `currency` varchar(3) COLLATE utf8mb4_unicode_ci DEFAULT 'RUB',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `accounts`
--

INSERT INTO `accounts` (`id`, `user_id`, `account_type_id`, `account_number`, `balance`, `currency`, `is_active`, `created_at`) VALUES
(1, 1, 1, '40702810500000000001', '100000.00', 'RUB', 1, '2025-08-24 19:57:22'),
(2, 1, 2, '40702810500000000002', '50000.00', 'RUB', 1, '2025-08-24 19:57:22'),
(3, 1, 3, '40702810500000000003', '25000.00', 'RUB', 1, '2025-08-24 19:57:22'),
(4, 2, 1, '40702810500000000004', '44900.00', 'RUB', 1, '2025-08-24 19:57:22'),
(5, 2, 2, '40702810500000000005', '25000.00', 'RUB', 1, '2025-08-24 19:57:22'),
(6, 2, 3, '40702810500000000006', '15000.00', 'RUB', 1, '2025-08-24 19:57:22'),
(7, 3, 1, '40702810500000000007', '73979.00', 'RUB', 1, '2025-08-24 19:57:22'),
(8, 3, 2, '40702810500000000008', '40000.00', 'RUB', 1, '2025-08-24 19:57:22'),
(9, 3, 3, '40702810500000000009', '20000.00', 'RUB', 1, '2025-08-24 19:57:22');

-- --------------------------------------------------------

--
-- Структура таблицы `account_types`
--

CREATE TABLE `account_types` (
  `id` int(11) NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `account_types`
--

INSERT INTO `account_types` (`id`, `name`, `description`) VALUES
(1, 'Основной счет', 'Основной расчетный счет'),
(2, 'Накопительный счет', 'Счет для накоплений и сбережений'),
(3, 'Инвестиционный счет', 'Счет для операций с активами');

-- --------------------------------------------------------

--
-- Структура таблицы `assets`
--

CREATE TABLE `assets` (
  `id` int(11) NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `current_price` decimal(15,2) NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `assets`
--

INSERT INTO `assets` (`id`, `name`, `code`, `current_price`, `description`) VALUES
(1, 'UKSIVT-COIN', 'UKSIVT', '1250.00', 'Криптовалюта института'),
(2, 'UFA-COIN', 'UFA', '890.00', 'Городская криптовалюта'),
(3, 'Башкирский мёд', 'HONEY', '2100.00', 'Цифровой актив на основе меда'),
(4, 'Золотой слиток', 'GOLD', '4750.00', 'Цифровое золото');

-- --------------------------------------------------------

--
-- Структура таблицы `asset_transactions`
--

CREATE TABLE `asset_transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `asset_id` int(11) NOT NULL,
  `transaction_type` enum('buy','sell') COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` decimal(15,8) NOT NULL,
  `price_per_unit` decimal(15,2) NOT NULL,
  `total_amount` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `asset_transactions`
--

INSERT INTO `asset_transactions` (`id`, `user_id`, `asset_id`, `transaction_type`, `quantity`, `price_per_unit`, `total_amount`, `created_at`) VALUES
(1, 1, 1, 'buy', '15.00000000', '1200.00', '18000.00', '2025-08-24 19:57:22'),
(2, 1, 2, 'buy', '8.00000000', '850.00', '6800.00', '2025-08-24 19:57:22'),
(3, 2, 4, 'buy', '2.00000000', '4700.00', '9400.00', '2025-08-24 19:57:22');

-- --------------------------------------------------------

--
-- Структура таблицы `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category` enum('food','transport','shopping','entertainment','housing','health','education','other') COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `expenses`
--

INSERT INTO `expenses` (`id`, `user_id`, `category`, `amount`, `description`, `date`, `created_at`) VALUES
(1, 1, 'food', '15200.00', 'Продукты на месяц', '2023-12-15', '2025-08-30 19:15:59'),
(2, 1, 'transport', '8500.00', 'Бензин и такси', '2023-12-10', '2025-08-30 19:15:59'),
(3, 1, 'shopping', '12000.00', 'Одежда и техника', '2023-12-05', '2025-08-30 19:15:59'),
(4, 1, 'entertainment', '4300.00', 'Кино и рестораны', '2023-12-20', '2025-08-30 19:15:59'),
(5, 1, 'housing', '7800.00', 'Коммунальные услуги', '2023-12-01', '2025-08-30 19:15:59'),
(6, 2, 'food', '15200.00', 'Продукты на месяц', '2023-12-15', '2025-08-30 19:29:05'),
(7, 2, 'transport', '18500.00', 'Бензин и такси', '2023-12-10', '2025-08-30 19:29:05'),
(8, 2, 'shopping', '12000.00', 'Одежда и техника', '2023-12-05', '2025-08-30 19:29:05'),
(9, 2, 'entertainment', '43000.00', 'Кино и рестораны', '2023-12-20', '2025-08-30 19:29:05'),
(10, 2, 'housing', '78000.00', 'Коммунальные услуги', '2023-12-01', '2025-08-30 19:29:05'),
(11, 4, 'food', '150200.00', 'Продукты на месяц', '2023-12-15', '2025-08-31 12:14:23'),
(12, 4, 'transport', '850000.00', 'Бензин и такси', '2023-12-10', '2025-08-31 12:14:23'),
(13, 4, 'shopping', '120000.00', 'Одежда и техника', '2023-12-05', '2025-08-31 12:14:23'),
(14, 4, 'entertainment', '43000.00', 'Кино и рестораны', '2023-12-20', '2025-08-31 12:14:23'),
(15, 4, 'housing', '78000.00', 'Коммунальные услуги', '2023-12-01', '2025-08-31 12:14:23');

-- --------------------------------------------------------

--
-- Структура таблицы `incomes`
--

CREATE TABLE `incomes` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `incomes`
--

INSERT INTO `incomes` (`id`, `user_id`, `category_id`, `amount`, `description`, `date`, `created_at`) VALUES
(1, 2, 1, '125000.00', 'Зарплата за декабрь', '2023-12-25', '2025-08-30 19:45:42'),
(2, 2, 2, '35000.00', 'Веб-разработка проекта', '2023-12-20', '2025-08-30 19:45:42'),
(3, 2, 3, '15800.00', 'Дивиденды по акциям', '2023-12-15', '2025-08-30 19:45:42'),
(4, 2, 4, '42000.00', 'Аренда квартиры', '2023-12-10', '2025-08-30 19:45:42'),
(5, 2, 5, '8700.00', 'Подарки на праздники', '2023-12-05', '2025-08-30 19:45:42'),
(6, 4, 2, '5000.00', 'Третий квартал', '2023-12-25', '2025-08-30 21:00:00');

-- --------------------------------------------------------

--
-- Структура таблицы `income_categories`
--

CREATE TABLE `income_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `income_categories`
--

INSERT INTO `income_categories` (`id`, `name`, `icon`, `created_at`) VALUES
(1, 'Основная работа', '💼', '2025-08-30 19:45:10'),
(2, 'Фриланс проекты', '🚀', '2025-08-30 19:45:10'),
(3, 'Инвестиции', '📈', '2025-08-30 19:45:10'),
(4, 'Аренда жилья', '🏠', '2025-08-30 19:45:10'),
(5, 'Дополнительные доходы', '🎁', '2025-08-30 19:45:10'),
(6, 'Бизнес', '🏢', '2025-08-30 19:45:10'),
(7, 'Подарки', '🎁', '2025-08-30 19:45:10');

-- --------------------------------------------------------

--
-- Структура таблицы `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`) VALUES
(1, 'user', 'Обычный пользователь'),
(2, 'admin', 'Администратор системы');

-- --------------------------------------------------------

--
-- Структура таблицы `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `from_account_id` int(11) DEFAULT NULL,
  `to_account_id` int(11) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `transaction_type` enum('transfer','deposit','withdrawal','asset_purchase','asset_sale') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('pending','completed','failed') COLLATE utf8mb4_unicode_ci DEFAULT 'completed',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `transactions`
--

INSERT INTO `transactions` (`id`, `from_account_id`, `to_account_id`, `amount`, `transaction_type`, `description`, `status`, `created_at`) VALUES
(1, 1, 2, '10000.00', 'transfer', 'Перевод на накопительный счет', 'completed', '2025-08-24 19:57:22'),
(2, 4, 5, '5000.00', 'transfer', 'Накопления', 'completed', '2025-08-24 19:57:22'),
(3, 2, 1, '5000.00', 'transfer', 'Снятие с накопительного счета', 'completed', '2025-08-24 19:57:22'),
(4, NULL, 3, '18000.00', 'asset_purchase', 'Покупка UKSIVT-COIN', 'completed', '2025-08-24 19:57:22'),
(5, NULL, 6, '9400.00', 'asset_purchase', 'Покупка GOLD', 'completed', '2025-08-24 19:57:22');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `patronymic` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` int(11) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `patronymic`, `email`, `password`, `role_id`, `created_at`) VALUES
(1, 'Иван', 'Иванов', 'Иванович', 'admin@vaybank.ru', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 2, '2025-08-24 19:57:22'),
(2, 'Мария', 'Петрова', 'Сергеевна', 'maria@mail.ru', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1, '2025-08-24 19:57:22'),
(3, 'Алексей', 'Сидоров', 'Дмитриевич', 'alex@mail.ru', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1, '2025-08-24 19:57:22'),
(4, 'Ильшат', 'Конаков', 'Константинович', 'kosta@mail.ru', '$2y$10$Jr56LHHdyQ7y1F90LnFhMuPrcAuD52y6mk4m6EkayUsmforKKi5ua', 1, '2025-08-30 21:45:39');

-- --------------------------------------------------------

--
-- Структура таблицы `user_assets`
--

CREATE TABLE `user_assets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `asset_id` int(11) NOT NULL,
  `quantity` decimal(15,8) DEFAULT '0.00000000',
  `purchase_price` decimal(15,2) DEFAULT NULL,
  `purchased_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `user_assets`
--

INSERT INTO `user_assets` (`id`, `user_id`, `asset_id`, `quantity`, `purchase_price`, `purchased_at`) VALUES
(1, 1, 1, '15.00000000', '1200.00', '2025-08-24 19:57:22'),
(2, 1, 2, '8.00000000', '850.00', '2025-08-24 19:57:22'),
(3, 1, 3, '3.00000000', '2000.00', '2025-08-24 19:57:22'),
(4, 2, 1, '14.00000000', '1300.00', '2025-08-24 19:57:22'),
(5, 2, 4, '2.00000000', '4700.00', '2025-08-24 19:57:22'),
(6, 3, 2, '20.00000000', '800.00', '2025-08-24 19:57:22'),
(7, 3, 3, '5.00000000', '2050.00', '2025-08-24 19:57:22');

-- --------------------------------------------------------

--
-- Структура таблицы `user_goals`
--

CREATE TABLE `user_goals` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_amount` decimal(12,2) NOT NULL,
  `current_amount` decimal(12,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `user_goals`
--

INSERT INTO `user_goals` (`id`, `user_id`, `name`, `target_amount`, `current_amount`, `created_at`, `updated_at`) VALUES
(1, 2, 'Автомобиль', '10.00', '0.00', '2025-08-30 20:29:15', '2025-08-30 21:01:15'),
(2, 2, 'Отпуск', '150000.00', '0.00', '2025-08-30 20:29:15', '2025-08-30 20:29:15'),
(3, 2, 'Ремонт', '200000.00', '0.00', '2025-08-30 20:29:15', '2025-08-30 20:29:15'),
(4, 2, 'велик', '0.00', '0.00', '2025-08-30 20:29:26', '2025-08-30 20:29:26'),
(5, 2, '', '200.00', '0.00', '2025-08-30 20:29:37', '2025-08-30 20:31:39'),
(6, 2, 'телек', '0.00', '0.00', '2025-08-30 20:31:01', '2025-08-30 20:31:01'),
(7, 2, 'шаурма', '250.00', '0.00', '2025-08-30 20:38:01', '2025-08-30 20:38:01'),
(8, 4, 'Автомобиль', '500000.00', '0.00', '2025-08-31 10:24:16', '2025-08-31 10:24:16'),
(9, 4, 'Отпуск', '150000.00', '0.00', '2025-08-31 10:24:16', '2025-08-31 10:24:16'),
(10, 4, 'Ремонт', '200000.00', '0.00', '2025-08-31 10:24:16', '2025-08-31 10:24:16'),
(11, 3, 'Автомобиль', '500000.00', '0.00', '2025-08-31 10:32:49', '2025-08-31 10:32:49'),
(12, 3, 'Отпуск', '150000.00', '0.00', '2025-08-31 10:32:49', '2025-08-31 10:32:49'),
(13, 3, 'Ремонт', '200000.00', '0.00', '2025-08-31 10:32:49', '2025-08-31 10:32:49');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `account_number` (`account_number`),
  ADD KEY `account_type_id` (`account_type_id`),
  ADD KEY `idx_accounts_user_id` (`user_id`),
  ADD KEY `idx_accounts_number` (`account_number`);

--
-- Индексы таблицы `account_types`
--
ALTER TABLE `account_types`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Индексы таблицы `asset_transactions`
--
ALTER TABLE `asset_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `asset_id` (`asset_id`);

--
-- Индексы таблицы `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Индексы таблицы `incomes`
--
ALTER TABLE `incomes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Индексы таблицы `income_categories`
--
ALTER TABLE `income_categories`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Индексы таблицы `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `from_account_id` (`from_account_id`),
  ADD KEY `to_account_id` (`to_account_id`),
  ADD KEY `idx_transactions_dates` (`created_at`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `idx_users_email` (`email`);

--
-- Индексы таблицы `user_assets`
--
ALTER TABLE `user_assets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `asset_id` (`asset_id`),
  ADD KEY `idx_user_assets_user` (`user_id`);

--
-- Индексы таблицы `user_goals`
--
ALTER TABLE `user_goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT для таблицы `account_types`
--
ALTER TABLE `account_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `assets`
--
ALTER TABLE `assets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `asset_transactions`
--
ALTER TABLE `asset_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT для таблицы `incomes`
--
ALTER TABLE `incomes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT для таблицы `income_categories`
--
ALTER TABLE `income_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT для таблицы `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT для таблицы `user_assets`
--
ALTER TABLE `user_assets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `user_goals`
--
ALTER TABLE `user_goals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `accounts`
--
ALTER TABLE `accounts`
  ADD CONSTRAINT `accounts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `accounts_ibfk_2` FOREIGN KEY (`account_type_id`) REFERENCES `account_types` (`id`);

--
-- Ограничения внешнего ключа таблицы `asset_transactions`
--
ALTER TABLE `asset_transactions`
  ADD CONSTRAINT `asset_transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `asset_transactions_ibfk_2` FOREIGN KEY (`asset_id`) REFERENCES `assets` (`id`);

--
-- Ограничения внешнего ключа таблицы `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Ограничения внешнего ключа таблицы `incomes`
--
ALTER TABLE `incomes`
  ADD CONSTRAINT `incomes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `incomes_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `income_categories` (`id`);

--
-- Ограничения внешнего ключа таблицы `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`from_account_id`) REFERENCES `accounts` (`id`),
  ADD CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`to_account_id`) REFERENCES `accounts` (`id`);

--
-- Ограничения внешнего ключа таблицы `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);

--
-- Ограничения внешнего ключа таблицы `user_assets`
--
ALTER TABLE `user_assets`
  ADD CONSTRAINT `user_assets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_assets_ibfk_2` FOREIGN KEY (`asset_id`) REFERENCES `assets` (`id`);

--
-- Ограничения внешнего ключа таблицы `user_goals`
--
ALTER TABLE `user_goals`
  ADD CONSTRAINT `user_goals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
