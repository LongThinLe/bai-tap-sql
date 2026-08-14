-- =========================================================
-- BÀI TẬP SQL - HỆ THỐNG ĐẶT MÓN ĂN / NHÀ HÀNG
-- Tạo database, table, column và dữ liệu theo sơ đồ ER
-- =========================================================

-- 1. TẠO DATABASE
DROP DATABASE IF EXISTS food_app_db;
CREATE DATABASE food_app_db CHARACTER SET utf8mb4;
USE food_app_db;

-- =========================================================
-- 2. TẠO BẢNG (TABLE)
-- =========================================================

-- Bảng người dùng
CREATE TABLE `user` (
    user_id     INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(100) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL
);

-- Bảng loại món ăn
CREATE TABLE food_type (
    type_id     INT AUTO_INCREMENT PRIMARY KEY,
    type_name   VARCHAR(100) NOT NULL
);

-- Bảng món ăn
CREATE TABLE food (
    food_id     INT AUTO_INCREMENT PRIMARY KEY,
    food_name   VARCHAR(150) NOT NULL,
    image       VARCHAR(255),
    price       FLOAT NOT NULL,
    `desc`      VARCHAR(255),
    type_id     INT,
    FOREIGN KEY (type_id) REFERENCES food_type(type_id)
);

-- Bảng món ăn kèm / topping (n:1 với food)
CREATE TABLE sub_food (
    sub_id      INT AUTO_INCREMENT PRIMARY KEY,
    sub_name    VARCHAR(150) NOT NULL,
    sub_price   FLOAT NOT NULL,
    food_id     INT,
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);

-- Bảng nhà hàng
CREATE TABLE restaurant (
    res_id      INT AUTO_INCREMENT PRIMARY KEY,
    res_name    VARCHAR(150) NOT NULL,
    image       VARCHAR(255),
    `desc`      VARCHAR(255)
);

-- Bảng đơn hàng (user n -- n food)
CREATE TABLE `order` (
    order_id    INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT,
    food_id     INT,
    amount      INT NOT NULL,
    code        VARCHAR(50),
    arr_sub_id  VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);

-- Bảng đánh giá nhà hàng (user n -- n restaurant)
CREATE TABLE rate_res (
    user_id     INT,
    res_id      INT,
    amount      INT,
    date_rate   DATETIME,
    PRIMARY KEY (user_id, res_id),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);

-- Bảng like nhà hàng (user n -- n restaurant)
CREATE TABLE like_res (
    user_id     INT,
    res_id      INT,
    date_like   DATETIME,
    PRIMARY KEY (user_id, res_id),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (res_id) REFERENCES restaurant(res_id)
);

-- =========================================================
-- 3. DỮ LIỆU MẪU
-- =========================================================

-- --- user (7 người, có 1 người hoàn toàn không tương tác gì) ---
INSERT INTO `user` (full_name, email, password) VALUES
('Nguyen Van A', 'a@gmail.com', '123456'),
('Tran Thi B',   'b@gmail.com', '123456'),
('Le Van C',     'c@gmail.com', '123456'),
('Pham Thi D',   'd@gmail.com', '123456'),
('Hoang Van E',  'e@gmail.com', '123456'),
('Vo Thi F',     'f@gmail.com', '123456'),
('Dang Van G',   'g@gmail.com', '123456'); -- user không hoạt động

-- --- food_type ---
INSERT INTO food_type (type_name) VALUES
('Món chính'), ('Đồ uống'), ('Tráng miệng');

-- --- food ---
INSERT INTO food (food_name, image, price, `desc`, type_id) VALUES
('Pho Bo',        'pho_bo.jpg',       45000, 'Pho bo truyen thong', 1),
('Com Tam',       'com_tam.jpg',      40000, 'Com tam suon bi cha', 1),
('Bun Cha',       'bun_cha.jpg',      42000, 'Bun cha Ha Noi', 1),
('Tra Sua',       'tra_sua.jpg',      25000, 'Tra sua tran chau', 2),
('Nuoc Cam',      'nuoc_cam.jpg',     20000, 'Nuoc cam tuoi', 2),
('Che Ba Mau',    'che.jpg',          15000, 'Che ba mau mat lanh', 3);

-- --- sub_food (topping / món kèm) ---
INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Trung ốp la',  5000, 1),
('Xuc xich',     8000, 1),
('Tran chau',    5000, 4),
('Thach dua',    5000, 4);

-- --- restaurant ---
INSERT INTO restaurant (res_name, image, `desc`) VALUES
('Nha hang Sen Vang', 'sen_vang.jpg', 'Am thuc Viet cao cap'),
('Quan An Ngon',      'an_ngon.jpg',  'Mon ngon duong pho'),
('Tra Sua Gong Cha',  'gong_cha.jpg', 'Chuoi tra sua noi tieng');

-- --- order (user đặt món) ---
INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'ODR001', '1,2'),
(1, 4, 1, 'ODR002', '3'),
(2, 2, 3, 'ODR003', NULL),
(2, 4, 2, 'ODR004', '3,4'),
(3, 3, 1, 'ODR005', NULL),
(1, 3, 5, 'ODR006', NULL); -- user A đặt hàng nhiều nhất (tổng amount cao)

-- --- like_res (user like nhà hàng) ---
INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1, 1, '2026-01-01 10:00:00'),
(1, 2, '2026-01-02 10:00:00'),
(2, 1, '2026-01-03 10:00:00'),
(3, 1, '2026-01-04 10:00:00'),
(4, 1, '2026-01-05 10:00:00'),
(5, 2, '2026-01-06 10:00:00'),
(1, 3, '2026-01-07 10:00:00'),
(2, 2, '2026-01-08 10:00:00'),
(6, 1, '2026-01-09 10:00:00');
-- user 1 like nhiều nhất (3 lần); restaurant 1 được like nhiều nhất (5 lần)

-- --- rate_res (user đánh giá nhà hàng) ---
INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1, 1, 5, '2026-01-01 12:00:00'),
(2, 1, 4, '2026-01-02 12:00:00'),
(3, 2, 5, '2026-01-03 12:00:00');

-- =========================================================
-- 4. CÁC CÂU TRUY VẤN THEO YÊU CẦU
-- =========================================================

-- (1) Tìm 5 người đã like nhà hàng nhiều nhất
SELECT u.user_id, u.full_name, COUNT(l.res_id) AS total_like
FROM `user` u
JOIN like_res l ON u.user_id = l.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_like DESC
LIMIT 5;

-- (2) Tìm 2 nhà hàng có lượt like nhiều nhất
SELECT r.res_id, r.res_name, COUNT(l.user_id) AS total_like
FROM restaurant r
JOIN like_res l ON r.res_id = l.res_id
GROUP BY r.res_id, r.res_name
ORDER BY total_like DESC
LIMIT 2;

-- (3) Tìm người đã đặt hàng nhiều nhất (theo tổng số lượng món đã đặt)
SELECT u.user_id, u.full_name, SUM(o.amount) AS total_ordered
FROM `user` u
JOIN `order` o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_ordered DESC
LIMIT 1;

-- (4) Tìm người dùng không hoạt động trong hệ thống
-- (không đặt hàng, không like, không đánh giá nhà hàng)
SELECT u.user_id, u.full_name, u.email
FROM `user` u
LEFT JOIN `order`   o ON u.user_id = o.user_id
LEFT JOIN like_res  l ON u.user_id = l.user_id
LEFT JOIN rate_res  r ON u.user_id = r.user_id
WHERE o.user_id IS NULL
  AND l.user_id IS NULL
  AND r.user_id IS NULL;
