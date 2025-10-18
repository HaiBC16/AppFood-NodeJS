/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */
;

/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */
;

/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */
;

/*!40101 SET NAMES utf8mb4 */
;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */
;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */
;

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */
;

/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */
;

DROP TABLE IF EXISTS `users`;

CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE = InnoDB AUTO_INCREMENT = 101 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

INSERT INTO
  `users` (`user_id`, `full_name`, `email`, `password`)
VALUES
  (
    1,
    'Nguyễn Văn A',
    'a@gmail.com',
    '12345'
  ),
  (
    2,
    'Nguyễn Văn B',
    'b@gmail.com',
    '12345'
  ),
  (
    3,
    'Nguyễn Văn C',
    'c@gmail.com',
    '12345'
  ),
  (
    4,
    'Nguyễn Văn D',
    'd@gmail.com',
    '12345'
  ),
  (
    5,
    'Nguyễn Văn E',
    'e@gmail.com',
    '12345'
  ),
  (
    6,
    'Nguyễn Văn F',
    'f@gmail.com',
    '12345'
  ),
  (
    7,
    'Nguyễn Văn G',
    'g@gmail.com',
    '12345'
  ),
  (
    8,
    'Nguyễn Văn H',
    'h@gmail.com',
    '12345'
  ),
  (
    9,
    'Nguyễn Văn I',
    'i@gmail.com',
    '12345'
  ),
  (
    10,
    'Nguyễn Văn J',
    'j@gmail.com',
    '12345'
  )
  ;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */
;

/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */
;

/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */
;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */
;

/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */
;

/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */
;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */
;