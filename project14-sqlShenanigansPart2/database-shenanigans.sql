CREATE DATABASE IF NOT EXISTS `example_database`;
USE `example_database`;


CREATE TABLE IF NOT EXISTS `placeholder_table` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name_1` varchar(50) DEFAULT NULL,
  `first_name_2` varchar(50) DEFAULT NULL,
  `last_name_1` varchar(50) DEFAULT NULL,
  `last_name_2` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=UTF8MB4_GENERAL_CI;


INSERT INTO `placeholder_table` (`id`, `first_name_1`, `first_name_2`, `last_name_1`, `last_name_2`) VALUES
	(3, 'liam', 'james', 'wilson', 'johnson'),
	(4, 'olivia', 'rose', 'miller', 'davis');


DELIMITER //
CREATE FUNCTION `proper_case`(`text` VARCHAR(1000)
) RETURNS varchar(1000) CHARSET utf8mb4 COLLATE utf8mb4_general_ci
BEGIN
	RETURN CONCAT(UCASE(SUBSTRING(text, 1, 1)), LOWER(SUBSTRING(text, 2)));
END//
DELIMITER ;


DELIMITER //
CREATE FUNCTION `function1`(`input_id` TINYINT
) RETURNS text CHARSET utf8mb4 COLLATE utf8mb4_general_ci
BEGIN
	DECLARE my_id VARCHAR(100);
	
	SELECT
		CONCAT(proper_case(tb.first_name_1),' ',proper_case(tb.first_name_2), ' ',proper_case(tb.last_name_1), if(length(tb.last_name_2)>0, CONCAT('-', proper_case(tb.last_name_2)),"")) INTO my_id
	FROM
		placeholder_table tb
	WHERE
		tb.id = input_id;
	
	RETURN my_id;
END//
DELIMITER ;
