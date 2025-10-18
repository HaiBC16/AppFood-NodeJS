/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DROP TABLE IF EXISTS `food`;
CREATE TABLE `food` (
  `food_id` int NOT NULL AUTO_INCREMENT,
  `food_name` varchar(50) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` float DEFAULT NULL,
  `desciption` varchar(255) DEFAULT NULL,
  `type_id` int DEFAULT NULL,
  PRIMARY KEY (`food_id`),
  KEY `type_id` (`type_id`),
  CONSTRAINT `food_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `food_type` (`type_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `food_type`;
CREATE TABLE `food_type` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `like_res`;
CREATE TABLE `like_res` (
  `user_id` int DEFAULT NULL,
  `res_id` int DEFAULT NULL,
  `date_like` datetime DEFAULT NULL,
  KEY `res_id` (`res_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `like_res_ibfk_2` FOREIGN KEY (`res_id`) REFERENCES `restaurant` (`res_id`),
  CONSTRAINT `like_res_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `user_id` int DEFAULT NULL,
  `food_id` int DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `code` varchar(50) DEFAULT NULL,
  `arr_sub_id` varchar(255) DEFAULT NULL,
  KEY `food_id` (`food_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`food_id`) REFERENCES `food` (`food_id`),
  CONSTRAINT `orders_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `rate_res`;
CREATE TABLE `rate_res` (
  `user_id` int DEFAULT NULL,
  `res_id` int DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `date_rate` datetime DEFAULT NULL,
  KEY `res_id` (`res_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `rate_res_ibfk_2` FOREIGN KEY (`res_id`) REFERENCES `restaurant` (`res_id`),
  CONSTRAINT `rate_res_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `restaurant`;
CREATE TABLE `restaurant` (
  `res_id` int NOT NULL AUTO_INCREMENT,
  `res_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `desciption` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`res_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DROP TABLE IF EXISTS `sub_food`;
CREATE TABLE `sub_food` (
  `sub_id` int NOT NULL AUTO_INCREMENT,
  `sub_name` varchar(50) DEFAULT NULL,
  `sub_price` float DEFAULT NULL,
  `food_id` int DEFAULT NULL,
  PRIMARY KEY (`sub_id`),
  KEY `food_id` (`food_id`),
  CONSTRAINT `sub_food_ibfk_1` FOREIGN KEY (`food_id`) REFERENCES `food` (`food_id`)
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(1, 'Cơm sườn', 'http://dummyimage.com/136x100.png/ff4444/ffffff', 100, 'Blank', 1);
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(2, 'Bánh mì', 'http://dummyimage.com/242x100.png/5fa2dd/ffffff', 80, 'Blank', 2);
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(3, 'Bánh cuốn', 'http://dummyimage.com/171x100.png/dddddd/000000', 31, 'Blank', 2);
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(4, 'Hủ tíu', 'http://dummyimage.com/201x100.png/5fa2dd/ffffff', 4, 'Blank', 1),
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(5, 'Bún bò Huế', 'http://dummyimage.com/201x100.png/5fa2dd/ffffff', 4, 'Blank', 1),
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(6, 'Phở', 'http://dummyimage.com/201x100.png/5fa2dd/ffffff', 4, 'Blank', 3),
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(7, 'Bánh canh', 'http://dummyimage.com/201x100.png/5fa2dd/ffffff', 4, 'Blank', 1),
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(8, 'Hamburger', 'http://dummyimage.com/201x100.png/5fa2dd/ffffff', 4, 'Blank', 2),
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(9, 'Bánh bông lan', 'http://dummyimage.com/201x100.png/5fa2dd/ffffff', 4, 'Blank', 3),
INSERT INTO `food` (`food_id`, `food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
(10, 'Bánh mì ngọt', 'http://dummyimage.com/201x100.png/5fa2dd/ffffff', 4, 'Blank', 3),

INSERT INTO `food_type` (`type_id`, `type_name`) VALUES
(1, 'Ăn tại chỗ');
INSERT INTO `food_type` (`type_id`, `type_name`) VALUES
(2, 'Mang đi');
INSERT INTO `food_type` (`type_id`, `type_name`) VALUES
(3, 'Đặt giao hàng');

INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(1, 1, '2025-01-01 23:01:11');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(2, 4, '2025-12-12 15:59:09');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(3, 1, '2025-01-08 18:41:01');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(4, 3, '2025-06-19 03:21:34');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(5, 2, '2025-08-31 08:33:34');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(6, 1, '2025-04-12 10:19:11');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(7, 1, '2025-02-08 14:49:19');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(8, 3, '2025-08-18 18:41:01');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(9, 2, '2025-05-30 03:21:34');
INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`) VALUES
(10, 3, '2025-06-09 08:33:34');

INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(1, 3, 11, '01', '001');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(2, 5, 20, '02', '002');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(3, 6, 55, '03', '003');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(4, 1, 61, '04', '004');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(5, 2, 20, '05', '005');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(6, 4, 56, '06', '006');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(7, 9, 94, '07', '007');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(8, 7, 100, '08', '008');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(9, 10, 11, '09', '009');
INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(10, 8, 2, '10', '010');

INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(1, 1, 11, '2025-01-01 23:01:11');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(2, 1, 09, '2025-01-08 18:41:01');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(3, 2, 26, '2025-06-09 08:33:34');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(4, 1, 36, '2025-12-27 02:06:48');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(6, 3, 89, '2025-01-29 09:51:03');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(1, 2, 54, '2025-10-29 17:21:52');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(5, 2, 67, '2025-09-21 19:59:25');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(10, 1, 91, '2025-05-06 02:30:43');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(3, 3, 35, '2025-04-07 10:09:41');
INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(8, 1, 30, '2025-09-11 21:19:36');

INSERT INTO `restaurant` (`res_id`, `res_name`, `image`, `desciption`) VALUES
(1, 'A restaurant', 'http://dummyimage.com/136x100.png/ff4444/ffffff', 'Blank');
INSERT INTO `restaurant` (`res_id`, `res_name`, `image`, `desciption`) VALUES
(2, 'B restaurant', 'http://dummyimage.com/136x100.png/ff4444/ffffff', 'Blank');
INSERT INTO `restaurant` (`res_id`, `res_name`, `image`, `desciption`) VALUES
(3, 'C restaurant', 'http://dummyimage.com/136x100.png/ff4444/ffffff', 'Blank');

INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(1, 'Món khô', 75, 1);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(2, 'Món khô ', 5, 2);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(3, 'Món khô', 50, 3);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(4, 'Món nước', 3, 4);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(5, 'Món nước', 75, 5);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(6, 'Món nước', 5, 6);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(7, 'Món nước', 50, 7);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(8, 'Món khô', 3, 8);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(9, 'Món khô', 50, 9);
INSERT INTO `sub_food` (`sub_id`, `sub_name`, `sub_price`, `food_id`) VALUES
(10, 'Món khô', 3, 10);

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(1,'Nguyễn Văn A','a@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(2,'Nguyễn Văn B','b@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(3,'Nguyễn Văn C','c@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(4,'Nguyễn Văn D','d@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(5,'Nguyễn Văn E','e@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(6,'Nguyễn Văn F','f@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(7,'Nguyễn Văn G','g@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(8,'Nguyễn Văn H','h@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(9,'Nguyễn Văn I','i@gmail.com','12345');
INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`) VALUES
(10,'Nguyễn Văn J','j@gmail.com','12345');


/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;