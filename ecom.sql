-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom017
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `addreview`
--

DROP TABLE IF EXISTS `addreview`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addreview` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `rating` enum('1','2','3','4','5') NOT NULL,
  `reviewtext` longtext,
  `itemid` binary(16) NOT NULL,
  `userid` binary(16) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `addreview_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`),
  CONSTRAINT `addreview_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addreview`
--

LOCK TABLES `addreview` WRITE;
/*!40000 ALTER TABLE `addreview` DISABLE KEYS */;
INSERT INTO `addreview` VALUES (1,'5','good comfort clothing',_binary 'k\ÍAF\›l\Ñ≥0\–Bñ~',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~','2026-01-06 11:21:52'),(2,'5','it make my hair feels so soft',_binary 'ü∫ßd\‚%\Ñ≥0\–Bñ~',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~','2026-01-06 11:39:20'),(3,'4','gooood one this is my 4 bottle',_binary 'ü∫ßd\‚%\Ñ≥0\–Bñ~',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~','2026-01-06 11:46:52');
/*!40000 ALTER TABLE `addreview` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `username` varchar(30) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `userpassword` varbinary(255) NOT NULL,
  `useraddress` varchar(255) NOT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  `filename` varchar(15) DEFAULT NULL,
  `phone` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','vineesha','vineeshachilukuri@gmail.com',_binary '$2b$12$k4GdzeGryG8aFXAZFkor4uBHXt3UHk68SJB6zPfRfTJLAoyHOzUsO','vijayawada','on','B7kB1d.jpg','967622946');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `item_about` longtext,
  `item_desc` longtext,
  `item_cost` decimal(20,4) DEFAULT NULL,
  `item_quantity` bigint DEFAULT NULL,
  `item_category` enum('home_appliences','fashion','electronics','grocery','toys','sports') DEFAULT NULL,
  `added_by` binary(16) DEFAULT NULL,
  `filename` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary '\≈\‡Ç\‚&\Ñ≥0\–Bñ~','ARZOPA 15.6\'\' FHD 1080P Portable Monitor with Kickstand,60Hz Ultra-Slim Portable Laptop Monitor with Speaker- IPS Eye Care Display for PC, MacBook, Mobile, Xbox, PS5 - USB C & HDMI Connectivity','About this item\r\nFull HD 1080P IPS Screen:Immerse yourself in a vivid and accurate image with a 1920 x 1080 resolution IPS screen. Enjoy a wide 178¬∞ viewing angle for an enhanced visual experience.\r\nPortable Monitor with Stand:The ARZOPA portable monitor crafted with high-quality and durable metal materials, monitor with built-in kickstand can be easily adjusted to your preferred viewing angle.\r\nMultiple Display Modes:Choose from duplicate mode, extend mode, or second screen mode to suit your preferences. Connect your smartphone to desktop or phone mode effortlessly with this versatile monitor.\r\nUltra Slim Design:Designed for easy travel, ARZOPA portable monitor is lightweight and compact. Weighing only 1.6lb, it boasts a slim profile with thicknesses of 0.35-inch.\r\nWide Compatibility:Enjoy hassle-free plug-and-play functionality with the portable monitor. It is compatible with various ports and devices, including laptops, PCs, Macs, phones, Xbox, PS3, PS4, PS5. No app or driver installation required.','Size: 15.6\"\r\nBrand	ARZOPA\r\nScreen Size	15.6 Inches\r\nResolution	FHD 1080p\r\nAspect Ratio	16:9\r\nScreen Surface Description	Glossy',12000.0000,1,'electronics',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A6iA5q.webp'),(_binary '\Œ\Ú1\‡\Ì\Ñ≥0\–Bñ~','vbjklskamnbvbnjklsakdnxb','w4strfxhcgjvkbhljoi[p\';oytilkrdmgcvbn,m.,','asb nmd,s,a snm,; mm,;.',1290.0000,12,'fashion',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','B0eB9s.jpg'),(_binary '•\0\÷\‚\'\Ñ≥0\–Bñ~','Click to see full view WonderBuddy StoryBox Mini, 250+ Stories Preloaded, Karaoke Mic for Singing, RGB Lights, Kids BT Speaker, Musical Toy, Birthday Gift for 6-10 Year Kids - Dino with Mic','ùêñùê°ùê≤ ùêñùê®ùêßùêùùêûùê´ùêÅùêÆùêùùêùùê≤?: Trusted by 100,000+ parents worldwide, WonderBuddy makes screen-free entertainment simple, safe, and magical, supporting creativity, focus, and emotional growth.\r\nùüêùüìùüé+ ùêèùê´ùêûùê•ùê®ùêöùêùùêûùêù ùêíùê≠ùê®ùê´ùê¢ùêûùê¨: From Fantasy & Fiction and Timeless Classics to Tales of Adventure, Stories from Around the World and Sleepy Snuggles, there‚Äôs a story for every mood.\r\nùêäùêöùê´ùêöùê®ùê§ùêû ùêåùê¢ùêú: Encourages kids to sing, speak, and perform, building stage confidence and helping them discover their voice.\r\nùêèùêûùê´ùê¨ùê®ùêßùêöùê•ùê¢ùê≥ùêû ùê∞ùê¢ùê≠ùê° ùêòùê®ùêÆùê´ ùêéùê∞ùêß ùêÄùêÆùêùùê¢ùê®: Add new stories, songs & rhymes in seconds to make it a lifelong companion.\r\nùêãùêÑùêÉ ùêãùê¢ùê†ùê°ùê≠ ùêåùê®ùêùùêûùê¨: Kids can choose their favorite color or rainbow glow, adding fun during the day and calm before bedtime.\r\nùêíùêúùê´ùêûùêûùêß-ùêÖùê´ùêûùêû & ùêíùêöùêüùêû: No screens, no apps, no ads and no internet. Just immersive stories and music in a healthy, parent-approved way.\r\nùêìùê´ùêöùêØùêûùê•-ùêëùêûùêöùêùùê≤ ùêÉùêûùê¨ùê¢ùê†ùêß: Lightweight, portable, with child-safe volume and long battery life, the Storybox Mini is perfect for car rides, play time, or bedtime. It fits seamlessly into every part of your child‚Äôs routine.\r\nùêèùêûùê´ùêüùêûùêúùê≠ ùêÜùê¢ùêüùê≠ ùêüùê®ùê´ ùêÄùê†ùêûùê¨ ùüî‚Äìùüèùüé: Inspires curiosity, builds confidence, and nurtures creativity. A gift parents love and kids treasure.','c vbnm,',2000.0000,1,'toys',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','B9zB2s.jpg'),(_binary 'E»Ä#\‚&\Ñ≥0\–Bñ~','Farmley Prasadam Makhana, 250 g, Fit for Fasting | Foxnuts, Lotus Puffs | Rich in Calcium, Maintains Weight, Healthy Snacks','About this item\r\nFarmley brings to you its premium quality foxnuts/makhanas/lotus seed puffs, providing a healthier alternative to your daily snacking needs.\r\nEnsuring top notch sanitation practices, Farmley\'s Prasadam makhanas are sourced from trusted producers.\r\nThey are the perfect addition to your sweets and savories, be it your favorite rice pudding bowl or your evening munchies, our Prasadam Makhana complements well.\r\nInfused with the goodness of micronutrients and macronutrients like calcium, phosphorus, magnesium and potassium as well as antioxidants, makhanas aid in preventing inflammation, maintaining overall health and regulating hormonal balance.\r\nOur Makhanas are the perfect go-to for your next fasting schedule, and can be prepared based on your taste and requirements. Aren\'t these the perfect switch from our usual palm oil processed chips?','Brand	Farmley\r\nDiet Type	Vegetarian\r\nFlavour	Prasadam Makhana 250g\r\nItem Weight	7.05 Ounces\r\nNumber of Items	1',600.0000,100,'grocery',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','B7qB7s.webp'),(_binary 'k\ÍAF\›l\Ñ≥0\–Bñ~','hi','ihbawshbasw','po be',11000.0000,19,'home_appliences',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','B7aA3k.jpg'),(_binary 'z\ Z\˜\‚&\Ñ≥0\–Bñ~','FitBox Sports 4kg Exlusive Octa PVC Fixed Dumbbells (2kg x 2) Black','bout this item\r\nBox Content :- A Set Of 2 Dumbbells. Includes 2kg x 2 Premium PVC Dumbbells\r\nErgonomic & Anti Rolling Design - Hexagon Design Dumbbells. Perfect for Strength Training, Zumba\r\nMade of Premium PVC - Durable, Rust-Free & Abrasion Resistant. Comfortable non-slip grip for long workout sessions\r\nCan be used by both men and women','Brand	FitBox Sports\r\nColour	Black\r\nItem Weight	4000 Grams\r\nMaterial	Polyvinyl Chloride (PVC)\r\nSpecial Feature',500.0000,1,'sports',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A5eA6d.jpg'),(_binary '{x\Ê4\›l\Ñ≥0\–Bñ~','1111111111111111','11111111111111111111','11111111111111111111111111111111111111',200000.0000,200,'grocery',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A3uA9l.jpg'),(_binary 'âö«≠\›l\Ñ≥0\–Bñ~','56789','sdfghjk','rtyhujk',120.0000,3000,'electronics',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A8aA8e.jpg'),(_binary 'ùk\«\“\‚&\Ñ≥0\–Bñ~','Boldfit Skipping Rope for Men and Women Jumping Rope With Adjustable Height Speed Skipping Rope for Exercise, Gym, Sports Fitness Adjustable Jump Rope','About this item\r\nMADE FOR BOLD: Made of bold wire skipping ropes, the cable features durable and smooth, ensures the maximum service life and avoids cracking or breaking. The PVC coating provides better protection for the rope and avoids wearing-out. This jumping rope for men is not only fast but also creates a very stable rope swing so you can easily recover from inaccurate swings.\r\nHEALTH AND FITNESS ROPE: This kind of skipping rope for women is great for cardio training and a fun way to get in shape fast. Improves your balance and quickness/coordination by making your mind focus on your feet for sustained periods of time, improving the muscle tension of your whole body. It‚Äôs an excellent workout and also builds shoulder strength and is great for your legs. This skipping rope is really all you need to stay fit and healthy when working out at home.\r\nADJUSTABLE LENGTH &','Brand	Boldfit\r\nTarget Audience	Adult\r\nSpecial Feature	Adjustable Length\r\nRecommended Uses For Product	Exercise and Fitness\r\nMaterial	Polyvinyl Chloride',1200.0000,1,'sports',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','B5yB8x.webp'),(_binary 'ü∫ßd\‚%\Ñ≥0\–Bñ~','Livon Hair Serum, For Dry & Frizzy Hair | Provides shine , smoothness & damage protection| Leave in serum for women & Men| With Vitamin E & Argan Oil | 100ml','About this item\r\nSuitable for all hair types: No matter how you like to keep your hair, Livon Serum will give your hair the salon finish it deserves.\r\nPerfect Moisturization: Infused with potent Moroccon Argan oil extracts, Livon Serum moisturises hair, giving it a glossy finish\r\nUltra Glossy Hair: Livon Serum instantly makes your hair upto 50% glossier, giving your hair a super gloss boost!\r\nFrizz Free Hair: Livon Serum instantly detangles your hair, cuts through frizz and gives super smooth ultra glossy hair\r\nSalon Finish Hair: Livon Serum gives your hair the perfect, salon finish every single time to shampoo so your hair looks fab. Always.\r\nHairstyling Partner: Apply Livon Serum to your hair before making a hairstyle to protect your hair from damage. Use a little Livon Serum after making the hairstyle to tame flyaways.','Size: 100 ml (Pack of 1)\r\nProduct Benefits	Smoothening; Detangle\r\nHair Type	All\r\nMaterial Type Free	Mineral Oil Free, Paraben Free\r\nScent	argan oil\r\nLiquid Volume	100 Millilitres\r\nItem Form	liquid\r\nBrand	Livon\r\nNumber of Items	1\r\nNet Quantity	100.0 Milliliters\r\nItem Volume	100 Millilitres',200.0000,1,'fashion',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A7xA3u.webp'),(_binary '\…\Ï \«\‚%\Ñ≥0\–Bñ~','BSB HOME Premium Microfiber Printed Double Bed Comforter with 2 Matching Pillow Covers | All-Season Reversible AC Blanket for Winter & Summer | Soft & Lightweight Quilt for Double Bed - Peach Blush','About this item\r\nUpgrade your bedroom look instantly with this 2-in-1 reversible comforter, featuring dual solid shades that offer versatile styling. Simply flip to switch the vibe ‚Äì bold on one side, subtle on the other. Perfect for those who love to refresh their room without buying multiple comforters.\r\nDesigned for year-round use, this lightweight comforter keeps you cozy in winters and cool in summers. The breathable microfiber filling ensures perfect airflow and temperature regulation, maDouble it ideal for AC rooms, mild winters, and layering under blankets during colder nights.\r\nCrafted from premium brushed microfiber, the comforter delivers a luxurious, ultra-soft feel that pampers your skin. The fabric is gentle, hypoallergenic, and resistant to pilling, ensuring a long-lasting smooth texture even after multiple washes. Ideal for sensitive skin and everyday comfort.\r\nBuilt to last, the comforter features box-stitch quilting that evenly distributes the filling and prevents clumping or shifting. The edges are Double-stitched for durability, ensuring your comforter stays plush and firm for years to come. Enjoy hotel-style coziness at home.\r\nThis comforter is machine washable and quick to dry, maDouble everyday maintenance hassle-free. Fade-resistant and wrinkle-free fabric keeps it looDouble new wash after wash. Simply toss it in the machine on a gentle cycle for a fresh, clean, and hygienic bedding experience','Size	Double\r\nIncluded Components	2 Matching Pillow Covers, Comforter\r\nColour	Peach Blush\r\nStyle	Contemporary\r\nBrand	BSB HOME\r\nPattern	Floral',800.0000,1,'home_appliences',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A8yA1i.webp'),(_binary '\Ÿ\ƒ.8\‚&\Ñ≥0\–Bñ~','TEC TAVAKKAL Slide Toy Race Duck Track Set, Funny Automatic Stair-Climbing Ducklings Cartoon Roller Coaster Escalator Toy with Flashing Lights & Music','bp 1- ‚òÖ Novelty Sliding Track Toy: This toy comes with 3 lovely yellow ducks, 1 stairs part as well as 3 sliding tracks. After assembly and start the toy, the ducks will be sent to the top one by one and then slide back to the starting point for the next round.\r\nbp 2- ‚òÖ Climb The Stairs Automatically: There is a mechanism inside the main part of the toy that enables the stairs part works like an escalator. The lovely ducklings will be sent to the top just like they are taking the escalator.\r\nbp 3- ‚òÖ Ending Point is Starting Point: With the escalator-like mechanism and the sliding tracks, these little ducks will back to the sarting point automatically after sliding down. Therefore, it can keep working until you stop it.; ‚òÖ Music & Light Function: Dynamic music will sound and shinning lights can be seen as the toy starts working, which makes the toy more funny and attracts kids\' attention more easily.\r\nbp 4- ‚òÖ Great Gift for Kids: Nearly no babies can refuse such an interesting toy with creative function and lovely appearance. Kids can assemble it independently although assembly is required because there are only 3 tracks needed to connect.\r\nbp 5- Frame Material Type: Plastic; Outer Material Type: Plastic; Occasion Type: Birthday; Target Gender: Unisex; Special Features: Flashing Led Light, Cheerful Music','cfgvhbjnkm,l',400.0000,289,'toys',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A1tB6y.webp'),(_binary '\Ù\Â<\Ô\‡\Ï\Ñ≥0\–Bñ~','12345','sdfghjkl;','asxdcfvgbhnjm',2000.0000,123,'home_appliences',_binary '°ë>L\⁄F\Ñ≥0\–Bñ~','A5lB4i.jpg');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(10,2) NOT NULL,
  `quantity` int unsigned DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  `item_category` enum('home_appliences','fashion','electronics','grocery','toys','sports') DEFAULT NULL,
  `img_name` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary '•\0\÷\‚\'\Ñ≥0\–Bñ~','Click to see full view WonderBuddy StoryBox Mini, 250+ Stories Preloaded, Karaoke Mic for Singing, RGB Lights, Kids BT Speaker, Musical Toy, Birthday Gift for 6-10 Year Kids - Dino with Mic',2000.00,6,12000.00,'toys','B5yB8x.webp'),(2,1,_binary '\Œ\Ú1\‡\Ì\Ñ≥0\–Bñ~','vbjklskamnbvbnjklsakdnxb',1290.00,5,6450.00,'fashion','B5yB8x.webp'),(3,1,_binary 'ùk\«\“\‚&\Ñ≥0\–Bñ~','Boldfit Skipping Rope for Men and Women Jumping Rope With Adjustable Height Speed Skipping Rope for Exercise, Gym, Sports Fitness Adjustable Jump Rope',1200.00,4,4800.00,'sports','B5yB8x.webp'),(4,2,_binary '\≈\‡Ç\‚&\Ñ≥0\–Bñ~','ARZOPA 15.6\'\' FHD 1080P Portable Monitor with Kickstand,60Hz Ultra-Slim Portable Laptop Monitor with Speaker- IPS Eye Care Display for PC, MacBook, Mobile, Xbox, PS5 - USB C & HDMI Connectivity',12000.00,1,12000.00,'electronics','A8yA1i.webp'),(5,2,_binary '\…\Ï \«\‚%\Ñ≥0\–Bñ~','BSB HOME Premium Microfiber Printed Double Bed Comforter with 2 Matching Pillow Covers | All-Season Reversible AC Blanket for Winter & Summer | Soft & Lightweight Quilt for Double Bed - Peach Blush',800.00,1,800.00,'home_appliences','A8yA1i.webp'),(6,3,_binary '•\0\÷\‚\'\Ñ≥0\–Bñ~','Click to see full view WonderBuddy StoryBox Mini, 250+ Stories Preloaded, Karaoke Mic for Singing, RGB Lights, Kids BT Speaker, Musical Toy, Birthday Gift for 6-10 Year Kids - Dino with Mic',2000.00,1,2000.00,'toys','B7qB7s.webp'),(7,3,_binary 'E»Ä#\‚&\Ñ≥0\–Bñ~','Farmley Prasadam Makhana, 250 g, Fit for Fasting | Foxnuts, Lotus Puffs | Rich in Calcium, Maintains Weight, Healthy Snacks',600.00,1,600.00,'grocery','B7qB7s.webp'),(8,4,_binary '\Œ\Ú1\‡\Ì\Ñ≥0\–Bñ~','vbjklskamnbvbnjklsakdnxb',1290.00,1,1290.00,'fashion','B0eB9s.jpg'),(9,4,_binary 'z\ Z\˜\‚&\Ñ≥0\–Bñ~','FitBox Sports 4kg Exlusive Octa PVC Fixed Dumbbells (2kg x 2) Black',500.00,1,500.00,'sports','A5eA6d.jpg'),(10,5,_binary 'E»Ä#\‚&\Ñ≥0\–Bñ~','Farmley Prasadam Makhana, 250 g, Fit for Fasting | Foxnuts, Lotus Puffs | Rich in Calcium, Maintains Weight, Healthy Snacks',600.00,1,600.00,'grocery','B7qB7s.webp'),(11,5,_binary 'z\ Z\˜\‚&\Ñ≥0\–Bñ~','FitBox Sports 4kg Exlusive Octa PVC Fixed Dumbbells (2kg x 2) Black',500.00,1,500.00,'sports','A5eA6d.jpg'),(12,5,_binary '\…\Ï \«\‚%\Ñ≥0\–Bñ~','BSB HOME Premium Microfiber Printed Double Bed Comforter with 2 Matching Pillow Covers | All-Season Reversible AC Blanket for Winter & Summer | Soft & Lightweight Quilt for Double Bed - Peach Blush',800.00,1,800.00,'home_appliences','A8yA1i.webp'),(13,6,_binary 'E»Ä#\‚&\Ñ≥0\–Bñ~','Farmley Prasadam Makhana, 250 g, Fit for Fasting | Foxnuts, Lotus Puffs | Rich in Calcium, Maintains Weight, Healthy Snacks',600.00,2,1200.00,'grocery','B7qB7s.webp'),(14,6,_binary '\…\Ï \«\‚%\Ñ≥0\–Bñ~','BSB HOME Premium Microfiber Printed Double Bed Comforter with 2 Matching Pillow Covers | All-Season Reversible AC Blanket for Winter & Summer | Soft & Lightweight Quilt for Double Bed - Peach Blush',800.00,3,2400.00,'home_appliences','A8yA1i.webp'),(15,7,_binary '\≈\‡Ç\‚&\Ñ≥0\–Bñ~','ARZOPA 15.6\'\' FHD 1080P Portable Monitor with Kickstand,60Hz Ultra-Slim Portable Laptop Monitor with Speaker- IPS Eye Care Display for PC, MacBook, Mobile, Xbox, PS5 - USB C & HDMI Connectivity',12000.00,1,12000.00,'electronics','A6iA5q.webp');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_orderid` varchar(100) DEFAULT NULL,
  `razorpay_paymentid` varchar(100) DEFAULT NULL,
  `user` binary(16) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `delivery` decimal(10,2) NOT NULL,
  `tax` decimal(10,2) NOT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `status` varchar(30) DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user` (`user`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_RyuncGR9PwZuEj','pay_Ryuo0sWraRg2KD',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~',23250.00,40.00,1162.50,24452.50,'paid','2026-01-02 12:13:28'),(2,'order_RyupBD8yTsFU3x','pay_RyupR0bhsFZbpY',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~',12800.00,40.00,640.00,13480.00,'paid','2026-01-02 12:14:48'),(3,'order_RzIr4IgjR7bplF','pay_RzIrTnSAhyEzcz',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~',2600.00,40.00,130.00,2770.00,'paid','2026-01-03 11:45:22'),(4,'order_RzItlWih2YHtRd','pay_RzIu0X3g8t6LOX',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~',1790.00,40.00,89.50,1919.50,'paid','2026-01-03 11:47:47'),(5,'order_S06CPHGk58Xuhu','pay_S06Ch70OB9HzQP',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~',1900.00,40.00,95.00,2035.00,'paid','2026-01-05 12:01:27'),(6,'order_S0EUlx0qSdbkhy','pay_S0EVCTLs4kCaGK',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~',3600.00,40.00,180.00,3820.00,'paid','2026-01-05 20:08:30'),(7,'order_S0V1tmuGLa5X9n','pay_S0V2EAtIxOiUBc',_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~',12000.00,40.00,600.00,12640.00,'paid','2026-01-06 12:18:55');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `password` varbinary(255) NOT NULL,
  `gender` enum('male','female','others') DEFAULT NULL,
  `phone_num` varchar(10) NOT NULL,
  `address` text NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `phone_num` (`phone_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary '\ˆ)\Óo\‡ù\Ñ≥0\–Bñ~','Vineesha Chilukuri','vineeshachilukuri@gmail.com',_binary '$2b$12$W7RMQ0v8WcIq3BSPH6DyJeP0Pvl1NYT4hl4jBUIdxiSdrGd9LVjY2','female','9704271227','vijayawada');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-09 11:52:16
