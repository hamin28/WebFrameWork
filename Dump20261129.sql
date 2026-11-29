CREATE DATABASE  IF NOT EXISTS `myproject` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `myproject`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: myproject
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `favorites`
--

DROP TABLE IF EXISTS `favorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorites` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `meeting_id` bigint NOT NULL,
  `member_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_favorite_member_meeting` (`member_id`,`meeting_id`),
  KEY `FKah36w8j32kr70m0xrenlcxh03` (`meeting_id`),
  CONSTRAINT `FK22tf01c303vkqr3905tst4jjn` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`),
  CONSTRAINT `FKah36w8j32kr70m0xrenlcxh03` FOREIGN KEY (`meeting_id`) REFERENCES `meeting` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorites`
--

LOCK TABLES `favorites` WRITE;
/*!40000 ALTER TABLE `favorites` DISABLE KEYS */;
INSERT INTO `favorites` VALUES (33,'2026-11-26 19:47:56.672631',1,2),(34,'2026-11-26 19:47:59.974681',4,2),(35,'2026-11-26 19:48:02.844710',3,2),(36,'2026-11-26 19:48:06.328109',2,2),(37,'2026-11-26 19:48:16.504506',16,2);
/*!40000 ALTER TABLE `favorites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting`
--

DROP TABLE IF EXISTS `meeting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category` varchar(255) DEFAULT NULL,
  `description` varchar(300) DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `max_members` int NOT NULL,
  `place_name` varchar(255) DEFAULT NULL,
  `starts_at` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `host_id` bigint DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `announcement` varchar(1000) DEFAULT NULL,
  `confirmed` bit(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKqp3hj06rwpjuepb4cwtdfsovi` (`host_id`),
  CONSTRAINT `FKqp3hj06rwpjuepb4cwtdfsovi` FOREIGN KEY (`host_id`) REFERENCES `member` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting`
--

LOCK TABLES `meeting` WRITE;
/*!40000 ALTER TABLE `meeting` DISABLE KEYS */;
INSERT INTO `meeting` VALUES (1,'운동','손상원 클라이밍 을지로점에서 함께 볼더링해요. 서로 응원하며 즐겁게 운동할 분 환영합니다.',37.568,126.982,5,'손상원 클라이밍짐 을지로점 서울 중구 다동','2026-12-05 14:00:00','을지로 클라이밍 같이 가요',2,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(2,'맛집','종로면선생에서 면요리를 함께 먹어요. 맛집을 같이 찾아다니는 분 환영합니다.',37.57,126.991,4,'종로면선생 서울 종로구 종로 96','2026-12-06 12:00:00','종로에서 칼국수 같이 먹어요',2,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(3,'카페','성수 카페에서 커피를 마시며 편하게 이야기해요. 카페 구경과 수다를 좋아하는 분 환영합니다.',37.5448,127.0555,4,'어니언 성수 서울 성동구 아차산로9길 8','2026-12-12 15:00:00','성수에서 커피 마시며 이야기해요',2,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(4,'스터디','과제 진행 상황을 공유하고 역할을 나눠 팀플해요. 노트북과 과제 자료를 챙겨 편하게 모여요.',37.582508,127.010293,5,'한성대학교 공학관 서울 성북구 삼선교로16길 116','2026-12-08 18:00:00','한성대 공학관에서 팀플 같이 해요',2,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(5,'운동','불암산 둘레길을 함께 걸으며 가볍게 운동해요. 편한 운동화와 물을 챙겨와 주세요.',37.66848,127.08372,5,'노원구 불암산 둘레길','2026-12-07 10:00:00','불암산 둘레길 가볍게 같이 걸어요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(6,'맛집','망원시장에서 먹고 싶은 간식을 하나씩 골라 나눠 먹어요. 시장 먹거리를 좋아하는 분 환영합니다.',37.5562,126.9057,4,'망원시장 서울 마포구 포은로6길 27','2026-12-07 17:00:00','망원시장에서 겨울 간식 투어',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(7,'전시','DDP 전시를 함께 관람하고 마음에 든 작품에 대해 이야기해요.',37.5673,127.0095,6,'동대문디자인플라자 DDP 서울 중구 을지로 281','2026-12-09 14:00:00','DDP 전시 보고 디자인 이야기해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(8,'카페','연희동의 분위기 좋은 카페에서 커피와 디저트를 즐기며 이야기해요.',37.57,126.93,4,'서대문구 연희동 카페거리','2026-12-10 16:00:00','연희동 카페에서 커피 한잔해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(9,'보드게임','처음 하는 게임도 함께 배워가며 즐겨요. 가볍게 놀고 싶은 분 환영합니다.',37.5403,127.0695,5,'광진구 건대입구역 보드게임카페','2026-12-11 19:00:00','건대입구에서 보드게임 한 판 해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(10,'스터디','각자 할 일을 정해 집중해서 공부하고 마지막에 진행 상황을 나눠요.',37.4812,126.9527,4,'관악구 서울대입구역 스터디카페','2026-12-12 13:00:00','서울대입구에서 같이 공부해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(11,'운동','안양천 산책로를 따라 무리하지 않는 속도로 함께 달려요. 초보 러너도 환영합니다.',37.519,126.877,5,'양천구 안양천 신정교','2026-12-13 09:00:00','안양천 따라 가볍게 러닝해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(12,'맛집','노량진에서 해산물을 함께 먹고 편하게 이야기해요. 메뉴는 모여서 정해요.',37.5133,126.941,4,'노량진수산시장 서울 동작구 노들로 674','2026-12-13 18:00:00','노량진에서 해산물 같이 먹어요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(13,'카페','한옥마을을 구경한 뒤 따뜻한 차와 디저트를 즐겨요.',37.637,126.936,4,'은평구 은평한옥마을 카페','2026-12-14 15:00:00','은평한옥마을에서 따뜻한 차 한잔',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(14,'전시','온실의 다양한 식물을 함께 관람하고 사진도 찍어요. 편하게 둘러볼 분 환영합니다.',37.569,126.835,6,'서울식물원 서울 강서구 마곡동로 161','2026-12-15 14:00:00','서울식물원 온실 구경해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(15,'운동','공원에서 가볍게 몸을 풀고 함께 달려요. 자신의 페이스에 맞춰 참여하면 돼요.',37.521,127.121,6,'올림픽공원 서울 송파구 올림픽로 424','2026-12-16 10:00:00','올림픽공원에서 러닝과 스트레칭',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(16,'맛집','성북동에서 따뜻한 한식을 함께 먹으며 하루를 마무리해요.',37.592,127.002,4,'성북구 성북동 맛집거리','2026-12-17 19:00:00','성북동에서 따뜻한 한식 먹어요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(17,'카페','경춘선숲길을 잠깐 산책한 뒤 근처 카페에서 커피와 빵을 즐겨요.',37.626,127.076,4,'노원구 공릉동 경춘선숲길 카페거리','2026-12-18 16:00:00','공릉 경춘선숲길 카페 같이 가요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(18,'기타','공원을 산책하며 풍경과 계절 사진을 찍어요. 카메라나 휴대폰만 챙겨오면 돼요.',37.518,126.982,5,'용산구 용산가족공원','2026-12-19 15:00:00','용산가족공원에서 사진 산책해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(19,'보드게임','간단한 파티게임부터 시작해 즐겁게 놀아요. 보드게임 초보도 환영합니다.',37.498,127.028,4,'강남구 강남역 보드게임카페','2026-12-20 18:00:00','강남역에서 보드게임 같이 해요',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0'),(20,'운동','도봉산 입구 주변을 함께 걸으며 몸을 풀어요. 무리한 등산 대신 가벼운 산책으로 진행해요.',37.689,127.046,6,'도봉구 도봉산역 등산로 입구','2026-12-21 09:00:00','도봉산 입구에서 산책 겸 몸풀기',NULL,'2026-11-26 19:00:00.000000',NULL,_binary '\0');
/*!40000 ALTER TABLE `meeting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting_images`
--

DROP TABLE IF EXISTS `meeting_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting_images` (
  `meeting_id` bigint NOT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `display_order` int NOT NULL,
  PRIMARY KEY (`meeting_id`,`display_order`),
  CONSTRAINT `FKa0gyh4ltj9wblp4q28xao23a6` FOREIGN KEY (`meeting_id`) REFERENCES `meeting` (`id`),
  CONSTRAINT `meeting_images_chk_1` CHECK ((`display_order` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting_images`
--

LOCK TABLES `meeting_images` WRITE;
/*!40000 ALTER TABLE `meeting_images` DISABLE KEYS */;
INSERT INTO `meeting_images` VALUES (1,'/uploads/meetings/meeting_01_1.png',0),(1,'/uploads/meetings/meeting_01_2.png',1),(1,'/uploads/meetings/meeting_01_3.png',2),(2,'/uploads/meetings/meeting_02_1.png',0),(3,'/uploads/meetings/meeting_03_1.jpg',0),(4,'/uploads/meetings/meeting_04_1.jpg',0),(5,'/uploads/meetings/meeting_05.png',0),(6,'/uploads/meetings/meeting_06.png',0),(7,'/uploads/meetings/meeting_07.png',0),(8,'/uploads/meetings/meeting_08.png',0),(9,'/uploads/meetings/meeting_09.png',0),(10,'/uploads/meetings/meeting_10.png',0),(11,'/uploads/meetings/meeting_11.png',0),(12,'/uploads/meetings/meeting_12.png',0),(13,'/uploads/meetings/meeting_13.png',0),(14,'/uploads/meetings/meeting_14.png',0),(15,'/uploads/meetings/meeting_15.png',0),(16,'/uploads/meetings/meeting_16.png',0),(17,'/uploads/meetings/meeting_17.png',0),(18,'/uploads/meetings/meeting_18.png',0),(19,'/uploads/meetings/meeting_19.png',0),(20,'/uploads/meetings/meeting_20.png',0);
/*!40000 ALTER TABLE `meeting_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `meeting_participants`
--

DROP TABLE IF EXISTS `meeting_participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `meeting_participants` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `joined_at` datetime(6) NOT NULL,
  `meeting_id` bigint NOT NULL,
  `member_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_meeting_participant_member_meeting` (`member_id`,`meeting_id`),
  KEY `FKkkwx4nno1u6pgmf3qv6i7bf2e` (`meeting_id`),
  CONSTRAINT `FKkkwx4nno1u6pgmf3qv6i7bf2e` FOREIGN KEY (`meeting_id`) REFERENCES `meeting` (`id`),
  CONSTRAINT `FKtthhdua8wb589wm5qavhetwb` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `meeting_participants`
--

LOCK TABLES `meeting_participants` WRITE;
/*!40000 ALTER TABLE `meeting_participants` DISABLE KEYS */;
INSERT INTO `meeting_participants` VALUES (27,'2026-11-26 19:00:00.000000',1,2),(28,'2026-11-26 19:00:00.000000',2,2),(29,'2026-11-26 19:00:00.000000',3,2),(30,'2026-11-26 19:00:00.000000',4,2),(31,'2026-11-26 19:00:00.000000',5,1),(32,'2026-11-26 19:00:00.000000',6,1),(33,'2026-11-26 19:00:00.000000',7,1),(34,'2026-11-26 19:00:00.000000',8,1),(35,'2026-11-26 19:00:00.000000',9,1),(36,'2026-11-26 19:00:00.000000',10,1),(37,'2026-11-26 19:00:00.000000',11,1),(38,'2026-11-26 19:00:00.000000',12,1),(39,'2026-11-26 19:00:00.000000',13,1),(40,'2026-11-26 19:00:00.000000',14,1),(41,'2026-11-26 19:00:00.000000',15,1),(42,'2026-11-26 19:00:00.000000',16,1),(43,'2026-11-26 19:00:00.000000',17,1),(44,'2026-11-26 19:00:00.000000',18,1),(45,'2026-11-26 19:00:00.000000',19,1),(46,'2026-11-26 19:00:00.000000',20,1);
/*!40000 ALTER TABLE `meeting_participants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `user_id` varchar(255) NOT NULL,
  `address_detail` varchar(255) DEFAULT NULL,
  `introduction` varchar(255) DEFAULT NULL,
  `location_latitude` double DEFAULT NULL,
  `location_longitude` double DEFAULT NULL,
  `map_location_address` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKa9bw6sk85ykh4bacjpu0ju5f6` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES (1,'44','test1@naver.com','김하민','1q2w3e4r@','010-9999-8888','test1',NULL,NULL,NULL,NULL,NULL),(2,'중랑구 용마공원로 5길 19','joshua1145@naver.com','김하민','qwer1234!','010-4236-7240','rlagkals','','HI',37.5967688195518,127.088754299651,'서울 중랑구 상봉동'),(3,'서울시 중랑구 망우동','joshua1145@naver.com','김하하민','qwer1234!','010-4235-7240','rlagkals2','',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 16:59:22
