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


/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;