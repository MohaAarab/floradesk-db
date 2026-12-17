-- 1. categories (Aquatic stays empty on purpose, for testing empty categories)
INSERT INTO categories (name) VALUES
('Indoor'),
('Outdoor'),
('Cactus'),
('Aromatic'),
('Aquatic');

-- 2. plants
INSERT INTO plants (name, price, category_id, stock, alerte) VALUES
('Monstera',      150.00, 1, 20, 5),
('Ficus',         120.00, 1, 3,  5),
('Pothos',        80.00,  1, 15, 4),
('Sansevieria',   100.00, 1, 10, 3),
('Rose',          45.00,  2, 30, 10),
('Jasmine',       60.00,  2, 4,  5),
('Olive Tree',    250.00, 2, 12, 3),
('Lavender',      55.00,  2, 8,  5),
('Golden Cactus', 70.00,  3, 0,  3),
('Aloe Vera',     65.00,  3, 18, 5),
('Opuntia',       90.00,  3, 7,  3),
('Mint',          20.00,  4, 40, 10),
('Basil',         25.00,  4, 5,  5),
('Rosemary',      35.00,  4, 22, 5),
('Thyme',         30.00,  4, 14, 5);

-- 3. suppliers
INSERT INTO suppliers (name, city, phone) VALUES
('Green Maroc', 'Safi',       '0600000001'),
('Atlas Plants','Marrakech',  '0600000002'),
('Nature Plus', 'Casablanca', '0600000003'),
('Jardin Bio',  'Agadir',     '0600000004');

-- 4. clients (Hamza has no orders)
INSERT INTO clients (name, city, phone, email) VALUES
('Ahmed',   'Safi',       '0610000001', 'ahmed@example.com'),
('Youssef', 'Marrakech',  '0610000002', 'youssef@example.com'),
('Sara',    'Safi',       '0610000003', 'sara@example.com'),
('Amine',   'Casablanca', '0610000004', 'amine@example.com'),
('Salma',   'Agadir',     '0610000005', 'salma@example.com'),
('Omar',    'Marrakech',  '0610000006', 'omar@example.com'),
('Aya',     'Rabat',      '0610000007', 'aya@example.com'),
('Hamza',   'Safi',       '0610000008', 'hamza@example.com');

-- 5. orders (no order for client_id 8 = Hamza)
INSERT INTO orders (date, client_id, status) VALUES
('2026-12-01', 1, 'delivered'),
('2026-12-02', 2, 'delivered'),
('2026-12-03', 3, 'pending'),
('2026-12-04', 4, 'cancelled'),
('2026-12-05', 1, 'delivered'),
('2026-12-06', 5, 'delivered'),
('2026-12-07', 6, 'pending'),
('2026-12-08', 2, 'delivered'),
('2026-12-09', 7, 'delivered'),
('2026-12-10', 3, 'pending');

-- 6. plant_suppliers
INSERT INTO plant_suppliers (plant_id, supplier_id, purchase_price) VALUES
(1,  1, 90.00),
(1,  2, 80.00),
(2,  1, 70.00),
(2,  3, 75.00),
(3,  1, 45.00),
(4,  2, 60.00),
(5,  2, 25.00),
(5,  3, 20.00),
(6,  3, 35.00),
(7,  2, 180.00),
(8,  4, 30.00),
(9,  1, 40.00),
(9,  3, 35.00),
(10, 3, 30.00),
(11, 2, 50.00),
(12, 4, 8.00),
(12, 1, 10.00),
(13, 4, 12.00),
(14, 4, 18.00),
(15, 4, 15.00);

-- 7. order_items
INSERT INTO order_items (order_id, plant_id, unit_price, quantity) VALUES
(1,  1,  140.00, 2),
(1,  12, 20.00,  5),
(2,  5,  45.00,  4),
(2,  10, 65.00,  2),
(3,  2,  120.00, 1),
(3,  13, 25.00,  3),
(4,  7,  250.00, 1),
(4,  8,  55.00,  2),
(5,  1,  150.00, 3),
(5,  5,  45.00,  6),
(6,  12, 20.00,  10),
(6,  14, 35.00,  4),
(7,  3,  80.00,  2),
(7,  6,  60.00,  3),
(8,  5,  45.00,  5),
(8,  12, 20.00,  8),
(9,  4,  100.00, 2),
(9,  10, 65.00,  4),
(10, 1,  150.00, 1),
(10, 13, 25.00,  2);
