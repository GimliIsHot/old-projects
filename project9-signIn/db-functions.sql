-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.6.0.6765
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for metodes
CREATE DATABASE IF NOT EXISTS `metodes` /*!40100 DEFAULT CHARACTER SET utf8 COLLATE utf8_unicode_ci */;
USE `metodes`;

-- Dumping structure for function metodes.fun_check_login
DELIMITER //
CREATE FUNCTION `fun_check_login`(`name` INT,
	`password` INT
) RETURNS int(5)
BEGIN
	DECLARE userid INT(5);
	SET @userid = 0;	
	
	SELECT fu.id INTO @userid
	
	FROM fun_users fu
	
	where
	
	fu.name = NAME AND fu.password = PASSWORD;
	
	RETURN @userid;
END//
DELIMITER ;

-- Dumping structure for function metodes.fun_check_person
DELIMITER //
CREATE FUNCTION `fun_check_person`(`name` VARCHAR(50),
	`fname` VARCHAR(50)
) RETURNS tinyint(1)
BEGIN
	DECLARE personcheck INT(8);
	
		SET @personcheck = 0;
		
		SELECT (fp.id) INTO @personcheck
		
		FROM fun_person fp
		
		WHERE fp.name = NAME AND fp.fname = fname;
		#we take the person id from the table, if that name matches our entered name
		
		#if we don't find it, we insert a new person into our table
		if @personcheck = 0 then
		
			select fun_create_person(NAME, fname) INTO @personcheck;
			
			#we take the newly created row's fun_person id and put it into variable personcheck
			
		END IF;
		
	#we return the person_check variable value, which in this case will be id	
	RETURN @personcheck;
END//
DELIMITER ;

-- Dumping structure for function metodes.fun_check_user
DELIMITER //
CREATE FUNCTION `fun_check_user`(`nik` VARCHAR(50)
) RETURNS int(11)
    COMMENT 'Function that checks if such a user exists. If it exists, then returns id!'
BEGIN
	DECLARE usercheck INT(5);
	
		SET @usercheck = 0;
		
		SELECT fu.id INTO @usercheck
		
		FROM fun_users fu
		
		WHERE fu.name = nik;
	
	RETURN @usercheck;
END//
DELIMITER ;

-- Dumping structure for function metodes.fun_create_person
DELIMITER //
CREATE FUNCTION `fun_create_person`(`name` VARCHAR(50),
	`fname` VARCHAR(50)
) RETURNS int(8)
BEGIN
	DECLARE personcreate INT(8);
	SET @personcreate = 0;
		
		INSERT INTO fun_person(`name`, `fname`) VALUES (NAME, fname);
		SELECT LAST_INSERT_ID() INTO @personcreate; 
	
	RETURN @personcreate;
END//
DELIMITER ;

-- Dumping structure for function metodes.fun_create_user
DELIMITER //
CREATE FUNCTION `fun_create_user`(`nik` VARCHAR(50),
	`pasw` VARCHAR(50),
	`name` VARCHAR(50),
	`surname` VARCHAR(50)
) RETURNS varchar(50) CHARSET utf8 COLLATE utf8_unicode_ci
BEGIN
	DECLARE perid INT(8);
	DECLARE usercheck INT(8);
	DECLARE lastinsert INT(8);
	
	SELECT fun_check_person(NAME, surname) INTO @perid;

	SELECT fun_check_user(nik) INTO @usercheck;
	if @usercheck = 0 then
	
			INSERT INTO fun_users (person_id, name, PASSWORD) VALUES (@perid, nik, pasw);	
			SELECT LAST_INSERT_ID() INTO @lastinsert;
			INSERT INTO fun_login (user_id, TIME) VALUES (@lastinsert, 0);
			RETURN "account created succesfully";
	ELSE 
		
		RETURN "account creation failed";
			
	END IF;
END//
DELIMITER ;

-- Dumping structure for function metodes.fun_data
DELIMITER //
CREATE FUNCTION `fun_data`(`idid` INT
) RETURNS varchar(50) CHARSET utf8 COLLATE utf8_unicode_ci
    DETERMINISTIC
    COMMENT 'checks if the user is still allowed to operate. If yes, then gives time which is current+5 min'
BEGIN
	DECLARE laiks INT(5);
	SET @laiks=0;
 
	SELECT `time`-NOW() INTO @laiks
	
 	FROM fun_login WHERE fun_login.id = idid;
 	
 	IF  @laiks <= 0 then
 	
 		RETURN "time is up";
 		
 	else
 	
 		UPDATE fun_login SET `TIME` = DATE_ADD(NOW(), INTERVAL 5 MINUTE) WHERE fun_login.id = idid;
 		RETURN "you can continue";
 		
 	END if;

END//
DELIMITER ;

-- Dumping structure for table metodes.fun_login
CREATE TABLE IF NOT EXISTS `fun_login` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'Login ID',
  `user_id` int(10) unsigned NOT NULL COMMENT 'User id',
  `time` datetime NOT NULL COMMENT 'Time to work',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `FK_fun_login_fun_users` FOREIGN KEY (`user_id`) REFERENCES `fun_users` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci COMMENT='Login table\r\ntime- time until which the account is active';

-- Dumping structure for table metodes.fun_person
CREATE TABLE IF NOT EXISTS `fun_person` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'Person ID',
  `name` varchar(50) NOT NULL COMMENT 'Person name',
  `fname` varchar(50) NOT NULL COMMENT 'Person fname',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci COMMENT='People DB';

-- Dumping structure for table metodes.fun_users
CREATE TABLE IF NOT EXISTS `fun_users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'User ID',
  `person_id` int(10) unsigned NOT NULL COMMENT 'Person ID',
  `name` varchar(20) NOT NULL COMMENT 'User name',
  `password` varchar(20) NOT NULL COMMENT 'User password',
  PRIMARY KEY (`id`),
  KEY `person_id` (`person_id`),
  CONSTRAINT `FK_fun_users_fun_person` FOREIGN KEY (`person_id`) REFERENCES `fun_person` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci COMMENT='Users table';

-- Dumping structure for function metodes.login
DELIMITER //
CREATE FUNCTION `login`(`nik` VARCHAR(50),
	`pasword` VARCHAR(50)
) RETURNS int(11)
    COMMENT 'Logs into the system!'
BEGIN
	DECLARE logincheck INT(5);
	DECLARE timer DATETIME;
	
	SET @logincheck = 0;
	SET @timer = DATE_ADD(NOW(), INTERVAL 5 MINUTE);
	
	SELECT fun_check_login(nik, pasword) INTO @logincheck;
	
	if @logincheck = 0 then
	
		RETURN 0;
	
	ELSE			
	
		UPDATE fun_login SET `TIME` = DATE_ADD(NOW(), INTERVAL 5 MINUTE) WHERE fun_login.id = @logincheck;
		RETURN @logincheck;	
		
	END IF;
#SELECT @logincheck;
#CALL fun_data(@loginid);
#INSERT INTO fun_login (user_id, time) VALUES (@logincheck, @timer);
#SELECT LAST_INSERT_ID() INTO @loginid;
END//
DELIMITER ;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
