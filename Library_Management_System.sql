CREATE DATABASE  IF NOT EXISTS `lms` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `lms`;
-- MySQL dump 10.13  Distrib 26.10.0, for Win64 (x86_64)
--
-- Host: localhost    Database: lms
-- ------------------------------------------------------
-- Server version	9.2.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `bookid` int NOT NULL,
  `title` varchar(100) NOT NULL,
  `author` varchar(100) NOT NULL,
  `genre` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `publishedyear` year DEFAULT (year(now())),
  PRIMARY KEY (`bookid`),
  CONSTRAINT `books_chk_1` CHECK ((`price` > 0.00))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (1,'The Great Gatsby - Discounted','F. Scott Fitzgerald','Classic',12.99,1925),(2,'1984 - Discounted','George Orwell','Dystopian',10.99,1949),(4,'Pride and Prejudice - Discounted','Jane Austen','Romance',9.99,1913),(5,'The Catcher in the Rye - Discounted','J.D. Salinger','Literary',11.25,1951),(6,'The Hobbit - Discounted','J.R.R. Tolkien','Fantasy',15.99,1937),(7,'Harry Potter and the Sorcerer\'s Stone - Discounted','J.K. Rowling','Fantasy',21.00,1997),(8,'The Da Vinci Code - Discounted','Dan Brown','Mystery',13.95,2003),(10,'The Hunger Games','Suzanne Collins','Dystopian',14.99,2018),(11,'The Lord of the Rings - Discounted','J.R.R. Tolkien','Fantasy',24.50,1954),(13,'Brave New World - Discounted','Aldous Huxley','Sci-Fi',10.75,1932),(14,'The Odyssey - Discounted','Homer','Epic',9.50,1930),(15,'Crime and Punishment - Discounted','Fyodor Dostoevsky','Philosophical',11.99,1966),(16,'The Book Thief - Discounted','Markus Zusak','Historical',13.25,2005),(17,'The Road - Discounted','Cormac McCarthy','Post-Apocalyptic',12.00,2006),(18,'Gone with the Wind - Discounted','Margaret Mitchell','Historical',10.99,1936),(19,'The Chronicles of Narnia - Discounted','C.S. Lewis','Fantasy',16.50,1950),(20,'The Shining - Discounted','Stephen King','Horror',11.95,1977),(22,'Moby Dick - Discounted','Herman Melville','Adventure',9.95,1951),(23,'War and Peace - Discounted','Leo Tolstoy','Historical',14.99,1969),(24,'The Divine Comedy - Discounted','Dante Alighieri','Epic',8.50,1920),(25,'The Picture of Dorian Gray - Discounted','Oscar Wilde','Gothic',6.99,1990),(26,'Alice\'s Adventures in Wonderland - Discounted','Lewis Carroll','Fantasy',5.99,1965),(28,'Wuthering Heights - Discounted','Emily Brontë','Gothic',6.95,1947),(29,'Jane Eyre - Discounted','Charlotte Brontë','Gothic',7.25,1947),(30,'Don Quixote - Discounted','Miguel de Cervantes','Satire',10.25,1905),(31,'The Brothers Karamazov - Discounted','Fyodor Dostoevsky','Philosophical',13.75,1980),(32,'Les Misérables - Discounted','Victor Hugo','Historical',12.25,1962),(33,'Great Expectations - Discounted','Charles Dickens','Literary',8.99,1961),(34,'The Count of Monte Cristo - Discounted','Alexandre Dumas','Adventure',11.50,1944),(35,'Anna Karenina - Discounted','Leo Tolstoy','Realist',10.99,1977),(36,'Ulysses - Discounted','James Joyce','Modernist',9.25,1922),(37,'Catch-22 - Discounted','Joseph Heller','Satire',10.50,1961),(38,'The Iliad - Discounted','Homer','Epic',8.75,1950),(39,'The Stranger - Discounted','Albert Camus','Philosophical',7.99,1942),(40,'Slaughterhouse-Five - Discounted','Kurt Vonnegut','Sci-Fi',9.95,1969),(41,'One Hundred Years of Solitude - Discounted','Gabriel García Márquez','Magical Realism',12.99,1967),(42,'Invisible Man - Discounted','Ralph Ellison','Social Commentary',10.25,1952),(43,'Beloved - Discounted','Toni Morrison','Historical',11.75,1987),(44,'The Handmaid\'s Tale - Discounted','Margaret Atwood','Dystopian',13.50,1985),(45,'The Kite Runner - Discounted','Khaled Hosseini','Historical',12.95,2003),(46,'The Fault in Our Stars','John Green','Young Adult',14.00,2022),(47,'The Martian - Discounted','Andy Weir','Sci-Fi',15.25,2011),(48,'Educated','Tara Westover','Memoir',16.99,2018),(49,'Sapiens','Yuval Noah Harari','History',19.99,2021),(50,'Atomic Habits','James Clear','Self-Help',22.50,2018);
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `memberid` int NOT NULL,
  `firstname` char(100) NOT NULL,
  `lastname` char(100) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`memberid`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `members_chk_1` CHECK ((length(`phone`) = 10))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1,'John','Smith','john.smith@email.com','5551234567'),(2,'Emily','Johnson','emily.johnson@email.com','5552345678'),(3,'Michael','Williams','michael.williams@email.com','5553456789'),(4,'Sarah','Brown','sarah.brown@email.com','5554567890'),(5,'David','Jones','david.jones@email.com','5555678901'),(6,'Jessica','Miller','jessica.miller@email.com','5556789012'),(7,'Daniel','Davis','daniel.davis@email.com','5557890123'),(8,'Olivia','Garcia','olivia.garcia@email.com','5558901234'),(9,'James','Rodriguez','james.rodriguez@email.com','5559012345'),(10,'Sophia','Wilson','sophia.wilson@email.com','5550123456'),(11,'Benjamin','Martinez','benjamin.martinez@email.com','5551122334'),(12,'Emma','Anderson','emma.anderson@email.com','5552233445'),(13,'Alexander','Taylor','alexander.taylor@email.com','5553344556'),(14,'Mia','Thomas','mia.thomas@email.com','5554455667'),(15,'William','Hernandez','william.hernandez@email.com','5555566778'),(16,'Charlotte','Moore','charlotte.moore@email.com','5556677889'),(17,'Ethan','Martin','ethan.martin@email.com','5557788990'),(18,'Amelia','Jackson','amelia.jackson@email.com','5558899001'),(19,'Lucas','Thompson','lucas.thompson@email.com','5559900112'),(20,'Harper','White','harper.white@email.com','5550011223'),(21,'Mason','Lopez','mason.lopez@email.com','5551237890'),(22,'Evelyn','Lee','evelyn.lee@email.com','5552348901'),(23,'Oliver','Gonzalez','oliver.gonzalez@email.com','5553459012'),(24,'Abigail','Harris','abigail.harris@email.com','5554560123'),(25,'Logan','Clark','logan.clark@email.com','5555671234'),(26,'Elizabeth','Lewis','elizabeth.lewis@email.com','5556782345'),(27,'Jacob','Robinson','jacob.robinson@email.com','5557893456'),(28,'Ella','Walker','ella.walker@email.com','5558904567'),(29,'Matthew','Perez','matthew.perez@email.com','5559015678'),(30,'Sofia','Hall','sofia.hall@email.com','5550126789'),(31,'Daniel','Young','daniel.young@email.com','5551234509'),(32,'Avery','Allen','avery.allen@email.com','5552345601'),(33,'Joseph','Sanchez','joseph.sanchez@email.com','5553456702'),(34,'Scarlett','Wright','scarlett.wright@email.com','5554567803'),(35,'Samuel','King','samuel.king@email.com','5555678904'),(36,'Madison','Scott','madison.scott@email.com','5556789015'),(37,'Henry','Green','henry.green@email.com','5557890126'),(38,'Lily','Baker','lily.baker@email.com','5558901237'),(39,'Jackson','Adams','jackson.adams@email.com','5559012348'),(40,'Grace','Nelson','grace.nelson@email.com','5550123459');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transactionid` int NOT NULL AUTO_INCREMENT,
  `bookid` int DEFAULT NULL,
  `memberid` int DEFAULT NULL,
  `issuedate` date DEFAULT NULL,
  `returndate` date DEFAULT NULL,
  `fineamount` decimal(10,2) DEFAULT (0.00),
  PRIMARY KEY (`transactionid`),
  KEY `bookid` (`bookid`),
  KEY `memberid` (`memberid`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`bookid`) REFERENCES `books` (`bookid`),
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`memberid`) REFERENCES `members` (`memberid`)
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,1,1,'2023-01-10','2023-01-24',0.00),(2,2,1,'2023-03-05','2023-03-30',1.50),(4,4,5,'2023-02-15','2023-03-01',0.00),(5,5,5,'2023-04-20','2023-05-19',2.75),(6,6,10,'2023-06-01','2023-06-15',0.00),(7,7,10,'2023-08-10','2023-08-24',0.00),(8,8,15,'2023-09-05','2023-09-19',0.00),(10,10,20,'2024-01-10','2024-01-24',0.00),(11,11,20,'2024-03-05','2024-03-19',0.00),(13,13,2,'2023-04-10','2023-04-24',0.00),(14,14,3,'2023-05-15','2023-05-29',0.00),(15,15,4,'2023-06-20','2023-07-04',0.00),(16,16,6,'2023-07-25','2023-08-08',0.00),(17,17,7,'2023-08-30','2023-09-13',0.00),(18,18,8,'2023-10-05','2023-10-19',0.00),(19,19,9,'2023-11-10','2023-11-24',0.00),(20,20,11,'2023-12-15','2023-12-29',0.00),(22,22,13,'2024-02-05','2024-02-19',0.00),(23,23,14,'2024-03-10','2024-03-24',0.00),(24,24,16,'2024-04-15','2024-04-29',0.00),(25,25,17,'2024-05-20','2024-06-03',0.00),(26,26,18,'2024-06-25','2024-07-09',0.00),(28,28,21,'2024-08-05','2024-08-19',0.00),(29,29,22,'2024-09-10','2024-09-24',0.00),(30,30,23,'2024-10-15','2024-10-29',0.00),(31,31,24,'2024-11-20','2024-12-04',0.00),(32,32,25,'2024-12-25','2025-01-08',0.00),(33,33,26,'2025-01-01',NULL,0.00),(34,34,27,'2025-02-05','2025-02-19',0.00),(35,35,28,'2025-03-10','2025-03-24',0.00),(36,36,29,'2025-04-15','2025-04-29',0.00),(37,37,30,'2025-05-20','2025-06-03',0.00),(38,38,31,'2025-06-25','2025-07-19',2.85),(39,39,32,'2025-07-01',NULL,0.00),(40,40,33,'2025-08-05','2025-08-19',0.00),(41,41,34,'2025-09-10','2025-09-24',0.00),(42,42,35,'2025-10-15','2025-10-29',0.00),(43,43,36,'2025-11-20','2025-12-04',0.00),(44,44,37,'2025-12-25','2026-01-28',4.30),(45,45,38,'2026-01-01',NULL,0.00),(46,46,39,'2026-02-05','2026-02-19',0.00),(47,47,40,'2026-03-10','2026-03-24',0.00),(101,11,9,'2025-01-01','2025-01-14',1.50);
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'lms'
--

--
-- Dumping routines for database 'lms'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 16:16:57
