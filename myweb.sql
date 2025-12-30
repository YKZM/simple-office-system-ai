-- MySQL dump 10.13  Distrib 8.0.37, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: myweb
-- ------------------------------------------------------
-- Server version	8.0.37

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
-- Table structure for table `cms_admin`
--

DROP TABLE IF EXISTS `cms_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_admin` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL DEFAULT '',
  `pwd` varchar(100) NOT NULL DEFAULT '',
  `salt` varchar(100) NOT NULL DEFAULT '',
  `nickname` varchar(255) DEFAULT '',
  `thumb` varchar(255) DEFAULT NULL,
  `theme` varchar(255) NOT NULL DEFAULT 'black' COMMENT '系统主题',
  `mobile` bigint DEFAULT '0',
  `email` varchar(255) DEFAULT '',
  `desc` text COMMENT '备注',
  `did` int NOT NULL DEFAULT '0' COMMENT '部门id',
  `position_id` int NOT NULL DEFAULT '0' COMMENT '职位id',
  `create_time` int NOT NULL DEFAULT '0',
  `update_time` int NOT NULL DEFAULT '0',
  `last_login_time` int NOT NULL DEFAULT '0',
  `login_num` int NOT NULL DEFAULT '0',
  `last_login_ip` varchar(64) NOT NULL DEFAULT '',
  `money` decimal(10,2) DEFAULT '0.00',
  `status` int NOT NULL DEFAULT '1' COMMENT '1正常,0禁止登录,-1删除',
  `job_title` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_admin`
--

LOCK TABLES `cms_admin` WRITE;
/*!40000 ALTER TABLE `cms_admin` DISABLE KEYS */;
INSERT INTO `cms_admin` (`id`, `username`, `pwd`, `salt`, `nickname`, `thumb`, `theme`, `mobile`, `email`, `desc`, `did`, `position_id`, `create_time`, `update_time`, `last_login_time`, `login_num`, `last_login_ip`, `money`, `status`, `job_title`) VALUES (1,'admin','1bb8811bb4ad8cee14475c59d2df9d2c','8E3dgsvr0YRT46filNFJ','超级管理员','/static/admin/images/icon.png','black',0,'',NULL,1,1,1699194293,1699194293,1742948929,95,'127.0.0.1',NULL,1,NULL),(2,'manager','c3ba8d31b12b1ea99ae9ab3d55e44155','6zBPUe2FZjpNHDtaCyfu','manager','/storage/avatars/avatar_256_H7elKyuFGO1699194768.png','black',13111111111,'','',1,1,0,0,1741535440,74,'127.0.0.1',NULL,1,NULL),(9,'LogManager','0797e8a2515231e2de9d20f0ff0aaad2','AwUh4DkMcEx2O3FVe0vK','日志管理员',NULL,'black',18434055876,'2847935154@qq.com',NULL,0,0,0,0,1742950476,13,'127.0.0.1',0.00,1,'logManager'),(10,'DepartmentManager','83265e382356bdaf0fe50a0c6c531c8c','QgNein3b5ACvVBPEp8UR','部门负责人',NULL,'black',18434055876,'2847935154@qq.com',NULL,0,0,0,0,1742950393,25,'127.0.0.1',0.00,1,'departmentManager'),(11,'Employee1','d51b266e7c0b84dedeae46db56ad63b8','pPi7DYoK9XWCInLws0Ul','员工1','/storage/202410/a4974b4e7540542a308559f8be22641f.png','black',18434055876,'2847935154@qq.com',NULL,0,0,0,0,1742993351,45,'127.0.0.1',0.00,1,'employee'),(12,'Employee2','44a1edbe64f5da0ef9a497849327918e','APXbxk1aWvQtqTH3zwop','员工2','/storage/202410/53bb4f7f0ad6f096db441a36e3da7d41.jpg','black',18434055876,'2847935154@qq.com',NULL,0,0,0,0,1742950356,8,'127.0.0.1',0.00,1,'employee');
/*!40000 ALTER TABLE `cms_admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_admin_group`
--

DROP TABLE IF EXISTS `cms_admin_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_admin_group` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '',
  `status` int NOT NULL DEFAULT '1',
  `rules` varchar(1000) DEFAULT '' COMMENT '用户组拥有的规则id， 多个规则","隔开',
  `desc` text COMMENT '备注',
  `create_time` int NOT NULL DEFAULT '0',
  `update_time` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='权限分组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_admin_group`
--

