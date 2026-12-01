CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` varchar(255) NOT NULL,
  `category` enum('aires','ventiladores') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `products` (`id`, `name`, `image`, `category`, `price`, `active`) VALUES
(1, 'Aire Acondicionado Comfee Split', 'https://http2.mlstatic.com/D_NQ_NP_2X_703362-MLA11000000000_000000-F.webp', 'aires', '639000.00', 1),
(2, 'Aire Acondicionado Comfee Inverte', 'https://http2.mlstatic.com/D_NQ_NP_2X_763857-MLA11000000000_000000-F.webp', 'aires', '829000.00', 1),
(3, 'Aire Acondicionado Hisense Inverte', 'https://http2.mlstatic.com/D_NQ_NP_2X_877957-MLA96000000000_000000-F.webp', 'aires', '1129000.00', 1),
(4, 'Aire Split Philco Frío/Calor 3400W', 'https://images.unsplash.com/photo-1631545806609-35d4ae440431?w=600', 'aires', '745000.00', 1),
(5, 'Aire Acondicionado Philco Portátil', 'https://http2.mlstatic.com/D_NQ_NP_2X_632216-MLA10000000000_000000-F.webp', 'aires', '680000.00', 1),
(6, 'Aire Acondicionado Split Inverter Hyundai', 'https://http2.mlstatic.com/D_NQ_NP_2X_712004-MLA11000000000_000000-F.webp', 'aires', '727000.00', 1),
(7, 'Aire Acondicionado Likon Split Inverter', 'https://http2.mlstatic.com/D_NQ_NP_2X_731756-MLA11000000000_000000-F.webp', 'aires', '789000.00', 1),
(8, 'Aire Ventana Mvf09cfn81f 2219 Frig', 'https://http2.mlstatic.com/D_NQ_NP_2X_797729-MLA99000000000_000000-F.webp', 'aires', '695000.00', 1),
(9, 'Ventilador De Pie Hamer\'s International ECOMAX', 'https://http2.mlstatic.com/D_NQ_NP_2X_647485-MLA11000000000_000000-F.webp', 'ventiladores', '50000.00', 1),
(10, 'Ventilador Exahome 3 En 1 Pie Pared Turbo', 'https://http2.mlstatic.com/D_NQ_NP_2X_761480-MLA99000000000_000000-F.webp', 'ventiladores', '48000.00', 1),
(11, 'Ventilador Retractil De Techo Novohome', 'https://http2.mlstatic.com/D_NQ_NP_2X_932802-MLA11000000000_000000-F.webp', 'ventiladores', '119000.00', 1),
(12, 'Ventilador de Techo Indelplas', 'https://http2.mlstatic.com/D_NQ_NP_2X_750152-MLA11000000000_000000-F.webp', 'ventiladores', '95000.00', 1),
(13, 'Ventilador 10 Pulgadas 3 En 1 Super Potente', 'https://http2.mlstatic.com/D_NQ_NP_2X_821672-MLA11000000000_000000-F.webp', 'ventiladores', '44000.00', 1),
(14, 'Ventilador Kanjihome 18 Kjh-fh1311', 'https://http2.mlstatic.com/D_NQ_NP_2X_977538-MLA96000000000_000000-F.webp', 'ventiladores', '53000.00', 1),
(15, 'Turbo Ventilador Kanji 20\' Fh2010', 'https://http2.mlstatic.com/D_NQ_NP_2X_703486-MLA99000000000_000000-F.webp', 'ventiladores', '55000.00', 1),
(16, 'Ventilador De Pie Exahome Turbo', 'https://http2.mlstatic.com/D_NQ_NP_2X_688933-MLA9809255869_112025-F.webp', 'ventiladores', '46000.00', 1);

CREATE TABLE `product_sales` (
  `product_id` int NOT NULL,
  `sale_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `product_sales` (`product_id`, `sale_id`) VALUES
(1, 1),
(11, 1),
(2, 2),
(12, 2),
(3, 3),
(14, 3),
(9, 4),
(17, 4),
(5, 5),
(13, 5);

CREATE TABLE `sales` (
  `id` int NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_price` decimal(10,2) NOT NULL,
  `user_name` varchar(240) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `sales` (`id`, `date`, `total_price`, `user_name`) VALUES
(1, '2025-12-03 15:46:37', '945000.00', 'Fran'),
(2, '2025-12-17 18:03:55', '1360000.00', 'xabi'),
(3, '2026-06-10 14:03:32', '975000.00', 'Lautaro'),
(4, '2026-06-11 12:04:51', '654000.00', 'Gonzalo'),
(5, '2026-06-11 12:18:37', '1100000.00', 'Kevin');

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'Xavi', 'xavi@cachopo.com', 'Santiago'),
(2, 'Franco', 'Franco@dietz.com', 'Franco'),
(3, 'Gavi', 'Gavi@Gavi.com', 'gavi'),
(4, 'coso', 'coso@coso.com', 'coso'),
(7, 'test', 'test@test.com', 'test')


ALTER TABLE `products` ADD PRIMARY KEY (`id`);
ALTER TABLE `product_sales` ADD KEY `product_id` (`product_id`,`sale_id`), ADD KEY `sale_id` (`sale_id`);
ALTER TABLE `sales` ADD PRIMARY KEY (`id`);
ALTER TABLE `users` ADD PRIMARY KEY (`id`);

ALTER TABLE `products` MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
ALTER TABLE `sales` MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
ALTER TABLE `users` MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

ALTER TABLE `product_sales`
  ADD CONSTRAINT `product_sales_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `product_sales_ibfk_2` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;