/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DROP TABLE IF EXISTS `like_res`;
CREATE TABLE `like_res` (
  `user_id` int DEFAULT NULL,
  `res_id` int DEFAULT NULL,
  `date_like` datetime DEFAULT NULL,
  KEY `user_id` (`user_id`),
  KEY `res_id` (`res_id`),
  CONSTRAINT `like_res_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `like_res_ibfk_2` FOREIGN KEY (`res_id`) REFERENCES `restaurant` (`res_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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


/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;