LOCK TABLES `cms_admin_group` WRITE;
/*!40000 ALTER TABLE `cms_admin_group` DISABLE KEYS */;
INSERT INTO `cms_admin_group` (`id`, `title`, `status`, `rules`, `desc`, `create_time`, `update_time`) VALUES (1,'超级管理员',1,'1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,118,118,119,120,121,122,123,124,125,126,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145','超级管理员，系统自动分配所有可操作权限及菜单。',0,0),(3,'管理员',1,'106,114,119,107,120,1,117','',0,0),(4,'卖家',1,'106,114,116,122','',0,0),(5,'买家',1,'106,114,116,115,118,121','',0,0),(6,'BOSS',1,'123,134,135,142','',0,0),(7,'部门负责人',1,'131,132,133,128,129,130,139,140,143,144,145,134,135','',0,0),(8,'员工',1,'126,128,129,130,137,131,132,133','',0,0);
/*!40000 ALTER TABLE `cms_admin_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_admin_group_access`
--

DROP TABLE IF EXISTS `cms_admin_group_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_admin_group_access` (
  `uid` int unsigned DEFAULT NULL,
  `group_id` int DEFAULT NULL,
  `create_time` int NOT NULL DEFAULT '0',
  `update_time` int NOT NULL DEFAULT '0',
  UNIQUE KEY `uid_group_id` (`uid`,`group_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='权限分组和管理员的关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_admin_group_access`
--

LOCK TABLES `cms_admin_group_access` WRITE;
/*!40000 ALTER TABLE `cms_admin_group_access` DISABLE KEYS */;
INSERT INTO `cms_admin_group_access` (`uid`, `group_id`, `create_time`, `update_time`) VALUES (1,1,0,0),(3,4,0,0),(5,4,0,0),(9,6,0,0),(10,7,0,0),(11,8,0,0),(12,8,0,0),(2,3,0,0);
/*!40000 ALTER TABLE `cms_admin_group_access` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_admin_log`
--

DROP TABLE IF EXISTS `cms_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_admin_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `uid` int unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `nickname` varchar(255) NOT NULL DEFAULT '' COMMENT '昵称',
  `type` varchar(80) NOT NULL DEFAULT '' COMMENT '操作类型',
  `action` varchar(80) NOT NULL DEFAULT '' COMMENT '操作动作',
  `subject` varchar(80) NOT NULL DEFAULT '' COMMENT '操作主体',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '操作标题',
  `content` text COMMENT '操作描述',
  `module` varchar(32) NOT NULL DEFAULT '' COMMENT '模块',
  `controller` varchar(32) NOT NULL DEFAULT '' COMMENT '控制器',
  `function` varchar(32) NOT NULL DEFAULT '' COMMENT '方法',
  `rule_menu` varchar(255) NOT NULL DEFAULT '' COMMENT '节点权限路径',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT '登录ip',
  `param_id` int unsigned NOT NULL DEFAULT '0' COMMENT '操作数据id',
  `param` text COMMENT '参数json格式',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0删除 1正常',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=678 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='后台操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_admin_log`
--

LOCK TABLES `cms_admin_log` WRITE;
/*!40000 ALTER TABLE `cms_admin_log` DISABLE KEYS */;
INSERT INTO `cms_admin_log` (`id`, `uid`, `nickname`, `type`, `action`, `subject`, `title`, `content`, `module`, `controller`, `function`, `rule_menu`, `ip`, `param_id`, `param`, `status`, `create_time`) VALUES (199,2,'曾辉','login','登录','系统','','曾辉在2023-12-03 19:29:44登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1701602984,\"last_login_ip\":\"127.0.0.1\",\"login_num\":36}',1,1701602984),(200,2,'曾辉','add','新增','功能节点','新建/编辑','曾辉在2023-12-03 19:31:19新增了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"1\",\"menu\":\"1\",\"title\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"name\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"src\":\"admin\\/filers\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"0\",\"create_time\":1701603079}',1,1701603079),(201,2,'曾辉','edit','编辑','权限角色','新建/编辑','曾辉在2023-12-03 19:31:37编辑了权限角色','admin','role','add','','127.0.0.1',3,'{\"id\":\"3\",\"title\":\"\\u7ba1\\u7406\\u5458\",\"status\":\"1\",\"rule\":{\"12\":\"1\",\"13\":\"118\",\"14\":\"17\",\"15\":\"18\",\"16\":\"19\",\"17\":\"20\",\"18\":\"21\",\"19\":\"22\",\"20\":\"29\",\"21\":\"30\",\"22\":\"31\",\"23\":\"32\",\"24\":\"4\",\"25\":\"79\",\"26\":\"80\",\"27\":\"81\",\"28\":\"82\",\"29\":\"83\",\"30\":\"84\",\"31\":\"85\",\"32\":\"86\",\"33\":\"87\",\"34\":\"5\",\"35\":\"88\",\"36\":\"89\",\"39\":\"92\",\"40\":\"93\",\"41\":\"94\",\"42\":\"95\",\"43\":\"96\",\"44\":\"6\",\"45\":\"97\",\"46\":\"98\",\"47\":\"99\",\"48\":\"100\",\"49\":\"101\",\"50\":\"102\",\"51\":\"103\",\"52\":\"104\",\"53\":\"105\"},\"desc\":\"\",\"rules\":\"1,118,17,18,19,20,21,22,29,30,31,32,4,79,80,81,82,83,84,85,86,87,5,88,89,92,93,94,95,96,6,97,98,99,100,101,102,103,104,105\"}',1,1701603097),(202,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2023-12-03 19:32:04编辑了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"1\",\"menu\":\"1\",\"title\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"name\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"src\":\"admin\\/filer\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"118\"}',1,1701603124),(203,2,'曾辉','login','登录','系统','','曾辉在2023-12-03 19:32:21登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1701603141,\"last_login_ip\":\"127.0.0.1\",\"login_num\":37}',1,1701603141),(204,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2023-12-03 19:32:40编辑了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"1\",\"menu\":\"1\",\"title\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"name\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"src\":\"admin\\/files\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"118\"}',1,1701603160),(205,2,'曾辉','delete','删除','功能节点','删除','曾辉在2023-12-03 19:36:03删除了功能节点','admin','rule','delete','','127.0.0.1',118,'[]',1,1701603363),(206,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2023-12-03 19:36:13编辑了功能节点','admin','rule','add','','127.0.0.1',46,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"name\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"src\":\"admin\\/files\\/index\",\"sort\":\"1\",\"icon\":\"ri-file-list-line\",\"id\":\"46\"}',1,1701603373),(207,2,'曾辉','edit','编辑','权限角色','新建/编辑','曾辉在2023-12-03 19:36:41编辑了权限角色','admin','role','add','','127.0.0.1',3,'{\"id\":\"3\",\"title\":\"\\u7ba1\\u7406\\u5458\",\"status\":\"1\",\"rule\":{\"12\":\"1\",\"13\":\"17\",\"14\":\"18\",\"15\":\"19\",\"16\":\"20\",\"17\":\"21\",\"18\":\"22\",\"19\":\"29\",\"20\":\"30\",\"21\":\"31\",\"22\":\"32\",\"23\":\"46\",\"24\":\"47\",\"25\":\"48\",\"26\":\"49\",\"27\":\"50\",\"28\":\"51\",\"29\":\"52\",\"30\":\"4\",\"31\":\"79\",\"32\":\"80\",\"33\":\"81\",\"34\":\"82\",\"35\":\"83\",\"36\":\"84\",\"37\":\"85\",\"38\":\"86\",\"39\":\"87\",\"40\":\"5\",\"41\":\"88\",\"42\":\"89\",\"45\":\"92\",\"46\":\"93\",\"47\":\"94\",\"48\":\"95\",\"49\":\"96\",\"50\":\"6\",\"51\":\"97\",\"52\":\"98\",\"53\":\"99\",\"54\":\"100\",\"55\":\"101\",\"56\":\"102\",\"57\":\"103\",\"58\":\"104\",\"59\":\"105\"},\"desc\":\"\",\"rules\":\"1,17,18,19,20,21,22,29,30,31,32,46,47,48,49,50,51,52,4,79,80,81,82,83,84,85,86,87,5,88,89,92,93,94,95,96,6,97,98,99,100,101,102,103,104,105\"}',1,1701603401),(208,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2023-12-03 19:37:19编辑了功能节点','admin','rule','add','','127.0.0.1',47,'{\"pid\":\"46\",\"menu\":\"1\",\"title\":\"\\u7f16\\u8f91\\u9644\\u4ef6\",\"name\":\"\\u9644\\u4ef6\",\"src\":\"admin\\/files\\/edit\",\"sort\":\"1\",\"icon\":\"\",\"id\":\"47\"}',1,1701603439),(209,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2023-12-03 19:39:27编辑了功能节点','admin','rule','add','','127.0.0.1',46,'{\"pid\":\"2\",\"menu\":\"1\",\"title\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"name\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"src\":\"admin\\/files\\/index\",\"sort\":\"1\",\"icon\":\"ri-file-list-line\",\"id\":\"46\"}',1,1701603567),(210,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2023-12-03 19:39:43编辑了功能节点','admin','rule','add','','127.0.0.1',47,'{\"pid\":\"46\",\"menu\":\"2\",\"title\":\"\\u7f16\\u8f91\\u9644\\u4ef6\",\"name\":\"\\u9644\\u4ef6\",\"src\":\"admin\\/files\\/edit\",\"sort\":\"1\",\"icon\":\"\",\"id\":\"47\"}',1,1701603583),(211,2,'曾辉','edit','编辑','权限角色','新建/编辑','曾辉在2023-12-03 19:39:53编辑了权限角色','admin','role','add','','127.0.0.1',3,'{\"id\":\"3\",\"title\":\"\\u7ba1\\u7406\\u5458\",\"status\":\"1\",\"rule\":{\"12\":\"1\",\"13\":\"17\",\"14\":\"18\",\"15\":\"19\",\"16\":\"20\",\"17\":\"21\",\"18\":\"22\",\"19\":\"29\",\"20\":\"30\",\"21\":\"31\",\"22\":\"32\",\"23\":\"2\",\"24\":\"46\",\"25\":\"47\",\"26\":\"48\",\"27\":\"49\",\"28\":\"50\",\"29\":\"51\",\"30\":\"52\",\"31\":\"4\",\"32\":\"79\",\"33\":\"80\",\"34\":\"81\",\"35\":\"82\",\"36\":\"83\",\"37\":\"84\",\"38\":\"85\",\"39\":\"86\",\"40\":\"87\",\"41\":\"5\",\"42\":\"88\",\"43\":\"89\",\"46\":\"92\",\"47\":\"93\",\"48\":\"94\",\"49\":\"95\",\"50\":\"96\",\"51\":\"6\",\"52\":\"97\",\"53\":\"98\",\"54\":\"99\",\"55\":\"100\",\"56\":\"101\",\"57\":\"102\",\"58\":\"103\",\"59\":\"104\",\"60\":\"105\"},\"desc\":\"\",\"rules\":\"1,17,18,19,20,21,22,29,30,31,32,2,46,47,48,49,50,51,52,4,79,80,81,82,83,84,85,86,87,5,88,89,92,93,94,95,96,6,97,98,99,100,101,102,103,104,105\"}',1,1701603593),(212,2,'曾辉','add','新增','附件分组','新建/编辑','曾辉在2023-12-03 19:41:25新增了附件分组','admin','files','add_group','','127.0.0.1',2,'{\"id\":\"0\",\"title\":\"test\"}',1,1701603685),(213,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2023-12-03 19:42:36编辑了功能节点','admin','rule','add','','127.0.0.1',46,'{\"pid\":\"1\",\"menu\":\"1\",\"title\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"name\":\"\\u9644\\u4ef6\\u7ba1\\u7406\",\"src\":\"admin\\/files\\/index\",\"sort\":\"1\",\"icon\":\"ri-file-list-line\",\"id\":\"46\"}',1,1701603756),(214,2,'曾辉','delete','删除','功能节点','删除','曾辉在2023-12-03 19:42:49删除了功能节点','admin','rule','delete','','127.0.0.1',2,'[]',1,1701603769),(215,4,'zh','login','登录','系统','','zh在2023-12-04 07:53:27登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1701647607,\"last_login_ip\":\"127.0.0.1\",\"login_num\":13}',1,1701647607),(216,4,'zh','login','登录','系统','','zh在2023-12-04 08:49:10登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1701650950,\"last_login_ip\":\"127.0.0.1\",\"login_num\":14}',1,1701650950),(217,2,'曾辉','login','登录','系统','','曾辉在2023-12-04 08:49:19登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1701650959,\"last_login_ip\":\"127.0.0.1\",\"login_num\":38}',1,1701650959),(218,4,'zh','login','登录','系统','','zh在2023-12-04 09:08:53登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1701652133,\"last_login_ip\":\"127.0.0.1\",\"login_num\":15}',1,1701652133),(219,2,'曾辉','login','登录','系统','','曾辉在2023-12-04 09:37:52登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1701653872,\"last_login_ip\":\"127.0.0.1\",\"login_num\":39}',1,1701653872),(220,2,'曾辉','login','登录','系统','','曾辉在2023-12-04 09:52:22登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1701654742,\"last_login_ip\":\"127.0.0.1\",\"login_num\":40}',1,1701654742),(221,4,'zh','login','登录','系统','','zh在2023-12-05 13:47:55登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1701755275,\"last_login_ip\":\"127.0.0.1\",\"login_num\":16}',1,1701755275),(222,4,'zh','login','登录','系统','','zh在2023-12-05 14:04:34登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1701756274,\"last_login_ip\":\"127.0.0.1\",\"login_num\":17}',1,1701756274),(223,2,'曾辉','login','登录','系统','','曾辉在2023-12-06 19:11:17登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1701861077,\"last_login_ip\":\"127.0.0.1\",\"login_num\":41}',1,1701861077),(224,4,'zh','login','登录','系统','','zh在2023-12-07 10:08:53登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1701914933,\"last_login_ip\":\"127.0.0.1\",\"login_num\":18}',1,1701914933),(225,4,'zh','login','登录','系统','','zh在2023-12-07 10:36:47登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1701916607,\"last_login_ip\":\"127.0.0.1\",\"login_num\":19}',1,1701916607),(226,4,'zh','login','登录','系统','','zh在2023-12-11 07:49:08登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1702252148,\"last_login_ip\":\"127.0.0.1\",\"login_num\":20}',1,1702252148),(227,4,'zh','upload','上传','文件','','zh在2023-12-11 09:17:52上传了文件','admin','api','upload','','127.0.0.1',4,'{\"filepath\":\"\\/storage\\/202312\\/640e17b77acc6d45beb9d6372c7e0d59.png\",\"name\":\"\\u4e0a\\u8bfe\\u65f6\\u95f4\\u8868.png\",\"mimetype\":\"image\\/png\",\"fileext\":\"png\",\"filesize\":70922,\"filename\":\"202312\\/640e17b77acc6d45beb9d6372c7e0d59.png\",\"sha1\":\"69c52134a0d64c05c01c439e30c9b60749cb57c1\",\"md5\":\"640e17b77acc6d45beb9d6372c7e0d59\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1702257472,\"user_id\":4,\"status\":1,\"admin_id\":4,\"audit_time\":1702257472,\"use\":\"thumb\"}',1,1702257472),(228,4,'zh','upload','上传','文件','','zh在2023-12-11 09:18:14上传了文件','admin','api','upload','','127.0.0.1',4,'{\"filepath\":\"\\/storage\\/202312\\/640e17b77acc6d45beb9d6372c7e0d59.png\",\"name\":\"\\u4e0a\\u8bfe\\u65f6\\u95f4\\u8868.png\",\"mimetype\":\"image\\/png\",\"fileext\":\"png\",\"filesize\":70922,\"filename\":\"202312\\/640e17b77acc6d45beb9d6372c7e0d59.png\",\"sha1\":\"69c52134a0d64c05c01c439e30c9b60749cb57c1\",\"md5\":\"640e17b77acc6d45beb9d6372c7e0d59\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1702257494,\"user_id\":4,\"status\":1,\"admin_id\":4,\"audit_time\":1702257494,\"use\":\"thumb\"}',1,1702257494),(229,4,'zh','upload','上传','文件','','zh在2023-12-11 09:18:45上传了文件','admin','api','upload','','127.0.0.1',4,'{\"filepath\":\"\\/storage\\/202312\\/640e17b77acc6d45beb9d6372c7e0d59.png\",\"name\":\"\\u4e0a\\u8bfe\\u65f6\\u95f4\\u8868.png\",\"mimetype\":\"image\\/png\",\"fileext\":\"png\",\"filesize\":70922,\"filename\":\"202312\\/640e17b77acc6d45beb9d6372c7e0d59.png\",\"sha1\":\"69c52134a0d64c05c01c439e30c9b60749cb57c1\",\"md5\":\"640e17b77acc6d45beb9d6372c7e0d59\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1702257525,\"user_id\":4,\"status\":1,\"admin_id\":4,\"audit_time\":1702257525,\"use\":\"thumb\"}',1,1702257525),(230,4,'zh','login','登录','系统','','zh在2023-12-11 11:24:35登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1702265075,\"last_login_ip\":\"127.0.0.1\",\"login_num\":21}',1,1702265075),(231,4,'zh','login','登录','系统','','zh在2023-12-12 10:37:27登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1702348647,\"last_login_ip\":\"127.0.0.1\",\"login_num\":22}',1,1702348647),(232,4,'zh','login','登录','系统','','zh在2023-12-12 13:45:33登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1702359933,\"last_login_ip\":\"127.0.0.1\",\"login_num\":23}',1,1702359933),(233,2,'曾辉','login','登录','系统','','曾辉在2023-12-12 15:05:22登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1702364721,\"last_login_ip\":\"127.0.0.1\",\"login_num\":42}',1,1702364722),(234,4,'zh','login','登录','系统','','zh在2023-12-14 09:52:45登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1702518765,\"last_login_ip\":\"127.0.0.1\",\"login_num\":24}',1,1702518765),(235,2,'曾辉','login','登录','系统','','曾辉在2023-12-18 08:06:07登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1702857967,\"last_login_ip\":\"127.0.0.1\",\"login_num\":43}',1,1702857967),(236,2,'曾辉','login','登录','系统','','曾辉在2024-01-11 08:48:35登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1704934115,\"last_login_ip\":\"127.0.0.1\",\"login_num\":44}',1,1704934115),(237,2,'曾辉','login','登录','系统','','曾辉在2024-01-11 09:01:15登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1704934875,\"last_login_ip\":\"127.0.0.1\",\"login_num\":45}',1,1704934875),(238,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 18:44:07登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725705847,\"last_login_ip\":\"127.0.0.1\",\"login_num\":11}',1,1725705847),(239,4,'zh','login','登录','系统','','zh在2024-09-07 18:44:45登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1725705885,\"last_login_ip\":\"127.0.0.1\",\"login_num\":25}',1,1725705885),(240,2,'曾辉','login','登录','系统','','曾辉在2024-09-07 18:49:00登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725706140,\"last_login_ip\":\"127.0.0.1\",\"login_num\":46}',1,1725706140),(241,4,'zh','login','登录','系统','','zh在2024-09-07 18:49:17登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1725706157,\"last_login_ip\":\"127.0.0.1\",\"login_num\":26}',1,1725706157),(242,2,'曾辉','login','登录','系统','','曾辉在2024-09-07 18:54:23登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725706463,\"last_login_ip\":\"127.0.0.1\",\"login_num\":47}',1,1725706463),(243,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 19:08:40登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725707320,\"last_login_ip\":\"127.0.0.1\",\"login_num\":12}',1,1725707320),(244,4,'zh','login','登录','系统','','zh在2024-09-07 19:14:52登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1725707692,\"last_login_ip\":\"127.0.0.1\",\"login_num\":27}',1,1725707692),(245,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 19:33:45登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725708825,\"last_login_ip\":\"127.0.0.1\",\"login_num\":13}',1,1725708825),(246,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:34:24删除了功能节点','admin','rule','delete','','127.0.0.1',113,'[]',1,1725708864),(247,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:34:30删除了功能节点','admin','rule','delete','','127.0.0.1',111,'[]',1,1725708870),(248,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:34:33删除了功能节点','admin','rule','delete','','127.0.0.1',109,'[]',1,1725708873),(249,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:34:38删除了功能节点','admin','rule','delete','','127.0.0.1',112,'[]',1,1725708878),(250,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:34:42删除了功能节点','admin','rule','delete','','127.0.0.1',110,'[]',1,1725708882),(251,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:34:46删除了功能节点','admin','rule','delete','','127.0.0.1',108,'[]',1,1725708886),(252,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:19删除了功能节点','admin','rule','delete','','127.0.0.1',87,'[]',1,1725708979),(253,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:22删除了功能节点','admin','rule','delete','','127.0.0.1',86,'[]',1,1725708982),(254,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:27删除了功能节点','admin','rule','delete','','127.0.0.1',85,'[]',1,1725708987),(255,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:30删除了功能节点','admin','rule','delete','','127.0.0.1',84,'[]',1,1725708990),(256,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:32删除了功能节点','admin','rule','delete','','127.0.0.1',83,'[]',1,1725708992),(257,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:35删除了功能节点','admin','rule','delete','','127.0.0.1',82,'[]',1,1725708995),(258,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:38删除了功能节点','admin','rule','delete','','127.0.0.1',81,'[]',1,1725708998),(259,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:40删除了功能节点','admin','rule','delete','','127.0.0.1',80,'[]',1,1725709000),(260,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:42删除了功能节点','admin','rule','delete','','127.0.0.1',79,'[]',1,1725709002),(261,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-07 19:36:44删除了功能节点','admin','rule','delete','','127.0.0.1',4,'[]',1,1725709004),(262,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 19:38:35登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725709115,\"last_login_ip\":\"127.0.0.1\",\"login_num\":14}',1,1725709115),(263,4,'zh','login','登录','系统','','zh在2024-09-07 19:39:31登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1725709171,\"last_login_ip\":\"127.0.0.1\",\"login_num\":28}',1,1725709171),(264,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 19:44:37登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725709477,\"last_login_ip\":\"127.0.0.1\",\"login_num\":15}',1,1725709477),(265,4,'zh','login','登录','系统','','zh在2024-09-07 19:45:05登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1725709505,\"last_login_ip\":\"127.0.0.1\",\"login_num\":29}',1,1725709505),(266,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 19:47:23登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725709643,\"last_login_ip\":\"127.0.0.1\",\"login_num\":16}',1,1725709643),(267,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-09-07 19:48:39编辑了权限角色','admin','role','add','','127.0.0.1',4,'{\"id\":\"4\",\"title\":\"\\u5356\\u5bb6\",\"status\":\"1\",\"rule\":{\"0\":\"106\",\"1\":\"107\",\"2\":\"114\",\"3\":\"115\",\"4\":\"116\",\"5\":\"117\",\"6\":\"1\",\"13\":\"29\",\"14\":\"30\",\"15\":\"31\",\"16\":\"32\"},\"desc\":\"\",\"rules\":\"106,107,114,115,116,117,1,29,30,31,32\"}',1,1725709719),(268,4,'zh','add','新增','系统用户','添加/修改','zh在2024-09-07 19:55:43新增了系统用户','admin','admin','add','','127.0.0.1',5,'{\"username\":\"1\",\"nickname\":\"1\",\"thumb\":\"\",\"file\":\"\",\"pwd\":\"a3aefee5227cb6b30bfb88db1a5965e3\",\"pwd_confirm\":\"1\",\"mobile\":\"\",\"email\":\"\",\"group_id\":{\"2\":\"4\"},\"status\":\"1\",\"desc\":\"\",\"salt\":\"BjfYUv3i0QrdFZ2lNbIy\"}',1,1725710143),(269,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 19:59:38登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725710378,\"last_login_ip\":\"127.0.0.1\",\"login_num\":17}',1,1725710378),(270,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 19:59:55登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725710395,\"last_login_ip\":\"127.0.0.1\",\"login_num\":18}',1,1725710395),(271,1,'超级管理员','view','查看','系统用户','查看','超级管理员在2024-09-07 20:01:02查看了系统用户','admin','admin','view','','127.0.0.1',5,'[]',1,1725710462),(272,1,'超级管理员','edit','编辑','系统用户','添加/修改','超级管理员在2024-09-07 20:02:12编辑了系统用户','admin','admin','add','','127.0.0.1',5,'{\"id\":\"5\",\"username\":\"1\",\"nickname\":\"1\",\"thumb\":\"\\/storage\\/avatars\\/avatar_256_8UMg136arB1725710143.png\",\"file\":\"\",\"edit_pwd\":\"\",\"edit_pwd_confirm\":\"\",\"mobile\":\"0\",\"email\":\"\",\"group_id\":{\"2\":\"4\"},\"status\":\"1\",\"desc\":\"\"}',1,1725710532),(273,2,'曾辉','login','登录','系统','','曾辉在2024-09-07 20:02:39登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725710559,\"last_login_ip\":\"127.0.0.1\",\"login_num\":48}',1,1725710559),(274,2,'曾辉','login','登录','系统','','曾辉在2024-09-07 20:03:25登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725710605,\"last_login_ip\":\"127.0.0.1\",\"login_num\":49}',1,1725710605),(275,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-07 20:03:42登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725710622,\"last_login_ip\":\"127.0.0.1\",\"login_num\":19}',1,1725710622),(276,2,'曾辉','login','登录','系统','','曾辉在2024-09-08 09:03:45登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725757425,\"last_login_ip\":\"127.0.0.1\",\"login_num\":50}',1,1725757425),(277,2,'曾辉','upload','上传','文件','','曾辉在2024-09-08 09:04:14上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/fae65bf1502cb1d51387bc1029a926a2.rar\",\"name\":\"2024\\u672c\\u79d1\\u6bd5\\u8bbe_\\u90b9\\u957f\\u519b.rar\",\"mimetype\":\"application\\/x-compressed\",\"fileext\":\"rar\",\"filesize\":9485279,\"filename\":\"202409\\/fae65bf1502cb1d51387bc1029a926a2.rar\",\"sha1\":\"5084396b2730e8e03a0afabcdfe07ddfa91ce596\",\"md5\":\"fae65bf1502cb1d51387bc1029a926a2\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1725757454,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1725757454,\"use\":\"thumb\"}',1,1725757454),(278,2,'曾辉','delete','删除','系统用户','删除','曾辉在2024-09-08 09:05:36删除了系统用户','admin','admin','delete','','127.0.0.1',5,'[]',1,1725757536),(279,2,'曾辉','edit','编辑','系统用户','添加/修改','曾辉在2024-09-08 09:06:24编辑了系统用户','admin','admin','add','','127.0.0.1',4,'{\"id\":\"4\",\"username\":\"zh\",\"nickname\":\"zh\",\"thumb\":\"\\/storage\\/avatars\\/avatar_256_roLfeuSpbH1699701617.png\",\"file\":\"\",\"edit_pwd\":\"\",\"edit_pwd_confirm\":\"\",\"mobile\":\"1\",\"email\":\"\",\"group_id\":{\"1\":\"3\",\"2\":\"4\"},\"status\":\"1\",\"desc\":\"\"}',1,1725757584),(280,2,'曾辉','edit','编辑','系统用户','添加/修改','曾辉在2024-09-08 09:06:31编辑了系统用户','admin','admin','add','','127.0.0.1',4,'{\"id\":\"4\",\"username\":\"zh\",\"nickname\":\"zh\",\"thumb\":\"\\/storage\\/avatars\\/avatar_256_roLfeuSpbH1699701617.png\",\"file\":\"\",\"edit_pwd\":\"\",\"edit_pwd_confirm\":\"\",\"mobile\":\"1\",\"email\":\"\",\"group_id\":{\"2\":\"4\"},\"status\":\"1\",\"desc\":\"\"}',1,1725757591),(281,2,'曾辉','view','查看','系统用户','查看','曾辉在2024-09-08 09:06:35查看了系统用户','admin','admin','view','','127.0.0.1',2,'[]',1,1725757595),(282,2,'曾辉','view','查看','系统用户','查看','曾辉在2024-09-08 09:06:51查看了系统用户','admin','admin','view','','127.0.0.1',2,'[]',1,1725757611),(283,2,'曾辉','view','查看','系统用户','查看','曾辉在2024-09-08 09:07:33查看了系统用户','admin','admin','view','','127.0.0.1',2,'[]',1,1725757653),(284,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-08 09:07:59登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1725757679,\"last_login_ip\":\"127.0.0.1\",\"login_num\":20}',1,1725757679),(285,1,'超级管理员','edit','编辑','文章分类','编辑','超级管理员在2024-09-08 09:08:41编辑了文章分类','admin','article_cate','edit','','127.0.0.1',1,'{\"pid\":\"0\",\"sort\":\"0\",\"title\":\"\\u52a8\\u6001\\u7f51\\u7ad9\\u5f00\\u53d1\",\"keywords\":\"\\u7f51\\u7ad9\\u5f00\\u53d1\",\"desc\":\"\\u5de6\\u624bThinkPHP\\uff0c\\u53f3\\u624bLayUI\",\"id\":\"1\",\"update_time\":1725757721}',1,1725757721),(286,1,'超级管理员','delete','删除','文章','删除','超级管理员在2024-09-08 09:09:06删除了文章','admin','article','del','','127.0.0.1',4,'[]',1,1725757746),(287,1,'超级管理员','delete','删除','文章','删除','超级管理员在2024-09-08 09:09:23删除了文章','admin','article','del','','127.0.0.1',2,'[]',1,1725757763),(288,1,'超级管理员','edit','编辑','图集分类','编辑','超级管理员在2024-09-08 09:09:46编辑了图集分类','admin','gallery_cate','edit','','127.0.0.1',1,'{\"pid\":\"0\",\"sort\":\"1\",\"title\":\"\\u56fe\\u96c6\",\"keywords\":\"\",\"desc\":\"\",\"id\":\"1\",\"update_time\":1725757786}',1,1725757786),(289,1,'超级管理员','edit','编辑','图集分类','编辑','超级管理员在2024-09-08 09:10:08编辑了图集分类','admin','gallery_cate','edit','','127.0.0.1',2,'{\"pid\":\"1\",\"sort\":\"0\",\"title\":\"\\u56fe\\u96c61\",\"keywords\":\"\",\"desc\":\"\\u56fe\\u96c61\",\"id\":\"2\",\"update_time\":1725757808}',1,1725757808),(290,2,'曾辉','login','登录','系统','','曾辉在2024-09-09 10:56:48登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725850608,\"last_login_ip\":\"127.0.0.1\",\"login_num\":51}',1,1725850608),(291,2,'曾辉','login','登录','系统','','曾辉在2024-09-09 15:23:36登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725866616,\"last_login_ip\":\"127.0.0.1\",\"login_num\":52}',1,1725866616),(292,2,'曾辉','login','登录','系统','','曾辉在2024-09-09 15:27:39登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725866859,\"last_login_ip\":\"127.0.0.1\",\"login_num\":53}',1,1725866859),(293,2,'曾辉','login','登录','系统','','曾辉在2024-09-09 15:47:07登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725868027,\"last_login_ip\":\"127.0.0.1\",\"login_num\":54}',1,1725868027),(294,2,'曾辉','login','登录','系统','','曾辉在2024-09-09 17:25:26登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725873926,\"last_login_ip\":\"127.0.0.1\",\"login_num\":55}',1,1725873926),(295,2,'曾辉','login','登录','系统','','曾辉在2024-09-10 19:54:14登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1725969254,\"last_login_ip\":\"127.0.0.1\",\"login_num\":56}',1,1725969254),(296,2,'曾辉','login','登录','系统','','曾辉在2024-09-15 14:46:35登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726382795,\"last_login_ip\":\"127.0.0.1\",\"login_num\":57}',1,1726382795),(297,2,'曾辉','edit','编辑','功能节点','新建/编辑','曾辉在2024-09-15 14:47:34编辑了功能节点','admin','rule','add','','127.0.0.1',116,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5b9a\\u5355\\u7ba1\\u7406\",\"name\":\"\\u5b9a\\u5355\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"116\"}',1,1726382854),(298,2,'曾辉','add','新增','功能节点','新建/编辑','曾辉在2024-09-15 14:47:52新增了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u5b9a\\u5355\",\"name\":\"\\u6211\\u7684\\u5b9a\\u5355\",\"src\":\"teach\\/cart\\/order\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"0\",\"create_time\":1726382871}',1,1726382872),(299,2,'曾辉','login','登录','系统','','曾辉在2024-09-15 14:48:18登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726382898,\"last_login_ip\":\"127.0.0.1\",\"login_num\":58}',1,1726382898),(300,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-15 14:48:38登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726382918,\"last_login_ip\":\"127.0.0.1\",\"login_num\":21}',1,1726382918),(301,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 14:52:51编辑了功能节点','admin','rule','add','','127.0.0.1',117,'{\"pid\":\"1\",\"menu\":\"1\",\"title\":\"\\u7528\\u6237\\u7ba1\\u7406\",\"name\":\"\\u7528\\u6237\\u5217\\u8868\",\"src\":\"teach\\/user\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"117\"}',1,1726383171),(302,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-15 14:58:26新增了功能节点','admin','rule','add','','127.0.0.1',119,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5b57\\u5178\\u7ba1\\u7406\",\"name\":\"\\u5b57\\u5178\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-table-fill\",\"id\":\"0\",\"create_time\":1726383506}',1,1726383506),(303,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 15:00:08编辑了功能节点','admin','rule','add','','127.0.0.1',116,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5b9a\\u5355\\u7ba1\\u7406\",\"name\":\"\\u5b9a\\u5355\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-list-unordered\",\"id\":\"116\"}',1,1726383608),(304,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-15 15:01:10新增了功能节点','admin','rule','add','','127.0.0.1',120,'{\"pid\":\"119\",\"menu\":\"1\",\"title\":\"\\u51fa\\u7248\\u793e\\u7ba1\\u7406\",\"name\":\"\\u51fa\\u7248\\u793e\\u7ba1\\u7406\",\"src\":\"teach\\/publisher\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"0\",\"create_time\":1726383670}',1,1726383670),(305,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 15:02:01编辑了功能节点','admin','rule','add','','127.0.0.1',120,'{\"pid\":\"119\",\"menu\":\"1\",\"title\":\"\\u51fa\\u7248\\u793e\\u7ba1\\u7406\",\"name\":\"\\u51fa\\u7248\\u793e\\u7ba1\\u7406\",\"src\":\"teach\\/dict\\/publisher\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"120\"}',1,1726383721),(306,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 15:02:22编辑了功能节点','admin','rule','add','','127.0.0.1',107,'{\"pid\":\"119\",\"menu\":\"1\",\"title\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"name\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"src\":\"teach\\/dict\\/book_type\",\"sort\":\"0\",\"icon\":\"ri-numbers-fill\",\"id\":\"107\"}',1,1726383742),(307,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 15:02:52编辑了功能节点','admin','rule','add','','127.0.0.1',114,'{\"pid\":\"106\",\"menu\":\"1\",\"title\":\"\\u56fe\\u4e66\\u5217\\u8868\",\"name\":\"\\u56fe\\u4e66\\u5217\\u8868\",\"src\":\"teach\\/book\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"114\"}',1,1726383772),(308,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 15:12:38编辑了功能节点','admin','rule','add','','127.0.0.1',115,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u8d2d\\u7269\\u8f66\",\"name\":\"\\u8d2d\\u7269\\u8f66\",\"src\":\"teach\\/cart\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"115\"}',1,1726384358),(309,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-15 15:13:37新增了功能节点','admin','rule','add','','127.0.0.1',121,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u5730\\u5740\\u7ba1\\u7406\",\"name\":\"\\u5730\\u5740\\u7ba1\\u7406\",\"src\":\"teach\\/address\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"0\",\"create_time\":1726384417}',1,1726384417),(310,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 15:14:10编辑了功能节点','admin','rule','add','','127.0.0.1',107,'{\"pid\":\"119\",\"menu\":\"1\",\"title\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"name\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"src\":\"teach\\/dict\\/book_type\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"107\"}',1,1726384450),(311,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-09-15 15:15:48编辑了权限角色','admin','role','add','','127.0.0.1',3,'{\"id\":\"3\",\"title\":\"\\u7ba1\\u7406\\u5458\",\"status\":\"1\",\"rule\":{\"0\":\"106\",\"1\":\"114\",\"6\":\"119\",\"7\":\"107\",\"8\":\"120\",\"9\":\"1\",\"10\":\"117\"},\"desc\":\"\",\"rules\":\"106,114,119,107,120,1,117\"}',1,1726384548),(312,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-09-15 15:16:13编辑了权限角色','admin','role','add','','127.0.0.1',4,'{\"id\":\"4\",\"title\":\"\\u5356\\u5bb6\",\"status\":\"1\",\"rule\":{\"0\":\"106\",\"1\":\"114\",\"2\":\"116\",\"4\":\"118\",\"17\":\"29\",\"18\":\"30\",\"19\":\"31\",\"20\":\"32\"},\"desc\":\"\",\"rules\":\"106,114,116,118,29,30,31,32\"}',1,1726384573),(313,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-09-15 15:16:24编辑了权限角色','admin','role','add','','127.0.0.1',4,'{\"id\":\"4\",\"title\":\"\\u5356\\u5bb6\",\"status\":\"1\",\"rule\":{\"0\":\"106\",\"1\":\"114\",\"2\":\"116\",\"4\":\"118\"},\"desc\":\"\",\"rules\":\"106,114,116,118\"}',1,1726384584),(314,1,'超级管理员','add','新增','权限角色','新建/编辑','超级管理员在2024-09-15 15:16:43新增了权限角色','admin','role','add','','127.0.0.1',5,'{\"id\":\"0\",\"title\":\"\\u4e70\\u5bb6\",\"status\":\"1\",\"rule\":[\"106\",\"114\",\"116\",\"115\",\"118\",\"121\"],\"desc\":\"\",\"rules\":\"106,114,116,115,118,121\"}',1,1726384603),(315,1,'超级管理员','edit','编辑','系统用户','添加/修改','超级管理员在2024-09-15 15:17:31编辑了系统用户','admin','admin','add','','127.0.0.1',4,'{\"id\":\"4\",\"username\":\"seller1\",\"nickname\":\"zh\",\"thumb\":\"\\/storage\\/avatars\\/avatar_256_roLfeuSpbH1699701617.png\",\"file\":\"\",\"edit_pwd\":\"\",\"edit_pwd_confirm\":\"\",\"mobile\":\"1\",\"email\":\"\",\"group_id\":{\"2\":\"4\"},\"status\":\"1\",\"desc\":\"\"}',1,1726384651),(316,1,'超级管理员','add','新增','系统用户','添加/修改','超级管理员在2024-09-15 15:17:53新增了系统用户','admin','admin','add','','127.0.0.1',6,'{\"username\":\"buyer1\",\"nickname\":\"\\u4e70\\u5bb61\",\"thumb\":\"\",\"file\":\"\",\"pwd\":\"4fa5f269f0149c3d02fac9c539062c73\",\"pwd_confirm\":\"123456\",\"mobile\":\"\",\"email\":\"\",\"group_id\":{\"3\":\"5\"},\"status\":\"1\",\"desc\":\"\",\"salt\":\"5ijkRwSTvUGZNaKJgEDd\"}',1,1726384673),(317,1,'超级管理员','edit','编辑','系统用户','添加/修改','超级管理员在2024-09-15 15:18:07编辑了系统用户','admin','admin','add','','127.0.0.1',4,'{\"id\":\"4\",\"username\":\"seller1\",\"nickname\":\"\\u5356\\u5bb61\",\"thumb\":\"\\/storage\\/avatars\\/avatar_256_roLfeuSpbH1699701617.png\",\"file\":\"\",\"edit_pwd\":\"\",\"edit_pwd_confirm\":\"\",\"mobile\":\"1\",\"email\":\"\",\"group_id\":{\"2\":\"4\"},\"status\":\"1\",\"desc\":\"\"}',1,1726384687),(318,1,'超级管理员','edit','编辑','系统用户','添加/修改','超级管理员在2024-09-15 15:18:20编辑了系统用户','admin','admin','add','','127.0.0.1',2,'{\"id\":\"2\",\"username\":\"manager\",\"nickname\":\"\\u66fe\\u8f89\",\"thumb\":\"\\/storage\\/avatars\\/avatar_256_H7elKyuFGO1699194768.png\",\"file\":\"\",\"edit_pwd\":\"\",\"edit_pwd_confirm\":\"\",\"mobile\":\"13111111111\",\"email\":\"\",\"group_id\":{\"1\":\"3\"},\"status\":\"1\",\"desc\":\"\"}',1,1726384700),(319,2,'曾辉','login','登录','系统','','曾辉在2024-09-15 15:19:03登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726384743,\"last_login_ip\":\"127.0.0.1\",\"login_num\":59}',1,1726384743),(320,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-15 16:14:06登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726388046,\"last_login_ip\":\"127.0.0.1\",\"login_num\":22}',1,1726388046),(321,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 16:14:27编辑了功能节点','admin','rule','add','','127.0.0.1',107,'{\"pid\":\"119\",\"menu\":\"1\",\"title\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"name\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"src\":\"teach\\/book_type\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"107\"}',1,1726388067),(322,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 16:14:53编辑了功能节点','admin','rule','add','','127.0.0.1',120,'{\"pid\":\"119\",\"menu\":\"1\",\"title\":\"\\u51fa\\u7248\\u793e\\u7ba1\\u7406\",\"name\":\"\\u51fa\\u7248\\u793e\\u7ba1\\u7406\",\"src\":\"teach\\/publisher\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"120\"}',1,1726388093),(323,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-15 16:15:03编辑了功能节点','admin','rule','add','','127.0.0.1',107,'{\"pid\":\"119\",\"menu\":\"1\",\"title\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"name\":\"\\u56fe\\u4e66\\u7c7b\\u522b\",\"src\":\"teach\\/type\\/index\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"107\"}',1,1726388103),(324,2,'曾辉','login','登录','系统','','曾辉在2024-09-15 16:24:54登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726388694,\"last_login_ip\":\"127.0.0.1\",\"login_num\":60}',1,1726388694),(325,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-16 16:57:24登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726477044,\"last_login_ip\":\"127.0.0.1\",\"login_num\":23}',1,1726477044),(326,2,'曾辉','login','登录','系统','','曾辉在2024-09-16 17:10:07登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726477807,\"last_login_ip\":\"127.0.0.1\",\"login_num\":61}',1,1726477807),(327,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-17 08:20:03登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726532403,\"last_login_ip\":\"127.0.0.1\",\"login_num\":24}',1,1726532403),(328,1,'超级管理员','add','新增','系统用户','添加/修改','超级管理员在2024-09-17 08:20:23新增了系统用户','admin','admin','add','','127.0.0.1',7,'{\"username\":\"11\",\"nickname\":\"11\",\"thumb\":\"\",\"file\":\"\",\"pwd\":\"7d47a33cba51810507a0b582d78165e4\",\"pwd_confirm\":\"1\",\"mobile\":\"\",\"email\":\"\",\"group_id\":{\"2\":\"4\",\"3\":\"5\"},\"status\":\"1\",\"desc\":\"\",\"salt\":\"wvlUgGOXqNzeb9xHcjm7\"}',1,1726532423),(329,1,'超级管理员','delete','删除','系统用户','删除','超级管理员在2024-09-17 08:20:44删除了系统用户','admin','admin','delete','','127.0.0.1',7,'[]',1,1726532444),(330,2,'曾辉','login','登录','系统','','曾辉在2024-09-17 08:21:03登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726532462,\"last_login_ip\":\"127.0.0.1\",\"login_num\":62}',1,1726532463),(331,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-17 08:41:39登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726533699,\"last_login_ip\":\"127.0.0.1\",\"login_num\":25}',1,1726533699),(332,1,'超级管理员','view','查看','系统用户','查看','超级管理员在2024-09-17 09:03:06查看了系统用户','admin','admin','view','','127.0.0.1',2,'[]',1,1726534986),(333,11,'11','login','登录','系统','','11在2024-09-17 09:11:53登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1726535513,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1726535513),(334,2,'曾辉','login','登录','系统','','曾辉在2024-09-17 09:12:04登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726535524,\"last_login_ip\":\"127.0.0.1\",\"login_num\":63}',1,1726535524),(335,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-17 14:41:18登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726555278,\"last_login_ip\":\"127.0.0.1\",\"login_num\":26}',1,1726555278),(336,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-17 21:19:03登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726579143,\"last_login_ip\":\"127.0.0.1\",\"login_num\":27}',1,1726579143),(337,1,'超级管理员','upload','上传','文件','','超级管理员在2024-09-17 21:23:55上传了文件','admin','api','upload','','127.0.0.1',1,'{\"filepath\":\"\\/storage\\/202409\\/46e00fdfecd3eec96be80e7e3c393f44.jpg\",\"name\":\"\\u8f6f\\u8457.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":251220,\"filename\":\"202409\\/46e00fdfecd3eec96be80e7e3c393f44.jpg\",\"sha1\":\"b1db941c380c3bedae3ce96585de7071bef1f946\",\"md5\":\"46e00fdfecd3eec96be80e7e3c393f44\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726579435,\"user_id\":1,\"status\":1,\"admin_id\":1,\"audit_time\":1726579435,\"use\":\"thumb\"}',1,1726579435),(338,1,'超级管理员','upload','上传','文件','','超级管理员在2024-09-17 21:26:19上传了文件','admin','api','upload','','127.0.0.1',1,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726579579,\"user_id\":1,\"status\":1,\"admin_id\":1,\"audit_time\":1726579579,\"use\":\"thumb\"}',1,1726579579),(339,1,'超级管理员','add','新增','文章','新建','超级管理员在2024-09-17 21:26:23新增了文章','admin','article','add','','127.0.0.1',5,'{\"title\":\"1\",\"cate_id\":\"1\",\"keyword_names\":\"\\u52fe\\u80a1OA,\\u52fe\\u80a1BLOG\",\"keyword_ids\":\"3,2\",\"status\":\"1\",\"sort\":\"0\",\"is_home\":\"1\",\"type\":\"1\",\"original\":\"0\",\"origin\":\"\",\"origin_url\":\"\",\"desc\":\"1\",\"file\":\"\",\"thumb\":\"24\",\"content\":\"<p>11<\\/p>\",\"md_content\":\"\",\"admin_id\":1,\"create_time\":1726579583}',1,1726579583),(340,1,'超级管理员','delete','删除','文章','删除','超级管理员在2024-09-17 21:26:28删除了文章','admin','article','del','','127.0.0.1',5,'[]',1,1726579588),(341,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:26:50上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726579610,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726579610,\"use\":\"thumb\"}',1,1726579610),(342,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:28:11上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726579690,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726579690,\"use\":\"thumb\"}',1,1726579691),(343,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:42:24上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726580544,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726580544,\"use\":\"thumb\"}',1,1726580544),(344,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:44:13上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726580653,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726580653,\"use\":\"thumb\"}',1,1726580653),(345,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:47:10上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726580830,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726580830,\"use\":\"thumb\"}',1,1726580830),(346,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:49:23上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726580963,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726580963,\"use\":\"thumb\"}',1,1726580963),(347,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:49:52上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726580992,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726580992,\"use\":\"thumb\"}',1,1726580992),(348,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:50:30上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726581030,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726581030,\"use\":\"thumb\"}',1,1726581030),(349,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:51:50上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726581110,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726581110,\"use\":\"thumb\"}',1,1726581110),(350,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:54:06上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726581246,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726581246,\"use\":\"thumb\"}',1,1726581246),(351,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:54:41上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726581281,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726581281,\"use\":\"thumb\"}',1,1726581281),(352,2,'曾辉','upload','上传','文件','','曾辉在2024-09-17 21:56:56上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726581416,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726581416,\"use\":\"thumb\"}',1,1726581416),(353,2,'曾辉','login','登录','系统','','曾辉在2024-09-18 09:18:55登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726622335,\"last_login_ip\":\"127.0.0.1\",\"login_num\":64}',1,1726622335),(354,2,'曾辉','login','登录','系统','','曾辉在2024-09-18 11:59:05登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726631945,\"last_login_ip\":\"127.0.0.1\",\"login_num\":65}',1,1726631945),(355,2,'曾辉','upload','上传','文件','','曾辉在2024-09-18 13:57:11上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726639031,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726639031,\"use\":\"thumb\"}',1,1726639031),(356,2,'曾辉','upload','上传','文件','','曾辉在2024-09-18 13:59:37上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726639177,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726639177,\"use\":\"thumb\"}',1,1726639177),(357,2,'曾辉','upload','上传','文件','','曾辉在2024-09-18 16:49:35上传了文件','admin','api','upload','','127.0.0.1',2,'{\"filepath\":\"\\/storage\\/202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"name\":\"1.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":1150,\"filename\":\"202409\\/0c88c3c22eed782f72a6e6f784a2ce36.jpg\",\"sha1\":\"b2470e8aca298384032429df13e0e023cba7ed26\",\"md5\":\"0c88c3c22eed782f72a6e6f784a2ce36\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726649375,\"user_id\":2,\"status\":1,\"admin_id\":2,\"audit_time\":1726649375,\"use\":\"thumb\"}',1,1726649375),(358,4,'卖家1','login','登录','系统','','卖家1在2024-09-18 18:07:23登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1726654043,\"last_login_ip\":\"127.0.0.1\",\"login_num\":30}',1,1726654043),(359,2,'曾辉','login','登录','系统','','曾辉在2024-09-18 19:27:39登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726658859,\"last_login_ip\":\"127.0.0.1\",\"login_num\":66}',1,1726658859),(360,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-18 20:27:50登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726662470,\"last_login_ip\":\"127.0.0.1\",\"login_num\":28}',1,1726662470),(361,2,'曾辉','login','登录','系统','','曾辉在2024-09-19 09:52:36登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726710756,\"last_login_ip\":\"127.0.0.1\",\"login_num\":67}',1,1726710756),(362,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-19 11:12:47登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726715567,\"last_login_ip\":\"127.0.0.1\",\"login_num\":29}',1,1726715567),(363,2,'曾辉','login','登录','系统','','曾辉在2024-09-19 11:12:57登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726715577,\"last_login_ip\":\"127.0.0.1\",\"login_num\":68}',1,1726715577),(364,4,'卖家1','login','登录','系统','','卖家1在2024-09-19 11:13:22登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1726715602,\"last_login_ip\":\"127.0.0.1\",\"login_num\":31}',1,1726715602),(365,4,'卖家1','upload','上传','文件','','卖家1在2024-09-19 21:37:06上传了文件','admin','api','upload','','127.0.0.1',4,'{\"filepath\":\"\\/storage\\/202409\\/9df5433cac9faf1f499eda1d4ee2d8b5.jpg\",\"name\":\"\\u4e0a\\u8bfe\\u65f6\\u95f4\\u8868.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":76131,\"filename\":\"202409\\/9df5433cac9faf1f499eda1d4ee2d8b5.jpg\",\"sha1\":\"d1f047e568dff26f0a57ca77e095d5b9f715a741\",\"md5\":\"9df5433cac9faf1f499eda1d4ee2d8b5\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1726753026,\"user_id\":4,\"status\":1,\"admin_id\":4,\"audit_time\":1726753026,\"use\":\"thumb\"}',1,1726753026),(366,2,'曾辉','login','登录','系统','','曾辉在2024-09-19 21:45:06登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1726753506,\"last_login_ip\":\"127.0.0.1\",\"login_num\":69}',1,1726753506),(367,4,'卖家1','login','登录','系统','','卖家1在2024-09-20 19:08:02登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1726830482,\"last_login_ip\":\"127.0.0.1\",\"login_num\":32}',1,1726830482),(368,7,'卖家2','login','登录','系统','','卖家2在2024-09-20 19:10:41登录了系统','admin','login','login_submit','','127.0.0.1',7,'{\"last_login_time\":1726830641,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1726830641),(369,6,'买家1','login','登录','系统','','买家1在2024-09-20 20:10:26登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726834226,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1726834226),(370,8,'买家2','login','登录','系统','','买家2在2024-09-21 16:00:29登录了系统','admin','login','login_submit','','127.0.0.1',8,'{\"last_login_time\":1726905629,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1726905629),(371,6,'买家1','login','登录','系统','','买家1在2024-09-21 16:00:43登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726905643,\"last_login_ip\":\"127.0.0.1\",\"login_num\":2}',1,1726905643),(372,6,'买家1','login','登录','系统','','买家1在2024-09-21 16:10:15登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726906215,\"last_login_ip\":\"127.0.0.1\",\"login_num\":3}',1,1726906215),(373,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-21 16:37:42登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726907862,\"last_login_ip\":\"127.0.0.1\",\"login_num\":30}',1,1726907862),(374,6,'买家1','login','登录','系统','','买家1在2024-09-21 16:42:54登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726908174,\"last_login_ip\":\"127.0.0.1\",\"login_num\":4}',1,1726908174),(375,4,'卖家1','login','登录','系统','','卖家1在2024-09-21 17:08:20登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1726909700,\"last_login_ip\":\"127.0.0.1\",\"login_num\":33}',1,1726909700),(376,6,'买家1','login','登录','系统','','买家1在2024-09-21 17:26:45登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726910805,\"last_login_ip\":\"127.0.0.1\",\"login_num\":5}',1,1726910805),(377,6,'买家1','login','登录','系统','','买家1在2024-09-22 09:02:35登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726966955,\"last_login_ip\":\"127.0.0.1\",\"login_num\":6}',1,1726966955),(378,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-22 09:13:58登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726967638,\"last_login_ip\":\"127.0.0.1\",\"login_num\":31}',1,1726967638),(379,6,'买家1','login','登录','系统','','买家1在2024-09-22 09:16:28登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726967788,\"last_login_ip\":\"127.0.0.1\",\"login_num\":7}',1,1726967788),(380,6,'买家1','login','登录','系统','','买家1在2024-09-22 14:31:50登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726986710,\"last_login_ip\":\"127.0.0.1\",\"login_num\":8}',1,1726986710),(381,4,'卖家1','login','登录','系统','','卖家1在2024-09-22 15:52:49登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1726991569,\"last_login_ip\":\"127.0.0.1\",\"login_num\":34}',1,1726991569),(382,6,'买家1','login','登录','系统','','买家1在2024-09-22 15:56:03登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726991763,\"last_login_ip\":\"127.0.0.1\",\"login_num\":9}',1,1726991763),(383,8,'买家2','login','登录','系统','','买家2在2024-09-22 15:56:50登录了系统','admin','login','login_submit','','127.0.0.1',8,'{\"last_login_time\":1726991810,\"last_login_ip\":\"127.0.0.1\",\"login_num\":2}',1,1726991810),(384,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-22 16:04:28登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726992268,\"last_login_ip\":\"127.0.0.1\",\"login_num\":32}',1,1726992268),(385,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-22 16:04:56编辑了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u4e70\\u5355\",\"name\":\"\\u6211\\u7684\\u4e70\\u5355\",\"src\":\"teach\\/cart\\/buy_order\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"118\"}',1,1726992296),(386,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-22 16:05:44新增了功能节点','admin','rule','add','','127.0.0.1',122,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u5356\\u5355\",\"name\":\"\\u6211\\u7684\\u5356\\u5355\",\"src\":\"teach\\/order\\/sell_order\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"0\",\"create_time\":1726992344}',1,1726992344),(387,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-22 16:06:02编辑了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u4e70\\u5355\",\"name\":\"\\u6211\\u7684\\u4e70\\u5355\",\"src\":\"teach\\/cart\\/buy_order\",\"sort\":\"2\",\"icon\":\"\",\"id\":\"118\"}',1,1726992362),(388,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-22 16:06:17编辑了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u4e70\\u5355\",\"name\":\"\\u6211\\u7684\\u4e70\\u5355\",\"src\":\"teach\\/order\\/buy_order\",\"sort\":\"2\",\"icon\":\"\",\"id\":\"118\"}',1,1726992377),(389,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-09-22 16:06:33编辑了权限角色','admin','role','add','','127.0.0.1',4,'{\"id\":\"4\",\"title\":\"\\u5356\\u5bb6\",\"status\":\"1\",\"rule\":{\"0\":\"106\",\"1\":\"114\",\"2\":\"116\",\"5\":\"122\"},\"desc\":\"\",\"rules\":\"106,114,116,122\"}',1,1726992393),(390,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-22 16:09:15编辑了功能节点','admin','rule','add','','127.0.0.1',122,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u5356\\u5355\",\"name\":\"\\u6211\\u7684\\u5356\\u5355\",\"src\":\"teach\\/order\\/order_seller\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"122\"}',1,1726992555),(391,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-22 16:09:29编辑了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u4e70\\u5355\",\"name\":\"\\u6211\\u7684\\u4e70\\u5355\",\"src\":\"teach\\/order\\/order_buyer\",\"sort\":\"2\",\"icon\":\"\",\"id\":\"118\"}',1,1726992569),(392,6,'买家1','login','登录','系统','','买家1在2024-09-22 16:10:51登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726992651,\"last_login_ip\":\"127.0.0.1\",\"login_num\":10}',1,1726992651),(393,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-22 16:12:09登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726992729,\"last_login_ip\":\"127.0.0.1\",\"login_num\":33}',1,1726992729),(394,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-22 16:12:22编辑了功能节点','admin','rule','add','','127.0.0.1',122,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u5356\\u5355\",\"name\":\"\\u6211\\u7684\\u5356\\u5355\",\"src\":\"teach\\/order\\/seller\",\"sort\":\"0\",\"icon\":\"\",\"id\":\"122\"}',1,1726992742),(395,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-09-22 16:12:33编辑了功能节点','admin','rule','add','','127.0.0.1',118,'{\"pid\":\"116\",\"menu\":\"1\",\"title\":\"\\u6211\\u7684\\u4e70\\u5355\",\"name\":\"\\u6211\\u7684\\u4e70\\u5355\",\"src\":\"teach\\/order\\/buyer\",\"sort\":\"2\",\"icon\":\"\",\"id\":\"118\"}',1,1726992753),(396,6,'买家1','login','登录','系统','','买家1在2024-09-22 16:15:55登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726992955,\"last_login_ip\":\"127.0.0.1\",\"login_num\":11}',1,1726992955),(397,8,'买家2','login','登录','系统','','买家2在2024-09-22 16:16:08登录了系统','admin','login','login_submit','','127.0.0.1',8,'{\"last_login_time\":1726992968,\"last_login_ip\":\"127.0.0.1\",\"login_num\":3}',1,1726992968),(398,8,'买家2','login','登录','系统','','买家2在2024-09-22 16:17:51登录了系统','admin','login','login_submit','','127.0.0.1',8,'{\"last_login_time\":1726993071,\"last_login_ip\":\"127.0.0.1\",\"login_num\":4}',1,1726993071),(399,6,'买家1','login','登录','系统','','买家1在2024-09-22 16:18:24登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726993104,\"last_login_ip\":\"127.0.0.1\",\"login_num\":12}',1,1726993104),(400,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-22 16:31:10登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1726993870,\"last_login_ip\":\"127.0.0.1\",\"login_num\":34}',1,1726993870),(401,6,'买家1','login','登录','系统','','买家1在2024-09-22 16:31:40登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726993900,\"last_login_ip\":\"127.0.0.1\",\"login_num\":13}',1,1726993900),(402,6,'买家1','login','登录','系统','','买家1在2024-09-22 16:49:43登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1726994983,\"last_login_ip\":\"127.0.0.1\",\"login_num\":14}',1,1726994983),(403,4,'卖家1','login','登录','系统','','卖家1在2024-09-22 19:22:19登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1727004139,\"last_login_ip\":\"127.0.0.1\",\"login_num\":35}',1,1727004139),(404,6,'买家1','login','登录','系统','','买家1在2024-09-22 19:22:54登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1727004174,\"last_login_ip\":\"127.0.0.1\",\"login_num\":15}',1,1727004174),(405,6,'买家1','login','登录','系统','','买家1在2024-09-22 19:42:45登录了系统','admin','login','login_submit','','127.0.0.1',6,'{\"last_login_time\":1727005365,\"last_login_ip\":\"127.0.0.1\",\"login_num\":16}',1,1727005365),(406,4,'卖家1','login','登录','系统','','卖家1在2024-09-22 19:42:56登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1727005376,\"last_login_ip\":\"127.0.0.1\",\"login_num\":36}',1,1727005376),(407,7,'卖家2','login','登录','系统','','卖家2在2024-09-22 19:46:57登录了系统','admin','login','login_submit','','127.0.0.1',7,'{\"last_login_time\":1727005617,\"last_login_ip\":\"127.0.0.1\",\"login_num\":2}',1,1727005617),(408,4,'卖家1','login','登录','系统','','卖家1在2024-09-22 19:47:13登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1727005633,\"last_login_ip\":\"127.0.0.1\",\"login_num\":37}',1,1727005633),(409,4,'卖家1','login','登录','系统','','卖家1在2024-09-22 19:53:21登录了系统','admin','login','login_submit','','127.0.0.1',4,'{\"last_login_time\":1727006001,\"last_login_ip\":\"127.0.0.1\",\"login_num\":38}',1,1727006001),(410,2,'曾辉','login','登录','系统','','曾辉在2024-09-25 10:22:07登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1727230927,\"last_login_ip\":\"127.0.0.1\",\"login_num\":70}',1,1727230927),(411,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-25 10:22:25登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1727230945,\"last_login_ip\":\"127.0.0.1\",\"login_num\":35}',1,1727230945),(412,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-25 10:25:20登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1727231120,\"last_login_ip\":\"127.0.0.1\",\"login_num\":36}',1,1727231120),(413,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-25 10:26:12新增了功能节点','admin','rule','add','','127.0.0.1',123,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u56fe\\u4e66\\u7ba1\\u7406\",\"name\":\"\\u7c7b\\u522b\\u7ba1\\u7406\",\"src\":\"qzz\\/type\\/index\",\"sort\":\"0\",\"icon\":\"ri-building-4-line\",\"id\":\"0\",\"create_time\":1727231172}',1,1727231172),(414,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-09-25 10:27:34删除了功能节点','admin','rule','delete','','127.0.0.1',123,'[]',1,1727231254),(415,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-25 10:28:04新增了功能节点','admin','rule','add','','127.0.0.1',124,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u8ba1\\u7b97\\u673a\\u56db\\u73ed\\u56fe\\u4e66\\u7ba1\\u7406\",\"name\":\"\\u56fe\\u4e66\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-building-4-line\",\"id\":\"0\",\"create_time\":1727231284}',1,1727231284),(416,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-25 10:28:42新增了功能节点','admin','rule','add','','127.0.0.1',125,'{\"pid\":\"124\",\"menu\":\"1\",\"title\":\"\\u7c7b\\u522b\\u7ba1\\u7406\",\"name\":\"\\u56fe\\u4e66\\u7ba1\\u7406\",\"src\":\"qzz\\/type\\/index\",\"sort\":\"0\",\"icon\":\"ri-building-4-line\",\"id\":\"0\",\"create_time\":1727231322}',1,1727231322),(417,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-09-25 11:54:33新增了功能节点','admin','rule','add','','127.0.0.1',126,'{\"pid\":\"124\",\"menu\":\"1\",\"title\":\"\\u56fe\\u4e66\\u7ba1\\u7406\",\"name\":\"\\u56fe\\u4e66\\u7ba1\\u7406\",\"src\":\"qzz\\/book\\/index\",\"sort\":\"0\",\"icon\":\"ri-building-4-line\",\"id\":\"0\",\"create_time\":1727236473}',1,1727236473),(418,2,'曾辉','login','登录','系统','','曾辉在2024-09-25 12:06:50登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1727237210,\"last_login_ip\":\"127.0.0.1\",\"login_num\":71}',1,1727237210),(419,1,'超级管理员','login','登录','系统','','超级管理员在2024-09-25 12:07:00登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1727237220,\"last_login_ip\":\"127.0.0.1\",\"login_num\":37}',1,1727237220),(420,2,'曾辉','login','登录','系统','','曾辉在2024-10-12 20:22:41登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1728735761,\"last_login_ip\":\"127.0.0.1\",\"login_num\":72}',1,1728735761),(421,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-12 20:23:12登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1728735792,\"last_login_ip\":\"127.0.0.1\",\"login_num\":38}',1,1728735792),(422,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-10-12 20:24:19删除了功能节点','admin','rule','delete','','127.0.0.1',125,'[]',1,1728735859),(423,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-10-12 20:24:22删除了功能节点','admin','rule','delete','','127.0.0.1',126,'[]',1,1728735862),(424,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-10-12 20:24:24删除了功能节点','admin','rule','delete','','127.0.0.1',124,'[]',1,1728735864),(425,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-13 11:52:16登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1728791536,\"last_login_ip\":\"127.0.0.1\",\"login_num\":39}',1,1728791536),(426,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 12:59:51新增了功能节点','admin','rule','add','','127.0.0.1',123,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"name\":\"\\u8003\\u52e4\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728795591}',1,1728795591),(427,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-13 13:00:04编辑了功能节点','admin','rule','add','','127.0.0.1',123,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"name\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"123\"}',1,1728795604),(428,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:01:25新增了功能节点','admin','rule','add','','127.0.0.1',124,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u6253\\u5361\\u89c4\\u5219\",\"name\":\"\\u6253\\u5361\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728795685}',1,1728795685),(429,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-13 13:01:45编辑了功能节点','admin','rule','add','','127.0.0.1',124,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u6253\\u5361\",\"name\":\"\\u6253\\u5361\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"124\"}',1,1728795705),(430,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:02:16新增了功能节点','admin','rule','add','','127.0.0.1',125,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u52a0\\u73ed\",\"name\":\"\\u52a0\\u73ed\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728795736}',1,1728795736),(431,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:03:18新增了功能节点','admin','rule','add','','127.0.0.1',126,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u8bf7\\u5047\\u7ba1\\u7406\",\"name\":\"\\u8bf7\\u5047\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728795798}',1,1728795798),(432,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-10-13 13:09:34删除了功能节点','admin','rule','delete','','127.0.0.1',125,'[]',1,1728796174),(433,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:10:04新增了功能节点','admin','rule','add','','127.0.0.1',127,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u52a0\\u73ed\",\"name\":\"\\u52a0\\u73ed\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796204}',1,1728796204),(434,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-13 13:10:43编辑了功能节点','admin','rule','add','','127.0.0.1',126,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5ba1\\u6279\\u7ba1\\u7406\",\"name\":\"\\u5ba1\\u6279\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"126\"}',1,1728796243),(435,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:11:18新增了功能节点','admin','rule','add','','127.0.0.1',128,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u8bf7\\u5047\",\"name\":\"\\u8bf7\\u5047\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796278}',1,1728796278),(436,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:11:33新增了功能节点','admin','rule','add','','127.0.0.1',129,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u51fa\\u5dee\",\"name\":\"\\u51fa\\u5dee\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796293}',1,1728796293),(437,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:12:03新增了功能节点','admin','rule','add','','127.0.0.1',130,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u4efb\\u52a1\",\"name\":\"\\u4efb\\u52a1\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796323}',1,1728796323),(438,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:12:50新增了功能节点','admin','rule','add','','127.0.0.1',131,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u6253\\u5361\\u4e2d\\u5fc3\",\"name\":\"\\u6253\\u5361\\u4e2d\\u5fc3\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796370}',1,1728796370),(439,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:13:40新增了功能节点','admin','rule','add','','127.0.0.1',132,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u5230\",\"name\":\"\\u7b7e\\u5230\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796420}',1,1728796420),(440,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:13:58新增了功能节点','admin','rule','add','','127.0.0.1',133,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u9000\",\"name\":\"\\u7b7e\\u9000\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796438}',1,1728796438),(441,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:20:16新增了功能节点','admin','rule','add','','127.0.0.1',134,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"name\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728796816}',1,1728796816),(442,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:24:22新增了功能节点','admin','rule','add','','127.0.0.1',135,'{\"pid\":\"134\",\"menu\":\"1\",\"title\":\"\\u8003\\u52e4\\u65e5\\u5fd7\",\"name\":\"\\u8003\\u52e4\\u65e5\\u5fd7\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728797062}',1,1728797062),(443,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:24:56新增了功能节点','admin','rule','add','','127.0.0.1',136,'{\"pid\":\"134\",\"menu\":\"1\",\"title\":\"\\u5ba1\\u6279\\u65e5\\u5fd7\",\"name\":\"\\u5ba1\\u6279\\u65e5\\u5fd7\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728797096}',1,1728797096),(444,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-13 13:29:39编辑了功能节点','admin','rule','add','','127.0.0.1',126,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5e38\\u4e2d\\u5fc3\",\"name\":\"\\u65e5\\u5e38\\u4e2d\\u5fc3\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"126\"}',1,1728797379),(445,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:30:01新增了功能节点','admin','rule','add','','127.0.0.1',137,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u4f1a\\u8bae\",\"name\":\"\\u4f1a\\u8bae\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728797401}',1,1728797401),(446,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:30:29新增了功能节点','admin','rule','add','','127.0.0.1',138,'{\"pid\":\"134\",\"menu\":\"1\",\"title\":\"\\u4f1a\\u8bae\\u65e5\\u5fd7\",\"name\":\"\\u4f1a\\u8bae\\u65e5\\u5fd7\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728797429}',1,1728797429),(447,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:54:40新增了功能节点','admin','rule','add','','127.0.0.1',139,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"name\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728798880}',1,1728798880),(448,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:55:29新增了功能节点','admin','rule','add','','127.0.0.1',140,'{\"pid\":\"139\",\"menu\":\"1\",\"title\":\"\\u53d1\\u5e03\\u4efb\\u52a1\",\"name\":\"\\u53d1\\u5e03\\u4efb\\u52a1\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728798929}',1,1728798929),(449,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:55:49新增了功能节点','admin','rule','add','','127.0.0.1',141,'{\"pid\":\"139\",\"menu\":\"1\",\"title\":\"\\u53d1\\u5e03\\u4f1a\\u8bae\",\"name\":\"\\u53d1\\u5e03\\u4f1a\\u8bae\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728798949}',1,1728798949),(450,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-13 13:57:16新增了功能节点','admin','rule','add','','127.0.0.1',142,'{\"pid\":\"134\",\"menu\":\"1\",\"title\":\"\\u4efb\\u52a1\\u65e5\\u5fd7\",\"name\":\"\\u4efb\\u52a1\\u65e5\\u5fd7\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1728799036}',1,1728799036),(451,1,'超级管理员','add','新增','权限角色','新建/编辑','超级管理员在2024-10-13 13:57:46新增了权限角色','admin','role','add','','127.0.0.1',6,'{\"id\":\"0\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\\u5458\",\"status\":\"1\",\"rule\":{\"21\":\"134\",\"22\":\"135\",\"23\":\"136\",\"24\":\"138\",\"25\":\"142\"},\"desc\":\"\",\"rules\":\"134,135,136,138,142\"}',1,1728799066),(452,1,'超级管理员','add','新增','权限角色','新建/编辑','超级管理员在2024-10-13 13:58:40新增了权限角色','admin','role','add','','127.0.0.1',7,'{\"id\":\"0\",\"title\":\"\\u90e8\\u95e8\\u8d1f\\u8d23\\u4eba\",\"status\":\"1\",\"rule\":{\"13\":\"126\",\"18\":\"131\",\"26\":\"139\"},\"desc\":\"\",\"rules\":\"126,131,139\"}',1,1728799120),(453,1,'超级管理员','add','新增','权限角色','新建/编辑','超级管理员在2024-10-13 13:59:26新增了权限角色','admin','role','add','','127.0.0.1',8,'{\"id\":\"0\",\"title\":\"\\u5458\\u5de5\",\"status\":\"1\",\"rule\":{\"13\":\"126\",\"18\":\"131\"},\"desc\":\"\",\"rules\":\"126,131\"}',1,1728799166),(454,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-10-13 13:59:43编辑了权限角色','admin','role','add','','127.0.0.1',6,'{\"id\":\"6\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\\u5458\",\"status\":\"1\",\"rule\":{\"10\":\"123\",\"11\":\"124\",\"12\":\"127\",\"21\":\"134\",\"22\":\"135\",\"23\":\"136\",\"24\":\"138\",\"25\":\"142\"},\"desc\":\"\",\"rules\":\"123,124,127,134,135,136,138,142\"}',1,1728799183),(455,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-10-13 14:05:48编辑了权限角色','admin','role','add','','127.0.0.1',7,'{\"id\":\"7\",\"title\":\"\\u90e8\\u95e8\\u8d1f\\u8d23\\u4eba\",\"status\":\"1\",\"rule\":{\"10\":\"123\",\"13\":\"126\",\"18\":\"131\",\"26\":\"139\"},\"desc\":\"\",\"rules\":\"123,126,131,139\"}',1,1728799548),(456,10,'部门负责人','login','登录','系统','','部门负责人在2024-10-13 16:35:24登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1728808524,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1728808524),(457,11,'员工1','login','登录','系统','','员工1在2024-10-13 16:35:51登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1728808551,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1728808551),(458,9,'日志管理员','login','登录','系统','','日志管理员在2024-10-13 16:36:07登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1728808567,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1728808567),(459,11,'员工1','login','登录','系统','','员工1在2024-10-13 16:36:53登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1728808613,\"last_login_ip\":\"127.0.0.1\",\"login_num\":2}',1,1728808613),(460,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-13 16:37:22登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1728808642,\"last_login_ip\":\"127.0.0.1\",\"login_num\":40}',1,1728808642),(461,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-10-13 16:37:54编辑了权限角色','admin','role','add','','127.0.0.1',8,'{\"id\":\"8\",\"title\":\"\\u5458\\u5de5\",\"status\":\"1\",\"rule\":{\"13\":\"126\",\"14\":\"128\",\"15\":\"129\",\"16\":\"130\",\"17\":\"137\",\"18\":\"131\",\"19\":\"132\",\"20\":\"133\"},\"desc\":\"\",\"rules\":\"126,128,129,130,137,131,132,133\"}',1,1728808674),(462,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-10-13 16:38:05编辑了权限角色','admin','role','add','','127.0.0.1',7,'{\"id\":\"7\",\"title\":\"\\u90e8\\u95e8\\u8d1f\\u8d23\\u4eba\",\"status\":\"1\",\"rule\":{\"10\":\"123\",\"11\":\"124\",\"12\":\"127\",\"13\":\"126\",\"14\":\"128\",\"15\":\"129\",\"16\":\"130\",\"17\":\"137\",\"18\":\"131\",\"19\":\"132\",\"20\":\"133\",\"26\":\"139\",\"27\":\"140\",\"28\":\"141\"},\"desc\":\"\",\"rules\":\"123,124,127,126,128,129,130,137,131,132,133,139,140,141\"}',1,1728808685),(463,11,'员工1','login','登录','系统','','员工1在2024-10-13 16:38:21登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1728808701,\"last_login_ip\":\"127.0.0.1\",\"login_num\":3}',1,1728808701),(464,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-14 17:17:07登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1728897427,\"last_login_ip\":\"127.0.0.1\",\"login_num\":41}',1,1728897427),(465,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-14 17:37:02编辑了功能节点','admin','rule','add','','127.0.0.1',132,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u5230\",\"name\":\"\\u7b7e\\u5230\",\"src\":\"\\/qzz\\/clock\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"132\"}',1,1728898622),(466,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-14 17:37:30编辑了功能节点','admin','rule','add','','127.0.0.1',132,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u5230\",\"name\":\"\\u7b7e\\u5230\",\"src\":\"qzz\\/clock\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"132\"}',1,1728898650),(467,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-14 17:48:44编辑了功能节点','admin','rule','add','','127.0.0.1',124,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u6253\\u5361\",\"name\":\"\\u6253\\u5361\",\"src\":\"qzz\\/punchCenter\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"124\"}',1,1728899324),(468,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-15 16:17:23登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1728980243,\"last_login_ip\":\"127.0.0.1\",\"login_num\":42}',1,1728980243),(469,11,'员工1','login','登录','系统','','员工1在2024-10-15 16:17:38登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1728980258,\"last_login_ip\":\"127.0.0.1\",\"login_num\":4}',1,1728980258),(470,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-15 16:22:47编辑了功能节点','admin','rule','add','','127.0.0.1',132,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u5230\",\"name\":\"\\u7b7e\\u5230\",\"src\":\"qzz\\/signIn\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"132\"}',1,1728980567),(471,2,'曾辉','login','登录','系统','','曾辉在2024-10-15 19:38:21登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1728992301,\"last_login_ip\":\"127.0.0.1\",\"login_num\":73}',1,1728992301),(472,11,'员工1','login','登录','系统','','员工1在2024-10-15 19:38:29登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1728992309,\"last_login_ip\":\"127.0.0.1\",\"login_num\":5}',1,1728992309),(473,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-15 22:04:18登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729001058,\"last_login_ip\":\"127.0.0.1\",\"login_num\":43}',1,1729001058),(474,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-15 22:04:18登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729001058,\"last_login_ip\":\"127.0.0.1\",\"login_num\":44}',1,1729001058),(475,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-16 16:03:12登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729065792,\"last_login_ip\":\"127.0.0.1\",\"login_num\":45}',1,1729065792),(476,11,'员工1','login','登录','系统','','员工1在2024-10-16 20:16:04登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1729080964,\"last_login_ip\":\"127.0.0.1\",\"login_num\":6}',1,1729080964),(477,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-16 20:17:13登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729081033,\"last_login_ip\":\"127.0.0.1\",\"login_num\":46}',1,1729081033),(478,11,'员工1','login','登录','系统','','员工1在2024-10-16 20:26:18登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1729081578,\"last_login_ip\":\"127.0.0.1\",\"login_num\":7}',1,1729081578),(479,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-16 20:26:47登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729081607,\"last_login_ip\":\"127.0.0.1\",\"login_num\":47}',1,1729081607),(480,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-16 21:30:20编辑了功能节点','admin','rule','add','','127.0.0.1',133,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u9000\",\"name\":\"\\u7b7e\\u9000\",\"src\":\"qzz\\/signOut\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"133\"}',1,1729085420),(481,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-18 19:56:12登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729252572,\"last_login_ip\":\"127.0.0.1\",\"login_num\":48}',1,1729252572),(482,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-19 15:33:28编辑了功能节点','admin','rule','add','','127.0.0.1',128,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u8bf7\\u5047\",\"name\":\"\\u8bf7\\u5047\",\"src\":\"qzz\\/leave\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"128\"}',1,1729323208),(483,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 20:58:13编辑了功能节点','admin','rule','add','','127.0.0.1',128,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u8bf7\\u5047\\u7533\\u8bf7\",\"name\":\"\\u8bf7\\u5047\",\"src\":\"qzz\\/leave\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"128\"}',1,1729429093),(484,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 20:58:22编辑了功能节点','admin','rule','add','','127.0.0.1',129,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u51fa\\u5dee\\u7533\\u8bf7\",\"name\":\"\\u51fa\\u5dee\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"129\"}',1,1729429102),(485,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 20:58:35编辑了功能节点','admin','rule','add','','127.0.0.1',137,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u67e5\\u770b\\u4f1a\\u8bae\",\"name\":\"\\u4f1a\\u8bae\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"137\"}',1,1729429115),(486,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 20:58:43编辑了功能节点','admin','rule','add','','127.0.0.1',130,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u67e5\\u770b\\u4efb\\u52a1\",\"name\":\"\\u4efb\\u52a1\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"130\"}',1,1729429123),(487,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 21:01:03编辑了功能节点','admin','rule','add','','127.0.0.1',124,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u6253\\u5361\\u8bb0\\u5f55\",\"name\":\"\\u6253\\u5361\",\"src\":\"qzz\\/punchCenter\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"124\"}',1,1729429263),(488,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 21:01:13编辑了功能节点','admin','rule','add','','127.0.0.1',127,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u52a0\\u73ed\\u8bb0\\u5f55\",\"name\":\"\\u52a0\\u73ed\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"127\"}',1,1729429273),(489,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 21:01:47编辑了功能节点','admin','rule','add','','127.0.0.1',126,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5e38\\u4e2d\\u5fc3\",\"name\":\"\\u65e5\\u5e38\\u4e2d\\u5fc3\",\"src\":\"\",\"sort\":\"8\",\"icon\":\"ri-github-line\",\"id\":\"126\"}',1,1729429307),(490,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 21:02:02编辑了功能节点','admin','rule','add','','127.0.0.1',131,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u6253\\u5361\\u4e2d\\u5fc3\",\"name\":\"\\u6253\\u5361\\u4e2d\\u5fc3\",\"src\":\"\",\"sort\":\"7\",\"icon\":\"ri-github-line\",\"id\":\"131\"}',1,1729429322),(491,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 21:02:29编辑了功能节点','admin','rule','add','','127.0.0.1',123,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"name\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"9\",\"icon\":\"ri-github-line\",\"id\":\"123\"}',1,1729429349),(492,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 21:02:47编辑了功能节点','admin','rule','add','','127.0.0.1',139,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"name\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"10\",\"icon\":\"ri-github-line\",\"id\":\"139\"}',1,1729429367),(493,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 21:02:55编辑了功能节点','admin','rule','add','','127.0.0.1',134,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"name\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"11\",\"icon\":\"ri-github-line\",\"id\":\"134\"}',1,1729429375),(494,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 22:01:01编辑了功能节点','admin','rule','add','','127.0.0.1',129,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u51fa\\u5dee\\u7533\\u8bf7\",\"name\":\"\\u51fa\\u5dee\",\"src\":\"qzz\\/trip\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"129\"}',1,1729432861),(495,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-20 22:02:25编辑了功能节点','admin','rule','add','','127.0.0.1',124,'{\"pid\":\"123\",\"menu\":\"1\",\"title\":\"\\u6253\\u5361\\u8bb0\\u5f55\",\"name\":\"\\u6253\\u5361\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"124\"}',1,1729432945),(496,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-21 16:52:25编辑了功能节点','admin','rule','add','','127.0.0.1',140,'{\"pid\":\"139\",\"menu\":\"1\",\"title\":\"\\u53d1\\u5e03\\u4efb\\u52a1\",\"name\":\"\\u53d1\\u5e03\\u4efb\\u52a1\",\"src\":\"qzz\\/releaseTask\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"140\"}',1,1729500745),(497,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-21 17:25:23编辑了功能节点','admin','rule','add','','127.0.0.1',140,'{\"pid\":\"139\",\"menu\":\"1\",\"title\":\"\\u53d1\\u5e03\\u4efb\\u52a1\",\"name\":\"\\u53d1\\u5e03\\u4efb\\u52a1\",\"src\":\"qzz\\/releaseTask\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"140\"}',1,1729502723),(498,11,'员工1','login','登录','系统','','员工1在2024-10-23 12:05:11登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1729656311,\"last_login_ip\":\"127.0.0.1\",\"login_num\":8}',1,1729656311),(499,11,'员工1','upload','上传','文件','','员工1在2024-10-23 12:05:30上传了文件','admin','api','upload','','127.0.0.1',11,'{\"filepath\":\"\\/storage\\/202410\\/a4974b4e7540542a308559f8be22641f.png\",\"name\":\"mkbhd-black-3840x2160-17212.png\",\"mimetype\":\"image\\/png\",\"fileext\":\"png\",\"filesize\":329579,\"filename\":\"202410\\/a4974b4e7540542a308559f8be22641f.png\",\"sha1\":\"9ad21a61c334cf708cd45f43e84540c216fa7d79\",\"md5\":\"a4974b4e7540542a308559f8be22641f\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1729656330,\"user_id\":11,\"status\":1,\"admin_id\":11,\"audit_time\":1729656330,\"use\":\"thumb\"}',1,1729656330),(500,12,'员工2','login','登录','系统','','员工2在2024-10-23 12:06:04登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1729656364,\"last_login_ip\":\"127.0.0.1\",\"login_num\":1}',1,1729656364),(501,12,'员工2','upload','上传','文件','','员工2在2024-10-23 12:06:19上传了文件','admin','api','upload','','127.0.0.1',12,'{\"filepath\":\"\\/storage\\/202410\\/297e7c21be438a8209f9c87a730ca74f.png\",\"name\":\"Capture001.png\",\"mimetype\":\"image\\/png\",\"fileext\":\"png\",\"filesize\":429446,\"filename\":\"202410\\/297e7c21be438a8209f9c87a730ca74f.png\",\"sha1\":\"ab00a4de9f2b34dd48752476688a0e416d507029\",\"md5\":\"297e7c21be438a8209f9c87a730ca74f\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1729656379,\"user_id\":12,\"status\":1,\"admin_id\":12,\"audit_time\":1729656379,\"use\":\"thumb\"}',1,1729656379),(502,12,'员工2','upload','上传','文件','','员工2在2024-10-23 12:06:33上传了文件','admin','api','upload','','127.0.0.1',12,'{\"filepath\":\"\\/storage\\/202410\\/53bb4f7f0ad6f096db441a36e3da7d41.jpg\",\"name\":\"wallhaven-0w18x6.jpg\",\"mimetype\":\"image\\/jpeg\",\"fileext\":\"jpg\",\"filesize\":99878,\"filename\":\"202410\\/53bb4f7f0ad6f096db441a36e3da7d41.jpg\",\"sha1\":\"8c8cca11208d579445f5326290bf996d6c4ec29b\",\"md5\":\"53bb4f7f0ad6f096db441a36e3da7d41\",\"module\":\"admin\",\"action\":\"upload\",\"uploadip\":\"127.0.0.1\",\"create_time\":1729656393,\"user_id\":12,\"status\":1,\"admin_id\":12,\"audit_time\":1729656393,\"use\":\"thumb\"}',1,1729656393),(503,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-23 12:06:48登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729656408,\"last_login_ip\":\"127.0.0.1\",\"login_num\":49}',1,1729656408),(504,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-26 14:12:30登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1729923150,\"last_login_ip\":\"127.0.0.1\",\"login_num\":50}',1,1729923150),(505,11,'员工1','login','登录','系统','','员工1在2024-10-26 15:42:08登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1729928528,\"last_login_ip\":\"127.0.0.1\",\"login_num\":9}',1,1729928528),(506,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-27 20:37:06编辑了功能节点','admin','rule','add','','127.0.0.1',130,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u67e5\\u770b\\u4efb\\u52a1\",\"name\":\"\\u4efb\\u52a1\",\"src\":\"qzz\\/videTask\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"130\"}',1,1730032626),(507,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-27 20:44:52编辑了功能节点','admin','rule','add','','127.0.0.1',130,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u67e5\\u770b\\u4efb\\u52a1\",\"name\":\"\\u4efb\\u52a1\",\"src\":\"qzz\\/viewTask\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"130\"}',1,1730033092),(508,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 16:33:04编辑了功能节点','admin','rule','add','','127.0.0.1',123,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"name\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"10\",\"icon\":\"ri-github-line\",\"id\":\"123\"}',1,1730104384),(509,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 16:33:18编辑了功能节点','admin','rule','add','','127.0.0.1',139,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"name\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"9\",\"icon\":\"ri-github-line\",\"id\":\"139\"}',1,1730104398),(510,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 16:34:07编辑了功能节点','admin','rule','add','','127.0.0.1',137,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u67e5\\u770b\\u4f1a\\u8bae\\uff08\\u672a\\u5b8c\\u6210\\uff09\",\"name\":\"\\u4f1a\\u8bae\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"137\"}',1,1730104447),(511,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 16:34:25编辑了功能节点','admin','rule','add','','127.0.0.1',133,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u9000\\uff08\\u6709BUG\\uff09\",\"name\":\"\\u7b7e\\u9000\",\"src\":\"qzz\\/signOut\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"133\"}',1,1730104465),(512,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 16:35:07编辑了功能节点','admin','rule','add','','127.0.0.1',141,'{\"pid\":\"139\",\"menu\":\"1\",\"title\":\"\\u53d1\\u5e03\\u4f1a\\u8bae\\uff08\\u672a\\u5b8c\\u6210\\uff09\",\"name\":\"\\u53d1\\u5e03\\u4f1a\\u8bae\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"141\"}',1,1730104507),(513,10,'部门负责人','login','登录','系统','','部门负责人在2024-10-28 16:37:06登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1730104626,\"last_login_ip\":\"127.0.0.1\",\"login_num\":2}',1,1730104626),(514,12,'员工2','login','登录','系统','','员工2在2024-10-28 16:39:42登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1730104782,\"last_login_ip\":\"127.0.0.1\",\"login_num\":2}',1,1730104782),(515,11,'员工1','login','登录','系统','','员工1在2024-10-28 16:39:44登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1730104784,\"last_login_ip\":\"127.0.0.1\",\"login_num\":10}',1,1730104784),(516,12,'员工2','login','登录','系统','','员工2在2024-10-28 16:42:34登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1730104954,\"last_login_ip\":\"127.0.0.1\",\"login_num\":3}',1,1730104954),(517,11,'员工1','login','登录','系统','','员工1在2024-10-28 16:48:28登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1730105308,\"last_login_ip\":\"127.0.0.1\",\"login_num\":11}',1,1730105308),(518,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-28 16:49:37登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1730105377,\"last_login_ip\":\"127.0.0.1\",\"login_num\":51}',1,1730105377),(519,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-28 16:50:11新增了功能节点','admin','rule','add','','127.0.0.1',143,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"name\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1730105411}',1,1730105411),(520,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 16:50:26编辑了功能节点','admin','rule','add','','127.0.0.1',143,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"name\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"src\":\"\",\"sort\":\"11\",\"icon\":\"ri-github-line\",\"id\":\"143\"}',1,1730105426),(521,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 16:50:41编辑了功能节点','admin','rule','add','','127.0.0.1',134,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"name\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"12\",\"icon\":\"ri-github-line\",\"id\":\"134\"}',1,1730105441),(522,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-28 16:51:41新增了功能节点','admin','rule','add','','127.0.0.1',144,'{\"pid\":\"143\",\"menu\":\"1\",\"title\":\"\\u8bf7\\u5047\\u5ba1\\u6279\",\"name\":\"\\u8bf7\\u5047\\u5ba1\\u6279\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1730105501}',1,1730105501),(523,1,'超级管理员','add','新增','功能节点','新建/编辑','超级管理员在2024-10-28 16:52:01新增了功能节点','admin','rule','add','','127.0.0.1',145,'{\"pid\":\"143\",\"menu\":\"1\",\"title\":\"\\u51fa\\u5dee\\u5ba1\\u6279\",\"name\":\"\\u51fa\\u5dee\\u5ba1\\u6279\",\"src\":\"\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"0\",\"create_time\":1730105521}',1,1730105521),(524,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-28 21:46:54编辑了功能节点','admin','rule','add','','127.0.0.1',144,'{\"pid\":\"143\",\"menu\":\"1\",\"title\":\"\\u8bf7\\u5047\\u5ba1\\u6279\",\"name\":\"\\u8bf7\\u5047\\u5ba1\\u6279\",\"src\":\"qzz\\/leave_approval\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"144\"}',1,1730123214),(525,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-30 15:39:15登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1730273955,\"last_login_ip\":\"127.0.0.1\",\"login_num\":52}',1,1730273955),(526,11,'员工1','login','登录','系统','','员工1在2024-10-31 00:18:46登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1730305126,\"last_login_ip\":\"127.0.0.1\",\"login_num\":12}',1,1730305126),(527,11,'员工1','login','登录','系统','','员工1在2024-10-31 00:55:31登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1730307331,\"last_login_ip\":\"127.0.0.1\",\"login_num\":13}',1,1730307331),(528,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-31 12:16:22登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1730348182,\"last_login_ip\":\"127.0.0.1\",\"login_num\":53}',1,1730348182),(529,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-31 12:17:59编辑了功能节点','admin','rule','add','','127.0.0.1',145,'{\"pid\":\"143\",\"menu\":\"1\",\"title\":\"\\u51fa\\u5dee\\u5ba1\\u6279\",\"name\":\"\\u51fa\\u5dee\\u5ba1\\u6279\",\"src\":\"qzz\\/trip_approval\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"145\"}',1,1730348279),(530,1,'超级管理员','login','登录','系统','','超级管理员在2024-10-31 12:50:18登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1730350218,\"last_login_ip\":\"127.0.0.1\",\"login_num\":54}',1,1730350218),(531,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-31 19:57:33编辑了功能节点','admin','rule','add','','127.0.0.1',134,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\\uff08\\u672a\\u5b8c\\u6210\\uff09\",\"name\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"12\",\"icon\":\"ri-github-line\",\"id\":\"134\"}',1,1730375853),(532,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-31 19:57:44编辑了功能节点','admin','rule','add','','127.0.0.1',123,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u8003\\u52e4\\u7ba1\\u7406\\uff08\\u672a\\u5b8c\\u6210\\uff09\",\"name\":\"\\u8003\\u52e4\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"10\",\"icon\":\"ri-github-line\",\"id\":\"123\"}',1,1730375864),(533,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-10-31 19:58:15编辑了功能节点','admin','rule','add','','127.0.0.1',145,'{\"pid\":\"143\",\"menu\":\"1\",\"title\":\"\\u51fa\\u5dee\\u5ba1\\u6279\\uff08\\u672a\\u5b8c\\u6210\\uff09\",\"name\":\"\\u51fa\\u5dee\\u5ba1\\u6279\",\"src\":\"qzz\\/trip_approval\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"145\"}',1,1730375895),(534,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-10-31 19:59:00删除了功能节点','admin','rule','delete','','127.0.0.1',137,'[]',1,1730375940),(535,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-10-31 19:59:02删除了功能节点','admin','rule','delete','','127.0.0.1',141,'[]',1,1730375942),(536,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-10-31 19:59:22删除了功能节点','admin','rule','delete','','127.0.0.1',138,'[]',1,1730375962),(537,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-07 03:23:54登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1730921034,\"last_login_ip\":\"127.0.0.1\",\"login_num\":55}',1,1730921034),(538,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-09 18:25:06登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731147906,\"last_login_ip\":\"127.0.0.1\",\"login_num\":56}',1,1731147906),(539,11,'员工1','login','登录','系统','','员工1在2024-11-10 17:58:02登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731232681,\"last_login_ip\":\"127.0.0.1\",\"login_num\":14}',1,1731232682),(540,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-11-10 18:00:06编辑了功能节点','admin','rule','add','','127.0.0.1',145,'{\"pid\":\"143\",\"menu\":\"1\",\"title\":\"\\u51fa\\u5dee\\u5ba1\\u6279\",\"name\":\"\\u51fa\\u5dee\\u5ba1\\u6279\",\"src\":\"qzz\\/trip_approval\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"145\"}',1,1731232806),(541,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-11-10 18:36:07编辑了功能节点','admin','rule','add','','127.0.0.1',133,'{\"pid\":\"131\",\"menu\":\"1\",\"title\":\"\\u7b7e\\u9000\",\"name\":\"\\u7b7e\\u9000\",\"src\":\"qzz\\/signOut\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"133\"}',1,1731234967),(542,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-11-11 23:23:28编辑了功能节点','admin','rule','add','','127.0.0.1',135,'{\"pid\":\"134\",\"menu\":\"1\",\"title\":\"\\u8003\\u52e4\\u65e5\\u5fd7\",\"name\":\"\\u8003\\u52e4\\u65e5\\u5fd7\",\"src\":\"qzz\\/attendanceLog\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"135\"}',1,1731338608),(543,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-11-12 15:32:25删除了功能节点','admin','rule','delete','','127.0.0.1',124,'[]',1,1731396745),(544,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-11-12 15:32:27删除了功能节点','admin','rule','delete','','127.0.0.1',127,'[]',1,1731396747),(545,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-11-13 19:07:01编辑了功能节点','admin','rule','add','','127.0.0.1',136,'{\"pid\":\"134\",\"menu\":\"1\",\"title\":\"\\u5ba1\\u6279\\u65e5\\u5fd7\",\"name\":\"\\u5ba1\\u6279\\u65e5\\u5fd7\",\"src\":\"qzz\\/approvalLog\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"136\"}',1,1731496021),(546,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-11-13 19:10:41编辑了功能节点','admin','rule','add','','127.0.0.1',142,'{\"pid\":\"134\",\"menu\":\"1\",\"title\":\"\\u4efb\\u52a1\\u65e5\\u5fd7\",\"name\":\"\\u4efb\\u52a1\\u65e5\\u5fd7\",\"src\":\"\\tqzz\\/taskLog\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"142\"}',1,1731496241),(547,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-11-14 10:43:29删除了功能节点','admin','rule','delete','','127.0.0.1',136,'[]',1,1731552209),(548,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2024-11-14 10:43:33编辑了功能节点','admin','rule','add','','127.0.0.1',134,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"name\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"12\",\"icon\":\"ri-github-line\",\"id\":\"134\"}',1,1731552213),(549,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-11-14 20:54:59编辑了权限角色','admin','role','add','','127.0.0.1',6,'{\"id\":\"6\",\"title\":\"BOSS\",\"status\":\"1\",\"rule\":{\"58\":\"123\",\"62\":\"134\",\"63\":\"135\",\"64\":\"142\"},\"desc\":\"\",\"rules\":\"123,134,135,142\"}',1,1731588899),(550,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-11-14 20:55:25编辑了权限角色','admin','role','add','','127.0.0.1',7,'{\"id\":\"7\",\"title\":\"\\u90e8\\u95e8\\u8d1f\\u8d23\\u4eba\",\"status\":\"1\",\"rule\":{\"49\":\"131\",\"50\":\"132\",\"51\":\"133\",\"52\":\"126\",\"53\":\"128\",\"54\":\"129\",\"55\":\"130\",\"56\":\"139\",\"57\":\"140\",\"62\":\"134\",\"63\":\"135\"},\"desc\":\"\",\"rules\":\"131,132,133,126,128,129,130,139,140,134,135\"}',1,1731588925),(551,1,'超级管理员','delete','删除','功能节点','删除','超级管理员在2024-11-14 20:55:30删除了功能节点','admin','rule','delete','','127.0.0.1',123,'[]',1,1731588930),(552,11,'员工1','login','登录','系统','','员工1在2024-11-14 20:55:55登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731588955,\"last_login_ip\":\"127.0.0.1\",\"login_num\":15}',1,1731588955),(553,9,'日志管理员','login','登录','系统','','日志管理员在2024-11-14 20:56:15登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1731588975,\"last_login_ip\":\"127.0.0.1\",\"login_num\":2}',1,1731588975),(554,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-14 20:57:52登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731589072,\"last_login_ip\":\"127.0.0.1\",\"login_num\":57}',1,1731589072),(555,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-14 20:59:12登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731589152,\"last_login_ip\":\"127.0.0.1\",\"login_num\":58}',1,1731589152),(556,10,'部门负责人','login','登录','系统','','部门负责人在2024-11-14 20:59:32登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1731589172,\"last_login_ip\":\"127.0.0.1\",\"login_num\":3}',1,1731589172),(557,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-14 21:01:23登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731589283,\"last_login_ip\":\"127.0.0.1\",\"login_num\":59}',1,1731589283),(558,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-14 21:02:22登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731589342,\"last_login_ip\":\"127.0.0.1\",\"login_num\":60}',1,1731589342),(559,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-11-14 21:02:38编辑了权限角色','admin','role','add','','127.0.0.1',7,'{\"id\":\"7\",\"title\":\"\\u90e8\\u95e8\\u8d1f\\u8d23\\u4eba\",\"status\":\"1\",\"rule\":{\"49\":\"131\",\"50\":\"132\",\"51\":\"133\",\"53\":\"128\",\"54\":\"129\",\"55\":\"130\",\"56\":\"139\",\"57\":\"140\",\"58\":\"143\",\"61\":\"134\",\"62\":\"135\"},\"desc\":\"\",\"rules\":\"131,132,133,128,129,130,139,140,143,134,135\"}',1,1731589358),(560,10,'部门负责人','login','登录','系统','','部门负责人在2024-11-14 21:03:16登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1731589396,\"last_login_ip\":\"127.0.0.1\",\"login_num\":4}',1,1731589396),(561,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-14 21:03:31登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731589411,\"last_login_ip\":\"127.0.0.1\",\"login_num\":61}',1,1731589411),(562,1,'超级管理员','edit','编辑','权限角色','新建/编辑','超级管理员在2024-11-14 21:03:46编辑了权限角色','admin','role','add','','127.0.0.1',7,'{\"id\":\"7\",\"title\":\"\\u90e8\\u95e8\\u8d1f\\u8d23\\u4eba\",\"status\":\"1\",\"rule\":{\"49\":\"131\",\"50\":\"132\",\"51\":\"133\",\"53\":\"128\",\"54\":\"129\",\"55\":\"130\",\"56\":\"139\",\"57\":\"140\",\"58\":\"143\",\"59\":\"144\",\"60\":\"145\",\"61\":\"134\",\"62\":\"135\"},\"desc\":\"\",\"rules\":\"131,132,133,128,129,130,139,140,143,144,145,134,135\"}',1,1731589426),(563,10,'部门负责人','login','登录','系统','','部门负责人在2024-11-14 21:04:00登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1731589440,\"last_login_ip\":\"127.0.0.1\",\"login_num\":5}',1,1731589440),(564,11,'员工1','login','登录','系统','','员工1在2024-11-14 21:05:02登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731589502,\"last_login_ip\":\"127.0.0.1\",\"login_num\":16}',1,1731589502),(565,12,'员工2','login','登录','系统','','员工2在2024-11-14 21:05:48登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1731589548,\"last_login_ip\":\"127.0.0.1\",\"login_num\":4}',1,1731589548),(566,9,'日志管理员','login','登录','系统','','日志管理员在2024-11-14 21:06:38登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1731589598,\"last_login_ip\":\"127.0.0.1\",\"login_num\":3}',1,1731589598),(567,11,'员工1','login','登录','系统','','员工1在2024-11-14 21:07:36登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731589656,\"last_login_ip\":\"127.0.0.1\",\"login_num\":17}',1,1731589656),(568,10,'部门负责人','login','登录','系统','','部门负责人在2024-11-15 20:18:47登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1731673127,\"last_login_ip\":\"127.0.0.1\",\"login_num\":6}',1,1731673127),(569,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-15 16:14:48登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731658488,\"last_login_ip\":\"127.0.0.1\",\"login_num\":62}',1,1731658488),(570,11,'员工1','login','登录','系统','','员工1在2024-11-15 19:44:12登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731671052,\"last_login_ip\":\"127.0.0.1\",\"login_num\":18}',1,1731671052),(571,10,'部门负责人','login','登录','系统','','部门负责人在2024-11-15 19:45:46登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1731671146,\"last_login_ip\":\"127.0.0.1\",\"login_num\":7}',1,1731671146),(572,11,'员工1','login','登录','系统','','员工1在2025-11-15 08:47:03登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1763167623,\"last_login_ip\":\"127.0.0.1\",\"login_num\":19}',1,1763167623),(573,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-15 20:05:48登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731672348,\"last_login_ip\":\"127.0.0.1\",\"login_num\":63}',1,1731672348),(574,11,'员工1','login','登录','系统','','员工1在2024-11-15 20:07:21登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731672441,\"last_login_ip\":\"127.0.0.1\",\"login_num\":20}',1,1731672441),(575,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-15 20:09:23登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731672563,\"last_login_ip\":\"127.0.0.1\",\"login_num\":64}',1,1731672563),(576,11,'员工1','login','登录','系统','','员工1在2024-11-15 20:11:40登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731672700,\"last_login_ip\":\"127.0.0.1\",\"login_num\":21}',1,1731672700),(577,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-15 20:43:44登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731674624,\"last_login_ip\":\"127.0.0.1\",\"login_num\":65}',1,1731674624),(578,11,'员工1','login','登录','系统','','员工1在2024-11-15 20:45:06登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731674706,\"last_login_ip\":\"127.0.0.1\",\"login_num\":22}',1,1731674706),(579,9,'日志管理员','login','登录','系统','','日志管理员在2024-11-15 21:01:43登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1731675703,\"last_login_ip\":\"127.0.0.1\",\"login_num\":4}',1,1731675703),(580,10,'部门负责人','login','登录','系统','','部门负责人在2024-11-15 21:02:10登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1731675730,\"last_login_ip\":\"127.0.0.1\",\"login_num\":8}',1,1731675730),(581,11,'员工1','login','登录','系统','','员工1在2024-11-15 21:45:32登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731678332,\"last_login_ip\":\"127.0.0.1\",\"login_num\":23}',1,1731678332),(582,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-15 23:35:22登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731684922,\"last_login_ip\":\"127.0.0.1\",\"login_num\":66}',1,1731684922),(583,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-15 23:35:23登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731684923,\"last_login_ip\":\"127.0.0.1\",\"login_num\":67}',1,1731684923),(584,11,'员工1','login','登录','系统','','员工1在2024-11-16 00:18:46登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731687526,\"last_login_ip\":\"127.0.0.1\",\"login_num\":24}',1,1731687526),(585,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-16 00:23:31登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731687811,\"last_login_ip\":\"127.0.0.1\",\"login_num\":68}',1,1731687811),(586,11,'员工1','login','登录','系统','','员工1在2024-11-16 10:20:14登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731723614,\"last_login_ip\":\"127.0.0.1\",\"login_num\":25}',1,1731723614),(587,9,'日志管理员','login','登录','系统','','日志管理员在2024-11-16 10:28:51登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1731724131,\"last_login_ip\":\"127.0.0.1\",\"login_num\":5}',1,1731724131),(588,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-16 15:08:08登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731740888,\"last_login_ip\":\"127.0.0.1\",\"login_num\":69}',1,1731740888),(589,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-16 15:11:55登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731741115,\"last_login_ip\":\"127.0.0.1\",\"login_num\":70}',1,1731741115),(590,11,'员工1','login','登录','系统','','员工1在2024-11-16 15:13:30登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731741210,\"last_login_ip\":\"127.0.0.1\",\"login_num\":26}',1,1731741210),(591,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-16 15:14:30登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731741270,\"last_login_ip\":\"127.0.0.1\",\"login_num\":71}',1,1731741270),(592,11,'员工1','login','登录','系统','','员工1在2024-11-16 15:53:47登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731743626,\"last_login_ip\":\"127.0.0.1\",\"login_num\":27}',1,1731743627),(593,12,'员工2','login','登录','系统','','员工2在2024-11-16 16:41:28登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1731746488,\"last_login_ip\":\"127.0.0.1\",\"login_num\":5}',1,1731746488),(594,11,'员工1','login','登录','系统','','员工1在2024-11-16 16:41:57登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731746517,\"last_login_ip\":\"127.0.0.1\",\"login_num\":28}',1,1731746517),(595,12,'员工2','login','登录','系统','','员工2在2024-11-16 17:08:01登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1731748081,\"last_login_ip\":\"127.0.0.1\",\"login_num\":6}',1,1731748081),(596,9,'日志管理员','login','登录','系统','','日志管理员在2024-11-16 17:11:31登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1731748291,\"last_login_ip\":\"127.0.0.1\",\"login_num\":6}',1,1731748291),(597,10,'部门负责人','login','登录','系统','','部门负责人在2024-11-16 17:21:25登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1731748885,\"last_login_ip\":\"127.0.0.1\",\"login_num\":9}',1,1731748885),(598,11,'员工1','login','登录','系统','','员工1在2024-11-17 10:45:49登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1731811549,\"last_login_ip\":\"127.0.0.1\",\"login_num\":29}',1,1731811549),(599,9,'日志管理员','login','登录','系统','','日志管理员在2024-11-17 10:55:11登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1731812111,\"last_login_ip\":\"127.0.0.1\",\"login_num\":7}',1,1731812111),(600,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-17 16:36:26登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1731832586,\"last_login_ip\":\"127.0.0.1\",\"login_num\":72}',1,1731832586),(601,1,'超级管理员','login','登录','系统','','超级管理员在2024-11-19 23:28:11登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1732030091,\"last_login_ip\":\"127.0.0.1\",\"login_num\":73}',1,1732030091),(602,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-02 20:57:28登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1740920248,\"last_login_ip\":\"127.0.0.1\",\"login_num\":74}',1,1740920248),(603,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-02 21:02:33登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1740920553,\"last_login_ip\":\"127.0.0.1\",\"login_num\":10}',1,1740920553),(604,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-02 23:08:36登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1740928116,\"last_login_ip\":\"127.0.0.1\",\"login_num\":75}',1,1740928116),(605,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-08 19:13:31登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1741432411,\"last_login_ip\":\"127.0.0.1\",\"login_num\":76}',1,1741432411),(606,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-09 23:44:38登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1741535078,\"last_login_ip\":\"127.0.0.1\",\"login_num\":77}',1,1741535078),(607,1,'超级管理员','edit','编辑','系统用户','添加/修改','超级管理员在2025-03-09 23:48:06编辑了系统用户','admin','admin','add','','127.0.0.1',2,'{\"id\":\"2\",\"username\":\"manager\",\"nickname\":\"manager\",\"thumb\":\"\\/storage\\/avatars\\/avatar_256_H7elKyuFGO1699194768.png\",\"file\":\"\",\"edit_pwd\":\"\",\"edit_pwd_confirm\":\"\",\"mobile\":\"13111111111\",\"email\":\"\",\"group_id\":{\"1\":\"3\"},\"status\":\"1\",\"desc\":\"\"}',1,1741535286),(608,1,'超级管理员','delete','删除','系统用户','删除','超级管理员在2025-03-09 23:48:20删除了系统用户','admin','admin','delete','','127.0.0.1',4,'[]',1,1741535300),(609,1,'超级管理员','delete','删除','系统用户','删除','超级管理员在2025-03-09 23:48:21删除了系统用户','admin','admin','delete','','127.0.0.1',6,'[]',1,1741535301),(610,1,'超级管理员','delete','删除','系统用户','删除','超级管理员在2025-03-09 23:48:23删除了系统用户','admin','admin','delete','','127.0.0.1',7,'[]',1,1741535303),(611,1,'超级管理员','delete','删除','系统用户','删除','超级管理员在2025-03-09 23:48:25删除了系统用户','admin','admin','delete','','127.0.0.1',8,'[]',1,1741535305),(612,9,'日志管理员','login','登录','系统','','日志管理员在2025-03-09 23:49:00登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1741535340,\"last_login_ip\":\"127.0.0.1\",\"login_num\":8}',1,1741535340),(613,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-09 23:49:18登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1741535358,\"last_login_ip\":\"127.0.0.1\",\"login_num\":11}',1,1741535358),(614,11,'员工1','login','登录','系统','','员工1在2025-03-09 23:49:32登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1741535372,\"last_login_ip\":\"127.0.0.1\",\"login_num\":30}',1,1741535372),(615,12,'员工2','login','登录','系统','','员工2在2025-03-09 23:49:40登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1741535380,\"last_login_ip\":\"127.0.0.1\",\"login_num\":7}',1,1741535380),(616,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-09 23:49:52登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1741535392,\"last_login_ip\":\"127.0.0.1\",\"login_num\":78}',1,1741535392),(617,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-09 23:50:20登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1741535420,\"last_login_ip\":\"127.0.0.1\",\"login_num\":79}',1,1741535420),(618,2,'manager','login','登录','系统','','manager在2025-03-09 23:50:40登录了系统','admin','login','login_submit','','127.0.0.1',2,'{\"last_login_time\":1741535440,\"last_login_ip\":\"127.0.0.1\",\"login_num\":74}',1,1741535440),(619,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-09 23:50:48登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1741535448,\"last_login_ip\":\"127.0.0.1\",\"login_num\":80}',1,1741535448),(620,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-09 23:51:34编辑了功能节点','admin','rule','add','','127.0.0.1',143,'{\"pid\":\"0\",\"menu\":\"2\",\"title\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"name\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"src\":\"\",\"sort\":\"11\",\"icon\":\"ri-github-line\",\"id\":\"143\"}',1,1741535494),(621,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-09 23:51:39编辑了功能节点','admin','rule','add','','127.0.0.1',139,'{\"pid\":\"0\",\"menu\":\"2\",\"title\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"name\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"9\",\"icon\":\"ri-github-line\",\"id\":\"139\"}',1,1741535499),(622,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-09 23:51:45编辑了功能节点','admin','rule','add','','127.0.0.1',134,'{\"pid\":\"0\",\"menu\":\"2\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"name\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"12\",\"icon\":\"ri-github-line\",\"id\":\"134\"}',1,1741535505),(623,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-09 23:51:55编辑了功能节点','admin','rule','add','','127.0.0.1',130,'{\"pid\":\"126\",\"menu\":\"2\",\"title\":\"\\u67e5\\u770b\\u4efb\\u52a1\",\"name\":\"\\u4efb\\u52a1\",\"src\":\"qzz\\/viewTask\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"130\"}',1,1741535515),(624,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-17 07:46:01登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742168761,\"last_login_ip\":\"127.0.0.1\",\"login_num\":81}',1,1742168761),(625,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-17 07:46:25编辑了功能节点','admin','rule','add','','127.0.0.1',139,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"name\":\"\\u5de5\\u4f5c\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"9\",\"icon\":\"ri-github-line\",\"id\":\"139\"}',1,1742168785),(626,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-17 07:46:31编辑了功能节点','admin','rule','add','','127.0.0.1',143,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"name\":\"\\u65e5\\u5e38\\u5ba1\\u6279\",\"src\":\"\",\"sort\":\"11\",\"icon\":\"ri-github-line\",\"id\":\"143\"}',1,1742168791),(627,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-17 07:48:36编辑了功能节点','admin','rule','add','','127.0.0.1',134,'{\"pid\":\"0\",\"menu\":\"1\",\"title\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"name\":\"\\u65e5\\u5fd7\\u7ba1\\u7406\",\"src\":\"\",\"sort\":\"12\",\"icon\":\"ri-github-line\",\"id\":\"134\"}',1,1742168916),(628,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-19 09:17:04登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742347024,\"last_login_ip\":\"127.0.0.1\",\"login_num\":82}',1,1742347024),(629,1,'超级管理员','edit','编辑','功能节点','新建/编辑','超级管理员在2025-03-19 09:17:24编辑了功能节点','admin','rule','add','','127.0.0.1',130,'{\"pid\":\"126\",\"menu\":\"1\",\"title\":\"\\u67e5\\u770b\\u4efb\\u52a1\",\"name\":\"\\u4efb\\u52a1\",\"src\":\"qzz\\/viewTask\\/index\",\"sort\":\"0\",\"icon\":\"ri-github-line\",\"id\":\"130\"}',1,1742347044),(630,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-19 09:34:30登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742348070,\"last_login_ip\":\"127.0.0.1\",\"login_num\":83}',1,1742348070),(631,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-19 10:57:31登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742353051,\"last_login_ip\":\"127.0.0.1\",\"login_num\":84}',1,1742353051),(632,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-19 11:05:00登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742353500,\"last_login_ip\":\"127.0.0.1\",\"login_num\":85}',1,1742353500),(633,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-19 12:12:54登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742357574,\"last_login_ip\":\"127.0.0.1\",\"login_num\":86}',1,1742357574),(634,11,'员工1','login','登录','系统','','员工1在2025-03-19 12:13:06登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742357586,\"last_login_ip\":\"127.0.0.1\",\"login_num\":31}',1,1742357586),(635,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-19 18:21:08登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742379668,\"last_login_ip\":\"127.0.0.1\",\"login_num\":87}',1,1742379668),(636,11,'员工1','login','登录','系统','','员工1在2025-03-19 18:21:22登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742379682,\"last_login_ip\":\"127.0.0.1\",\"login_num\":32}',1,1742379682),(637,11,'员工1','login','登录','系统','','员工1在2025-03-19 19:55:01登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742385301,\"last_login_ip\":\"127.0.0.1\",\"login_num\":33}',1,1742385301),(638,9,'日志管理员','login','登录','系统','','日志管理员在2025-03-20 18:16:17登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1742465777,\"last_login_ip\":\"127.0.0.1\",\"login_num\":9}',1,1742465777),(639,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-20 18:16:40登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742465800,\"last_login_ip\":\"127.0.0.1\",\"login_num\":88}',1,1742465800),(640,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-20 18:16:58登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742465818,\"last_login_ip\":\"127.0.0.1\",\"login_num\":12}',1,1742465818),(641,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-20 18:17:14登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742465834,\"last_login_ip\":\"127.0.0.1\",\"login_num\":13}',1,1742465834),(642,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-21 20:52:31登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742561551,\"last_login_ip\":\"127.0.0.1\",\"login_num\":89}',1,1742561551),(643,11,'员工1','login','登录','系统','','员工1在2025-03-21 21:02:03登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742562123,\"last_login_ip\":\"127.0.0.1\",\"login_num\":34}',1,1742562123),(644,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-22 20:20:52登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742646052,\"last_login_ip\":\"127.0.0.1\",\"login_num\":14}',1,1742646052),(645,11,'员工1','login','登录','系统','','员工1在2025-03-22 20:22:43登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742646163,\"last_login_ip\":\"127.0.0.1\",\"login_num\":35}',1,1742646163),(646,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-22 20:24:15登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742646255,\"last_login_ip\":\"127.0.0.1\",\"login_num\":15}',1,1742646255),(647,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-22 20:34:42登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742646882,\"last_login_ip\":\"127.0.0.1\",\"login_num\":90}',1,1742646882),(648,11,'员工1','login','登录','系统','','员工1在2025-03-22 20:45:26登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742647526,\"last_login_ip\":\"127.0.0.1\",\"login_num\":36}',1,1742647526),(649,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-22 21:20:47登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742649647,\"last_login_ip\":\"127.0.0.1\",\"login_num\":16}',1,1742649647),(650,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-22 21:20:47登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742649647,\"last_login_ip\":\"127.0.0.1\",\"login_num\":17}',1,1742649647),(651,9,'日志管理员','login','登录','系统','','日志管理员在2025-03-23 12:05:27登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1742702727,\"last_login_ip\":\"127.0.0.1\",\"login_num\":10}',1,1742702727),(652,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-23 13:53:49登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742709229,\"last_login_ip\":\"127.0.0.1\",\"login_num\":91}',1,1742709229),(653,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-23 13:59:25登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742709565,\"last_login_ip\":\"127.0.0.1\",\"login_num\":18}',1,1742709565),(654,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-23 14:33:44登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742711624,\"last_login_ip\":\"127.0.0.1\",\"login_num\":92}',1,1742711624),(655,11,'员工1','login','登录','系统','','员工1在2025-03-23 14:44:50登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742712290,\"last_login_ip\":\"127.0.0.1\",\"login_num\":37}',1,1742712290),(656,11,'员工1','login','登录','系统','','员工1在2025-03-23 15:13:02登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742713982,\"last_login_ip\":\"127.0.0.1\",\"login_num\":38}',1,1742713982),(657,11,'员工1','login','登录','系统','','员工1在2025-03-25 09:49:13登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742867353,\"last_login_ip\":\"127.0.0.1\",\"login_num\":39}',1,1742867353),(658,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-23 16:18:18登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742717898,\"last_login_ip\":\"127.0.0.1\",\"login_num\":19}',1,1742717898),(659,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-23 16:40:28登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742719228,\"last_login_ip\":\"127.0.0.1\",\"login_num\":20}',1,1742719228),(660,9,'日志管理员','login','登录','系统','','日志管理员在2025-03-23 17:05:12登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1742720712,\"last_login_ip\":\"127.0.0.1\",\"login_num\":11}',1,1742720712),(661,11,'员工1','login','登录','系统','','员工1在2025-03-24 08:41:28登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742776888,\"last_login_ip\":\"127.0.0.1\",\"login_num\":40}',1,1742776888),(662,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-24 08:59:23登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742777963,\"last_login_ip\":\"127.0.0.1\",\"login_num\":21}',1,1742777963),(663,11,'员工1','login','登录','系统','','员工1在2025-03-24 09:01:25登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742778085,\"last_login_ip\":\"127.0.0.1\",\"login_num\":41}',1,1742778085),(664,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-24 09:03:33登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742778213,\"last_login_ip\":\"127.0.0.1\",\"login_num\":22}',1,1742778213),(665,9,'日志管理员','login','登录','系统','','日志管理员在2025-03-24 09:05:52登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1742778352,\"last_login_ip\":\"127.0.0.1\",\"login_num\":12}',1,1742778352),(666,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-25 21:59:48登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742911188,\"last_login_ip\":\"127.0.0.1\",\"login_num\":93}',1,1742911188),(667,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-25 22:15:36登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742912136,\"last_login_ip\":\"127.0.0.1\",\"login_num\":94}',1,1742912136),(668,1,'超级管理员','login','登录','系统','','超级管理员在2025-03-26 08:28:49登录了系统','admin','login','login_submit','','127.0.0.1',1,'{\"last_login_time\":1742948929,\"last_login_ip\":\"127.0.0.1\",\"login_num\":95}',1,1742948929),(669,11,'员工1','login','登录','系统','','员工1在2025-03-26 08:29:59登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742948999,\"last_login_ip\":\"127.0.0.1\",\"login_num\":42}',1,1742948999),(670,11,'员工1','login','登录','系统','','员工1在2025-03-26 08:36:26登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742949386,\"last_login_ip\":\"127.0.0.1\",\"login_num\":43}',1,1742949386),(671,11,'员工1','login','登录','系统','','员工1在2025-03-26 08:37:24登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742949444,\"last_login_ip\":\"127.0.0.1\",\"login_num\":44}',1,1742949444),(672,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-26 20:45:59登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742993159,\"last_login_ip\":\"127.0.0.1\",\"login_num\":23}',1,1742993159),(673,11,'员工1','login','登录','系统','','员工1在2025-03-26 20:49:11登录了系统','admin','login','login_submit','','127.0.0.1',11,'{\"last_login_time\":1742993351,\"last_login_ip\":\"127.0.0.1\",\"login_num\":45}',1,1742993351),(674,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-26 20:49:38登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742993378,\"last_login_ip\":\"127.0.0.1\",\"login_num\":24}',1,1742993378),(675,12,'员工2','login','登录','系统','','员工2在2025-03-26 08:52:36登录了系统','admin','login','login_submit','','127.0.0.1',12,'{\"last_login_time\":1742950356,\"last_login_ip\":\"127.0.0.1\",\"login_num\":8}',1,1742950356),(676,10,'部门负责人','login','登录','系统','','部门负责人在2025-03-26 08:53:13登录了系统','admin','login','login_submit','','127.0.0.1',10,'{\"last_login_time\":1742950393,\"last_login_ip\":\"127.0.0.1\",\"login_num\":25}',1,1742950393),(677,9,'日志管理员','login','登录','系统','','日志管理员在2025-03-26 08:54:36登录了系统','admin','login','login_submit','','127.0.0.1',9,'{\"last_login_time\":1742950476,\"last_login_ip\":\"127.0.0.1\",\"login_num\":13}',1,1742950476);
/*!40000 ALTER TABLE `cms_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_admin_module`
--

DROP TABLE IF EXISTS `cms_admin_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_admin_module` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '模块名称',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '模块所在目录，小写字母',
  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '图标',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态,0禁用,1正常',
  `type` int NOT NULL DEFAULT '2' COMMENT '模块类型,2普通模块,1系统模块',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='功能模块表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_admin_module`
--

LOCK TABLES `cms_admin_module` WRITE;
/*!40000 ALTER TABLE `cms_admin_module` DISABLE KEYS */;
INSERT INTO `cms_admin_module` (`id`, `title`, `name`, `icon`, `status`, `type`, `create_time`, `update_time`) VALUES (1,'后台模块','admin','',1,1,1639562910,0),(2,'前台模块','home','',1,1,1639562910,0);
/*!40000 ALTER TABLE `cms_admin_module` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_admin_rule`
--

DROP TABLE IF EXISTS `cms_admin_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_admin_rule` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0' COMMENT '父id',
  `src` varchar(255) NOT NULL DEFAULT '' COMMENT 'url链接',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '名称',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '日志操作名称',
  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '图标',
  `menu` int NOT NULL DEFAULT '0' COMMENT '是否是菜单,1是,2不是',
  `sort` int NOT NULL DEFAULT '1' COMMENT '越小越靠前',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态,0禁用,1正常',
  `module` varchar(255) NOT NULL DEFAULT '' COMMENT '所属模块',
  `crud` varchar(255) NOT NULL DEFAULT '' COMMENT 'crud标识',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=146 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='菜单及权限表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_admin_rule`
--

LOCK TABLES `cms_admin_rule` WRITE;
/*!40000 ALTER TABLE `cms_admin_rule` DISABLE KEYS */;
INSERT INTO `cms_admin_rule` (`id`, `pid`, `src`, `title`, `name`, `icon`, `menu`, `sort`, `status`, `module`, `crud`, `create_time`, `update_time`) VALUES (1,0,'','系统管理','系统管理','ri-settings-3-line',1,1,1,'','',0,0),(5,0,'','资讯中心','资讯中心','ri-article-line',1,5,1,'','',0,0),(6,0,'','图集中心','图集中心','ri-image-2-line',1,6,1,'','',0,0),(17,1,'admin/rule/index','功能节点','功能节点','',1,1,1,'','',0,0),(18,17,'admin/rule/add','新建/编辑','功能节点','',2,1,1,'','',0,0),(19,17,'admin/rule/delete','删除','功能节点','',2,1,1,'','',0,0),(20,1,'admin/role/index','权限角色','权限角色','',1,1,1,'','',0,0),(21,20,'admin/role/add','新建/编辑','权限角色','',2,1,1,'','',0,0),(22,20,'admin/role/delete','删除','权限角色','',2,1,1,'','',0,0),(29,1,'admin/admin/index','系统用户','系统用户','',1,1,1,'','',0,0),(30,29,'admin/admin/add','添加/修改','系统用户','',2,1,1,'','',0,0),(31,29,'admin/admin/view','查看','系统用户','',2,1,1,'','',0,0),(32,29,'admin/admin/delete','删除','系统用户','',2,1,1,'','',0,0),(46,1,'admin/files/index','附件管理','附件管理','ri-file-list-line',1,1,1,'','',0,0),(47,46,'admin/files/edit','编辑附件','附件','',2,1,1,'','',0,0),(48,46,'admin/files/move','移动附件','附件','',2,1,1,'','',0,0),(49,46,'admin/files/delete','删除附件','附件','',2,1,1,'','',0,0),(50,46,'admin/files/get_group','附件分组','附件分组','',2,1,1,'','',0,0),(51,46,'admin/files/add_group','新建/编辑','附件分组','',2,1,1,'','',0,0),(52,46,'admin/files/del_group','删除附件分组','附件分组','',2,1,1,'','',0,0),(88,5,'admin/article_cate/datalist','文章分类','文章分类','',1,1,1,'','',0,0),(89,88,'admin/article_cate/add','新建','文章分类','',2,1,1,'','',0,0),(90,88,'admin/article_cate/edit','编辑','文章分类','',2,1,1,'','',0,0),(91,88,'admin/article_cate/del','删除','文章分类','',2,1,1,'','',0,0),(92,5,'admin/article/datalist','文章列表','文章','',1,1,1,'','',0,0),(93,92,'admin/article/add','新建','文章','',2,1,1,'','',0,0),(94,92,'admin/article/edit','编辑','文章','',2,1,1,'','',0,0),(95,92,'admin/article/read','查看','文章','',2,1,1,'','',0,0),(96,92,'admin/article/del','删除','文章','',2,1,1,'','',0,0),(97,6,'admin/gallery_cate/datalist','图集分类','图集分类','',1,1,1,'','',0,0),(98,97,'admin/gallery_cate/add','新建','图集分类','',2,1,1,'','',0,0),(99,97,'admin/gallery_cate/edit','编辑','图集分类','',2,1,1,'','',0,0),(100,97,'admin/gallery_cate/del','删除','图集分类','',2,1,1,'','',0,0),(101,6,'admin/gallery/datalist','图集列表','图集','',1,1,1,'','',0,0),(102,101,'admin/gallery/add','新建','图集','',2,1,1,'','',0,0),(103,101,'admin/gallery/edit','编辑','图集','',2,1,1,'','',0,0),(104,101,'admin/gallery/read','查看','图集','',2,1,1,'','',0,0),(105,101,'admin/gallery/del','删除','图集','',2,1,1,'','',0,0),(106,0,'','图书管理','图书管理','ri-book-fill',1,0,1,'','',1699443910,0),(107,119,'teach/type/index','图书类别','图书类别','',1,0,1,'','',1699443963,0),(114,106,'teach/book/index','图书列表','图书列表','',1,0,1,'','',1700382023,0),(115,116,'teach/cart/index','购物车','购物车','',1,0,1,'','',1701522923,0),(116,0,'','定单管理','定单','ri-list-unordered',1,0,1,'','',1701523211,0),(117,1,'teach/user/index','用户管理','用户列表','',1,0,1,'','',1701523397,0),(118,116,'teach/order/buyer','我的买单','我的买单','',1,2,1,'','',1726382871,0),(119,0,'','字典管理','字典管理','ri-table-fill',1,0,1,'','',1726383506,0),(120,119,'teach/publisher/index','出版社管理','出版社管理','',1,0,1,'','',1726383670,0),(121,116,'teach/address/index','地址管理','地址管理','',1,0,1,'','',1726384417,0),(122,116,'teach/order/seller','我的卖单','我的卖单','',1,0,1,'','',1726992344,0),(126,0,'','日常中心','日常中心','ri-github-line',1,8,1,'','',1728795798,0),(128,126,'qzz/leave/index','请假申请','请假','ri-github-line',1,0,1,'','',1728796278,0),(129,126,'qzz/trip/index','出差申请','出差','ri-github-line',1,0,1,'','',1728796293,0),(130,126,'qzz/viewTask/index','查看任务','任务','ri-github-line',1,0,1,'','',1728796323,0),(131,0,'','打卡中心','打卡中心','ri-github-line',1,7,1,'','',1728796370,0),(132,131,'qzz/signIn/index','签到','签到','ri-github-line',1,0,1,'','',1728796420,0),(133,131,'qzz/signOut/index','签退','签退','ri-github-line',1,0,1,'','',1728796438,0),(134,0,'','日志管理','日志管理','ri-github-line',1,12,1,'','',1728796816,0),(135,134,'qzz/attendanceLog/index','考勤日志','考勤日志','ri-github-line',1,0,1,'','',1728797062,0),(139,0,'','工作管理','工作管理','ri-github-line',1,9,1,'','',1728798880,0),(140,139,'qzz/releaseTask/index','发布任务','发布任务','ri-github-line',1,0,1,'','',1728798929,0),(142,134,'	qzz/taskLog/index','任务日志','任务日志','ri-github-line',1,0,1,'','',1728799036,0),(143,0,'','日常审批','日常审批','ri-github-line',1,11,1,'','',1730105411,0),(144,143,'qzz/leave_approval/index','请假审批','请假审批','ri-github-line',1,0,1,'','',1730105501,0),(145,143,'qzz/trip_approval/index','出差审批','出差审批','ri-github-line',1,0,1,'','',1730105521,0);
/*!40000 ALTER TABLE `cms_admin_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_article`
--

DROP TABLE IF EXISTS `cms_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_article` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cate_id` int NOT NULL DEFAULT '0' COMMENT '所属分类',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '标题',
  `desc` varchar(1000) DEFAULT '' COMMENT '摘要',
  `thumb` int NOT NULL DEFAULT '0' COMMENT '缩略图:附件id',
  `original` int NOT NULL DEFAULT '0' COMMENT '是否原创:1是,0否',
  `origin` varchar(255) NOT NULL DEFAULT '' COMMENT '来源或作者',
  `origin_url` varchar(255) NOT NULL DEFAULT '' COMMENT '来源地址',
  `content` text NOT NULL COMMENT '内容',
  `md_content` text NOT NULL COMMENT 'markdown内容',
  `read` int NOT NULL DEFAULT '0' COMMENT '阅读量',
  `type` tinyint NOT NULL DEFAULT '0' COMMENT '属性:1精华,2热门,3推荐',
  `is_home` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否首页显示:0否,1是',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态:1正常,0下架',
  `admin_id` int unsigned NOT NULL DEFAULT '0' COMMENT '创建人',
  `create_time` int unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  `delete_time` int unsigned NOT NULL DEFAULT '0' COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='文章::crud';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_article`
--

LOCK TABLES `cms_article` WRITE;
/*!40000 ALTER TABLE `cms_article` DISABLE KEYS */;
INSERT INTO `cms_article` (`id`, `cate_id`, `title`, `desc`, `thumb`, `original`, `origin`, `origin_url`, `content`, `md_content`, `read`, `type`, `is_home`, `sort`, `status`, `admin_id`, `create_time`, `update_time`, `delete_time`) VALUES (1,1,'勾股CMS——轻量级、高性能极速后台开发框架','勾股CMS是一套基于ThinkPHP6 + Layui + MySql打造的轻量级、高性能极速后台开发框架。通用型的后台权限管理框架，极低门槛、操作简单、开箱即用。系统易于功能扩展，代码维护，方便二次开发，让开发者更专注于业务深度需求的开发，帮助开发者简单高效降低二次开发成本。',1,0,'','','<p>勾股CMS是一套基于ThinkPHP6 + Layui + MySql打造的轻量级、高性能极速后台开发框架。通用型的后台权限管理框架，极低门槛、操作简单、开箱即用。系统易于功能扩展，代码维护，方便二次开发，让开发者更专注于业务深度需求的开发，帮助开发者简单高效降低二次开发成本。</p>\n<p><img src=\"https://blog.gougucms.com/storage/image/202109/1630457997502502.png\" /></p>','勾股CMS是一套基于ThinkPHP6 + Layui + MySql打造的轻量级、高性能极速后台开发框架。通用型的后台权限管理框架，极低门槛、操作简单、开箱即用。系统易于功能扩展，代码维护，方便二次开发，让开发者更专注于业务深度需求的开发，帮助开发者简单高效降低二次开发成本。',0,2,1,0,1,1,1625071256,1650811576,0),(2,1,'勾股BLOG——简约，易用开源的个人博客系统','勾股BLOG是一款实用的开源免费的个人博客系统。集成了系统管理、基础数据、博客文章、博客动态、语雀知识库、用户管理、访问统计等功能。具有简约，易用，内存占用低等特点，可以用来做个人博客，工作室官网，自...',2,0,'','','<p>勾股BLOG是一款实用的开源免费的个人博客系统。集成了系统管理、基础数据、博客文章、博客动态、语雀知识库、用户管理、访问统计等功能。具有简约，易用，内存占用低等特点，可以用来做个人博客，工作室官网，自媒体官网等网站，二次开发之后也可以作为资讯、展品展示等网站。</p>\n<p><img src=\"https://blog.gougucms.com/storage/image/b1.png\" /></p>','勾股BLOG是一款实用的开源免费的个人博客系统。集成了系统管理、基础数据、博客文章、博客动态、语雀知识库、用户管理、访问统计等功能。具有简约，易用，内存占用低等特点，可以用来做个人博客，工作室官网，自媒体官网等网站，二次开发之后也可以作为资讯、展品展示等网站。',0,0,1,0,1,1,1650811439,1650811624,1725757763),(3,1,'勾股OA——实用的开源的企业办公系统框架','勾股OA是一款实用的开源免费的企业办公系统框架。它集成了系统设置、人事管理、消息管理、审批管理、日常办公、财务管理等基础模块。系统简约，易于功能扩展，方便二次开发，让开发者更专注于业务深度需求的开发，...',3,0,'','','<p>勾股OA是一款实用的开源免费的企业办公系统框架。它集成了系统设置、人事管理、消息管理、审批管理、日常办公、财务管理等基础模块。系统简约，易于功能扩展，方便二次开发，让开发者更专注于业务深度需求的开发，通过二次开发之后可以用来做CRM，ERP，业务管理等系统。</p>\n<p><img src=\"https://oa.gougucms.com/storage/image/oa1.png\" /></p>','勾股OA是一款实用的开源免费的企业办公系统框架。它集成了系统设置、人事管理、消息管理、审批管理、日常办公、财务管理等基础模块。系统简约，易于功能扩展，方便二次开发，让开发者更专注于业务深度需求的开发，通过二次开发之后可以用来做CRM，ERP，业务管理等系统。',0,0,1,0,1,1,1650811502,1650811709,0),(4,1,'勾股DEV——研发管理与团队协作的工具软件','勾股DEV是一款专为IT行业研发团队打造的智能化项目管理与团队协作的工具软件，可以在线管理团队的工作、项目和任务，覆盖从需求提出到研发完成上线整个过程的项目协作。',4,0,'','','<p>勾股DEV是一款专为IT行业研发团队打造的智能化项目管理与团队协作的工具软件，可以在线管理团队的工作、项目和任务，覆盖从需求提出到研发完成上线整个过程的项目协作。</p>\n<p><img src=\"https://dev.gougucms.com/storage/202204/dev2.png\" /></p>','勾股DEV是一款专为IT行业研发团队打造的智能化项目管理与团队协作的工具软件，可以在线管理团队的工作、项目和任务，覆盖从需求提出到研发完成上线整个过程的项目协作。',0,0,1,0,1,1,1650811542,1650811682,1725757746),(5,1,'1','1',24,0,'','','<p>11</p>','',0,1,1,0,1,1,1726579583,0,1726579588);
/*!40000 ALTER TABLE `cms_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_article_cate`
--

DROP TABLE IF EXISTS `cms_article_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_article_cate` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int NOT NULL DEFAULT '0' COMMENT '父类ID',
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '分类名称',
  `keywords` varchar(255) DEFAULT '' COMMENT '关键字',
  `desc` varchar(1000) DEFAULT '' COMMENT '描述',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `create_time` int unsigned NOT NULL DEFAULT '0' COMMENT '添加时间',
  `update_time` int unsigned NOT NULL DEFAULT '0' COMMENT '修改时间',
  `delete_time` int unsigned NOT NULL DEFAULT '0' COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='文章分类::crud';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_article_cate`
--

LOCK TABLES `cms_article_cate` WRITE;
/*!40000 ALTER TABLE `cms_article_cate` DISABLE KEYS */;
INSERT INTO `cms_article_cate` (`id`, `pid`, `title`, `keywords`, `desc`, `sort`, `create_time`, `update_time`, `delete_time`) VALUES (1,0,'动态网站开发','网站开发','左手ThinkPHP，右手LayUI',0,1610196442,1725757721,0);
/*!40000 ALTER TABLE `cms_article_cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_article_keywords`
--

DROP TABLE IF EXISTS `cms_article_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_article_keywords` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `aid` int unsigned NOT NULL DEFAULT '0' COMMENT '文章ID',
  `keywords_id` int unsigned NOT NULL DEFAULT '0' COMMENT '关联关键字id',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：-1删除 0禁用 1启用',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `aid` (`aid`) USING BTREE,
  KEY `inid` (`keywords_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='文章关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_article_keywords`
--

LOCK TABLES `cms_article_keywords` WRITE;
/*!40000 ALTER TABLE `cms_article_keywords` DISABLE KEYS */;
INSERT INTO `cms_article_keywords` (`id`, `aid`, `keywords_id`, `status`, `create_time`) VALUES (1,1,1,1,1610198553),(2,2,2,1,1610198553),(3,3,3,1,1610198553),(4,4,4,1,1610198553),(5,5,3,1,1726579583),(6,5,2,1,1726579583);
/*!40000 ALTER TABLE `cms_article_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_attendance_records`
--

DROP TABLE IF EXISTS `cms_attendance_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_attendance_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `check_in_time` datetime DEFAULT NULL,
  `check_out_time` datetime DEFAULT NULL,
  `overtime_hours` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `is_deleted` tinyint DEFAULT NULL,
  `is_late` tinyint DEFAULT NULL COMMENT '1迟到 0未迟到',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_attendance_records`
--

LOCK TABLES `cms_attendance_records` WRITE;
/*!40000 ALTER TABLE `cms_attendance_records` DISABLE KEYS */;
INSERT INTO `cms_attendance_records` (`id`, `user_id`, `check_in_time`, `check_out_time`, `overtime_hours`, `created_at`, `is_deleted`, `is_late`) VALUES (79,11,'2025-03-22 08:14:47','2025-03-22 20:18:20','1h58min','2025-03-22 00:14:47',0,0),(82,11,'2025-03-24 08:42:07',NULL,NULL,'2025-03-24 00:42:07',0,0),(81,11,'2025-03-25 09:49:20','2025-03-25 21:51:46','3h44min','2025-03-25 01:49:20',0,1),(84,11,'2025-03-26 08:38:33','2025-03-26 20:40:28','2h21min','2025-03-26 00:38:33',0,0),(85,12,'2025-03-26 08:52:59',NULL,NULL,'2025-03-26 00:52:59',0,0);
/*!40000 ALTER TABLE `cms_attendance_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book`
--

DROP TABLE IF EXISTS `cms_book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `book_name` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL COMMENT '封面地址',
  `book_no` varchar(255) DEFAULT NULL,
  `publisher` varchar(255) DEFAULT NULL,
  `summary` text,
  `status` char(1) DEFAULT '1' COMMENT '上下架',
  `number` int DEFAULT '0' COMMENT '数量',
  `price` decimal(10,2) DEFAULT NULL,
  `result` char(1) DEFAULT '0' COMMENT '审核',
  `create_time` int DEFAULT NULL,
  `update_time` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book`
--

LOCK TABLES `cms_book` WRITE;
/*!40000 ALTER TABLE `cms_book` DISABLE KEYS */;
INSERT INTO `cms_book` (`id`, `type_id`, `user_id`, `book_name`, `url`, `book_no`, `publisher`, `summary`, `status`, `number`, `price`, `result`, `create_time`, `update_time`) VALUES (41,7,7,'大学英语','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','ISBN-110','北京大学出版社','','1',0,21.00,'2',NULL,NULL),(42,7,7,'计算机基础','','ISBN-111','人民出版社','<p>1111</p>','1',0,31.00,'1',NULL,NULL),(21,7,4,'计算机导论','','ISBN-112','北京大学出版社','<p>dddd</p>','1',1,29.00,'1',NULL,NULL),(22,7,7,'Python基础','/storage/202312/640e17b77acc6d45beb9d6372c7e0d59.png','ISBN-113','清华大学出版社',NULL,'1',3,33.00,'1',NULL,NULL),(23,7,7,'动态网站开发','/storage/202312/640e17b77acc6d45beb9d6372c7e0d59.png','ISBN-114','清华大学出版社',NULL,'1',3,25.00,'1',NULL,NULL),(29,19,4,'Java语言程序设计','/storage/202312/640e17b77acc6d45beb9d6372c7e0d59.png','ISBN-115','北京大学出版社',NULL,'0',3,31.00,'1',NULL,NULL),(52,7,7,'C++程序设计','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','ISBN-116','人民出版社','<p>1111991</p>','1',10,99.00,'1',NULL,NULL);
/*!40000 ALTER TABLE `cms_book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book_address`
--

DROP TABLE IF EXISTS `cms_book_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book_address` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `is_default` char(1) DEFAULT '0' COMMENT '默认地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book_address`
--

LOCK TABLES `cms_book_address` WRITE;
/*!40000 ALTER TABLE `cms_book_address` DISABLE KEYS */;
INSERT INTO `cms_book_address` (`id`, `user_id`, `address`, `name`, `phone`, `is_default`) VALUES (13,6,'江西省南昌华东交通大学南区','曾辉','110','0'),(14,6,'广东省深圳华东交通大学北区','曾辉','110','1');
/*!40000 ALTER TABLE `cms_book_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book_cart`
--

DROP TABLE IF EXISTS `cms_book_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book_cart` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `seller_id` int DEFAULT NULL COMMENT '商家ID',
  `order_no` varchar(255) DEFAULT NULL COMMENT '订单号为空表示还没有发段',
  `book_id` int DEFAULT NULL,
  `num` int DEFAULT NULL,
  `money` decimal(10,2) DEFAULT NULL,
  `status` char(1) DEFAULT '0' COMMENT '0 末发货  1 已发货  2 已收货',
  PRIMARY KEY (`cart_id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book_cart`
--

LOCK TABLES `cms_book_cart` WRITE;
/*!40000 ALTER TABLE `cms_book_cart` DISABLE KEYS */;
INSERT INTO `cms_book_cart` (`cart_id`, `user_id`, `seller_id`, `order_no`, `book_id`, `num`, `money`, `status`) VALUES (47,6,4,'2024092222175',21,1,9.00,'0'),(46,6,7,'2024092243411',52,1,99.00,'0'),(45,6,4,'2024092273235',29,1,31.00,'1'),(44,6,7,'2024092273235',52,1,99.00,'2'),(41,6,7,'2024092244318',52,1,99.00,'0'),(42,6,4,'2024092244318',29,2,31.00,'0'),(43,6,4,'2024092244318',21,1,9.00,'0'),(48,6,4,'2024092295269',21,1,9.00,'1'),(49,6,4,'2024092219571',21,1,9.00,'1');
/*!40000 ALTER TABLE `cms_book_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book_city`
--

DROP TABLE IF EXISTS `cms_book_city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book_city` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pid` int DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book_city`
--

LOCK TABLES `cms_book_city` WRITE;
/*!40000 ALTER TABLE `cms_book_city` DISABLE KEYS */;
INSERT INTO `cms_book_city` (`id`, `pid`, `name`) VALUES (1,0,'江西省'),(2,0,'广东省'),(3,0,'浙江省'),(4,1,'南昌'),(5,1,'九江'),(6,1,'赣州'),(7,2,'深圳'),(8,2,'广州'),(9,3,'福州');
/*!40000 ALTER TABLE `cms_book_city` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book_order`
--

DROP TABLE IF EXISTS `cms_book_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book_order` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `order_no` varchar(20) DEFAULT NULL,
  `money` decimal(10,2) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `order_date` int DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book_order`
--

LOCK TABLES `cms_book_order` WRITE;
/*!40000 ALTER TABLE `cms_book_order` DISABLE KEYS */;
INSERT INTO `cms_book_order` (`id`, `user_id`, `order_no`, `money`, `address`, `name`, `order_date`, `phone`) VALUES (33,6,'2024092273235',130.00,'广东省深圳华东交通大学北区','曾辉',1726995366,'110'),(32,6,'2024092244318',170.00,'广东省深圳华东交通大学北区','曾辉',1726995233,'110'),(34,6,'2024092243411',99.00,'广东省深圳华东交通大学北区','曾辉',1726995456,'110'),(35,6,'2024092222175',9.00,'江西省南昌华东交通大学南区','曾辉',1727004942,'110'),(36,6,'2024092295269',9.00,'江西省南昌华东交通大学南区','曾辉',1727005074,'110'),(37,6,'2024092219571',9.00,'江西省南昌华东交通大学南区','曾辉',1727005103,'110');
/*!40000 ALTER TABLE `cms_book_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book_publisher`
--

DROP TABLE IF EXISTS `cms_book_publisher`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book_publisher` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `sort` int DEFAULT NULL,
  `status` char(1) DEFAULT '1',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book_publisher`
--

LOCK TABLES `cms_book_publisher` WRITE;
/*!40000 ALTER TABLE `cms_book_publisher` DISABLE KEYS */;
INSERT INTO `cms_book_publisher` (`id`, `name`, `sort`, `status`) VALUES (1,'人民出版社',1,'0'),(2,'北京大学出版社',2,'1'),(3,'中国人民大学出版社',3,'1'),(4,'高等教育出版社',4,'1'),(5,'北京师范大学出版社',5,'1'),(6,'外语教学与研究出版社',6,'1'),(7,'上海外语教学出版社',7,'1'),(8,'电子工业出版社',8,'1'),(9,'机械工业出版社',9,'1'),(10,'北京大学出版社',10,'1'),(11,'清华大学出版社',11,'1'),(12,'武汉大学出版社',12,'1');
/*!40000 ALTER TABLE `cms_book_publisher` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book_type`
--

DROP TABLE IF EXISTS `cms_book_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(255) DEFAULT NULL,
  `create_time` int DEFAULT '0',
  `desc` text,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book_type`
--

LOCK TABLES `cms_book_type` WRITE;
/*!40000 ALTER TABLE `cms_book_type` DISABLE KEYS */;
INSERT INTO `cms_book_type` (`id`, `type_name`, `create_time`, `desc`) VALUES (7,'IT科技',1699234707,'11'),(19,'热门考试',1700382126,''),(26,'教育培训',1700382126,NULL),(27,'少儿童书',1700382126,NULL),(28,'文说小说',1700392121,NULL),(29,'经管投资',1726393047,'');
/*!40000 ALTER TABLE `cms_book_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_book_type_2`
--

DROP TABLE IF EXISTS `cms_book_type_2`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_book_type_2` (
  `id` int DEFAULT NULL,
  `type_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `create_time` int DEFAULT NULL,
  `desc` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_book_type_2`
--

LOCK TABLES `cms_book_type_2` WRITE;
/*!40000 ALTER TABLE `cms_book_type_2` DISABLE KEYS */;
INSERT INTO `cms_book_type_2` (`id`, `type_name`, `create_time`, `desc`) VALUES (7,'IT科技',1699234707,'11'),(19,'热门考试',1700382126,''),(26,'教育培训',1700382126,NULL),(27,'少儿童书',1700382126,NULL),(28,'文说小说',1700392121,NULL),(29,'经管投资',1726393047,'');
/*!40000 ALTER TABLE `cms_book_type_2` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_brand`
--

DROP TABLE IF EXISTS `cms_brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_brand` (
  `id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(255) DEFAULT NULL,
  `producer` varchar(255) DEFAULT NULL,
  `introd` text,
  `join_time` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_brand`
--

LOCK TABLES `cms_brand` WRITE;
/*!40000 ALTER TABLE `cms_brand` DISABLE KEYS */;
INSERT INTO `cms_brand` (`id`, `brand_name`, `producer`, `introd`, `join_time`) VALUES (1,'探路者444','北京公司','',1699234707),(2,'77',NULL,'',NULL),(4,'77',NULL,'',1700709077);
/*!40000 ALTER TABLE `cms_brand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_build`
--

DROP TABLE IF EXISTS `cms_build`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_build` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_build`
--

LOCK TABLES `cms_build` WRITE;
/*!40000 ALTER TABLE `cms_build` DISABLE KEYS */;
INSERT INTO `cms_build` (`id`, `name`, `user_id`) VALUES (1,'1栋',NULL);
/*!40000 ALTER TABLE `cms_build` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_class_type`
--

DROP TABLE IF EXISTS `cms_class_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_class_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=778 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_class_type`
--

LOCK TABLES `cms_class_type` WRITE;
/*!40000 ALTER TABLE `cms_class_type` DISABLE KEYS */;
INSERT INTO `cms_class_type` (`id`, `name`) VALUES (1,'qzz'),(666,'多媒体'),(777,'普通'),(4,'多媒体'),(5,'普通'),(6,'多媒体'),(7,'普通'),(8,'多媒体'),(9,'普通');
/*!40000 ALTER TABLE `cms_class_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_config`
--

DROP TABLE IF EXISTS `cms_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_config` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '配置名称',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '配置标识',
  `content` text COMMENT '配置内容',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：-1删除 0禁用 1启用',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_config`
--

LOCK TABLES `cms_config` WRITE;
/*!40000 ALTER TABLE `cms_config` DISABLE KEYS */;
INSERT INTO `cms_config` (`id`, `title`, `name`, `content`, `status`, `create_time`, `update_time`) VALUES (1,'网站配置','web','a:13:{s:2:\"id\";s:1:\"1\";s:11:\"admin_title\";s:9:\"勾股CMS\";s:5:\"title\";s:9:\"勾股cms\";s:4:\"logo\";s:39:\"/static/admin/images/nonepic360x360.jpg\";s:4:\"file\";s:0:\"\";s:6:\"domain\";s:24:\"https://www.gougucms.com\";s:3:\"icp\";s:23:\"粤ICP备1xxxxxx11号-1\";s:8:\"keywords\";s:9:\"勾股cms\";s:5:\"beian\";s:29:\"粤公网安备1xxxxxx11号-1\";s:4:\"desc\";s:258:\"勾股CMS是一套基于ThinkPHP6 + Layui + MySql打造的轻量级、高性能快速建站的内容管理系统。后台管理模块，一目了然，操作简单，通用型后台权限管理框架，紧随潮流、极低门槛、开箱即用。           \";s:4:\"code\";s:0:\"\";s:9:\"copyright\";s:39:\"© 2022 gougucms.com Apache-2.0 license\";s:7:\"version\";s:6:\"2.0.18\";}',1,1612514630,1645057819),(2,'邮箱配置','email','a:8:{s:2:\"id\";s:1:\"2\";s:4:\"smtp\";s:11:\"smtp.qq.com\";s:9:\"smtp_port\";s:3:\"465\";s:9:\"smtp_user\";s:15:\"gougucms@qq.com\";s:8:\"smtp_pwd\";s:6:\"123456\";s:4:\"from\";s:24:\"勾股CMS系统管理员\";s:5:\"email\";s:18:\"admin@gougucms.com\";s:8:\"template\";s:122:\"<p>勾股CMS是一套基于ThinkPHP6 + Layui + MySql打造的轻量级、高性能快速建站的内容管理系统。</p>\";}',1,1612521657,1619088538),(3,'微信配置','wechat','a:11:{s:2:\"id\";s:1:\"3\";s:5:\"token\";s:8:\"GOUGUCMS\";s:14:\"login_back_url\";s:49:\"https://www.gougucms.com/wechat/index/getChatInfo\";s:5:\"appid\";s:18:\"wxdf96xxxx7cd6f0c5\";s:9:\"appsecret\";s:32:\"1dbf319a4f0dfed7xxxxfd1c7dbba488\";s:5:\"mchid\";s:10:\"151xxxx331\";s:11:\"secrect_key\";s:29:\"gougucmsxxxxhumabcxxxxjixxxng\";s:8:\"cert_url\";s:13:\"/extend/cert/\";s:12:\"pay_back_url\";s:42:\"https://www.gougucms.com/wxappv1/wx/notify\";s:9:\"xcx_appid\";s:18:\"wxdf96xxxx9cd6f0c5\";s:13:\"xcx_appsecret\";s:28:\"gougucmsxxxxhunangdmabcxxxng\";}',1,1612522314,1613789058),(4,'Api Token配置','token','a:5:{s:2:\"id\";s:1:\"5\";s:3:\"iss\";s:16:\"www.gougucms.com\";s:3:\"aud\";s:8:\"gougucms\";s:7:\"secrect\";s:8:\"GOUGUCMS\";s:7:\"exptime\";s:4:\"3600\";}',1,1627313142,1627376290),(5,'其他配置','other','a:4:{s:2:\"id\";s:1:\"5\";s:6:\"author\";s:15:\"勾股工作室\";s:7:\"version\";s:7:\"v2.0.16\";s:6:\"editor\";s:1:\"1\";}',1,1613725791,1645107069);
/*!40000 ALTER TABLE `cms_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_data`
--

DROP TABLE IF EXISTS `cms_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_data` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_data`
--

LOCK TABLES `cms_data` WRITE;
/*!40000 ALTER TABLE `cms_data` DISABLE KEYS */;
INSERT INTO `cms_data` (`id`, `name`, `parent_id`) VALUES (1,'江西省',0),(2,'南昌市',1),(3,'赣州',1);
/*!40000 ALTER TABLE `cms_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_department`
--

DROP TABLE IF EXISTS `cms_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_department` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL DEFAULT '' COMMENT '部门名称',
  `pid` int unsigned NOT NULL DEFAULT '0' COMMENT '上级部门id',
  `leader_id` int unsigned NOT NULL DEFAULT '0' COMMENT '部门负责人ID',
  `phone` varchar(60) NOT NULL DEFAULT '' COMMENT '部门联系电话',
  `remark` varchar(1000) DEFAULT '' COMMENT '备注',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：-1删除 0禁用 1启用',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='部门组织';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_department`
--

LOCK TABLES `cms_department` WRITE;
/*!40000 ALTER TABLE `cms_department` DISABLE KEYS */;
INSERT INTO `cms_department` (`id`, `title`, `pid`, `leader_id`, `phone`, `remark`, `status`, `create_time`, `update_time`) VALUES (1,'勾股科技',0,0,'13688888888','',1,0,0),(2,'广州总公司',1,0,'13688888889','',1,0,0),(3,'人事部',2,0,'13688888898','',1,0,0),(4,'财务部',2,0,'13688888898','',1,0,0),(5,'市场部',2,0,'13688888978','',1,0,0),(6,'销售部',2,0,'13688889868','',1,0,0),(7,'技术部',2,0,'13688898858','',1,0,0),(8,'客服部',2,0,'13688988848','',1,0,0),(9,'销售一部',6,0,'13688998838','',1,0,0),(10,'销售二部',6,0,'13688999828','',1,0,0),(11,'深圳分公司',1,0,'13688999918','',1,0,0),(12,'人事部',11,0,'13688888886','',1,0,0),(13,'市场部',11,0,'13688888886','',1,0,0),(14,'财务部',11,0,'13688888876','',1,0,0),(15,'销售部',11,0,'13688888666','',1,0,0);
/*!40000 ALTER TABLE `cms_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_file`
--

DROP TABLE IF EXISTS `cms_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_file` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `module` varchar(15) NOT NULL DEFAULT '' COMMENT '所属模块',
  `sha1` varchar(60) NOT NULL COMMENT 'sha1',
  `md5` varchar(60) NOT NULL COMMENT 'md5',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '原始文件名',
  `filename` varchar(255) NOT NULL DEFAULT '' COMMENT '文件名',
  `filepath` varchar(255) NOT NULL DEFAULT '' COMMENT '文件路径+文件名',
  `filesize` int NOT NULL DEFAULT '0' COMMENT '文件大小',
  `fileext` varchar(10) NOT NULL DEFAULT '' COMMENT '文件后缀',
  `mimetype` varchar(100) NOT NULL DEFAULT '' COMMENT '文件类型',
  `group_id` int unsigned NOT NULL DEFAULT '0' COMMENT '文件分组ID',
  `user_id` int unsigned NOT NULL DEFAULT '0' COMMENT '上传会员ID',
  `uploadip` varchar(15) NOT NULL DEFAULT '' COMMENT '上传IP',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0未审核1已审核-1不通过',
  `create_time` int NOT NULL DEFAULT '0',
  `admin_id` int NOT NULL COMMENT '审核者id',
  `delete_time` int NOT NULL DEFAULT '0' COMMENT '删除时间',
  `audit_time` int NOT NULL DEFAULT '0' COMMENT '审核时间',
  `action` varchar(50) NOT NULL DEFAULT '' COMMENT '来源模块功能',
  `use` varchar(255) DEFAULT NULL COMMENT '用处',
  `download` int NOT NULL DEFAULT '0' COMMENT '下载量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='文件表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_file`
--

LOCK TABLES `cms_file` WRITE;
/*!40000 ALTER TABLE `cms_file` DISABLE KEYS */;
INSERT INTO `cms_file` (`id`, `module`, `sha1`, `md5`, `name`, `filename`, `filepath`, `filesize`, `fileext`, `mimetype`, `group_id`, `user_id`, `uploadip`, `status`, `create_time`, `admin_id`, `delete_time`, `audit_time`, `action`, `use`, `download`) VALUES (1,'admin','5125347886f07f48f7003825660117039eb8784f','563e5e8f48e607ed54461796b0cb4844','f95982689eb222b84e999122a50b3780.jpg.jpg','f95982689eb222b84e999122a50b3780.jpg','https://blog.gougucms.com/storage/202202/f95982689eb222b84e999122a50b3780.jpg',62609,'jpg','image/jpeg',0,1,'127.0.0.1',1,1645057433,1,0,1645057433,'upload','thumb',0),(2,'admin','5125347886f07f48f7003825660117039eb8784f','563e5e8f48e607ed54461796b0cb4844','e729477de18e3be7e7eb4ec7fe2f821e.jpg','e729477de18e3be7e7eb4ec7fe2f821e.jpg','https://blog.gougucms.com/storage/202202/e729477de18e3be7e7eb4ec7fe2f821e.jpg',62609,'jpg','image/jpeg',0,1,'127.0.0.1',1,1645057433,1,0,1645057433,'upload','thumb',0),(3,'admin','5125347886f07f48f7003825660117039eb8784f','563e5e8f48e607ed54461796b0cb4844','1193f7a1585b9f6e8a97ae17718018b3.jpg','images/1193f7a1585b9f6e8a97ae17718018b3.jpg','https://blog.gougucms.com/storage/202204/1193f7a1585b9f6e8a97ae17718018b3.jpg',62609,'jpg','image/jpeg',0,1,'127.0.0.1',1,1645057433,1,0,1645057433,'upload','thumb',0),(4,'admin','5125347886f07f48f7003825660117039eb8784f','563e5e8f48e607ed54461796b0cb4844','0f22a5ba4797b2fa22049ea73e6f779c.jpg','images/0f22a5ba4797b2fa22049ea73e6f779c.jpg','https://blog.gougucms.com/storage/202202/0f22a5ba4797b2fa22049ea73e6f779c.jpg',62609,'jpg','image/jpeg',0,1,'127.0.0.1',1,1645057433,1,0,1645057433,'upload','thumb',0),(5,'admin','b96c9d8818988657e422c1265d9df87774403b51','7d5c38fc70644080a39a21460ab47ea7','2023.1学期课表.xlsx','202311/7d5c38fc70644080a39a21460ab47ea7.xlsx','/storage/202311/7d5c38fc70644080a39a21460ab47ea7.xlsx',30575,'xlsx','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',0,1,'127.0.0.1',1,1699194428,1,1701603633,1699194428,'upload','thumb',0),(6,'admin','c064ac922d6f2911250bf170350493a17def6a8c','5ad9dc34698eae871ab303b2ce5f7db6','1.jpg','202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg','/storage/202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg',80894,'jpg','image/jpeg',0,4,'127.0.0.1',1,1700393936,4,1701603635,1700393936,'upload','thumb',0),(7,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1700394486,4,1701603630,1700394486,'upload','thumb',0),(8,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1700398136,4,1701603628,1700398136,'upload','thumb',0),(9,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1700398199,4,1701603624,1700398199,'upload','thumb',0),(10,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1700398380,4,1701603622,1700398380,'upload','thumb',0),(11,'admin','c064ac922d6f2911250bf170350493a17def6a8c','5ad9dc34698eae871ab303b2ce5f7db6','1.jpg','202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg','/storage/202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg',80894,'jpg','image/jpeg',0,2,'127.0.0.1',1,1700403611,2,1701603626,1700403611,'upload','thumb',0),(12,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,2,'127.0.0.1',1,1700403682,2,1701603619,1700403682,'upload','thumb',0),(13,'admin','c064ac922d6f2911250bf170350493a17def6a8c','5ad9dc34698eae871ab303b2ce5f7db6','1.jpg','202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg','/storage/202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg',80894,'jpg','image/jpeg',0,2,'127.0.0.1',1,1700403754,2,1701603617,1700403754,'upload','thumb',0),(14,'admin','c064ac922d6f2911250bf170350493a17def6a8c','5ad9dc34698eae871ab303b2ce5f7db6','1.jpg','202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg','/storage/202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg',80894,'jpg','image/jpeg',0,4,'127.0.0.1',1,1700404239,4,1701603611,1700404239,'upload','thumb',0),(15,'admin','c064ac922d6f2911250bf170350493a17def6a8c','5ad9dc34698eae871ab303b2ce5f7db6','1.jpg','202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg','/storage/202311/5ad9dc34698eae871ab303b2ce5f7db6.jpg',80894,'jpg','image/jpeg',0,4,'127.0.0.1',1,1700437642,4,1701603615,1700437642,'upload','thumb',0),(16,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,2,'127.0.0.1',1,1700444249,2,1701603609,1700444249,'upload','thumb',0),(17,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,2,'127.0.0.1',1,1700444270,2,1701603604,1700444270,'upload','thumb',0),(18,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202311/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202311/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1700449395,4,1701603607,1700449395,'upload','thumb',0),(19,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202312/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202312/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1702257472,4,1725709142,1702257472,'upload','thumb',0),(20,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202312/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202312/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1702257494,4,1725709140,1702257494,'upload','thumb',0),(21,'admin','69c52134a0d64c05c01c439e30c9b60749cb57c1','640e17b77acc6d45beb9d6372c7e0d59','上课时间表.png','202312/640e17b77acc6d45beb9d6372c7e0d59.png','/storage/202312/640e17b77acc6d45beb9d6372c7e0d59.png',70922,'png','image/png',0,4,'127.0.0.1',1,1702257525,4,1725709137,1702257525,'upload','thumb',0),(24,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,1,'127.0.0.1',1,1726579579,1,0,1726579579,'upload','thumb',0),(25,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726579610,2,0,1726579610,'upload','thumb',0),(26,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726579690,2,0,1726579690,'upload','thumb',0),(27,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726580544,2,0,1726580544,'upload','thumb',0),(28,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726580653,2,0,1726580653,'upload','thumb',0),(29,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726580830,2,0,1726580830,'upload','thumb',0),(30,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726580963,2,0,1726580963,'upload','thumb',0),(31,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726580992,2,0,1726580992,'upload','thumb',0),(32,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726581030,2,0,1726581030,'upload','thumb',0),(33,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726581110,2,0,1726581110,'upload','thumb',0),(34,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726581246,2,0,1726581246,'upload','thumb',0),(35,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726581281,2,0,1726581281,'upload','thumb',0),(36,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726581416,2,0,1726581416,'upload','thumb',0),(37,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726639031,2,0,1726639031,'upload','thumb',0),(38,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726639177,2,0,1726639177,'upload','thumb',0),(39,'admin','b2470e8aca298384032429df13e0e023cba7ed26','0c88c3c22eed782f72a6e6f784a2ce36','1.jpg','202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg','/storage/202409/0c88c3c22eed782f72a6e6f784a2ce36.jpg',1150,'jpg','image/jpeg',0,2,'127.0.0.1',1,1726649375,2,0,1726649375,'upload','thumb',0),(40,'admin','d1f047e568dff26f0a57ca77e095d5b9f715a741','9df5433cac9faf1f499eda1d4ee2d8b5','上课时间表.jpg','202409/9df5433cac9faf1f499eda1d4ee2d8b5.jpg','/storage/202409/9df5433cac9faf1f499eda1d4ee2d8b5.jpg',76131,'jpg','image/jpeg',0,4,'127.0.0.1',1,1726753026,4,0,1726753026,'upload','thumb',0),(41,'admin','9ad21a61c334cf708cd45f43e84540c216fa7d79','a4974b4e7540542a308559f8be22641f','mkbhd-black-3840x2160-17212.png','202410/a4974b4e7540542a308559f8be22641f.png','/storage/202410/a4974b4e7540542a308559f8be22641f.png',329579,'png','image/png',0,11,'127.0.0.1',1,1729656330,11,0,1729656330,'upload','thumb',0),(42,'admin','ab00a4de9f2b34dd48752476688a0e416d507029','297e7c21be438a8209f9c87a730ca74f','Capture001.png','202410/297e7c21be438a8209f9c87a730ca74f.png','/storage/202410/297e7c21be438a8209f9c87a730ca74f.png',429446,'png','image/png',0,12,'127.0.0.1',1,1729656379,12,0,1729656379,'upload','thumb',0),(43,'admin','8c8cca11208d579445f5326290bf996d6c4ec29b','53bb4f7f0ad6f096db441a36e3da7d41','wallhaven-0w18x6.jpg','202410/53bb4f7f0ad6f096db441a36e3da7d41.jpg','/storage/202410/53bb4f7f0ad6f096db441a36e3da7d41.jpg',99878,'jpg','image/jpeg',0,12,'127.0.0.1',1,1729656393,12,0,1729656393,'upload','thumb',0);
/*!40000 ALTER TABLE `cms_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_file_group`
--

DROP TABLE IF EXISTS `cms_file_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_file_group` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '分组名',
  `admin_id` int unsigned NOT NULL DEFAULT '0' COMMENT '创建人',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  `delete_time` int NOT NULL DEFAULT '0' COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='文件分组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_file_group`
--

LOCK TABLES `cms_file_group` WRITE;
/*!40000 ALTER TABLE `cms_file_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `cms_file_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_gallery`
--

DROP TABLE IF EXISTS `cms_gallery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_gallery` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cate_id` int unsigned NOT NULL DEFAULT '0' COMMENT '分类ID',
  `type` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '属性:1精华,2热门,3推荐',
  `is_home` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否首页显示:0否,1是',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态:0下架 1正常',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT '图集名称',
  `thumb` int unsigned NOT NULL DEFAULT '0' COMMENT '缩略图',
  `desc` varchar(1000) NOT NULL DEFAULT '' COMMENT '图集摘要',
  `content` text COMMENT '内容',
  `user_id` int unsigned NOT NULL DEFAULT '0' COMMENT '用户id',
  `origin` varchar(255) NOT NULL DEFAULT '' COMMENT '来源或作者',
  `origin_url` varchar(255) NOT NULL DEFAULT '' COMMENT '来源地址',
  `read` int NOT NULL DEFAULT '0' COMMENT '阅读量',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `admin_id` int unsigned NOT NULL DEFAULT '0' COMMENT '创建人',
  `create_time` int unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  `delete_time` int unsigned NOT NULL DEFAULT '0' COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='图集::crud';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_gallery`
--

LOCK TABLES `cms_gallery` WRITE;
/*!40000 ALTER TABLE `cms_gallery` DISABLE KEYS */;
INSERT INTO `cms_gallery` (`id`, `cate_id`, `type`, `is_home`, `status`, `title`, `thumb`, `desc`, `content`, `user_id`, `origin`, `origin_url`, `read`, `sort`, `admin_id`, `create_time`, `update_time`, `delete_time`) VALUES (1,1,3,1,1,'勾股开源系列系统',1,'勾股科技专注于CMS系统，OA办公系统，CRM系统，ERP系统，在线教育系统，项目管理系统等系统软件的建设。左手研发，右手开源，未来可期！',NULL,0,'勾股科技','http://www.gougucms.com',0,0,1,1655452531,1655633932,1699195063);
/*!40000 ALTER TABLE `cms_gallery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_gallery_cate`
--

DROP TABLE IF EXISTS `cms_gallery_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_gallery_cate` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL DEFAULT '' COMMENT '图集分类名称',
  `sort` int unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `pid` int unsigned NOT NULL DEFAULT '0' COMMENT '上级id',
  `keywords` varchar(255) DEFAULT '' COMMENT '关键字',
  `desc` varchar(1000) DEFAULT '' COMMENT '描述',
  `create_time` int unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  `delete_time` int unsigned NOT NULL DEFAULT '0' COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='图集分类::crud';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_gallery_cate`
--

LOCK TABLES `cms_gallery_cate` WRITE;
/*!40000 ALTER TABLE `cms_gallery_cate` DISABLE KEYS */;
INSERT INTO `cms_gallery_cate` (`id`, `title`, `sort`, `pid`, `keywords`, `desc`, `create_time`, `update_time`, `delete_time`) VALUES (1,'图集',1,0,'','',1645058420,1725757786,0),(2,'图集1',0,1,'','图集1',1699194628,1725757808,0);
/*!40000 ALTER TABLE `cms_gallery_cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_gallery_file`
--

DROP TABLE IF EXISTS `cms_gallery_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_gallery_file` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `aid` int unsigned NOT NULL DEFAULT '0' COMMENT '图集ID',
  `file_id` int unsigned NOT NULL DEFAULT '0' COMMENT '文件id',
  `name` varchar(200) NOT NULL DEFAULT '' COMMENT '图片名称',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT '标题',
  `desc` varchar(1000) NOT NULL DEFAULT '' COMMENT '摘要',
  `filepath` varchar(200) NOT NULL DEFAULT '' COMMENT '图片路径',
  `link` varchar(200) NOT NULL DEFAULT '' COMMENT '链接地址',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `aid` (`aid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='图集关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_gallery_file`
--

LOCK TABLES `cms_gallery_file` WRITE;
/*!40000 ALTER TABLE `cms_gallery_file` DISABLE KEYS */;
INSERT INTO `cms_gallery_file` (`id`, `aid`, `file_id`, `name`, `title`, `desc`, `filepath`, `link`, `sort`, `create_time`) VALUES (1,1,0,'勾股cms','勾股CMS','勾股CMS是一套基于ThinkPHP6 + Layui + MySql打造的轻量级的通用后台管理框架。简单、易用且方便二次开发，是一款免费可商用的开源项目','https://blog.gougucms.com/storage/202202/f95982689eb222b84e999122a50b3780.jpg','http://www.gougucms.com',1,1655633932),(2,1,0,'勾股OA','勾股OA','勾股OA是一款实用的企业办公系统框架。集成了系统设置、人事管理、消息管理、审批管理、日常办公、财务管理等基础模块。系统简约，易于功能扩展，方便二次开发，让开发者更专注于业务深度需求的开发，通过二次开发之后可以用来做CRM，ERP，业务管理等系统。','https://blog.gougucms.com/storage/202202/e729477de18e3be7e7eb4ec7fe2f821e.jpg','http://oa.gougucms.com',2,1655633932),(3,1,0,'勾股DEV','勾股DEV','勾股DEV是一款任务管理与团队协作的任务/项目管理系统，可以进行工作任务计划、执行、管理，完整地覆盖了项目管理的核心流程。项目基于GPL-3.0协议开源发布。','https://blog.gougucms.com/storage/202204/1193f7a1585b9f6e8a97ae17718018b3.jpg','http://dev.gougucms.com',3,1655633932);
/*!40000 ALTER TABLE `cms_gallery_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_gallery_keywords`
--

DROP TABLE IF EXISTS `cms_gallery_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_gallery_keywords` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `aid` int unsigned NOT NULL DEFAULT '0' COMMENT '图集ID',
  `keywords_id` int unsigned NOT NULL DEFAULT '0' COMMENT '关联关键字id',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `aid` (`aid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='图集关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_gallery_keywords`
--

LOCK TABLES `cms_gallery_keywords` WRITE;
/*!40000 ALTER TABLE `cms_gallery_keywords` DISABLE KEYS */;
INSERT INTO `cms_gallery_keywords` (`id`, `aid`, `keywords_id`, `create_time`) VALUES (1,1,1,1644823517);
/*!40000 ALTER TABLE `cms_gallery_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_goods`
--

DROP TABLE IF EXISTS `cms_goods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_goods` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cate_id` int unsigned NOT NULL DEFAULT '0' COMMENT '分类ID',
  `type` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '属性:1精华,2热门,3推荐',
  `is_home` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否首页显示:0否,1是',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '商品状态:0下架,1正常',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT '商品名称',
  `thumb` int unsigned NOT NULL DEFAULT '0' COMMENT '缩略图',
  `banner` varchar(1000) NOT NULL DEFAULT '' COMMENT '商品轮播图',
  `tips` varchar(255) NOT NULL DEFAULT '' COMMENT '商品卖点，一句话推销',
  `desc` varchar(1000) NOT NULL DEFAULT '' COMMENT '商品摘要',
  `content` text NOT NULL COMMENT '内容',
  `base_price` decimal(10,2) DEFAULT '0.00' COMMENT '市场价格',
  `price` decimal(10,2) DEFAULT '0.00' COMMENT '实际价格',
  `stocks` int NOT NULL DEFAULT '0' COMMENT '商品库存',
  `sales` int NOT NULL DEFAULT '0' COMMENT '商品销量',
  `address` varchar(200) NOT NULL DEFAULT '' COMMENT '商品发货地址',
  `start_time` int unsigned DEFAULT '0' COMMENT '开始抢购时间',
  `end_time` int unsigned DEFAULT '0' COMMENT '结束抢购时间',
  `read` int unsigned NOT NULL DEFAULT '0' COMMENT '阅读量',
  `sort` int unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `is_mail` tinyint unsigned NOT NULL DEFAULT '1' COMMENT '是否包邮:0否,1是',
  `tag_values` varchar(200) NOT NULL DEFAULT '' COMMENT '商品标签:1正品保证,2一年保修,3七天退换,4赠运费险,5闪电发货,6售后无忧',
  `admin_id` int unsigned NOT NULL DEFAULT '0' COMMENT '创建人',
  `create_time` int unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int unsigned NOT NULL DEFAULT '0' COMMENT '编辑时间',
  `delete_time` int unsigned NOT NULL DEFAULT '0' COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='商品::crud';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_goods`
--

LOCK TABLES `cms_goods` WRITE;
/*!40000 ALTER TABLE `cms_goods` DISABLE KEYS */;
INSERT INTO `cms_goods` (`id`, `cate_id`, `type`, `is_home`, `status`, `title`, `thumb`, `banner`, `tips`, `desc`, `content`, `base_price`, `price`, `stocks`, `sales`, `address`, `start_time`, `end_time`, `read`, `sort`, `is_mail`, `tag_values`, `admin_id`, `create_time`, `update_time`, `delete_time`) VALUES (1,1,1,1,1,'勾股CMS，勾股Blog，勾股OA定制开发方案',1,'','赠送一年免费维护服务','','勾股CMS定制开发方案99元起，勾股Blog定制开发方案199元起，勾股OA定制开发方案299元起。欢迎联系QQ:327725426咨询定制 。</p>',199.00,99.00,0,0,'',0,0,0,1,1,'1,2,6',0,1644823517,0,0);
/*!40000 ALTER TABLE `cms_goods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_goods_cate`
--

DROP TABLE IF EXISTS `cms_goods_cate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_goods_cate` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL DEFAULT '' COMMENT '分类名称',
  `sort` int unsigned NOT NULL DEFAULT '0' COMMENT '排序',
  `pid` int unsigned NOT NULL DEFAULT '0' COMMENT '上级id',
  `keywords` varchar(255) DEFAULT '' COMMENT '关键字',
  `desc` varchar(1000) DEFAULT '' COMMENT '描述',
  `create_time` int unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  `delete_time` int unsigned NOT NULL DEFAULT '0' COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='商品分类::crud';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_goods_cate`
--

LOCK TABLES `cms_goods_cate` WRITE;
/*!40000 ALTER TABLE `cms_goods_cate` DISABLE KEYS */;
INSERT INTO `cms_goods_cate` (`id`, `title`, `sort`, `pid`, `keywords`, `desc`, `create_time`, `update_time`, `delete_time`) VALUES (1,'勾股科技',1,0,'勾股CMS','左手自研，右手开源',1645058420,0,0);
/*!40000 ALTER TABLE `cms_goods_cate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_goods_keywords`
--

DROP TABLE IF EXISTS `cms_goods_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_goods_keywords` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `aid` int unsigned NOT NULL DEFAULT '0' COMMENT '商品ID',
  `keywords_id` int unsigned NOT NULL DEFAULT '0' COMMENT '关联关键字id',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态:-1删除 0禁用 1启用',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `aid` (`aid`) USING BTREE,
  KEY `inid` (`keywords_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='商品关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_goods_keywords`
--

LOCK TABLES `cms_goods_keywords` WRITE;
/*!40000 ALTER TABLE `cms_goods_keywords` DISABLE KEYS */;
INSERT INTO `cms_goods_keywords` (`id`, `aid`, `keywords_id`, `status`, `create_time`) VALUES (1,1,1,1,1644823517);
/*!40000 ALTER TABLE `cms_goods_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_keywords`
--

DROP TABLE IF EXISTS `cms_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_keywords` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '关键字名称',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：-1删除 0禁用 1启用',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='关键字表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_keywords`
--

LOCK TABLES `cms_keywords` WRITE;
/*!40000 ALTER TABLE `cms_keywords` DISABLE KEYS */;
INSERT INTO `cms_keywords` (`id`, `title`, `sort`, `status`, `create_time`, `update_time`) VALUES (1,'勾股CMS',0,1,1610183567,1610184824),(2,'勾股BLOG',0,1,1610183567,1610184824),(3,'勾股OA',0,1,1610183567,1610184824),(4,'勾股dev',0,1,1610183567,1610184824);
/*!40000 ALTER TABLE `cms_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_leave_records`
--

DROP TABLE IF EXISTS `cms_leave_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_leave_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `leave_type` enum('vacation','sick','personal','other') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `reason` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `approved_by` int DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `status` tinyint DEFAULT NULL COMMENT '状态（1：审批中 2：审批通过 -1：驳回）',
  `employee_status` tinyint DEFAULT NULL COMMENT '1 请假申请中  2 已销假',
  `created_at` timestamp NULL DEFAULT NULL,
  `finish` tinyint DEFAULT NULL COMMENT '1流程结束   0流程结束',
  `is_deleted` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_leave_records`
--

LOCK TABLES `cms_leave_records` WRITE;
/*!40000 ALTER TABLE `cms_leave_records` DISABLE KEYS */;
INSERT INTO `cms_leave_records` (`id`, `user_id`, `leave_type`, `start_date`, `end_date`, `reason`, `approved_by`, `approved_at`, `status`, `employee_status`, `created_at`, `finish`, `is_deleted`) VALUES (44,11,'other','2025-03-26 00:00:00','2025-04-26 00:00:00','视频',10,'2025-03-26 20:50:41',2,1,'2025-03-26 12:43:15',0,0),(45,11,'other','2025-03-26 00:00:00','2025-04-26 00:00:00','视频',10,'2025-03-26 20:51:02',-1,1,'2025-03-26 12:43:15',0,0),(40,11,'sick','2025-03-22 00:00:00','2025-04-29 00:00:00','生病',10,'2025-03-22 20:21:53',2,2,'2025-03-22 12:19:53',1,0),(41,11,'personal','2025-03-23 00:00:00','2025-04-23 00:00:00','报告测试',10,'2025-03-23 16:19:02',2,2,'2025-03-23 08:16:05',1,0),(42,11,'vacation','2025-03-13 00:00:00','2025-04-15 00:00:00','123',10,'2025-03-24 09:01:13',-1,2,'2025-03-24 00:44:36',1,0);
/*!40000 ALTER TABLE `cms_leave_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_lib`
--

DROP TABLE IF EXISTS `cms_lib`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_lib` (
  `id` int NOT NULL AUTO_INCREMENT,
  `lib_name` varchar(255) DEFAULT NULL,
  `aud_id` int DEFAULT NULL,
  `status` char(1) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_lib`
--

LOCK TABLES `cms_lib` WRITE;
/*!40000 ALTER TABLE `cms_lib` DISABLE KEYS */;
/*!40000 ALTER TABLE `cms_lib` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_nav`
--

DROP TABLE IF EXISTS `cms_nav`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_nav` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '标识',
  `status` int NOT NULL DEFAULT '1' COMMENT '1可用-1禁用',
  `desc` varchar(1000) DEFAULT NULL,
  `create_time` int NOT NULL DEFAULT '0',
  `update_time` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='导航';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_nav`
--

LOCK TABLES `cms_nav` WRITE;
/*!40000 ALTER TABLE `cms_nav` DISABLE KEYS */;
INSERT INTO `cms_nav` (`id`, `title`, `name`, `status`, `desc`, `create_time`, `update_time`) VALUES (1,'主导航','NAV_HOME',1,'平台主导航',0,0);
/*!40000 ALTER TABLE `cms_nav` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_nav_info`
--

DROP TABLE IF EXISTS `cms_nav_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_nav_info` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int NOT NULL DEFAULT '0',
  `nav_id` int unsigned NOT NULL DEFAULT '0',
  `title` varchar(255) DEFAULT '',
  `src` varchar(255) DEFAULT NULL,
  `param` varchar(255) DEFAULT NULL,
  `target` int NOT NULL DEFAULT '0' COMMENT '是否新窗口打开,默认0,1新窗口打开',
  `status` int NOT NULL DEFAULT '1' COMMENT '1可用,-1禁用',
  `sort` int NOT NULL DEFAULT '0',
  `create_time` int NOT NULL DEFAULT '0',
  `update_time` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='导航详情表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_nav_info`
--

LOCK TABLES `cms_nav_info` WRITE;
/*!40000 ALTER TABLE `cms_nav_info` DISABLE KEYS */;
INSERT INTO `cms_nav_info` (`id`, `pid`, `nav_id`, `title`, `src`, `param`, `target`, `status`, `sort`, `create_time`, `update_time`) VALUES (1,0,1,'首页','/','index',0,1,1,0,0),(2,0,1,'开源系统','/home/index/logs.html','logs',0,1,2,0,0),(3,0,1,'博客社区','https://blog.gougucms.com/','',1,1,3,0,0),(4,0,1,'API接口','/api/index','',1,1,4,0,0),(5,0,1,'系统文档','https://blog.gougucms.com/home/book/detail/bid/1.html','',1,1,5,0,0),(6,0,1,'后台演示','/admin/index/index.html','',1,1,6,0,0),(7,2,1,'勾股BLOG','https://blog.gougucms.com/home/book/detail/bid/2.html','',1,1,7,0,0),(8,2,1,'勾股OA办公系统','https://www.gougucms.com/home/pages/detail/s/gouguoa.html','',1,1,8,0,0),(9,2,1,'勾股DEV项目管理系统','https://www.gougucms.com/home/pages/detail/s/gougudev.html','',1,1,9,0,0),(10,0,1,'开发日志','/home/index/logs.html','',0,1,10,0,0);
/*!40000 ALTER TABLE `cms_nav_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_position`
--

DROP TABLE IF EXISTS `cms_position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_position` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL DEFAULT '' COMMENT '岗位名称',
  `work_price` int NOT NULL DEFAULT '0' COMMENT '工时单价',
  `remark` varchar(1000) DEFAULT '' COMMENT '备注',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：-1删除 0禁用 1启用',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='岗位职称';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_position`
--

LOCK TABLES `cms_position` WRITE;
/*!40000 ALTER TABLE `cms_position` DISABLE KEYS */;
INSERT INTO `cms_position` (`id`, `title`, `work_price`, `remark`, `status`, `create_time`, `update_time`) VALUES (1,'董事长',1000,'董事长',1,0,0),(2,'人事总监',1000,'人事部的最大领导',1,0,0),(3,'普通员工',500,'普通员工',1,0,0);
/*!40000 ALTER TABLE `cms_position` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_tasks`
--

DROP TABLE IF EXISTS `cms_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_tasks` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `assigned_to` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `status` enum('in_progress','completed') CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `is_deleted` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_tasks`
--

LOCK TABLES `cms_tasks` WRITE;
/*!40000 ALTER TABLE `cms_tasks` DISABLE KEYS */;
INSERT INTO `cms_tasks` (`id`, `title`, `description`, `assigned_to`, `created_by`, `due_date`, `status`, `created_at`, `is_deleted`) VALUES (47,'视频','视频',12,10,'2025-04-26 23:59:59','in_progress','2025-03-26 20:48:52',0),(42,'部门负责人发布任务1','发布给员工1、2',12,10,'2025-04-30 23:59:59','in_progress','2025-03-22 20:21:26',0),(1,'测试','11111111111',11,1,'2025-04-15 23:59:59','completed','2025-03-17 07:50:29',0),(2,'测试','11111111111',12,1,'2025-04-15 23:59:59','in_progress','2025-03-17 07:50:29',0),(41,'部门负责人发布任务1','发布给员工1、2',11,10,'2025-04-30 23:59:59','completed','2025-03-22 20:21:26',0),(43,'报告测试','报告测试',11,10,'2025-04-23 23:59:59','completed','2025-03-23 16:45:15',0),(44,'测试2','111',11,10,'2025-04-24 23:59:59','in_progress','2025-03-24 09:00:28',0),(45,'测试2','111',12,10,'2025-04-24 23:59:59','in_progress','2025-03-24 09:00:28',0),(46,'视频','视频',11,10,'2025-04-26 23:59:59','completed','2025-03-26 20:48:52',0);
/*!40000 ALTER TABLE `cms_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_trip_records`
--

DROP TABLE IF EXISTS `cms_trip_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_trip_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `destination` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '出差目的地',
  `purpose` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci COMMENT '出差原因/目的',
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `approved_by` int DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `status` tinyint DEFAULT NULL COMMENT '状态（ 1：审批中 2：审批通过 -1：驳回）',
  `employee_status` tinyint DEFAULT NULL COMMENT '状态（1：出差中 2：已回）',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `finish` tinyint DEFAULT NULL COMMENT '1流程结束   0流程结束',
  `is_deleted` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_trip_records`
--

LOCK TABLES `cms_trip_records` WRITE;
/*!40000 ALTER TABLE `cms_trip_records` DISABLE KEYS */;
INSERT INTO `cms_trip_records` (`id`, `user_id`, `destination`, `purpose`, `start_date`, `end_date`, `approved_by`, `approved_at`, `status`, `employee_status`, `created_at`, `finish`, `is_deleted`) VALUES (15,11,'上海-黄浦区','123','2025-03-24 00:00:00','2025-04-24 00:00:00',NULL,NULL,1,2,'2025-03-24 08:56:58',1,0),(16,11,'山西-太原市','视频','2025-03-27 00:00:00','2025-04-26 00:00:00',10,'2025-03-26 20:51:22',-1,1,'2025-03-26 20:44:44',0,0),(13,11,'江西-南昌市','员工1出差','2025-03-22 00:00:00','2025-04-28 00:00:00',10,'2025-03-22 20:21:58',2,2,'2025-03-22 20:20:22',1,0),(14,11,'北京-海淀区','报告测试','2025-03-23 00:00:00','2025-04-23 00:00:00',10,'2025-03-23 16:22:48',-1,2,'2025-03-23 16:21:39',1,0);
/*!40000 ALTER TABLE `cms_trip_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_user`
--

DROP TABLE IF EXISTS `cms_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_user` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `nickname` varchar(255) NOT NULL DEFAULT '' COMMENT '用户微信昵称',
  `nickname_a` varchar(255) NOT NULL DEFAULT '' COMMENT '用户微信昵称16进制',
  `username` varchar(100) NOT NULL DEFAULT '' COMMENT '账号',
  `password` varchar(100) NOT NULL DEFAULT '' COMMENT '密码',
  `salt` varchar(100) NOT NULL DEFAULT '' COMMENT '密码盐',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '真实姓名',
  `mobile` varchar(20) NOT NULL DEFAULT '' COMMENT '手机（也可以作为登录账号)',
  `mobile_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '手机绑定状态： 0未绑定 1已绑定',
  `email` varchar(50) NOT NULL DEFAULT '' COMMENT '邮箱',
  `headimgurl` varchar(255) NOT NULL DEFAULT '' COMMENT '微信头像',
  `sex` tinyint(1) NOT NULL DEFAULT '0' COMMENT '性别 0:未知 1:女 2:男 ',
  `desc` varchar(1000) NOT NULL DEFAULT '' COMMENT '个人简介',
  `birthday` int DEFAULT '0' COMMENT '生日',
  `country` varchar(20) NOT NULL DEFAULT '' COMMENT '国家',
  `province` varchar(20) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(20) NOT NULL DEFAULT '' COMMENT '城市',
  `company` varchar(100) NOT NULL DEFAULT '' COMMENT '公司',
  `address` varchar(100) NOT NULL DEFAULT '' COMMENT '公司地址',
  `depament` varchar(20) NOT NULL DEFAULT '' COMMENT '部门',
  `position` varchar(20) NOT NULL DEFAULT '' COMMENT '职位',
  `puid` int NOT NULL DEFAULT '0' COMMENT '推荐人ID,默认是0',
  `qrcode_invite` int NOT NULL DEFAULT '0' COMMENT '邀请场景二维码id',
  `level` tinyint(1) NOT NULL DEFAULT '1' COMMENT '等级  默认是普通会员',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态  -1删除 0禁用 1正常',
  `last_login_time` int NOT NULL DEFAULT '0' COMMENT '最后登录时间',
  `last_login_ip` varchar(64) NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `login_num` int NOT NULL DEFAULT '0',
  `register_time` int NOT NULL DEFAULT '0' COMMENT '注册时间',
  `register_ip` varchar(64) NOT NULL DEFAULT '' COMMENT '注册IP',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '信息更新时间',
  `wx_platform` int NOT NULL DEFAULT '0' COMMENT '首次注册来自于哪个微信平台',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_user`
--

LOCK TABLES `cms_user` WRITE;
/*!40000 ALTER TABLE `cms_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `cms_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_user_level`
--

DROP TABLE IF EXISTS `cms_user_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_user_level` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL DEFAULT '' COMMENT '等级名称',
  `desc` varchar(1000) DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1' COMMENT '状态:0禁用,1正常',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='会员等级表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_user_level`
--

LOCK TABLES `cms_user_level` WRITE;
/*!40000 ALTER TABLE `cms_user_level` DISABLE KEYS */;
INSERT INTO `cms_user_level` (`id`, `title`, `desc`, `status`, `create_time`, `update_time`) VALUES (1,'普通会员','',1,1639562910,0),(2,'铜牌会员','',1,1639562910,0),(3,'银牌会员','',1,1639562910,0),(4,'黄金会员','',1,1639562910,0),(5,'白金会员','',1,1639562910,0),(6,'钻石会员','',1,1639562910,0);
/*!40000 ALTER TABLE `cms_user_level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_user_log`
--

DROP TABLE IF EXISTS `cms_user_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_user_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `uid` int unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `nickname` varchar(255) NOT NULL DEFAULT '' COMMENT '昵称',
  `type` varchar(80) NOT NULL DEFAULT '' COMMENT '操作类型',
  `title` varchar(80) NOT NULL DEFAULT '' COMMENT '操作标题',
  `content` text COMMENT '操作描述',
  `module` varchar(32) NOT NULL DEFAULT '' COMMENT '模块',
  `controller` varchar(32) NOT NULL DEFAULT '' COMMENT '控制器',
  `function` varchar(32) NOT NULL DEFAULT '' COMMENT '方法',
  `ip` varchar(64) NOT NULL DEFAULT '' COMMENT '登录ip',
  `param_id` int unsigned NOT NULL COMMENT '操作ID',
  `param` text COMMENT '参数json格式',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0删除 1正常',
  `create_time` int NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_user_log`
--

LOCK TABLES `cms_user_log` WRITE;
/*!40000 ALTER TABLE `cms_user_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `cms_user_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_weather_information`
--

DROP TABLE IF EXISTS `cms_weather_information`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_weather_information` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city` int NOT NULL,
  `date` date NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `city` (`city`,`date`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_weather_information`
--

LOCK TABLES `cms_weather_information` WRITE;
/*!40000 ALTER TABLE `cms_weather_information` DISABLE KEYS */;
INSERT INTO `cms_weather_information` (`id`, `city`, `date`, `content`, `created_at`) VALUES (6,3601111,'2025-03-20','出行建议：今天青山湖区天气晴，风力较小，空气质量优，可放心外出，但湿度较低，注意防晒并适当补水。穿戴建议：温度21℃且天气晴好，建议穿短袖T恤、薄长裤，轻便舒适又适宜这样的天气状况。护肤建议：由于湿度低且空气质量优，外出可涂抹轻薄防晒霜，使用保湿爽肤水维持肌肤水分。','2025-03-20 11:22:40'),(14,360111,'2025-03-20','出行建议：今日青山湖区天气晴好，风力较小，适宜出行。但湿度较低，请注意防晒并适时补充水分。穿戴建议：温度适中，可穿着短袖T恤、长裤，搭配舒适的运动鞋，早晚微凉时可备薄外套。护肤建议：空气质量优，但仍需注意防晒，可使用SPF30+的防晒霜，同时注意肌肤保湿。','2025-03-20 13:18:31'),(15,130200,'2025-03-20','出行建议：唐山市今日阴天，西风4级，风力适中但仍有凉意，外出可携带薄外套，注意防风，享受阴天的宁静。穿戴建议：今日唐山市温度19℃，天气阴凉，建议穿着长袖衬衫或薄款外套，搭配长裤，保持舒适的体感温度。护肤建议：由于空气质量优，PM2.5值仅为48，外出护肤可保持日常程序，注意防晒，使用轻薄的保湿产品即可','2025-03-20 13:24:50'),(16,360111,'2025-03-21','出行建议：今日青山湖区天气晴好，风力较小，但湿度低，外出可戴薄款防晒用品，注意防晒保湿。穿戴建议：温度适宜，白天可穿着短袖T恤、薄款长裤，夜间也不会太凉，备一件薄外套即可。护肤建议：由于湿度较低，空气偏干，建议多喝水，使用保湿型护肤品，早晚涂抹润肤露以防干燥','2025-03-21 11:58:49'),(17,360111,'2025-03-22','出行建议：今日青山湖区天气晴好，风力较小，适宜出行。但紫外线较强，建议携带遮阳帽和太阳镜。穿戴建议：温度适中，可穿着短袖T恤、长裤，搭配轻薄外套，早晚微凉时可增添衣物，保持舒适。护肤建议：空气湿度较低，皮肤易干燥，建议使用保湿霜和润唇膏，多喝水，注意防晒保护皮肤','2025-03-22 12:45:32'),(18,360111,'2025-03-23','出行建议：今日青山湖区天气多云，温度适宜，风力较小，您可放心外出，但记得关注实时天气变化，以备不时之需。穿戴建议：温度为24℃且天气多云，适合穿着短袖T恤加薄款长裤，轻便舒适又适应温度，十分惬意。护肤建议：湿度为29%相对较低，外出时建议做好保湿工作，涂抹润肤露锁住水分，防止皮肤干燥不适','2025-03-23 05:59:32'),(19,360111,'2025-03-26','出行建议：今日青山湖区天气晴好，温度适宜，风力较小，可正常出行，但紫外线较强，注意防晒。穿戴建议：当前温度29℃，天气晴朗，适合穿着短袖、短裤或短裙等透气轻薄的夏季服装。护肤建议：由于天气晴朗且紫外线较强，外出时请做好防晒措施，涂抹防晒霜，保护皮肤免受伤害','2025-03-26 00:30:07');
/*!40000 ALTER TABLE `cms_weather_information` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-02 17:02:14
