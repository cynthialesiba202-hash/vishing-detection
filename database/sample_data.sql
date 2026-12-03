-- MySQL dump 10.13  Distrib 8.0.27, for macos11 (x86_64)
--
-- Host: localhost    Database: vishing_detection_db
-- ------------------------------------------------------
-- Server version	8.0.27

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
-- Dumping data for table `industries`
--

/*!40000 ALTER TABLE `industries` DISABLE KEYS */;
INSERT INTO `industries` (`industry_id`, `industry_name`) VALUES (1,'Banking'),(2,'Telecommunications');
/*!40000 ALTER TABLE `industries` ENABLE KEYS */;

--
-- Dumping data for table `tactics`
--

/*!40000 ALTER TABLE `tactics` DISABLE KEYS */;
INSERT INTO `tactics` (`tactic_id`, `tactic_name`) VALUES (6,'Account manipulation / password-reset prompt'),(2,'Credential verification'),(12,'Debt / repayment pressure'),(8,'Financial information gathering'),(11,'Fraud alert / fear trigger'),(10,'Identity information gathering'),(5,'Information gathering'),(13,'Number verification / information gathering'),(15,'Online payment fraud'),(1,'OTP / verification-code solicitation'),(3,'OTP solicitation'),(9,'Payment-card security information solicitation'),(7,'Personal information gathering'),(4,'Possible bank impersonation / claimed referral'),(16,'Push-notification manipulation'),(14,'Urgency / payment pressure');
/*!40000 ALTER TABLE `tactics` ENABLE KEYS */;

--
-- Dumping data for table `sources`
--

/*!40000 ALTER TABLE `sources` DISABLE KEYS */;
INSERT INTO `sources` (`source_id`, `source_name`, `source_url`) VALUES (1,'Source',NULL);
/*!40000 ALTER TABLE `sources` ENABLE KEYS */;

--
-- Dumping data for table `phrases`
--

/*!40000 ALTER TABLE `phrases` DISABLE KEYS */;
INSERT INTO `phrases` (`phrase_id`, `industry_id`, `tactic_id`, `source_id`, `phrase_text`, `information_targeted`, `action_requested`, `urgency_present`, `review_status`, `notes`) VALUES (1,1,1,NULL,'Can you verify the code we sent?','One-time passcode (OTP)','Read or disclose a verification code',0,'Needs verification','Treat as a potential warning indicator; context matters.'),(2,1,2,NULL,'Can you confirm your login?','Login details (unspecified)','Confirm login information',0,'Needs verification','The phrase does not specify which login information is requested.'),(3,1,3,NULL,'Can you read back the OTP sent to your phone?','One-time passcode (OTP)','Read out an OTP',0,'Needs verification','Never enter real OTPs or credentials in this research workbook.'),(4,1,4,NULL,'I just received an email to contact you from your bank.','Not specified','Contact or engage with the caller',0,'Needs verification','The wording alone does not establish whether the caller is legitimate.'),(5,1,5,NULL,'Please give me your reference number.','Reference number','Provide a reference number',0,'Needs verification','A reference number may be legitimate in some support interactions.'),(6,1,6,NULL,'Can you go into the banking app and password reset?','Banking account access or password-reset information','Open the banking app and initiate a password reset',0,'Needs verification','Clarify the exact action and whether the caller is directing the customer.'),(7,1,7,NULL,'What is your location?','Location','Disclose current location',0,'Needs verification','Could be benign or suspicious depending on context.'),(8,1,8,NULL,'Please confirm your banking details?','Banking details (unspecified)','Confirm banking information',0,'Needs verification','Specify which details only if the source provides them.'),(9,1,9,NULL,'Can you read me your CVV?','Card verification value (CVV)','Read out the CVV',0,'Needs verification','Sensitive payment-card information.'),(10,1,10,NULL,'Can I have your ID number?','Identity number','Disclose an ID number',0,'Needs verification','An ID number is sensitive personal information.'),(11,1,11,NULL,'There has been a fraud attempt on your account.','Not specified','Prompt the recipient to respond or take action (not specified)',1,'Needs verification','The phrase asserts a threat; the next requested action is not included in the source phrase.'),(12,2,12,NULL,'Can you please pay back the advance you owe?','Payment or account balance information (not specified)','Make a repayment',0,'Needs verification','Industry label follows the user\'s \'Network providers\' heading.'),(13,2,13,NULL,'Confirm your number for us?','Phone number','Confirm a phone number',0,'Needs verification','The exact purpose of the verification is not stated.'),(14,2,14,NULL,'Please recharge immediately.','Airtime or account balance (inferred from \'recharge\')','Recharge an account',1,'Needs verification','Potential urgency cue; classification is preliminary.'),(15,1,15,NULL,'We sent an Activation message ','Payment approval','Tap accept on an Activation request',1,'Needs verification','A bank cannot ask you to tap accept links/activations.');
/*!40000 ALTER TABLE `phrases` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 20:41:36
