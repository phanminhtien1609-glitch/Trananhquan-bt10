-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th4 16, 2026 lúc 04:35 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ecommerce_db`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Điện thoại'),
(2, 'Laptop'),
(3, 'Tablet'),
(4, 'Phụ kiện'),
(5, 'Tai nghe'),
(6, 'Loa'),
(7, 'Đồng hồ'),
(8, 'Camera'),
(9, 'PC'),
(10, 'Gaming');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`customer_id`, `user_id`, `full_name`, `phone`, `address`) VALUES
(1, 2, 'Nguyen Van A', '0900000001', 'HCM'),
(2, 3, 'Tran Thi B', '0900000002', 'HCM'),
(3, 4, 'Le Van C', '0900000003', 'HCM'),
(4, 5, 'Pham Thi D', '0900000004', 'HCM'),
(5, 6, 'Hoang Van E', '0900000005', 'HCM'),
(6, 7, 'Vu Thi F', '0900000006', 'HCM'),
(7, 8, 'Bui Van G', '0900000007', 'HCM'),
(8, 9, 'Do Thi H', '0900000008', 'HCM'),
(9, 10, 'Nguyen Van I', '0900000009', 'HCM'),
(10, 1, 'Admin Customer', '0900000010', 'HCM');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `status` enum('cho_xac_nhan','da_xac_nhan','dang_giao','da_giao','huy') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `created_at`, `status`) VALUES
(1, 1, '2025-03-01', 'da_giao'),
(2, 2, '2025-03-05', 'da_giao'),
(3, 3, '2025-03-10', 'huy'),
(4, 4, '2025-03-12', 'da_giao'),
(5, 5, '2025-03-15', 'cho_xac_nhan'),
(6, 6, '2025-03-18', 'da_xac_nhan'),
(7, 7, '2025-03-20', 'da_giao'),
(8, 8, '2025-03-22', 'huy'),
(9, 9, '2025-03-25', 'da_giao'),
(10, 10, '2025-03-28', 'dang_giao');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_details`
--

CREATE TABLE `order_details` (
  `order_detail_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_details`
--

INSERT INTO `order_details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 1, 2000.00),
(2, 1, 2, 1, 1500.00),
(3, 2, 3, 1, 2500.00),
(4, 3, 4, 1, 3000.00),
(5, 4, 5, 2, 1200.00),
(6, 5, 6, 5, 20.00),
(7, 6, 7, 2, 200.00),
(8, 7, 8, 1, 150.00),
(9, 8, 9, 1, 500.00),
(10, 9, 10, 1, 800.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('an','hien') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `status`) VALUES
(1, 1, 'iPhone 15', 'Apple phone', 2000.00, 4, 'img1.jpg', 'hien'),
(2, 1, 'Samsung S23', 'Samsung phone', 1500.00, 19, 'img2.jpg', 'hien'),
(3, 2, 'Dell XPS', 'Laptop Dell', 2500.00, 7, 'img3.jpg', 'hien'),
(4, 2, 'MacBook Pro', 'Apple laptop', 3000.00, 3, 'img4.jpg', 'hien'),
(5, 3, 'iPad Air', 'Apple tablet', 1200.00, 13, 'img5.jpg', 'hien'),
(6, 4, 'Sạc nhanh', 'Phu kien', 20.00, 100, 'img6.jpg', 'hien'),
(7, 5, 'AirPods', 'Tai nghe', 200.00, 7, 'img7.jpg', 'hien'),
(8, 6, 'Loa JBL', 'Speaker', 150.00, 11, 'img8.jpg', 'hien'),
(9, 7, 'Apple Watch', 'Watch', 500.00, 9, 'img9.jpg', 'hien'),
(10, 8, 'Camera Sony', 'Camera', 800.00, 3, 'img10.jpg', 'hien');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `created_at` date DEFAULT NULL,
  `role` enum('admin','customer') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `created_at`, `role`) VALUES
(1, 'admin1', 'admin1@gmail.com', '123456', '2025-01-01', 'admin'),
(2, 'user1', 'user1@gmail.com', '123456', '2025-01-02', 'customer'),
(3, 'user2', 'user2@gmail.com', '123456', '2025-01-03', 'customer'),
(4, 'user3', 'user3@gmail.com', '123456', '2025-01-04', 'customer'),
(5, 'user4', 'user4@gmail.com', '123456', '2025-01-05', 'customer'),
(6, 'user5', 'user5@gmail.com', '123456', '2025-01-06', 'customer'),
(7, 'user6', 'user6@gmail.com', '123456', '2025-01-07', 'customer'),
(8, 'user7', 'user7@gmail.com', '123456', '2025-01-08', 'customer'),
(9, 'user8', 'user8@gmail.com', '123456', '2025-01-09', 'customer'),
(10, 'user9', 'user9@gmail.com', '123456', '2025-01-10', 'customer');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Chỉ mục cho bảng `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`order_detail_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `order_details`
--
ALTER TABLE `order_details`
  MODIFY `order_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Các ràng buộc cho bảng `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
