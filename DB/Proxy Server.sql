/*
SQLyog Community v12.02 (32 bit)
MySQL - 5.5.29 : Database - proxy
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`proxy` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `proxy`;

/*Table structure for table `blockchain` */

DROP TABLE IF EXISTS `blockchain`;

CREATE TABLE `blockchain` (
  `id` int(56) unsigned NOT NULL AUTO_INCREMENT,
  `digsignature` varchar(350) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `blockchain` */

/*Table structure for table `oreg` */

DROP TABLE IF EXISTS `oreg`;

CREATE TABLE `oreg` (
  `profile` varchar(200) DEFAULT NULL,
  `id` int(11) DEFAULT NULL,
  `user` varchar(200) DEFAULT NULL,
  `pass` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `dob` varchar(200) DEFAULT NULL,
  `gender` varchar(200) DEFAULT NULL,
  `mobile` varchar(200) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `status` varchar(255) DEFAULT 'Deactivated',
  `status1` varchar(250) DEFAULT 'Revoked'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `oreg` */

insert  into `oreg`(`profile`,`id`,`user`,`pass`,`email`,`dob`,`gender`,`mobile`,`location`,`status`,`status1`) values ('aaa.jpg',453,'Test','test','test@gmail.com','14/09/200','male','7878675656','Chennai','Activated','Revoked'),('admin.png',657,'Testing','testing','testin@gmail.com','14/09/200','male','7878675656','Chennai','Activated','Revoked'),('attack.png',121,'Gokul','1234','gokul123@gmail.com','12/07/2000','male','6726371873','Chennai','Activated','Revoked');

/*Table structure for table `porequest` */

DROP TABLE IF EXISTS `porequest`;

CREATE TABLE `porequest` (
  `id` int(11) DEFAULT NULL,
  `user` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `mobile` varchar(200) DEFAULT NULL,
  `paname` varchar(200) DEFAULT NULL,
  `keyword` varchar(200) DEFAULT NULL,
  `file` varchar(200) DEFAULT NULL,
  `status` varchar(200) DEFAULT 'Waiting',
  `tkey` varchar(200) DEFAULT NULL,
  `skey` varchar(200) DEFAULT NULL,
  `Dstatus` varchar(200) DEFAULT 'Waiting'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `porequest` */

insert  into `porequest`(`id`,`user`,`email`,`mobile`,`paname`,`keyword`,`file`,`status`,`tkey`,`skey`,`Dstatus`) values (1,'Lakshmi','testing@gmail.com',NULL,NULL,'Java','Java.txt','Accept','66526859A516220A','wsek ,E','Waiting'),(453,'Test','otpsendermessage@gmail.com',NULL,NULL,'Database connection','digital.txt','Accept','453F2CE2CA98D284','aNJT<CS0','Waiting'),(657,'Testing','otpsendermessage@gmail.com',NULL,NULL,'Digital','travel.txt','Accept','18F1F554F070251B','An!Yw,5$','Waiting'),(121,'Gokul','abi12@gmail.com',NULL,NULL,'Digital','Readme.txt','Accept','B728C0BB2CF3A5D9','ooaQZ','Waiting'),(121,'Gokul','abi12@gmail.com',NULL,NULL,'Flower','Readme.txt','Accept','653BC10FE46A6F37','MsQ','Waiting');

/*Table structure for table `upload` */

DROP TABLE IF EXISTS `upload`;

CREATE TABLE `upload` (
  `sno` int(22) NOT NULL AUTO_INCREMENT,
  `id` int(22) DEFAULT NULL,
  `user` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `mobile` varchar(200) DEFAULT NULL,
  `keyword` varchar(200) DEFAULT NULL,
  `tkey` varchar(200) DEFAULT NULL,
  `skey` varchar(200) DEFAULT NULL,
  `file` varchar(200) DEFAULT NULL,
  `hashvalue` varchar(300) DEFAULT NULL,
  `status` varchar(300) DEFAULT NULL,
  KEY `sno` (`sno`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Data for the table `upload` */

insert  into `upload`(`sno`,`id`,`user`,`email`,`mobile`,`keyword`,`tkey`,`skey`,`file`,`hashvalue`,`status`) values (8,121,'Gokul','gokul123@gmail.com','6726371873','Testing','9A3BFFBA1381E1F0','^,__xCzV','EventDetails.html',NULL,NULL);

/*Table structure for table `ureg` */

DROP TABLE IF EXISTS `ureg`;

CREATE TABLE `ureg` (
  `profile` varchar(200) DEFAULT NULL,
  `id` int(100) DEFAULT NULL,
  `user` varchar(200) DEFAULT NULL,
  `pass` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `dob` varchar(200) DEFAULT NULL,
  `gender` varchar(200) DEFAULT NULL,
  `mobile` varchar(200) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `status` varchar(200) DEFAULT 'Deactivated',
  `status1` varchar(250) DEFAULT 'Revoked'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `ureg` */

insert  into `ureg`(`profile`,`id`,`user`,`pass`,`email`,`dob`,`gender`,`mobile`,`location`,`status`,`status1`) values ('13-132360_size-admin-user-icon-png.png',11,'Deepa','deepa','1cp.javateam2020@gmail.com','14/08/98','female','8285956652','Chennai','Activated','Revoked'),('bluebg.jpg',3,'Testing','testing','testing@gmail.com','14/08/98','female','8285956652','Chennai','Activated','Revoked'),('admin.png',343,'Rani','rani','otpsendermessage@gmail.com','14/09/200','female','7878675656','Chennai','Activated','Revoked'),('admin.png',341,'Vel','vel','otpsendermessage@gmail.com','14/09/200','male','7878675656','Chennai','Activated','Revoked'),('aaa.jpg',746,'Murugan','murugan','otpsendermessage@gmail.com','14/09/200','male','7878675656','Chennai','Activated','Revoked'),('attack.png',121,'Abi','1234','abi12@gmail.com','12/07/2000','male','7645646436','Chennai','Activated','Revoked');

/*Table structure for table `ureq` */

DROP TABLE IF EXISTS `ureq`;

CREATE TABLE `ureq` (
  `id` int(11) DEFAULT NULL,
  `user` varchar(200) DEFAULT NULL,
  `keyword` varchar(200) DEFAULT NULL,
  `file` varchar(200) DEFAULT NULL,
  `uid` varchar(200) DEFAULT NULL,
  `uname` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `ureq` */

insert  into `ureq`(`id`,`user`,`keyword`,`file`,`uid`,`uname`) values (12,'lakshmi','null',' sheart.jpg','null','null'),(12,'lakshmi','Heart','sheart.jpg','13','Jeni');

/*Table structure for table `urequest` */

DROP TABLE IF EXISTS `urequest`;

CREATE TABLE `urequest` (
  `sno` int(22) NOT NULL AUTO_INCREMENT,
  `id` int(11) DEFAULT NULL,
  `user` varchar(200) DEFAULT NULL,
  `keyword` varchar(200) DEFAULT NULL,
  `file` varchar(200) DEFAULT NULL,
  `uid` varchar(200) DEFAULT NULL,
  `uname` varchar(200) DEFAULT NULL,
  `email` varchar(200) DEFAULT NULL,
  `status` varchar(200) DEFAULT 'Waiting',
  `tkey` varchar(200) DEFAULT NULL,
  `skey` varchar(200) DEFAULT NULL,
  `Dstatus` varchar(200) DEFAULT 'Waiting',
  KEY `sno` (`sno`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

/*Data for the table `urequest` */

insert  into `urequest`(`sno`,`id`,`user`,`keyword`,`file`,`uid`,`uname`,`email`,`status`,`tkey`,`skey`,`Dstatus`) values (5,1,'Lakshmi','Java','Java.txt','3','Testing','testing@gmail.com','Accept','66526859A516220A','wsek+,E','Delivery'),(6,2123,'Jhansi','db','JDBC.txt','343','Rani','otpsendermessage@gmail.com','Accept','8892F92D5463E3E3','Y','Delivery'),(7,453,'Test','Database connection','digital.txt','341','Vel','otpsendermessage@gmail.com','Accept','453F2CE2CA98D284','aNJT<CS0','Delivery'),(8,657,'Testing','Digital','travel.txt','746','Murugan','otpsendermessage@gmail.com','Accept','18F1F554F070251B','An!Yw,5$','Delivery'),(10,121,'Gokul','Flower','Readme.txt','121','Abi','abi12@gmail.com','Accept','A28ACD3E6EE847D2','_81BA$3X','Waiting');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
