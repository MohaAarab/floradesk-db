CREATE TABLE `categories` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(100) UNIQUE NOT NULL
);

CREATE TABLE `plants` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `price` decimal(8,2) NOT NULL CHECK (price >0),
  `category_id` integer NOT NULL,
  `stock` integer NOT NULL CHECK (stock >=0),
  `alerte` integer NOT NULL CHECK (alerte >0)
);

CREATE TABLE `suppliers` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `tele` text NOT NULL
);

CREATE TABLE `clients` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `phone` text NOT NULL,
  `email` varchar(200) UNIQUE NOT NULL
);

CREATE TABLE `orders` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `date` date NOT NULL DEFAULT (now()),
  `client_id` integer NOT NULL,
  `status` ENUM ('pending', 'delivered', 'cancelled') NOT NULL DEFAULT 'pending'
);

CREATE TABLE `plant_suppliers` (
  `plant_id` integer,
  `supplier_id` integer,
  `purchase_price` decimal(8,2) NOT NULL CHECK (purchase_price > 0 ),
  PRIMARY KEY (`plant_id`, `supplier_id`)
);

CREATE TABLE `order_items` (
  `order_id` integer,
  `plant_id` integer,
  `unit_price` decimal(8,2) NOT NULL CHECK (unit_price > 0 ),
  `quantity` integer NOT NULL CHECK (quantity > 0 ),
  PRIMARY KEY (`plant_id`, `order_id`)
);

ALTER TABLE `plants` ADD FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

ALTER TABLE `orders` ADD FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`);

ALTER TABLE `plant_suppliers` ADD FOREIGN KEY (`plant_id`) REFERENCES `plants` (`id`);

ALTER TABLE `plant_suppliers` ADD FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`);

ALTER TABLE `order_items` ADD FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

ALTER TABLE `order_items` ADD FOREIGN KEY (`plant_id`) REFERENCES `plants` (`id`);
