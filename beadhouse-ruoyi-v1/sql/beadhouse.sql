/*
SQLyog Trial v13.1.8 (64 bit)
MySQL - 9.5.0 : Database - beadhouse
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`beadhouse` /*!40100 DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `beadhouse`;

/*Table structure for table `gen_table` */

DROP TABLE IF EXISTS `gen_table`;

CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `package_name` varchar(100) DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) DEFAULT NULL COMMENT '其它生成选项',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表';

/*Data for the table `gen_table` */

insert  into `gen_table`(`table_id`,`table_name`,`table_comment`,`sub_table_name`,`sub_table_fk_name`,`class_name`,`tpl_category`,`package_name`,`module_name`,`business_name`,`function_name`,`function_author`,`gen_type`,`gen_path`,`options`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(3,'nursing_home_appointment','养老院用户预约表',NULL,NULL,'NursingHomeAppointment','crud','com.cyl.wms','wms','NursingHomeAppointment','养老院用户预约表','zcc','0','/','{\"parentMenuId\":2252}',1,'2025-12-05 11:32:00',NULL,'2025-12-05 11:54:04.000',NULL);

/*Table structure for table `gen_table_column` */

DROP TABLE IF EXISTS `gen_table_column`;

CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` varchar(64) DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) DEFAULT '' COMMENT '字典类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11695 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表字段';

/*Data for the table `gen_table_column` */

insert  into `gen_table_column`(`column_id`,`table_id`,`column_name`,`column_comment`,`column_type`,`java_type`,`java_field`,`is_pk`,`is_increment`,`is_required`,`is_insert`,`is_edit`,`is_list`,`is_query`,`query_type`,`html_type`,`dict_type`,`sort`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(10878,'865','id','ID','bigint(20)','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',1,-1,'2022-10-10 21:08:56',NULL,NULL),
(10879,'865','form_id','操作id（出库、入库、库存移动表单id）','bigint(20)','Long','formId','0','0',NULL,'1','1','1','1','EQ','input','',2,-1,'2022-10-10 21:08:56',NULL,NULL),
(10880,'865','form_type','操作类型','int(11)','Integer','formType','0','0',NULL,'1','1','1','1','EQ','select','',3,-1,'2022-10-10 21:08:56',NULL,NULL),
(10881,'865','item_id','物料ID','bigint(20)','Long','itemId','0','0',NULL,'1','1','1','1','EQ','input','',4,-1,'2022-10-10 21:08:56',NULL,NULL),
(10882,'865','rack_id','货架id','bigint(20)','Long','rackId','0','0',NULL,'1','1','1','1','EQ','input','',5,-1,'2022-10-10 21:08:56',NULL,NULL),
(10883,'865','quantity','库存变化','decimal(20,2)','BigDecimal','quantity','0','0',NULL,'1','1','1','1','EQ','input','',6,-1,'2022-10-10 21:08:56',NULL,NULL),
(10884,'865','remark','备注','varchar(255)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','input','',7,-1,'2022-10-10 21:08:56',NULL,NULL),
(10885,'865','del_flag','删除标识','tinyint(4)','Integer','delFlag','0','0','1','1',NULL,NULL,NULL,'EQ','input','',8,-1,'2022-10-10 21:08:56',NULL,NULL),
(10886,'865','create_by','创建人','bigint(20)','Long','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',9,-1,'2022-10-10 21:08:56',NULL,NULL),
(10887,'865','create_time','创建时间','datetime(3)','LocalDateTime','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',10,-1,'2022-10-10 21:08:56',NULL,NULL),
(10888,'865','update_by','修改人','bigint(20)','Long','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',11,-1,'2022-10-10 21:08:56',NULL,NULL),
(10889,'865','update_time','修改时间','datetime(3)','LocalDateTime','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',12,-1,'2022-10-10 21:08:56',NULL,NULL),
(10890,'865','warehouseId','所属仓库','bigint(20)','Long','warehouseid','0','0',NULL,'1','1','1','1','EQ','input','',13,-1,'2022-10-10 21:08:56',NULL,NULL),
(10891,'865','areaId','所属库区','bigint(20)','Long','areaid','0','0',NULL,'1','1','1','1','EQ','input','',14,-1,'2022-10-10 21:08:56',NULL,NULL),
(10892,'866','id','ID','bigint(20)','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',1,-1,'2022-10-10 22:30:47',NULL,NULL),
(10893,'866','item_id','物料ID','bigint(20)','Long','itemId','0','0',NULL,'1','1','1','1','EQ','input','',2,-1,'2022-10-10 22:30:47',NULL,NULL),
(10894,'866','rack_id','货架id','bigint(20)','Long','rackId','0','0',NULL,'1','1','1','1','EQ','input','',3,-1,'2022-10-10 22:30:47',NULL,NULL),
(10895,'866','quantity','库存','decimal(20,2)','BigDecimal','quantity','0','0',NULL,'1','1','1','1','EQ','input','',4,-1,'2022-10-10 22:30:47',NULL,NULL),
(10896,'866','remark','备注','varchar(255)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','input','',5,-1,'2022-10-10 22:30:47',NULL,NULL),
(10897,'866','del_flag','删除标识','tinyint(4)','Integer','delFlag','0','0','1','1',NULL,NULL,NULL,'EQ','input','',6,-1,'2022-10-10 22:30:48',NULL,NULL),
(10898,'866','create_by','创建人','bigint(20)','Long','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',7,-1,'2022-10-10 22:30:48',NULL,NULL),
(10899,'866','create_time','创建时间','datetime(3)','LocalDateTime','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',8,-1,'2022-10-10 22:30:48',NULL,NULL),
(10900,'866','update_by','修改人','bigint(20)','Long','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',9,-1,'2022-10-10 22:30:48',NULL,NULL),
(10901,'866','update_time','修改时间','datetime(3)','LocalDateTime','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',10,-1,'2022-10-10 22:30:48',NULL,NULL),
(10902,'866','warehouse_id','所属仓库','bigint(20)','Long','warehouseId','0','0',NULL,'1','1','1','1','EQ','input','',11,-1,'2022-10-10 22:30:48',NULL,NULL),
(10903,'866','area_id','所属库区','bigint(20)','Long','areaId','0','0',NULL,'1','1','1','1','EQ','input','',12,-1,'2022-10-10 22:30:48',NULL,NULL),
(11462,'908','id','ID','int(11)','Integer','id','1','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',1,1,'2022-12-01 11:28:35',NULL,'2022-12-01 11:29:24.000'),
(11463,'908','name','NAME','varchar(255)','String','name','0','0',NULL,'1','1','1','1','LIKE','input','',2,1,'2022-12-01 11:28:35',NULL,'2022-12-01 11:29:24.000'),
(11464,'908','remark','REMARK','varchar(255)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','input','',3,1,'2022-12-01 11:28:35',NULL,'2022-12-01 11:29:24.000'),
(11628,'920','id','ID','bigint(20)','Long','id','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',1,1,'2023-05-26 10:54:12',NULL,NULL),
(11629,'920','inventory_movement_no','编号','varchar(30)','String','inventoryMovementNo','0','0',NULL,'1','1','1','1','EQ','input','',2,1,'2023-05-26 10:54:12',NULL,NULL),
(11630,'920','source_rack_id','原货架Id','bigint(20)','Long','sourceRackId','0','0',NULL,'1','1','1','1','EQ','input','',3,1,'2023-05-26 10:54:12',NULL,NULL),
(11631,'920','target_rack_id','目标货架','bigint(20)','Long','targetRackId','0','0',NULL,'1','1','1','1','EQ','input','',4,1,'2023-05-26 10:54:12',NULL,NULL),
(11632,'920','status','状态','tinyint(4)','Integer','status','0','0',NULL,'1','1','1','1','EQ','radio','',5,1,'2023-05-26 10:54:12',NULL,NULL),
(11633,'920','check_status','审核状态','tinyint(4)','Integer','checkStatus','0','0',NULL,'1','1','1','1','EQ','radio','',6,1,'2023-05-26 10:54:12',NULL,NULL),
(11634,'920','check_user_id','审核人','bigint(20)','Long','checkUserId','0','0',NULL,'1','1','1','1','EQ','input','',7,1,'2023-05-26 10:54:12',NULL,NULL),
(11635,'920','check_time','审核时间','datetime(3)','LocalDateTime','checkTime','0','0',NULL,'1','1','1','1','EQ','datetime','',8,1,'2023-05-26 10:54:12',NULL,NULL),
(11636,'920','remark','备注','varchar(255)','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','input','',9,1,'2023-05-26 10:54:12',NULL,NULL),
(11637,'920','del_flag','删除标识','tinyint(4)','Integer','delFlag','0','0','1','1',NULL,NULL,NULL,'EQ','input','',10,1,'2023-05-26 10:54:12',NULL,NULL),
(11638,'920','create_by','创建人','bigint(20)','Long','createBy','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',11,1,'2023-05-26 10:54:12',NULL,NULL),
(11639,'920','create_time','创建时间','datetime(3)','LocalDateTime','createTime','0','0',NULL,'1',NULL,NULL,NULL,'EQ','datetime','',12,1,'2023-05-26 10:54:12',NULL,NULL),
(11640,'920','update_by','修改人','bigint(20)','Long','updateBy','0','0',NULL,'1','1',NULL,NULL,'EQ','input','',13,1,'2023-05-26 10:54:12',NULL,NULL),
(11641,'920','update_time','修改时间','datetime(3)','LocalDateTime','updateTime','0','0',NULL,'1','1',NULL,NULL,'EQ','datetime','',14,1,'2023-05-26 10:54:12',NULL,NULL),
(11677,'3','appointment_id','预约主键ID','int(10) unsigned','Integer','appointmentId','1','1',NULL,'1',NULL,NULL,NULL,'EQ','input','',1,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:04.000'),
(11678,'3','booker_name','预约人姓名（家属/本人）','varchar(50)','String','bookerName','0','0','1','1','1','1','1','LIKE','input','',2,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:04.000'),
(11679,'3','booker_phone','预约人联系电话（必填，用于通知）','varchar(11)','String','bookerPhone','0','0','1','1','1','1','1','EQ','input','',3,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11680,'3','booker_id_card','预约人身份证号（实名认证）','varchar(18)','String','bookerIdCard','0','0',NULL,'1','1','1','1','EQ','input','',4,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11681,'3','elder_name','老人姓名','varchar(50)','String','elderName','0','0','1','1','1','1','1','LIKE','input','',5,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11682,'3','elder_gender','老人性别','enum(\'男\',\'女\',\'未知\')','String','elderGender','0','0',NULL,'1','1','1','1','EQ',NULL,'',6,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11683,'3','elder_age','老人年龄','tinyint(3) unsigned','Integer','elderAge','0','0',NULL,'1','1','1','1','EQ','input','',7,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11684,'3','elder_id_card','老人身份证号（建档用）','varchar(18)','String','elderIdCard','0','0',NULL,'1','1','1','1','EQ','input','',8,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11685,'3','service_type','预约服务类型','int(11)','Integer','serviceType','0','0',NULL,'1','1','1','1','EQ','input','',9,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11686,'3','appointment_date','预约服务日期','date','LocalDate','appointmentDate','0','0',NULL,'1','1','1','1','EQ','date','',10,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11687,'3','appointment_time_slot','预约服务时段（如：上午9:00-11:00）','varchar(20)','String','appointmentTimeSlot','0','0',NULL,'1','1','1','1','EQ','input','',11,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11688,'3','appointment_status','预约状态','enum(\'待受理\',\'已受理\',\'已完成\',\'已取消\',\'已拒绝\')','String','appointmentStatus','0','0',NULL,'1','1','1','1','EQ','radio','',12,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11689,'3','handler_name','受理人（养老院工作人员）','varchar(50)','String','handlerName','0','0',NULL,'1','1','1','1','LIKE','input','',13,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11690,'3','handle_time','受理时间','datetime','LocalDateTime','handleTime','0','0',NULL,'1','1','1','1','EQ','datetime','',14,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11691,'3','remark','备注（如：老人需轮椅、特殊饮食要求等）','text','String','remark','0','0',NULL,'1','1','1',NULL,'EQ','textarea','',15,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11692,'3','create_time','记录创建时间','datetime','LocalDateTime','createTime','0','0','1','1',NULL,NULL,NULL,'EQ','datetime','',16,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11693,'3','update_time','记录更新时间','datetime','LocalDateTime','updateTime','0','0','1','1','1',NULL,NULL,'EQ','datetime','',17,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000'),
(11694,'3','del_flag','删除标志（0-未删除，1-已删除）','tinyint(1)','Integer','delFlag','0','0',NULL,'1',NULL,NULL,NULL,'EQ','input','',18,1,'2025-12-05 11:32:01',NULL,'2025-12-05 11:54:05.000');

/*Table structure for table `nursing_home_appointment` */

DROP TABLE IF EXISTS `nursing_home_appointment`;

CREATE TABLE `nursing_home_appointment` (
  `appointment_id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '预约主键ID',
  `booker_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '预约人姓名（家属/本人）',
  `booker_phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '预约人联系电话（必填，用于通知）',
  `booker_id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预约人身份证号（实名认证）',
  `elder_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '老人姓名',
  `elder_gender` enum('男','女','未知') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '未知' COMMENT '老人性别',
  `elder_age` tinyint unsigned DEFAULT NULL COMMENT '老人年龄',
  `elder_id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '老人身份证号（建档用）',
  `service_type` int DEFAULT NULL COMMENT '预约服务类型',
  `appointment_date` date DEFAULT NULL COMMENT '预约服务日期',
  `appointment_time_slot` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '预约服务时段（如：上午9:00-11:00）',
  `appointment_status` enum('待受理','已受理','已完成','已取消','已拒绝') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '待受理' COMMENT '预约状态',
  `handler_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '受理人（养老院工作人员）',
  `handle_time` datetime DEFAULT NULL COMMENT '受理时间',
  `remark` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '备注（如：老人需轮椅、特殊饮食要求等）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '记录更新时间',
  `del_flag` tinyint(1) DEFAULT '0' COMMENT '删除标志（0-未删除，1-已删除）',
  PRIMARY KEY (`appointment_id`),
  KEY `idx_booker_phone` (`booker_phone`),
  KEY `idx_appointment_date` (`appointment_date`),
  KEY `idx_appointment_status` (`appointment_status`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='养老院用户预约表';

/*Data for the table `nursing_home_appointment` */

insert  into `nursing_home_appointment`(`appointment_id`,`booker_name`,`booker_phone`,`booker_id_card`,`elder_name`,`elder_gender`,`elder_age`,`elder_id_card`,`service_type`,`appointment_date`,`appointment_time_slot`,`appointment_status`,`handler_name`,`handle_time`,`remark`,`create_time`,`update_time`,`del_flag`) values 
(1,'小红','18512415212','362028199902030040','老红','女',101,'361105188001010023',NULL,'2025-12-04','12121','已受理','1212','2025-12-30 00:00:00',NULL,'2025-12-05 11:57:46','2025-12-24 14:39:04',0),
(2,'小白','13427235373','362415195006031245','大白','男',67,'361127198303043281',NULL,'2025-12-16',NULL,'已受理',NULL,NULL,NULL,'2025-12-10 14:35:57','2025-12-24 14:38:58',0),
(3,'小黄','19844744746','361127198303043281','大黄','男',132,'362415195006031245',NULL,'2025-12-16','3213','待受理',NULL,NULL,NULL,'2025-12-10 14:36:53','2025-12-24 14:38:59',0),
(4,'小文','16828936746','361105188001010023','老文','男',71,'362028199902030040',NULL,'2025-12-16',NULL,'待受理','文文','2025-12-17 00:00:00',NULL,'2025-12-11 15:37:06','2025-12-24 14:39:23',0);

/*Table structure for table `qrtz_locks` */

DROP TABLE IF EXISTS `qrtz_locks`;

CREATE TABLE `qrtz_locks` (
  `sched_name` varchar(120) NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`,`lock_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='存储的悲观锁信息表';

/*Data for the table `qrtz_locks` */

insert  into `qrtz_locks`(`sched_name`,`lock_name`) values 
('RuoyiScheduler','TRIGGER_ACCESS');

/*Table structure for table `sys_config` */

DROP TABLE IF EXISTS `sys_config`;

CREATE TABLE `sys_config` (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='参数配置表';

/*Data for the table `sys_config` */

insert  into `sys_config`(`config_id`,`config_name`,`config_key`,`config_value`,`config_type`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,'主框架页-默认皮肤样式名称','sys.index.skinName','skin-blue','Y',1,'2022-06-17 17:20:29',1,'2023-02-16 17:15:08.000','蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow'),
(2,'用户管理-账号初始密码','sys.user.initPassword','123456','Y',1,'2022-06-17 17:20:29',NULL,NULL,'初始化密码 123456'),
(3,'主框架页-侧边栏主题','sys.index.sideTheme','theme-dark','Y',1,'2022-06-17 17:20:29',NULL,NULL,'深色主题theme-dark，浅色主题theme-light'),
(4,'账号自助-验证码开关','sys.account.captchaOnOff','true','Y',1,'2022-06-17 17:20:29',NULL,NULL,'是否开启验证码功能（true开启，false关闭）'),
(5,'账号自助-是否开启用户注册功能','sys.account.registerUser','false','Y',1,'2022-06-17 17:20:29',NULL,NULL,'是否开启注册用户功能（true开启，false关闭）');

/*Table structure for table `sys_dept` */

DROP TABLE IF EXISTS `sys_dept`;

CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(50) DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) DEFAULT '' COMMENT '部门名称',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `leader` varchar(20) DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) DEFAULT NULL COMMENT '邮箱',
  `status` char(1) DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=110 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='部门表';

/*Data for the table `sys_dept` */

insert  into `sys_dept`(`dept_id`,`parent_id`,`ancestors`,`dept_name`,`order_num`,`leader`,`phone`,`email`,`status`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(100,0,'0','若依科技',0,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(101,100,'0,100','深圳总公司',1,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',1,'2022-12-09 20:38:19.000'),
(102,100,'0,100','长沙分公司',2,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(103,101,'0,100,101','研发部门',1,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(104,101,'0,100,101','市场部门',2,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(105,101,'0,100,101','测试部门',3,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(106,101,'0,100,101','财务部门',4,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(107,101,'0,100,101','运维部门',5,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(108,102,'0,100,102','市场部门',1,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL),
(109,102,'0,100,102','财务部门',2,'若依','15888888888','ry@qq.com','0','0',1,'2022-06-17 17:20:19.000',NULL,NULL);

/*Table structure for table `sys_dict_data` */

DROP TABLE IF EXISTS `sys_dict_data`;

CREATE TABLE `sys_dict_data` (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='字典数据表';

/*Data for the table `sys_dict_data` */

insert  into `sys_dict_data`(`dict_code`,`dict_sort`,`dict_label`,`dict_value`,`dict_type`,`css_class`,`list_class`,`is_default`,`status`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,1,'男','0','sys_user_sex','','','Y','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'性别男'),
(2,2,'女','1','sys_user_sex','','','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'性别女'),
(3,3,'未知','2','sys_user_sex','','','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'性别未知'),
(4,1,'显示','0','sys_show_hide','','primary','Y','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'显示菜单'),
(5,2,'隐藏','1','sys_show_hide','','danger','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'隐藏菜单'),
(6,1,'正常','0','sys_normal_disable','','primary','Y','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'正常状态'),
(7,2,'停用','1','sys_normal_disable','','danger','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'停用状态'),
(8,1,'正常','0','sys_job_status','','primary','Y','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'正常状态'),
(9,2,'暂停','1','sys_job_status','','danger','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'停用状态'),
(10,1,'默认','DEFAULT','sys_job_group','','','Y','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'默认分组'),
(11,2,'系统','SYSTEM','sys_job_group','','','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'系统分组'),
(12,1,'是','Y','sys_yes_no','','primary','Y','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'系统默认是'),
(13,2,'否','N','sys_yes_no','','danger','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'系统默认否'),
(14,1,'通知','1','sys_notice_type','','warning','Y','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'通知'),
(15,2,'公告','2','sys_notice_type','','success','N','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'公告'),
(16,1,'正常','0','sys_notice_status','','primary','Y','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'正常状态'),
(17,2,'关闭','1','sys_notice_status','','danger','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'关闭状态'),
(18,1,'新增','1','sys_oper_type','','info','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'新增操作'),
(19,2,'修改','2','sys_oper_type','','info','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'修改操作'),
(20,3,'删除','3','sys_oper_type','','danger','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'删除操作'),
(21,4,'授权','4','sys_oper_type','','primary','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'授权操作'),
(22,5,'导出','5','sys_oper_type','','warning','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'导出操作'),
(23,6,'导入','6','sys_oper_type','','warning','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'导入操作'),
(24,7,'强退','7','sys_oper_type','','danger','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'强退操作'),
(25,8,'生成代码','8','sys_oper_type','','warning','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'生成操作'),
(26,9,'清空数据','9','sys_oper_type','','danger','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'清空操作'),
(27,1,'成功','0','sys_common_status','','primary','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'正常状态'),
(28,2,'失败','1','sys_common_status','','danger','N','0',1,'2022-06-17 17:20:29.000',NULL,NULL,'停用状态'),
(100,0,'原物料','原物料','wms_item_type',NULL,'default','N','0',1,'2022-08-18 15:49:33.000',NULL,NULL,NULL),
(101,1,'半成品','半成品','wms_item_type',NULL,'default','N','0',1,'2022-08-18 15:49:58.000',NULL,NULL,NULL),
(102,2,'产成品','产成品','wms_item_type',NULL,'default','N','0',1,'2022-08-18 15:50:15.000',NULL,NULL,NULL),
(103,3,'原辅料','原辅料','wms_item_type',NULL,'default','N','0',1,'2022-08-18 15:50:35.000',NULL,NULL,NULL),
(104,0,'第一级','第一级','wms_carrier_level',NULL,'default','N','0',1,'2022-08-18 17:51:14.000',NULL,NULL,NULL),
(105,1,'第二级','第二级','wms_carrier_level',NULL,'default','N','0',1,'2022-08-18 17:51:27.000',NULL,NULL,NULL),
(106,0,'第一级','第一级','wms_supplier_level',NULL,'default','N','0',1,'2022-08-18 18:05:23.000',NULL,NULL,NULL),
(107,1,'第二级','第二级','wms_supplier_level',NULL,'default','N','0',1,'2022-08-18 18:05:35.000',NULL,NULL,NULL),
(108,2,'第三级','第三级','wms_supplier_level',NULL,'default','N','0',1,'2022-08-18 18:05:48.000',NULL,NULL,NULL),
(109,0,'采购入库','1','wms_receipt_type',NULL,'default','N','0',1,'2022-08-21 15:04:34.000',1,'2022-08-23 17:37:07.000',NULL),
(110,1,'外协入库','2','wms_receipt_type',NULL,'default','N','0',1,'2022-08-21 15:05:39.000',1,'2022-08-23 17:37:16.000',NULL),
(112,2,'退货入库','3','wms_receipt_type',NULL,'default','N','0',1,'2022-08-23 17:31:45.000',1,'2022-08-23 17:37:21.000',NULL),
(113,0,'未发货','0','wms_receipt_status',NULL,'default','N','0',1,'2022-08-29 17:19:12.000',NULL,NULL,NULL),
(114,1,'在途（已发货未入库）','1','wms_receipt_status',NULL,'default','N','0',1,'2022-08-29 17:19:24.000',1,'2022-08-29 17:53:52.000',NULL),
(115,2,'部分入库','2','wms_receipt_status',NULL,'default','N','0',1,'2022-08-29 17:19:35.000',1,'2022-08-29 17:19:47.000',NULL),
(116,4,'入库完成','3','wms_receipt_status',NULL,'default','N','0',1,'2022-08-29 17:20:35.000',1,'2022-09-21 11:59:33.000',NULL),
(117,3,'作废','4','wms_receipt_status',NULL,'default','N','0',1,'2022-09-21 11:59:23.000',NULL,NULL,NULL),
(118,0,'销售出库','11','wms_shipment_type',NULL,'default','N','0',1,'2022-10-20 13:34:06.000',NULL,NULL,NULL),
(119,1,'外协出库','12','wms_shipment_type',NULL,'default','N','0',1,'2022-10-20 13:34:26.000',NULL,NULL,NULL),
(121,0,'未发货','11','wms_shipment_status',NULL,'default','N','0',1,'2022-10-20 13:40:02.000',NULL,NULL,NULL),
(122,1,'部分发货','12','wms_shipment_status',NULL,'default','N','0',1,'2022-10-20 13:40:26.000',NULL,NULL,NULL),
(123,2,'已发货','13','wms_shipment_status',NULL,'default','N','0',1,'2022-10-20 13:40:44.000',NULL,NULL,NULL),
(124,3,'作废','14','wms_shipment_status',NULL,'default','N','0',1,'2022-10-20 13:41:05.000',NULL,NULL,NULL),
(125,0,'调拨出库','21','wms_movement_type',NULL,'default','N','0',1,'2022-10-20 14:23:13.000',1,'2022-11-02 16:00:25.000',NULL),
(126,0,'调拨入库','22','wms_movement_type',NULL,'default','N','0',1,'2022-10-20 14:23:24.000',1,'2022-11-02 16:00:32.000',NULL),
(127,0,'未操作','21','wms_movement_status',NULL,'default','N','0',1,'2022-10-20 14:25:46.000',1,'2022-10-20 14:26:08.000',NULL),
(128,1,'部分移动','22','wms_movement_status',NULL,'default','N','0',1,'2022-10-20 14:26:20.000',NULL,NULL,NULL),
(129,2,'操作完毕','23','wms_movement_status',NULL,'default','N','0',1,'2022-10-20 14:26:35.000',1,'2022-10-20 14:26:44.000',NULL),
(130,3,'已作废','24','wms_movement_status',NULL,'default','N','0',1,'2022-10-20 14:27:03.000',NULL,NULL,NULL),
(131,0,'盘库中','11','wms_check_status',NULL,'default','N','0',1,'2023-04-26 11:19:35.000',NULL,NULL,NULL),
(132,0,'已完成','22','wms_check_status',NULL,'default','N','0',1,'2023-04-26 11:19:43.000',NULL,NULL,NULL),
(133,0,'结款','11','wms_supplier_transaction_type',NULL,'default','N','0',1,'2023-05-04 12:53:39.000',NULL,NULL,NULL),
(134,0,'应付','22','wms_supplier_transaction_type',NULL,'default','N','0',1,'2023-05-04 12:53:48.000',NULL,NULL,NULL),
(135,0,'采购入库','33','wms_supplier_transaction_type',NULL,'default','N','0',1,'2023-05-04 12:54:02.000',1,'2023-05-04 17:40:16.000',NULL),
(136,0,'结款','11','wms_customer_transaction_type',NULL,'default','N','0',1,'2023-05-04 16:59:16.000',NULL,NULL,NULL),
(137,0,'应收','22','wms_customer_transaction_type',NULL,'default','N','0',1,'2023-05-04 16:59:28.000',1,'2023-05-04 17:49:51.000',NULL),
(138,0,'销售出库','33','wms_customer_transaction_type',NULL,'default','N','0',1,'2023-05-04 17:00:43.000',1,'2023-05-04 17:40:09.000',NULL),
(139,0,'采购入库','1','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:24:01.000',NULL,NULL,NULL),
(140,1,'外协入库','2','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:24:12.000',NULL,NULL,NULL),
(141,2,'退货入库','3','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:24:28.000',NULL,NULL,NULL),
(142,3,'销售出库','11','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:24:50.000',NULL,NULL,NULL),
(143,4,'外协出库','12','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:25:02.000',NULL,NULL,NULL),
(144,5,'调拨出库','13','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:25:19.000',NULL,NULL,NULL),
(145,6,'调拨出库','21','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:25:37.000',NULL,NULL,NULL),
(146,7,'调拨入库','22','wms_inventory_oper_type',NULL,'default','N','0',1,'2023-05-05 10:25:48.000',NULL,NULL,NULL),
(147,1,'盘盈入库','32','wms_check_type',NULL,'default','N','0',1,'2023-07-25 05:30:29.000',NULL,NULL,NULL),
(148,0,'盘亏出库','31','wms_check_type',NULL,'default','N','0',1,'2023-07-25 05:30:52.000',NULL,NULL,NULL),
(149,0,'仓库','5','wms_inventory_panel_type',NULL,'default','N','0',1,'2023-07-28 07:15:00.000',NULL,NULL,NULL),
(150,1,'库区','10','wms_inventory_panel_type',NULL,'default','N','0',1,'2023-07-28 07:15:10.000',NULL,NULL,NULL),
(152,3,'物料','20','wms_inventory_panel_type',NULL,'default','N','0',1,'2023-07-28 07:18:05.000',NULL,NULL,NULL),
(245,0,'结算中','11','wms_settlement_status',NULL,'default','N','0',1,'2023-08-02 13:34:40.000',NULL,NULL,NULL),
(246,0,'已结算','22','wms_settlement_status',NULL,'default','N','0',1,'2023-08-02 13:34:48.000',NULL,NULL,NULL),
(247,0,'未开始','1','wms_wave_status',NULL,'info','N','0',1,'2023-08-28 15:00:16.000',1,'2023-08-28 15:00:58.000',NULL),
(248,2,'进行中','2','wms_wave_status',NULL,'primary','N','0',1,'2023-08-28 15:00:37.000',1,'2023-08-28 15:01:08.000',NULL),
(249,3,'已完成','3','wms_wave_status',NULL,'success','N','0',1,'2023-08-28 15:00:50.000',NULL,NULL,NULL),
(250,1,'日间照料','1','service_type',NULL,'primary','N','0',1,'2025-12-05 10:56:24.000',1,'2025-12-05 11:24:27.000',NULL);

/*Table structure for table `sys_dict_type` */

DROP TABLE IF EXISTS `sys_dict_type`;

CREATE TABLE `sys_dict_type` (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) DEFAULT '' COMMENT '字典类型',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE KEY `dict_type` (`dict_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='字典类型表';

/*Data for the table `sys_dict_type` */

insert  into `sys_dict_type`(`dict_id`,`dict_name`,`dict_type`,`status`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,'用户性别','sys_user_sex','0',1,'2022-06-17 17:20:27.000',NULL,NULL,'用户性别列表'),
(2,'菜单状态','sys_show_hide','0',1,'2022-06-17 17:20:27.000',NULL,NULL,'菜单状态列表'),
(3,'系统开关','sys_normal_disable','0',1,'2022-06-17 17:20:27.000',NULL,NULL,'系统开关列表'),
(4,'任务状态','sys_job_status','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'任务状态列表'),
(5,'任务分组','sys_job_group','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'任务分组列表'),
(6,'系统是否','sys_yes_no','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'系统是否列表'),
(7,'通知类型','sys_notice_type','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'通知类型列表'),
(8,'通知状态','sys_notice_status','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'通知状态列表'),
(9,'操作类型','sys_oper_type','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'操作类型列表'),
(10,'系统状态','sys_common_status','0',1,'2022-06-17 17:20:28.000',NULL,NULL,'登录状态列表'),
(100,'物料分类','wms_item_type','0',1,'2022-08-18 15:47:49.000',NULL,NULL,NULL),
(101,'承运商级别','wms_carrier_level','0',1,'2022-08-18 17:50:40.000',NULL,NULL,NULL),
(102,'供应商级别','wms_supplier_level','0',1,'2022-08-18 18:05:02.000',NULL,NULL,NULL),
(103,'入库类型','wms_receipt_type','0',1,'2022-08-21 15:03:58.000',NULL,NULL,NULL),
(104,'入库状态','wms_receipt_status','0',1,'2022-08-29 17:18:35.000',NULL,NULL,NULL),
(105,'出库类型','wms_shipment_type','0',1,'2022-10-20 13:33:29.000',NULL,NULL,NULL),
(106,'出库状态','wms_shipment_status','0',1,'2022-10-20 13:39:41.000',NULL,NULL,NULL),
(107,'移库类型','wms_movement_type','0',1,'2022-10-20 14:22:52.000',NULL,NULL,NULL),
(108,'移库状态','wms_movement_status','0',1,'2022-10-20 14:24:43.000',1,'2022-10-20 14:24:55.000',NULL),
(109,'盘点单据状态','wms_check_status','0',1,'2023-04-26 11:17:35.000',NULL,NULL,NULL),
(110,'供应商账号交易类型','wms_supplier_transaction_type','0',1,'2023-05-04 12:52:59.000',NULL,NULL,'1:结款；2:应付；3:入库单'),
(111,'客户账户交易类型','wms_customer_transaction_type','0',1,'2023-05-04 16:58:45.000',NULL,NULL,'1:结款；2:应付；3:出库单'),
(112,'库存操作类型','wms_inventory_oper_type','0',1,'2023-05-05 10:23:28.000',NULL,NULL,NULL),
(113,'盘点类型','wms_check_type','0',1,'2023-07-25 05:29:44.000',NULL,NULL,NULL),
(114,'库存看板类型','wms_inventory_panel_type','0',1,'2023-07-28 07:12:50.000',NULL,NULL,NULL),
(115,'库存结算状态','wms_settlement_status','0',1,'2023-08-02 13:34:27.000',NULL,NULL,NULL),
(116,'波次作业状态','wms_wave_status','0',1,'2023-08-28 14:59:32.000',NULL,NULL,NULL),
(117,'服务类型','service_type','0',1,'2025-12-05 10:54:18.000',NULL,NULL,NULL);

/*Table structure for table `sys_job` */

DROP TABLE IF EXISTS `sys_job`;

CREATE TABLE `sys_job` (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度表';

/*Data for the table `sys_job` */

insert  into `sys_job`(`job_id`,`job_name`,`job_group`,`invoke_target`,`cron_expression`,`misfire_policy`,`concurrent`,`status`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,'系统默认（无参）','DEFAULT','ryTask.ryNoParams','0/10 * * * * ?','3','1','1',1,'2022-06-17 17:20:29.000',NULL,NULL,''),
(2,'系统默认（有参）','DEFAULT','ryTask.ryParams(\'ry\')','0/15 * * * * ?','3','1','1',1,'2022-06-17 17:20:29.000',NULL,NULL,''),
(3,'系统默认（多参）','DEFAULT','ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)','0/20 * * * * ?','3','1','1',1,'2022-06-17 17:20:29.000',NULL,NULL,'');

/*Table structure for table `sys_job_log` */

DROP TABLE IF EXISTS `sys_job_log`;

CREATE TABLE `sys_job_log` (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) DEFAULT NULL COMMENT '日志信息',
  `status` char(1) DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度日志表';

/*Data for the table `sys_job_log` */

/*Table structure for table `sys_logininfor` */

DROP TABLE IF EXISTS `sys_logininfor`;

CREATE TABLE `sys_logininfor` (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) DEFAULT '' COMMENT '操作系统',
  `status` char(1) DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=43802 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统访问记录';

/*Data for the table `sys_logininfor` */

insert  into `sys_logininfor`(`info_id`,`user_name`,`ipaddr`,`login_location`,`browser`,`os`,`status`,`msg`,`login_time`) values 
(43749,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-27 15:27:12'),
(43750,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-28 08:58:50'),
(43751,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-28 09:52:05'),
(43752,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-11-28 09:55:17'),
(43753,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-11-28 09:56:10'),
(43754,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-28 09:56:16'),
(43755,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-11-28 09:57:28'),
(43756,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-11-28 09:57:33'),
(43757,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-03 13:56:40'),
(43758,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-03 13:56:45'),
(43759,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-03 14:43:07'),
(43760,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-03 14:43:29'),
(43761,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-03 14:43:32'),
(43762,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-03 17:32:33'),
(43763,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-03 17:32:36'),
(43764,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-03 18:03:50'),
(43765,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-03 19:03:58'),
(43766,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 08:52:46'),
(43767,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-04 09:32:26'),
(43768,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-04 09:33:33'),
(43769,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 09:33:37'),
(43770,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-04 09:42:11'),
(43771,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 09:44:13'),
(43772,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 11:22:49'),
(43773,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-04 11:23:50'),
(43774,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-04 11:24:50'),
(43775,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 11:24:55'),
(43776,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-04 11:29:28'),
(43777,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-04 11:35:50'),
(43778,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 11:35:55'),
(43779,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-04 13:21:40'),
(43780,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-04 13:21:40'),
(43781,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 13:21:43'),
(43782,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 14:16:51'),
(43783,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','1','验证码错误','2025-12-04 15:37:40'),
(43784,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 15:37:43'),
(43785,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-04 15:45:00'),
(43786,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 15:45:23'),
(43787,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 16:02:54'),
(43788,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 21:41:14'),
(43789,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-04 21:48:07'),
(43790,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 21:54:35'),
(43791,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-04 21:54:51'),
(43792,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-04 22:03:53'),
(43793,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-05 08:48:38'),
(43794,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-05 10:04:55'),
(43795,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-10 14:25:26'),
(43796,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-10 16:47:44'),
(43797,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-11 11:35:14'),
(43798,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-11 11:58:29'),
(43799,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','退出成功','2025-12-11 15:29:52'),
(43800,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-11 15:30:45'),
(43801,'admin','127.0.0.1','内网IP','Chrome 14','Windows 10','0','登录成功','2025-12-24 14:28:14');

/*Table structure for table `sys_menu` */

DROP TABLE IF EXISTS `sys_menu`;

CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) NOT NULL COMMENT '菜单名称',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `path` varchar(200) DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) DEFAULT NULL COMMENT '路由参数',
  `is_frame` int DEFAULT '1' COMMENT '是否为外链（0是 1否）',
  `is_cache` int DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) DEFAULT '#' COMMENT '菜单图标',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2301 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='菜单权限表';

/*Data for the table `sys_menu` */

insert  into `sys_menu`(`menu_id`,`menu_name`,`parent_id`,`order_num`,`path`,`component`,`query`,`is_frame`,`is_cache`,`menu_type`,`visible`,`status`,`perms`,`icon`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,'系统管理',0,300,'system',NULL,'',1,0,'M','0','0','','system',1,'2022-06-17 17:20:20.000',1,'2022-10-31 09:09:13.000','系统管理目录'),
(2,'系统监控',0,200,'monitor',NULL,'',1,0,'M','0','0','','monitor',1,'2022-06-17 17:20:20.000',1,'2022-10-31 09:09:02.000','系统监控目录'),
(3,'系统工具',0,100,'tool',NULL,'',1,0,'M','0','0','','tool',1,'2022-06-17 17:20:20.000',1,'2022-10-31 09:08:48.000','系统工具目录'),
(100,'用户管理',1,1,'user','system/user/index','',1,0,'C','0','0','system:user:list','user',1,'2022-06-17 17:20:20.000',NULL,NULL,'用户管理菜单'),
(101,'角色管理',1,2,'role','system/role/index','',1,0,'C','0','0','system:role:list','peoples',1,'2022-06-17 17:20:20.000',NULL,NULL,'角色管理菜单'),
(102,'菜单管理',1,3,'menu','system/menu/index','',1,0,'C','0','0','system:menu:list','tree-table',1,'2022-06-17 17:20:20.000',NULL,NULL,'菜单管理菜单'),
(103,'部门管理',1,4,'dept','system/dept/index','',1,0,'C','0','0','system:dept:list','tree',1,'2022-06-17 17:20:20.000',NULL,NULL,'部门管理菜单'),
(104,'岗位管理',1,5,'post','system/post/index','',1,0,'C','0','0','system:post:list','post',1,'2022-06-17 17:20:20.000',NULL,NULL,'岗位管理菜单'),
(105,'字典管理',1,6,'dict','system/dict/index','',1,0,'C','0','0','system:dict:list','dict',1,'2022-06-17 17:20:20.000',NULL,NULL,'字典管理菜单'),
(106,'参数设置',1,7,'config','system/config/index','',1,0,'C','0','0','system:config:list','edit',1,'2022-06-17 17:20:20.000',NULL,NULL,'参数设置菜单'),
(107,'通知公告',1,8,'notice','system/notice/index','',1,0,'C','0','0','system:notice:list','message',1,'2022-06-17 17:20:20.000',NULL,NULL,'通知公告菜单'),
(108,'日志管理',1,9,'log','','',1,0,'M','0','0','','log',1,'2022-06-17 17:20:20.000',NULL,NULL,'日志管理菜单'),
(109,'在线用户',2,1,'online','monitor/online/index','',1,0,'C','0','0','monitor:online:list','online',1,'2022-06-17 17:20:20.000',NULL,NULL,'在线用户菜单'),
(110,'定时任务',2,2,'job','monitor/job/index','',1,0,'C','0','0','monitor:job:list','job',1,'2022-06-17 17:20:20.000',NULL,NULL,'定时任务菜单'),
(111,'数据监控',2,3,'druid','monitor/druid/index','',1,0,'C','0','0','monitor:druid:list','druid',1,'2022-06-17 17:20:20.000',NULL,NULL,'数据监控菜单'),
(112,'服务监控',2,4,'server','monitor/server/index','',1,0,'C','0','0','monitor:server:list','server',1,'2022-06-17 17:20:20.000',NULL,NULL,'服务监控菜单'),
(113,'缓存监控',2,5,'cache','monitor/cache/index','',1,0,'C','0','0','monitor:cache:list','redis',1,'2022-06-17 17:20:20.000',NULL,NULL,'缓存监控菜单'),
(114,'表单构建',3,1,'build','tool/build/index','',1,0,'C','0','0','tool:build:list','build',1,'2022-06-17 17:20:21.000',NULL,NULL,'表单构建菜单'),
(115,'代码生成',3,2,'gen','tool/gen/index','',1,0,'C','0','0','tool:gen:list','code',1,'2022-06-17 17:20:21.000',NULL,NULL,'代码生成菜单'),
(116,'系统接口',3,3,'swagger','tool/swagger/index','',1,0,'C','0','0','tool:swagger:list','swagger',1,'2022-06-17 17:20:21.000',NULL,NULL,'系统接口菜单'),
(500,'操作日志',108,1,'operlog','monitor/operlog/index','',1,0,'C','0','0','monitor:operlog:list','form',1,'2022-06-17 17:20:21.000',NULL,NULL,'操作日志菜单'),
(501,'登录日志',0,11,'logininfor','monitor/logininfor/index','',1,0,'C','0','0','monitor:logininfor:list','logininfor',1,'2022-06-17 17:20:21.000',1,'2023-07-27 11:28:17.000','登录日志菜单'),
(1001,'用户查询',100,1,'','','',1,0,'F','0','0','system:user:query','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1002,'用户新增',100,2,'','','',1,0,'F','0','0','system:user:add','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1003,'用户修改',100,3,'','','',1,0,'F','0','0','system:user:edit','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1004,'用户删除',100,4,'','','',1,0,'F','0','0','system:user:remove','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1005,'用户导出',100,5,'','','',1,0,'F','0','0','system:user:export','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1006,'用户导入',100,6,'','','',1,0,'F','0','0','system:user:import','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1007,'重置密码',100,7,'','','',1,0,'F','0','0','system:user:resetPwd','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1008,'角色查询',101,1,'','','',1,0,'F','0','0','system:role:query','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1009,'角色新增',101,2,'','','',1,0,'F','0','0','system:role:add','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1010,'角色修改',101,3,'','','',1,0,'F','0','0','system:role:edit','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1011,'角色删除',101,4,'','','',1,0,'F','0','0','system:role:remove','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1012,'角色导出',101,5,'','','',1,0,'F','0','0','system:role:export','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1013,'菜单查询',102,1,'','','',1,0,'F','0','0','system:menu:query','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1014,'菜单新增',102,2,'','','',1,0,'F','0','0','system:menu:add','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1015,'菜单修改',102,3,'','','',1,0,'F','0','0','system:menu:edit','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1016,'菜单删除',102,4,'','','',1,0,'F','0','0','system:menu:remove','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1017,'部门查询',103,1,'','','',1,0,'F','0','0','system:dept:query','#',1,'2022-06-17 17:20:21.000',NULL,NULL,''),
(1018,'部门新增',103,2,'','','',1,0,'F','0','0','system:dept:add','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1019,'部门修改',103,3,'','','',1,0,'F','0','0','system:dept:edit','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1020,'部门删除',103,4,'','','',1,0,'F','0','0','system:dept:remove','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1021,'岗位查询',104,1,'','','',1,0,'F','0','0','system:post:query','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1022,'岗位新增',104,2,'','','',1,0,'F','0','0','system:post:add','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1023,'岗位修改',104,3,'','','',1,0,'F','0','0','system:post:edit','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1024,'岗位删除',104,4,'','','',1,0,'F','0','0','system:post:remove','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1025,'岗位导出',104,5,'','','',1,0,'F','0','0','system:post:export','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1026,'字典查询',105,1,'#','','',1,0,'F','0','0','system:dict:query','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1027,'字典新增',105,2,'#','','',1,0,'F','0','0','system:dict:add','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1028,'字典修改',105,3,'#','','',1,0,'F','0','0','system:dict:edit','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1029,'字典删除',105,4,'#','','',1,0,'F','0','0','system:dict:remove','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1030,'字典导出',105,5,'#','','',1,0,'F','0','0','system:dict:export','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1031,'参数查询',106,1,'#','','',1,0,'F','0','0','system:config:query','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1032,'参数新增',106,2,'#','','',1,0,'F','0','0','system:config:add','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1033,'参数修改',106,3,'#','','',1,0,'F','0','0','system:config:edit','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1034,'参数删除',106,4,'#','','',1,0,'F','0','0','system:config:remove','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1035,'参数导出',106,5,'#','','',1,0,'F','0','0','system:config:export','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1036,'公告查询',107,1,'#','','',1,0,'F','0','0','system:notice:query','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1037,'公告新增',107,2,'#','','',1,0,'F','0','0','system:notice:add','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1038,'公告修改',107,3,'#','','',1,0,'F','0','0','system:notice:edit','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1039,'公告删除',107,4,'#','','',1,0,'F','0','0','system:notice:remove','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1040,'操作查询',500,1,'#','','',1,0,'F','0','0','monitor:operlog:query','#',1,'2022-06-17 17:20:22.000',NULL,NULL,''),
(1041,'操作删除',500,2,'#','','',1,0,'F','0','0','monitor:operlog:remove','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1042,'日志导出',500,4,'#','','',1,0,'F','0','0','monitor:operlog:export','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1043,'登录查询',501,1,'#','','',1,0,'F','0','0','monitor:logininfor:query','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1044,'登录删除',501,2,'#','','',1,0,'F','0','0','monitor:logininfor:remove','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1045,'日志导出',501,3,'#','','',1,0,'F','0','0','monitor:logininfor:export','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1046,'在线查询',109,1,'#','','',1,0,'F','0','0','monitor:online:query','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1047,'批量强退',109,2,'#','','',1,0,'F','0','0','monitor:online:batchLogout','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1048,'单条强退',109,3,'#','','',1,0,'F','0','0','monitor:online:forceLogout','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1049,'任务查询',110,1,'#','','',1,0,'F','0','0','monitor:job:query','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1050,'任务新增',110,2,'#','','',1,0,'F','0','0','monitor:job:add','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1051,'任务修改',110,3,'#','','',1,0,'F','0','0','monitor:job:edit','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1052,'任务删除',110,4,'#','','',1,0,'F','0','0','monitor:job:remove','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1053,'状态修改',110,5,'#','','',1,0,'F','0','0','monitor:job:changeStatus','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1054,'任务导出',110,7,'#','','',1,0,'F','0','0','monitor:job:export','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1055,'生成查询',115,1,'#','','',1,0,'F','0','0','tool:gen:query','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1056,'生成修改',115,2,'#','','',1,0,'F','0','0','tool:gen:edit','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1057,'生成删除',115,3,'#','','',1,0,'F','0','0','tool:gen:remove','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1058,'导入代码',115,2,'#','','',1,0,'F','0','0','tool:gen:import','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1059,'预览代码',115,4,'#','','',1,0,'F','0','0','tool:gen:preview','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(1060,'生成代码',115,5,'#','','',1,0,'F','0','0','tool:gen:code','#',1,'2022-06-17 17:20:23.000',NULL,NULL,''),
(2096,'库区',2193,2,'area','wms/area/index',NULL,1,0,'C','0','0','wms:area:list','#',1,'2022-07-29 16:08:33.000',1,'2022-10-30 22:17:57.000','货区菜单'),
(2097,'货区查询',2096,1,'','',NULL,1,0,'F','0','0','wms:area:query','#',1,'2022-07-29 16:08:33.000',0,NULL,''),
(2098,'货区新增',2096,2,'','',NULL,1,0,'F','0','0','wms:area:add','#',1,'2022-07-29 16:08:33.000',0,NULL,''),
(2099,'货区修改',2096,3,'','',NULL,1,0,'F','0','0','wms:area:edit','#',1,'2022-07-29 16:08:33.000',0,NULL,''),
(2100,'货区删除',2096,4,'','',NULL,1,0,'F','0','0','wms:area:remove','#',1,'2022-07-29 16:08:33.000',0,NULL,''),
(2101,'货区导出',2096,5,'','',NULL,1,0,'F','0','0','wms:area:export','#',1,'2022-07-29 16:08:33.000',0,NULL,''),
(2102,'医护人员',2198,6,'carrier','wms/carrier/index',NULL,1,0,'C','0','0','wms:carrier:list','#',1,'2022-07-29 16:08:42.000',1,'2025-12-03 19:22:38.000','承运商菜单'),
(2103,'承运商查询',2102,1,'','',NULL,1,0,'F','0','0','wms:carrier:query','#',1,'2022-07-29 16:08:42.000',0,NULL,''),
(2104,'承运商新增',2102,2,'','',NULL,1,0,'F','0','0','wms:carrier:add','#',1,'2022-07-29 16:08:42.000',0,NULL,''),
(2105,'承运商修改',2102,3,'','',NULL,1,0,'F','0','0','wms:carrier:edit','#',1,'2022-07-29 16:08:42.000',0,NULL,''),
(2106,'承运商删除',2102,4,'','',NULL,1,0,'F','0','0','wms:carrier:remove','#',1,'2022-07-29 16:08:43.000',0,NULL,''),
(2107,'承运商导出',2102,5,'','',NULL,1,0,'F','0','0','wms:carrier:export','#',1,'2022-07-29 16:08:43.000',0,NULL,''),
(2108,'老人',2198,5,'customer','wms/customer/index',NULL,1,0,'C','0','0','wms:customer:list','#',1,'2022-07-29 16:08:51.000',1,'2025-12-03 16:46:57.000','客户菜单'),
(2109,'客户查询',2108,1,'','',NULL,1,0,'F','0','0','wms:customer:query','#',1,'2022-07-29 16:08:51.000',0,NULL,''),
(2110,'客户新增',2108,2,'','',NULL,1,0,'F','0','0','wms:customer:add','#',1,'2022-07-29 16:08:51.000',0,NULL,''),
(2111,'客户修改',2108,3,'','',NULL,1,0,'F','0','0','wms:customer:edit','#',1,'2022-07-29 16:08:51.000',0,NULL,''),
(2112,'客户删除',2108,4,'','',NULL,1,0,'F','0','0','wms:customer:remove','#',1,'2022-07-29 16:08:51.000',0,NULL,''),
(2113,'客户导出',2108,5,'','',NULL,1,0,'F','0','0','wms:customer:export','#',1,'2022-07-29 16:08:51.000',0,NULL,''),
(2114,'发货记录',2197,5,'delivery','wms/delivery/index',NULL,1,0,'C','0','0','wms:delivery:list','#',1,'2022-07-29 16:31:18.000',1,'2022-10-30 22:09:55.000','发货记录菜单'),
(2115,'发货记录查询',2114,1,'','',NULL,1,0,'F','0','0','wms:delivery:query','#',1,'2022-07-29 16:31:18.000',0,NULL,''),
(2116,'发货记录新增',2114,2,'','',NULL,1,0,'F','0','0','wms:delivery:add','#',1,'2022-07-29 16:31:18.000',0,NULL,''),
(2117,'发货记录修改',2114,3,'','',NULL,1,0,'F','0','0','wms:delivery:edit','#',1,'2022-07-29 16:31:18.000',0,NULL,''),
(2118,'发货记录删除',2114,4,'','',NULL,1,0,'F','0','0','wms:delivery:remove','#',1,'2022-07-29 16:31:18.000',0,NULL,''),
(2119,'发货记录导出',2114,5,'','',NULL,1,0,'F','0','0','wms:delivery:export','#',1,'2022-07-29 16:31:18.000',0,NULL,''),
(2120,'养老管理',0,1,'inventory','wms/inventory/index',NULL,1,0,'C','0','1','wms:inventory:list','chart',1,'2022-07-29 16:34:37.000',1,'2025-12-03 16:49:39.000','库存菜单'),
(2121,'人员查询',2120,1,'','',NULL,1,0,'F','0','0','wms:inventory:query','#',1,'2022-07-29 16:34:37.000',1,'2025-12-03 14:54:01.000',''),
(2122,'新增老人',2120,2,'','',NULL,1,0,'F','0','0','wms:inventory:add','#',1,'2022-07-29 16:34:37.000',1,'2025-12-03 14:54:17.000',''),
(2123,'人员修改',2120,3,'','',NULL,1,0,'F','0','0','wms:inventory:edit','#',1,'2022-07-29 16:34:37.000',1,'2025-12-03 14:54:54.000',''),
(2124,'人员删除',2120,4,'','',NULL,1,0,'F','0','0','wms:inventory:remove','#',1,'2022-07-29 16:34:37.000',1,'2025-12-03 14:55:06.000',''),
(2125,'人员数据导出',2120,5,'','',NULL,1,0,'F','0','0','wms:inventory:export','#',1,'2022-07-29 16:34:37.000',1,'2025-12-03 14:55:26.000',''),
(2126,'出入记录',2197,4,'inventoryHistory','wms/inventoryHistory/index',NULL,1,0,'C','0','0','wms:inventoryHistory:list','#',1,'2022-07-29 16:34:45.000',1,'2023-08-02 10:47:06.000','库存记录菜单'),
(2127,'库存记录查询',2126,1,'','',NULL,1,0,'F','0','0','wms:inventoryHistory:query','#',1,'2022-07-29 16:34:46.000',0,NULL,''),
(2128,'库存记录新增',2126,2,'','',NULL,1,0,'F','0','0','wms:inventoryHistory:add','#',1,'2022-07-29 16:34:46.000',0,NULL,''),
(2129,'库存记录修改',2126,3,'','',NULL,1,0,'F','0','0','wms:inventoryHistory:edit','#',1,'2022-07-29 16:34:46.000',0,NULL,''),
(2130,'库存记录删除',2126,4,'','',NULL,1,0,'F','0','0','wms:inventoryHistory:remove','#',1,'2022-07-29 16:34:46.000',0,NULL,''),
(2131,'库存记录导出',2126,5,'','',NULL,1,0,'F','0','0','wms:inventoryHistory:export','#',1,'2022-07-29 16:34:46.000',0,NULL,''),
(2132,'移库',2192,6,'inventoryMovement','wms/inventoryMovement/index',NULL,1,0,'C','0','0','wms:inventoryMovement:list','#',1,'2022-07-29 16:34:54.000',1,'2022-10-30 22:07:05.000','库存移动菜单'),
(2133,'库存移动查询',2132,1,'','',NULL,1,0,'F','0','0','wms:inventoryMovement:query','#',1,'2022-07-29 16:34:54.000',0,NULL,''),
(2134,'库存移动新增',2132,2,'','',NULL,1,0,'F','0','0','wms:inventoryMovement:add','#',1,'2022-07-29 16:34:54.000',0,NULL,''),
(2135,'库存移动修改',2132,3,'','',NULL,1,0,'F','0','0','wms:inventoryMovement:edit','#',1,'2022-07-29 16:34:54.000',0,NULL,''),
(2136,'库存移动删除',2132,4,'','',NULL,1,0,'F','0','0','wms:inventoryMovement:remove','#',1,'2022-07-29 16:34:54.000',0,NULL,''),
(2137,'库存移动导出',2132,5,'','',NULL,1,0,'F','0','0','wms:inventoryMovement:export','#',1,'2022-07-29 16:34:54.000',0,NULL,''),
(2138,'库存移动详情',2192,100,'inventoryMovementDetail','wms/inventoryMovementDetail/index',NULL,1,0,'C','1','0','wms:inventoryMovementDetail:list','#',1,'2022-07-29 16:35:04.000',1,'2022-10-30 22:05:06.000','库存移动详情菜单'),
(2139,'库存移动详情查询',2138,1,'','',NULL,1,0,'F','0','0','wms:inventoryMovementDetail:query','#',1,'2022-07-29 16:35:04.000',0,NULL,''),
(2140,'库存移动详情新增',2138,2,'','',NULL,1,0,'F','0','0','wms:inventoryMovementDetail:add','#',1,'2022-07-29 16:35:04.000',0,NULL,''),
(2141,'库存移动详情修改',2138,3,'','',NULL,1,0,'F','0','0','wms:inventoryMovementDetail:edit','#',1,'2022-07-29 16:35:04.000',0,NULL,''),
(2142,'库存移动详情删除',2138,4,'','',NULL,1,0,'F','0','0','wms:inventoryMovementDetail:remove','#',1,'2022-07-29 16:35:04.000',0,NULL,''),
(2143,'库存移动详情导出',2138,5,'','',NULL,1,0,'F','0','0','wms:inventoryMovementDetail:export','#',1,'2022-07-29 16:35:04.000',0,NULL,''),
(2144,'医护用品',0,4,'item','',NULL,1,0,'M','0','0','','shopping',1,'2022-07-29 16:35:13.000',1,'2025-12-03 19:11:09.000','物料菜单'),
(2145,'物料查询',2216,1,'','',NULL,1,0,'F','0','0','wms:item:query','#',1,'2022-07-29 16:35:13.000',1,'2023-04-26 17:34:01.000',''),
(2146,'物料新增',2216,2,'','',NULL,1,0,'F','0','0','wms:item:add','#',1,'2022-07-29 16:35:13.000',1,'2023-04-26 17:34:18.000',''),
(2147,'物料修改',2216,3,'','',NULL,1,0,'F','0','0','wms:item:edit','#',1,'2022-07-29 16:35:13.000',1,'2023-04-26 17:34:25.000',''),
(2148,'物料删除',2216,4,'','',NULL,1,0,'F','0','0','wms:item:remove','#',1,'2022-07-29 16:35:13.000',1,'2023-04-26 17:34:33.000',''),
(2149,'物料导出',2216,5,'','',NULL,1,0,'F','0','0','wms:item:export','#',1,'2022-07-29 16:35:13.000',1,'2023-04-26 17:34:41.000',''),
(2150,'货架',2193,3,'rack','wms/rack/index',NULL,1,0,'C','0','0','wms:rack:list','#',1,'2022-07-29 16:35:22.000',1,'2022-10-30 22:18:04.000','货架菜单'),
(2151,'货架查询',2150,1,'','',NULL,1,0,'F','0','0','wms:rack:query','#',1,'2022-07-29 16:35:22.000',0,NULL,''),
(2152,'货架新增',2150,2,'','',NULL,1,0,'F','0','0','wms:rack:add','#',1,'2022-07-29 16:35:22.000',0,NULL,''),
(2153,'货架修改',2150,3,'','',NULL,1,0,'F','0','0','wms:rack:edit','#',1,'2022-07-29 16:35:22.000',0,NULL,''),
(2154,'货架删除',2150,4,'','',NULL,1,0,'F','0','0','wms:rack:remove','#',1,'2022-07-29 16:35:22.000',0,NULL,''),
(2155,'货架导出',2150,5,'','',NULL,1,0,'F','0','0','wms:rack:export','#',1,'2022-07-29 16:35:22.000',0,NULL,''),
(2156,'入库',2192,1,'receiptOrder','wms/receiptOrder/index',NULL,1,0,'C','0','0','wms:receiptOrder:list','#',1,'2022-07-29 16:35:29.000',1,'2025-12-11 11:41:12.000','入库单菜单'),
(2157,'入库单查询',2156,1,'','',NULL,1,0,'F','0','0','wms:receiptOrder:query','#',1,'2022-07-29 16:35:29.000',0,NULL,''),
(2158,'编辑入库单',2192,2,'receiptOrder/edit','wms/receiptOrder/edit',NULL,1,0,'C','1','0','wms:receiptOrder:add','#',1,'2022-07-29 16:35:29.000',1,'2022-08-31 15:54:00.000',''),
(2159,'入库单修改',2156,3,'','',NULL,1,0,'F','0','0','wms:receiptOrder:edit','#',1,'2022-07-29 16:35:29.000',0,NULL,''),
(2160,'入库单删除',2156,4,'','',NULL,1,0,'F','0','0','wms:receiptOrder:remove','#',1,'2022-07-29 16:35:30.000',0,NULL,''),
(2161,'入库单导出',2156,5,'','',NULL,1,0,'F','0','0','wms:receiptOrder:export','#',1,'2022-07-29 16:35:30.000',0,NULL,''),
(2162,'入库单详情',2192,100,'receiptOrderDetail','wms/receiptOrderDetail/index',NULL,1,0,'C','1','0','wms:receiptOrderDetail:list','#',1,'2022-07-29 16:35:36.000',1,'2022-10-30 22:04:29.000','入库单详情菜单'),
(2163,'入库单详情查询',2162,1,'','',NULL,1,0,'F','0','0','wms:receiptOrderDetail:query','#',1,'2022-07-29 16:35:36.000',0,NULL,''),
(2164,'入库单详情新增',2162,2,'','',NULL,1,0,'F','0','0','wms:receiptOrderDetail:add','#',1,'2022-07-29 16:35:36.000',0,NULL,''),
(2165,'入库单详情修改',2162,3,'','',NULL,1,0,'F','0','0','wms:receiptOrderDetail:edit','#',1,'2022-07-29 16:35:36.000',0,NULL,''),
(2166,'入库单详情删除',2162,4,'','',NULL,1,0,'F','0','0','wms:receiptOrderDetail:remove','#',1,'2022-07-29 16:35:36.000',0,NULL,''),
(2167,'入库单详情导出',2162,5,'','',NULL,1,0,'F','0','0','wms:receiptOrderDetail:export','#',1,'2022-07-29 16:35:36.000',0,NULL,''),
(2168,'出库',2192,2,'shipmentOrder','wms/shipmentOrder/index',NULL,1,0,'C','0','0','wms:shipmentOrder:list','#',1,'2022-07-29 16:35:44.000',1,'2022-10-30 22:06:45.000','出库单菜单'),
(2169,'出库单查询',2168,1,'','',NULL,1,0,'F','0','0','wms:shipmentOrder:query','#',1,'2022-07-29 16:35:45.000',0,NULL,''),
(2170,'出库单新增',2168,2,'','',NULL,1,0,'F','0','0','wms:shipmentOrder:add','#',1,'2022-07-29 16:35:45.000',0,NULL,''),
(2171,'出库单修改',2168,3,'','',NULL,1,0,'F','0','0','wms:shipmentOrder:edit','#',1,'2022-07-29 16:35:45.000',0,NULL,''),
(2172,'出库单删除',2168,4,'','',NULL,1,0,'F','0','0','wms:shipmentOrder:remove','#',1,'2022-07-29 16:35:45.000',0,NULL,''),
(2173,'出库单导出',2168,5,'','',NULL,1,0,'F','0','0','wms:shipmentOrder:export','#',1,'2022-07-29 16:35:45.000',0,NULL,''),
(2174,'出库单详情',2192,100,'shipmentOrderDetail','wms/shipmentOrderDetail/index',NULL,1,0,'C','1','0','wms:shipmentOrderDetail:list','#',1,'2022-07-29 16:35:52.000',1,'2022-10-30 22:04:05.000','出库单详情菜单'),
(2175,'出库单详情查询',2174,1,'','',NULL,1,0,'F','0','0','wms:shipmentOrderDetail:query','#',1,'2022-07-29 16:35:52.000',0,NULL,''),
(2176,'出库单详情新增',2174,2,'','',NULL,1,0,'F','0','0','wms:shipmentOrderDetail:add','#',1,'2022-07-29 16:35:52.000',0,NULL,''),
(2177,'出库单详情修改',2174,3,'','',NULL,1,0,'F','0','0','wms:shipmentOrderDetail:edit','#',1,'2022-07-29 16:35:52.000',0,NULL,''),
(2178,'出库单详情删除',2174,4,'','',NULL,1,0,'F','0','0','wms:shipmentOrderDetail:remove','#',1,'2022-07-29 16:35:52.000',0,NULL,''),
(2179,'出库单详情导出',2174,5,'','',NULL,1,0,'F','0','0','wms:shipmentOrderDetail:export','#',1,'2022-07-29 16:35:52.000',0,NULL,''),
(2180,'供货商',2198,5,'supplier','wms/supplier/index',NULL,1,0,'C','0','0','wms:supplier:list','#',1,'2022-07-29 16:35:59.000',1,'2025-12-03 19:22:25.000','供应商菜单'),
(2181,'供应商查询',2180,1,'','',NULL,1,0,'F','0','0','wms:supplier:query','#',1,'2022-07-29 16:35:59.000',0,NULL,''),
(2182,'供应商新增',2180,2,'','',NULL,1,0,'F','0','0','wms:supplier:add','#',1,'2022-07-29 16:35:59.000',0,NULL,''),
(2183,'供应商修改',2180,3,'','',NULL,1,0,'F','0','0','wms:supplier:edit','#',1,'2022-07-29 16:35:59.000',0,NULL,''),
(2184,'供应商删除',2180,4,'','',NULL,1,0,'F','0','0','wms:supplier:remove','#',1,'2022-07-29 16:35:59.000',0,NULL,''),
(2185,'供应商导出',2180,5,'','',NULL,1,0,'F','0','0','wms:supplier:export','#',1,'2022-07-29 16:36:00.000',0,NULL,''),
(2186,'生活仓库/库区',0,5,'warehouse','wms/warehouse/index',NULL,1,0,'C','0','0','wms:warehouse:list','component',1,'2022-07-29 16:36:31.000',1,'2025-12-03 16:53:44.000','仓库菜单'),
(2187,'仓库查询',2186,1,'','',NULL,1,0,'F','0','0','wms:warehouse:query','#',1,'2022-07-29 16:36:31.000',0,NULL,''),
(2188,'仓库新增',2186,2,'','',NULL,1,0,'F','0','0','wms:warehouse:add','#',1,'2022-07-29 16:36:31.000',0,NULL,''),
(2189,'仓库修改',2186,3,'','',NULL,1,0,'F','0','0','wms:warehouse:edit','#',1,'2022-07-29 16:36:31.000',0,NULL,''),
(2190,'仓库删除',2186,4,'','',NULL,1,0,'F','0','0','wms:warehouse:remove','#',1,'2022-07-29 16:36:31.000',0,NULL,''),
(2191,'仓库导出',2186,5,'','',NULL,1,0,'F','0','0','wms:warehouse:export','#',1,'2022-07-29 16:36:31.000',0,NULL,''),
(2192,'物品出入',0,2,'wms',NULL,NULL,1,0,'M','0','0','','redis',1,'2022-07-29 18:09:52.000',1,'2025-12-04 11:45:53.000',''),
(2193,'仓库/库区/货架',0,4,'basic',NULL,NULL,1,0,'M','1','0','','component',1,'2022-08-09 08:57:46.000',1,'2023-08-02 10:43:10.000',''),
(2194,'发货/入库',2192,2,'receiptOrder/status','wms/receiptOrder/status',NULL,1,0,'C','1','0','wms:receiptOrder:status','#',1,'2022-09-27 14:16:42.000',1,'2022-09-27 14:17:19.000',''),
(2195,'编辑出库单',2192,2,'shipmentOrder/edit','wms/shipmentOrder/edit',NULL,1,0,'C','1','0','wms:shipmentOrder:add','#',1,'2022-10-20 16:38:26.000',1,'2022-10-24 18:47:03.000',''),
(2196,'发货/出库',2192,2,'shipmentOrder/status','wms/shipmentOrder/status',NULL,1,0,'C','1','0','wms:shipmentOrder:status','#',1,'2022-10-20 18:25:10.000',1,'2022-10-24 18:47:15.000',''),
(2197,'库存记录',0,7,'report',NULL,NULL,1,0,'M','0','1','','monitor',1,'2022-10-30 22:08:28.000',1,'2025-12-03 19:07:34.000',''),
(2198,'人员管理',0,6,'relation',NULL,NULL,1,0,'M','0','0','','peoples',1,'2022-10-30 22:20:24.000',1,'2025-12-04 09:21:42.000',''),
(2199,'编辑移库',2192,3,'inventoryMovement/edit','wms/inventoryMovement/edit',NULL,1,0,'C','1','0','wms:inventoryMovement:edit','#',1,'2022-11-02 15:13:46.000',1,'2022-11-02 15:14:49.000',''),
(2200,'移库操作',2192,4,'inventoryMovement/status','wms/inventoryMovement/status',NULL,1,0,'C','1','0','wms:inventoryMovement:status','#',1,'2022-11-02 15:15:57.000',NULL,NULL,''),
(2201,'库存盘点',0,3,'inventoryCheck','wms/inventoryCheck/index',NULL,1,0,'C','0','1','wms:inventoryCheck:list','example',1,'2023-04-20 13:24:37.000',1,'2025-12-10 15:28:00.000',''),
(2202,'库存盘点单据查询',2201,1,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheck:query','#',1,'2023-04-26 14:16:50.000',NULL,NULL,''),
(2203,'库存盘点单据新增',2201,2,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheck:add','#',1,'2023-04-26 14:17:20.000',NULL,NULL,''),
(2204,'库存盘点单据修改',2201,3,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheck:edit','#',1,'2023-04-26 14:17:49.000',NULL,NULL,''),
(2205,'库存盘点单据删除',2201,4,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheck:remove','#',1,'2023-04-26 14:18:11.000',NULL,NULL,''),
(2206,'库存盘点单据导出',2201,5,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheck:export','#',1,'2023-04-26 14:18:28.000',NULL,NULL,''),
(2207,'盘库',0,5,'/check',NULL,NULL,1,0,'M','1','0',NULL,'checkbox',1,'2023-04-26 14:19:57.000',NULL,NULL,''),
(2208,'编辑盘点单',2207,0,'edit','wms/inventoryCheck/edit',NULL,1,0,'C','1','0','wms:inventoryCheck:list','checkbox',1,'2023-04-26 14:20:43.000',NULL,NULL,''),
(2209,'查看盘点单',2207,1,'status','wms/inventoryCheck/status',NULL,1,0,'C','1','0',NULL,'#',1,'2023-04-26 14:22:09.000',NULL,NULL,''),
(2210,'盘点单据详情',2207,1,'inventoryCheckDetail','wms/inventoryCheckDetail/ind',NULL,1,0,'C','1','0','wms:inventoryCheckDetail:list','#',1,'2023-04-26 14:22:47.000',NULL,NULL,''),
(2211,'库存盘点单据详情查询',2210,1,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheckDetail:query','#',1,'2023-04-26 14:23:19.000',NULL,NULL,''),
(2212,'库存盘点单据详情新增',2210,2,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheckDetail:add','#',1,'2023-04-26 14:23:45.000',NULL,NULL,''),
(2213,'库存盘点单据详情修改',2210,3,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheckDetail:edit','#',1,'2023-04-26 14:24:16.000',NULL,NULL,''),
(2214,'库存盘点单据详情删除',2210,4,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheckDetail:remove','#',1,'2023-04-26 14:24:36.000',NULL,NULL,''),
(2215,'库存盘点单据详情导出',2210,5,'',NULL,NULL,1,0,'F','0','0','wms:inventoryCheckDetail:export','#',1,'2023-04-26 14:24:56.000',NULL,NULL,''),
(2216,'物料管理',2144,2,'item','wms/item/index',NULL,1,0,'C','0','0','wms:item:list','dict',1,'2023-04-26 17:33:32.000',NULL,NULL,''),
(2217,'分类管理',2144,1,'itemType','wms/itemType/index',NULL,1,0,'C','0','1','wms:itemType:list','dict',1,'2023-04-26 17:35:52.000',1,'2025-12-03 20:22:22.000',''),
(2218,'物料类型表查询',2217,1,'',NULL,NULL,1,0,'F','0','0','wms:itemType:query','#',1,'2023-04-26 17:36:20.000',NULL,NULL,''),
(2219,'物料类型表新增',2217,2,'',NULL,NULL,1,0,'F','0','0','wms:itemType:add','#',1,'2023-04-26 17:36:49.000',NULL,NULL,''),
(2220,'物料类型表修改',2217,3,'',NULL,NULL,1,0,'F','0','0','wms:itemType:edit','#',1,'2023-04-26 17:37:06.000',NULL,NULL,''),
(2221,'物料类型表删除',2217,4,'',NULL,NULL,1,0,'F','0','0','wms:itemType:remove','#',1,'2023-04-26 17:37:25.000',NULL,NULL,''),
(2222,'物料类型表导出',2217,5,'',NULL,NULL,1,0,'F','0','0','wms:itemType:export','#',1,'2023-04-26 17:37:42.000',NULL,NULL,''),
(2223,'供应商账户流水',2198,1,'supplierTransaction','wms/supplierTransaction/index',NULL,1,0,'C','1','0','wms:supplierTransaction:list','#',1,'2023-05-04 13:39:35.000',NULL,NULL,''),
(2224,'供应商账户流水查询',2223,1,'',NULL,NULL,1,0,'F','0','0','wms:supplierTransaction:query','#',1,'2023-05-04 13:39:55.000',NULL,NULL,''),
(2225,'供应商账户流水新增',2223,2,'',NULL,NULL,1,0,'F','0','0','wms:supplierTransaction:add','#',1,'2023-05-04 13:40:18.000',NULL,NULL,''),
(2226,'供应商账户流水修改',2223,3,'',NULL,NULL,1,0,'F','0','0','wms:supplierTransaction:edit','#',1,'2023-05-04 13:40:34.000',NULL,NULL,''),
(2227,'供应商账户流水删除',2223,4,'',NULL,NULL,1,0,'F','0','0','wms:supplierTransaction:remove','#',1,'2023-05-04 13:40:52.000',NULL,NULL,''),
(2228,'供应商账户流水导出',2223,5,'',NULL,NULL,1,0,'F','0','0','wms:supplierTransaction:export','#',1,'2023-05-04 13:41:14.000',NULL,NULL,''),
(2229,'客户账户流水',2198,1,'customerTransaction','wms/customerTransaction/index',NULL,1,0,'C','1','0','wms:customerTransaction:list','#',1,'2023-05-04 16:55:03.000',NULL,NULL,''),
(2230,'客户账户流水查询',2229,1,'',NULL,NULL,1,0,'F','0','0','wms:customerTransaction:query','#',1,'2023-05-04 16:55:57.000',NULL,NULL,''),
(2231,'客户账户流水新增',2229,2,'',NULL,NULL,1,0,'F','0','0','wms:customerTransaction:add','#',1,'2023-05-04 16:56:36.000',NULL,NULL,''),
(2232,'客户账户流水修改',2229,3,'',NULL,NULL,1,0,'F','0','0','wms:customerTransaction:edit','#',1,'2023-05-04 16:57:02.000',NULL,NULL,''),
(2233,'客户账户流水删除',2229,4,'',NULL,NULL,1,0,'F','0','0','wms:customerTransaction:remove','#',1,'2023-05-04 16:57:27.000',NULL,NULL,''),
(2234,'客户账户流水导出',2229,5,'',NULL,NULL,1,0,'F','0','0','wms:customerTransaction:export','#',1,'2023-05-04 16:57:56.000',NULL,NULL,''),
(2235,'库存结算',0,11,'settlement',NULL,NULL,1,0,'M','0','1','','log',1,'2023-08-02 13:05:35.000',1,'2025-12-03 19:07:26.000',''),
(2236,'库存年结',2235,7,'inventorySettlementYear','wms/inventorySettlement/index','{\"settlementType\": 2}',1,0,'C','0','0','wms:inventorySettlement:list','skill',1,'2023-04-20 16:10:49.000',1,'2023-04-21 12:10:29.000',''),
(2237,'查看结算单',2235,2,'inventorySettlement/status','wms/inventorySettlement/status',NULL,1,0,'C','1','0','wms:inventorySettlement:edit','chart',1,'2023-04-21 12:32:16.000',1,'2023-04-21 12:32:26.000',''),
(2238,'库存月结',2235,5,'inventorySettlementMonth','wms/inventorySettlement/index','{\"settlementType\": 1}',1,0,'C','0','0','wms:inventorySettlement:list','documentation',1,'2023-04-18 19:33:07.000',1,'2023-04-21 12:10:23.000','库存结算单菜单'),
(2239,'库存结算单查询',2235,1,'#','',NULL,1,0,'F','0','0','wms:inventorySettlement:query','#',1,'2023-04-18 19:33:08.000',0,NULL,''),
(2240,'库存结算单新增',2235,2,'#','',NULL,1,0,'F','0','0','wms:inventorySettlement:add','#',1,'2023-04-18 19:33:08.000',0,NULL,''),
(2241,'编辑库存结算',2235,3,'inventorySettlement/edit','wms/inventorySettlement/edit',NULL,1,0,'C','1','0','wms:inventorySettlement:edit','#',1,'2023-04-18 19:33:08.000',1,'2023-04-20 16:05:52.000',''),
(2242,'库存结算单删除',2235,4,'#','',NULL,1,0,'F','0','0','wms:inventorySettlement:remove','#',1,'2023-04-18 19:33:08.000',0,NULL,''),
(2243,'库存结算单导出',2235,5,'#','',NULL,1,0,'F','0','0','wms:inventorySettlement:export','#',1,'2023-04-18 19:33:08.000',0,NULL,''),
(2244,'波次',2192,1,'wave','wms/wave/index',NULL,1,0,'C','1','0','wms:wave:list','#',1,'2023-08-16 05:24:03.000',1,'2025-12-10 15:28:34.000','波次菜单'),
(2245,'波次查询',2244,1,'#','',NULL,1,0,'F','0','0','wms:wave:query','#',1,'2023-08-16 05:24:03.000',1,NULL,''),
(2246,'波次新增',2244,2,'#','',NULL,1,0,'F','0','0','wms:wave:add','#',1,'2023-08-16 05:24:03.000',1,NULL,''),
(2247,'波次修改',2244,3,'#','',NULL,1,0,'F','0','0','wms:wave:edit','#',1,'2023-08-16 05:24:03.000',1,NULL,''),
(2248,'波次删除',2244,4,'#','',NULL,1,0,'F','0','0','wms:wave:remove','#',1,'2023-08-16 05:24:03.000',1,NULL,''),
(2249,'波次导出',2244,5,'#','',NULL,1,0,'F','0','0','wms:wave:export','#',1,'2023-08-16 05:24:03.000',1,NULL,''),
(2250,'波次作业',2192,2,'wave/status','wms/wave/status',NULL,1,0,'C','1','0','','checkbox',1,'2023-08-16 07:44:29.000',1,'2025-12-10 15:28:40.000',''),
(2251,'批量入库',2192,6,'wave/receipt/status','wms/wave/receipt/status',NULL,1,0,'C','1','0','','#',1,'2023-09-05 10:09:55.000',1,'2025-12-10 15:28:51.000',''),
(2252,'预约入住',0,3,'wms:customer:list',NULL,NULL,1,0,'M','0','0','','log',1,'2025-12-04 11:44:34.000',1,'2025-12-04 13:45:28.000',''),
(2265,'养老院用户预约表',2120,1,'nursingHomeAppointment','wms/nursingHomeAppointment/index',NULL,1,0,'C','0','0','wms:nursingHomeAppointment:list','#',1,'2025-12-04 14:31:13.000',1,NULL,'养老院用户预约表菜单'),
(2266,'养老院用户预约表查询',2265,1,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:query','#',1,'2025-12-04 14:31:13.000',1,NULL,''),
(2267,'养老院用户预约表新增',2265,2,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:add','#',1,'2025-12-04 14:31:13.000',1,NULL,''),
(2268,'养老院用户预约表修改',2265,3,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:edit','#',1,'2025-12-04 14:31:13.000',1,NULL,''),
(2269,'养老院用户预约表删除',2265,4,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:remove','#',1,'2025-12-04 14:31:13.000',1,NULL,''),
(2270,'养老院用户预约表导出',2265,5,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:export','#',1,'2025-12-04 14:31:13.000',1,NULL,''),
(2295,'养老院用户预约表',2252,1,'nursingHomeAppointment','wms/nursingHomeAppointment/index',NULL,1,0,'C','0','0','wms:nursingHomeAppointment:list','#',1,'2025-12-05 11:55:00.000',1,NULL,'养老院用户预约表菜单'),
(2296,'养老院用户预约表查询',2295,1,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:query','#',1,'2025-12-05 11:55:00.000',1,NULL,''),
(2297,'养老院用户预约表新增',2295,2,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:add','#',1,'2025-12-05 11:55:00.000',1,NULL,''),
(2298,'养老院用户预约表修改',2295,3,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:edit','#',1,'2025-12-05 11:55:00.000',1,NULL,''),
(2299,'养老院用户预约表删除',2295,4,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:remove','#',1,'2025-12-05 11:55:00.000',1,NULL,''),
(2300,'养老院用户预约表导出',2295,5,'#','',NULL,1,0,'F','0','0','wms:nursingHomeAppointment:export','#',1,'2025-12-05 11:55:00.000',1,NULL,'');

/*Table structure for table `sys_notice` */

DROP TABLE IF EXISTS `sys_notice`;

CREATE TABLE `sys_notice` (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) NOT NULL COMMENT '公告标题',
  `notice_type` char(1) NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob COMMENT '公告内容',
  `status` char(1) DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='通知公告表';

/*Data for the table `sys_notice` */

insert  into `sys_notice`(`notice_id`,`notice_title`,`notice_type`,`notice_content`,`status`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,'温馨提醒：2018-07-01 若依新版本发布啦','2','新版本内容','0',1,'2022-06-17 17:20:29',NULL,NULL,'管理员'),
(2,'维护通知：2018-07-01 若依系统凌晨维护','1','维护内容','0',1,'2022-06-17 17:20:30',NULL,NULL,'管理员');

/*Table structure for table `sys_oper_log` */

DROP TABLE IF EXISTS `sys_oper_log`;

CREATE TABLE `sys_oper_log` (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) DEFAULT '' COMMENT '模块标题',
  `business_type` int DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) DEFAULT '' COMMENT '请求方式',
  `operator_type` int DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) DEFAULT '' COMMENT '返回参数',
  `status` int DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`oper_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=359 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='操作日志记录';

/*Data for the table `sys_oper_log` */

insert  into `sys_oper_log`(`oper_id`,`title`,`business_type`,`method`,`request_method`,`operator_type`,`oper_name`,`dept_name`,`oper_url`,`oper_ip`,`oper_location`,`oper_param`,`json_result`,`status`,`error_msg`,`oper_time`) values 
(1,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"chart\",\"orderNum\":\"1\",\"menuName\":\"养老管理\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"inventory\",\"component\":\"wms/inventory/index\",\"children\":[],\"createTime\":\"2022-07-29 16:34:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2120,\"menuType\":\"C\",\"perms\":\"wms:inventory:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 14:51:53'),
(2,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"人员查询\",\"params\":{},\"parentId\":2120,\"isCache\":\"0\",\"path\":\"\",\"component\":\"\",\"children\":[],\"createTime\":\"2022-07-29 16:34:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2121,\"menuType\":\"F\",\"perms\":\"wms:inventory:query\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 14:54:01'),
(3,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"2\",\"menuName\":\"新增老人\",\"params\":{},\"parentId\":2120,\"isCache\":\"0\",\"path\":\"\",\"component\":\"\",\"children\":[],\"createTime\":\"2022-07-29 16:34:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2122,\"menuType\":\"F\",\"perms\":\"wms:inventory:add\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 14:54:17'),
(4,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"3\",\"menuName\":\"人员修改\",\"params\":{},\"parentId\":2120,\"isCache\":\"0\",\"path\":\"\",\"component\":\"\",\"children\":[],\"createTime\":\"2022-07-29 16:34:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2123,\"menuType\":\"F\",\"perms\":\"wms:inventory:edit\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 14:54:54'),
(5,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"4\",\"menuName\":\"人员删除\",\"params\":{},\"parentId\":2120,\"isCache\":\"0\",\"path\":\"\",\"component\":\"\",\"children\":[],\"createTime\":\"2022-07-29 16:34:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2124,\"menuType\":\"F\",\"perms\":\"wms:inventory:remove\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 14:55:06'),
(6,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"5\",\"menuName\":\"人员数据导出\",\"params\":{},\"parentId\":2120,\"isCache\":\"0\",\"path\":\"\",\"component\":\"\",\"children\":[],\"createTime\":\"2022-07-29 16:34:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2125,\"menuType\":\"F\",\"perms\":\"wms:inventory:export\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 14:55:26'),
(7,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"5\",\"menuName\":\"老人\",\"params\":{},\"parentId\":2198,\"isCache\":\"0\",\"path\":\"customer\",\"component\":\"wms/customer/index\",\"children\":[],\"createTime\":\"2022-07-29 16:08:51\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2108,\"menuType\":\"C\",\"perms\":\"wms:customer:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 16:46:57'),
(8,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"5\",\"menuName\":\"护工\",\"params\":{},\"parentId\":2198,\"isCache\":\"0\",\"path\":\"supplier\",\"component\":\"wms/supplier/index\",\"children\":[],\"createTime\":\"2022-07-29 16:35:59\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2180,\"menuType\":\"C\",\"perms\":\"wms:supplier:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 16:47:35'),
(9,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"6\",\"menuName\":\"医生\",\"params\":{},\"parentId\":2198,\"isCache\":\"0\",\"path\":\"carrier\",\"component\":\"wms/carrier/index\",\"children\":[],\"createTime\":\"2022-07-29 16:08:42\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2102,\"menuType\":\"C\",\"perms\":\"wms:carrier:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 16:47:48'),
(10,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"peoples\",\"orderNum\":\"6\",\"menuName\":\"老人/护工/医生\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"relation\",\"children\":[],\"createTime\":\"2022-10-30 22:20:24\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2198,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 16:48:29'),
(11,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"chart\",\"orderNum\":\"1\",\"menuName\":\"养老管理\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"inventory\",\"component\":\"wms/inventory/index\",\"children\":[],\"createTime\":\"2022-07-29 16:34:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2120,\"menuType\":\"C\",\"perms\":\"wms:inventory:list\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 16:49:39'),
(12,'仓库',1,'com.cyl.wms.controller.WarehouseController.add()','POST',1,'admin',NULL,'/wms/warehouse','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-03 16:51:51\",\"id\":1,\"delFlag\":0,\"warehouseName\":\"食物\",\"warehouseNo\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 16:51:51'),
(13,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"鸡蛋\",\"areaNo\":\"1\",\"createTime\":\"2025-12-03 16:52:09\",\"warehouseId\":1,\"id\":1,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 16:52:09'),
(14,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"牛奶\",\"areaNo\":\"2\",\"createTime\":\"2025-12-03 16:52:25\",\"warehouseId\":1,\"id\":2,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 16:52:25'),
(15,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"component\",\"orderNum\":\"5\",\"menuName\":\"生活仓库/库区\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"warehouse\",\"component\":\"wms/warehouse/index\",\"children\":[],\"createTime\":\"2022-07-29 16:36:31\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2186,\"menuType\":\"C\",\"perms\":\"wms:warehouse:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 16:53:44'),
(16,'客户',1,'com.cyl.wms.controller.CustomerController.add()','POST',1,'admin',NULL,'/wms/customer','127.0.0.1','内网IP','{\"bankAccount\":\"4567\",\"address\":\"456\",\"customerPerson\":\"45678\",\"mobile\":\"123\",\"bankName\":\"1234\",\"remark\":\"0\",\"delFlag\":0,\"customerLevel\":\"123456\",\"customerName\":\"小明\",\"createBy\":1,\"createTime\":\"2025-12-03 18:04:47\",\"tel\":\"12345\",\"id\":1,\"customerNo\":\"1\",\"email\":\"456789\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 18:04:47'),
(17,'供应商',1,'com.cyl.wms.controller.SupplierController.add()','POST',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"bankAccount\":\"234\",\"supplierName\":\"小王\",\"address\":\"12\",\"level\":\"第一级\",\"supplierNo\":\"1\",\"bankName\":\"123\",\"remark\":\"0\",\"mobileNo\":\"23\",\"delFlag\":0,\"telNo\":\"1234\",\"createBy\":1,\"createTime\":\"2025-12-03 18:06:26\",\"contact\":\"2345\",\"id\":1,\"email\":\"23456\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 18:06:26'),
(18,'承运商',1,'com.cyl.wms.controller.CarrierController.add()','POST',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"address\":\"12\",\"level\":\"第一级\",\"mobile\":\"23\",\"remark\":\"0\",\"delFlag\":0,\"createBy\":1,\"carrierName\":\"小沈\",\"createTime\":\"2025-12-03 18:07:17\",\"carrierNo\":\"1\",\"contact\":\"2345\",\"tel\":\"123\",\"id\":1,\"email\":\"23456\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 18:07:17'),
(19,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"log\",\"orderNum\":\"11\",\"menuName\":\"库存结算\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"settlement\",\"children\":[],\"createTime\":\"2023-08-02 13:05:35\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2235,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 19:07:26'),
(20,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"monitor\",\"orderNum\":\"7\",\"menuName\":\"库存记录\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"report\",\"children\":[],\"createTime\":\"2022-10-30 22:08:28\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2197,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 19:07:34'),
(21,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"shopping\",\"orderNum\":\"4\",\"menuName\":\"医护用品\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"item\",\"component\":\"\",\"children\":[],\"createTime\":\"2022-07-29 16:35:13\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2144,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 19:11:09'),
(22,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"peoples\",\"orderNum\":\"6\",\"menuName\":\"老人/供货商/医护人员\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"relation\",\"children\":[],\"createTime\":\"2022-10-30 22:20:24\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2198,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 19:22:15'),
(23,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"5\",\"menuName\":\"供货商\",\"params\":{},\"parentId\":2198,\"isCache\":\"0\",\"path\":\"supplier\",\"component\":\"wms/supplier/index\",\"children\":[],\"createTime\":\"2022-07-29 16:35:59\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2180,\"menuType\":\"C\",\"perms\":\"wms:supplier:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 19:22:25'),
(24,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"6\",\"menuName\":\"医护人员\",\"params\":{},\"parentId\":2198,\"isCache\":\"0\",\"path\":\"carrier\",\"component\":\"wms/carrier/index\",\"children\":[],\"createTime\":\"2022-07-29 16:08:42\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2102,\"menuType\":\"C\",\"perms\":\"wms:carrier:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 19:22:38'),
(25,'物料类型表',1,'com.cyl.wms.controller.ItemTypeController.add()','POST',1,'admin',NULL,'/wms/itemType','127.0.0.1','内网IP','{\"createBy\":1,\"parentName\":\"11\",\"children\":[],\"createTime\":\"2025-12-03 20:02:56\",\"typeName\":\"安神\",\"delFlag\":\"0\",\"itemTypeId\":1,\"status\":\"0\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:02:56'),
(26,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"救心丸\",\"createTime\":\"2025-12-03 20:03:19\",\"id\":1,\"itemNo\":\"1\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:03:19'),
(27,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"救心丸\",\"createTime\":\"2025-12-03 20:03:19\",\"id\":2,\"itemNo\":\"1\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:03:19'),
(28,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/1','127.0.0.1','内网IP','{ids=1}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:03:24'),
(29,'库存盘点单据',1,'com.cyl.wms.controller.InventoryCheckController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryCheck/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-03 20:03:38\",\"inventoryCheckNo\":\"IV-2025-12-03-200331\",\"details\":[{\"itemId\":2,\"inventoryCheckId\":1,\"quantity\":0,\"checkQuantity\":0}],\"id\":1,\"delFlag\":0,\"inventoryCheckTotal\":0,\"inventoryCheckStatus\":22}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:03:38'),
(30,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"example\",\"orderNum\":\"3\",\"menuName\":\"库存盘点\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"inventoryCheck\",\"component\":\"wms/inventoryCheck/index\",\"children\":[],\"createTime\":\"2023-04-20 13:24:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2201,\"menuType\":\"C\",\"perms\":\"wms:inventoryCheck:list\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 20:04:41'),
(31,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":1,\"createTime\":\"2025-12-03 20:12:38\",\"receiptOrderNo\":\"R-2025-12-03-201211\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[{\"itemId\":2,\"receiptOrderId\":1,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0}],\"id\":1,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:12:38'),
(32,'仓库',1,'com.cyl.wms.controller.WarehouseController.add()','POST',1,'admin',NULL,'/wms/warehouse','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-03 20:18:24\",\"id\":2,\"delFlag\":0,\"warehouseName\":\"药品\",\"warehouseNo\":\"2\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:18:24'),
(33,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"普通药\",\"areaNo\":\"1\",\"createTime\":\"2025-12-03 20:18:42\",\"warehouseId\":2,\"id\":3,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:18:42'),
(34,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":1,\"createTime\":\"2025-12-03 20:19:14\",\"receiptOrderNo\":\"R-2025-12-03-201853\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[{\"itemId\":2,\"receiptOrderId\":2,\"areaId\":3,\"warehouseId\":2,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0}],\"id\":2,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:19:14'),
(35,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-03 20:20:47\",\"customerId\":1,\"receivableAmount\":15,\"details\":[{\"shipmentOrderId\":1,\"shipmentOrderStatus\":11,\"itemId\":2,\"areaId\":3,\"warehouseId\":2,\"planQuantity\":3,\"delFlag\":0}],\"shipmentOrderNo\":\"E-2025-12-03-201941\",\"id\":1,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:20:47'),
(36,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"dict\",\"orderNum\":\"1\",\"menuName\":\"分类管理\",\"params\":{},\"parentId\":2144,\"isCache\":\"0\",\"path\":\"itemType\",\"component\":\"wms/itemType/index\",\"children\":[],\"createTime\":\"2023-04-26 17:35:52\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2217,\"menuType\":\"C\",\"perms\":\"wms:itemType:list\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-03 20:22:22'),
(37,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"救心丸\",\"areaId\":3,\"createTime\":\"2025-12-03 20:03:19\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-03 20:23:02\",\"id\":2,\"itemNo\":\"1\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-03 20:23:02'),
(38,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"peoples\",\"orderNum\":\"6\",\"menuName\":\"人员管理\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"relation\",\"children\":[],\"createTime\":\"2022-10-30 22:20:24\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2198,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 09:21:43'),
(39,'菜单管理',1,'com.ruoyi.web.controller.system.SysMenuController.add()','POST',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"log\",\"orderNum\":\"3\",\"menuName\":\"预约入住\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"1\",\"createBy\":1,\"children\":[],\"isFrame\":\"1\",\"menuType\":\"M\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 11:44:34'),
(40,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"redis\",\"orderNum\":\"2\",\"menuName\":\"物品出入\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"wms\",\"children\":[],\"createTime\":\"2022-07-29 18:09:52\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2192,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 11:45:53'),
(41,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"log\",\"orderNum\":\"3\",\"menuName\":\"预约入住\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"wms:customer:list\",\"children\":[],\"createTime\":\"2025-12-04 11:44:34\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2252,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 11:47:32'),
(42,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"log\",\"orderNum\":\"3\",\"menuName\":\"预约入住\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"wms:customer:list\",\"children\":[],\"createTime\":\"2025-12-04 11:44:34\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2252,\"menuType\":\"C\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 11:48:26'),
(43,'代码生成',6,'com.ruoyi.generator.controller.GenController.importTableSave()','POST',1,'admin',NULL,'/tool/gen/importTable','127.0.0.1','内网IP','wms_customer','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 13:39:12'),
(44,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"log\",\"orderNum\":\"3\",\"menuName\":\"预约入住\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"wms:customer:list\",\"children\":[],\"createTime\":\"2025-12-04 11:44:34\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2252,\"menuType\":\"M\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 13:45:28'),
(45,'代码生成',2,'com.ruoyi.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"sub\":false,\"functionAuthor\":\"zcc\",\"functionName\":\"客户\",\"columns\":[{\"date\":false,\"capJavaField\":\"Id\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11642,\"isIncrement\":\"1\",\"queryField\":\"\",\"increment\":true,\"insert\":true,\"dictType\":\"\",\"required\":false,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"javaField\":\"id\",\"htmlType\":\"input\",\"edit\":false,\"query\":false,\"columnComment\":\"ID\",\"sort\":1,\"list\":false,\"params\":{},\"javaType\":\"Long\",\"queryType\":\"EQ\",\"columnType\":\"bigint(20)\",\"createBy\":1,\"isPk\":\"1\",\"createTime\":\"2025-12-04 13:39:12\",\"tableId\":1,\"pk\":true,\"capColumnType\":\"BIGINT\",\"columnName\":\"id\"},{\"date\":false,\"capJavaField\":\"CustomerNo\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11643,\"isIncrement\":\"0\",\"queryField\":\"\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"customerNo\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"编号\",\"isQuery\":\"1\",\"sort\":2,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"EQ\",\"columnType\":\"varchar(20)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 13:39:12\",\"isEdit\":\"1\",\"tableId\":1,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"customer_no\"},{\"date\":false,\"capJavaField\":\"CustomerName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11644,\"isIncrement\":\"0\",\"queryField\":\"Like\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"like\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"customerName\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"名称\",\"isQuery\":\"1\",\"sort\":3,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"LIKE\",\"columnType\":\"varchar(60)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 13:39:12\",\"isEdit\":\"1\",\"tableId\":1,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"customer_name\"},{\"date\":false,\"capJavaField\":\"BankName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":1','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 13:46:16'),
(46,'代码生成',8,'com.ruoyi.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{}',NULL,0,NULL,'2025-12-04 13:46:19'),
(47,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2253','127.0.0.1','内网IP','{menuId=2253}','{\"msg\":\"存在子菜单,不允许删除\",\"code\":500}',0,NULL,'2025-12-04 14:19:18'),
(48,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2253','127.0.0.1','内网IP','{menuId=2253}','{\"msg\":\"存在子菜单,不允许删除\",\"code\":500}',0,NULL,'2025-12-04 14:19:23'),
(49,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2254','127.0.0.1','内网IP','{menuId=2254}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:19:28'),
(50,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2255','127.0.0.1','内网IP','{menuId=2255}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:19:30'),
(51,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2256','127.0.0.1','内网IP','{menuId=2256}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:19:33'),
(52,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2257','127.0.0.1','内网IP','{menuId=2257}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:19:35'),
(53,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2258','127.0.0.1','内网IP','{menuId=2258}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:19:38'),
(54,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2253','127.0.0.1','内网IP','{menuId=2253}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:20:08'),
(55,'代码生成',3,'com.ruoyi.generator.controller.GenController.remove()','DELETE',1,'admin',NULL,'/tool/gen/1','127.0.0.1','内网IP','{tableIds=1}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:25:06'),
(56,'代码生成',6,'com.ruoyi.generator.controller.GenController.importTableSave()','POST',1,'admin',NULL,'/tool/gen/importTable','127.0.0.1','内网IP','nursing_home_appointment','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:25:26'),
(57,'代码生成',2,'com.ruoyi.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"sub\":false,\"functionAuthor\":\"zcc\",\"functionName\":\"养老院用户预约表\",\"columns\":[{\"date\":false,\"capJavaField\":\"AppointmentId\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11660,\"isIncrement\":\"1\",\"queryField\":\"\",\"increment\":true,\"insert\":true,\"dictType\":\"\",\"required\":false,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"javaField\":\"appointmentId\",\"htmlType\":\"input\",\"edit\":false,\"query\":false,\"columnComment\":\"预约主键ID\",\"sort\":1,\"list\":false,\"params\":{},\"javaType\":\"Integer\",\"queryType\":\"EQ\",\"columnType\":\"int(10) unsigned\",\"createBy\":1,\"isPk\":\"1\",\"createTime\":\"2025-12-04 14:25:26\",\"tableId\":2,\"pk\":true,\"capColumnType\":\"INT(10)\",\"columnName\":\"appointment_id\"},{\"date\":false,\"capJavaField\":\"BookerName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11661,\"isIncrement\":\"0\",\"queryField\":\"Like\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"like\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerName\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人姓名（家属/本人）\",\"isQuery\":\"1\",\"sort\":2,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"LIKE\",\"columnType\":\"varchar(50)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",\"isEdit\":\"1\",\"tableId\":2,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_name\"},{\"date\":false,\"capJavaField\":\"BookerPhone\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11662,\"isIncrement\":\"0\",\"queryField\":\"\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerPhone\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人联系电话（必填，用于通知）\",\"isQuery\":\"1\",\"sort\":3,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"EQ\",\"columnType\":\"varchar(11)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",\"isEdit\":\"1\",\"tableId\":2,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_phone\"},{\"date\":false,','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:26:08'),
(58,'代码生成',8,'com.ruoyi.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{}',NULL,0,NULL,'2025-12-04 14:26:13'),
(59,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2259','127.0.0.1','内网IP','{menuId=2259}','{\"msg\":\"存在子菜单,不允许删除\",\"code\":500}',0,NULL,'2025-12-04 14:29:15'),
(60,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2260','127.0.0.1','内网IP','{menuId=2260}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:29:23'),
(61,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2261','127.0.0.1','内网IP','{menuId=2261}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:29:25'),
(62,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2262','127.0.0.1','内网IP','{menuId=2262}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:29:27'),
(63,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2263','127.0.0.1','内网IP','{menuId=2263}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:29:29'),
(64,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2264','127.0.0.1','内网IP','{menuId=2264}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:29:31'),
(65,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2259','127.0.0.1','内网IP','{menuId=2259}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:29:34'),
(66,'代码生成',2,'com.ruoyi.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"sub\":false,\"functionAuthor\":\"zcc\",\"functionName\":\"养老院用户预约表\",\"columns\":[{\"date\":false,\"capJavaField\":\"AppointmentId\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11660,\"isIncrement\":\"1\",\"queryField\":\"\",\"increment\":true,\"insert\":true,\"dictType\":\"\",\"required\":false,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"javaField\":\"appointmentId\",\"htmlType\":\"input\",\"edit\":false,\"query\":false,\"columnComment\":\"预约主键ID\",\"updateTime\":\"2025-12-04 14:26:08\",\"sort\":1,\"list\":false,\"params\":{},\"javaType\":\"Integer\",\"queryType\":\"EQ\",\"columnType\":\"int(10) unsigned\",\"createBy\":1,\"isPk\":\"1\",\"createTime\":\"2025-12-04 14:25:26\",\"tableId\":2,\"pk\":true,\"capColumnType\":\"INT(10)\",\"columnName\":\"appointment_id\"},{\"date\":false,\"capJavaField\":\"BookerName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11661,\"isIncrement\":\"0\",\"queryField\":\"Like\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"like\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerName\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人姓名（家属/本人）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-04 14:26:08\",\"sort\":2,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"LIKE\",\"columnType\":\"varchar(50)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",\"isEdit\":\"1\",\"tableId\":2,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_name\"},{\"date\":false,\"capJavaField\":\"BookerPhone\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11662,\"isIncrement\":\"0\",\"queryField\":\"\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerPhone\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人联系电话（必填，用于通知）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-04 14:26:08\",\"sort\":3,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"EQ\",\"columnType\":\"varchar(11)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-04 14:30:06'),
(67,'代码生成',8,'com.ruoyi.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{}',NULL,0,NULL,'2025-12-04 14:30:10'),
(68,'代码生成',8,'com.ruoyi.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{}',NULL,0,NULL,'2025-12-05 08:49:10'),
(69,'代码生成',2,'com.ruoyi.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"sub\":false,\"functionAuthor\":\"zcc\",\"functionName\":\"养老院用户预约表\",\"columns\":[{\"date\":false,\"capJavaField\":\"AppointmentId\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11660,\"isIncrement\":\"1\",\"queryField\":\"\",\"increment\":true,\"insert\":true,\"dictType\":\"\",\"required\":false,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"javaField\":\"appointmentId\",\"htmlType\":\"input\",\"edit\":false,\"query\":false,\"columnComment\":\"预约主键ID\",\"updateTime\":\"2025-12-04 14:30:05\",\"sort\":1,\"list\":false,\"params\":{},\"javaType\":\"Integer\",\"queryType\":\"EQ\",\"columnType\":\"int(10) unsigned\",\"createBy\":1,\"isPk\":\"1\",\"createTime\":\"2025-12-04 14:25:26\",\"tableId\":2,\"pk\":true,\"capColumnType\":\"INT(10)\",\"columnName\":\"appointment_id\"},{\"date\":false,\"capJavaField\":\"BookerName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11661,\"isIncrement\":\"0\",\"queryField\":\"Like\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"like\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerName\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人姓名（家属/本人）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-04 14:30:05\",\"sort\":2,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"LIKE\",\"columnType\":\"varchar(50)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",\"isEdit\":\"1\",\"tableId\":2,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_name\"},{\"date\":false,\"capJavaField\":\"BookerPhone\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11662,\"isIncrement\":\"0\",\"queryField\":\"\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerPhone\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人联系电话（必填，用于通知）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-04 14:30:05\",\"sort\":3,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"EQ\",\"columnType\":\"varchar(11)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:13:14'),
(70,'代码生成',2,'com.ruoyi.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"sub\":false,\"functionAuthor\":\"zcc\",\"functionName\":\"养老院用户预约表\",\"columns\":[{\"date\":false,\"capJavaField\":\"AppointmentId\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11660,\"isIncrement\":\"1\",\"queryField\":\"\",\"increment\":true,\"insert\":true,\"dictType\":\"\",\"required\":false,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"javaField\":\"appointmentId\",\"htmlType\":\"input\",\"edit\":false,\"query\":false,\"columnComment\":\"预约主键ID\",\"updateTime\":\"2025-12-04 14:30:05\",\"sort\":1,\"list\":false,\"params\":{},\"javaType\":\"Integer\",\"queryType\":\"EQ\",\"columnType\":\"int(10) unsigned\",\"createBy\":1,\"isPk\":\"1\",\"createTime\":\"2025-12-04 14:25:26\",\"tableId\":2,\"pk\":true,\"capColumnType\":\"INT(10)\",\"columnName\":\"appointment_id\"},{\"date\":false,\"capJavaField\":\"BookerName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11661,\"isIncrement\":\"0\",\"queryField\":\"Like\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"like\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerName\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人姓名（家属/本人）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-04 14:30:05\",\"sort\":2,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"LIKE\",\"columnType\":\"varchar(50)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",\"isEdit\":\"1\",\"tableId\":2,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_name\"},{\"date\":false,\"capJavaField\":\"BookerPhone\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11662,\"isIncrement\":\"0\",\"queryField\":\"\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerPhone\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人联系电话（必填，用于通知）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-04 14:30:05\",\"sort\":3,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"EQ\",\"columnType\":\"varchar(11)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-04 14:25:26\",','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:13:14'),
(71,'代码生成',8,'com.ruoyi.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{}',NULL,0,NULL,'2025-12-05 09:13:42'),
(72,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2272','127.0.0.1','内网IP','{menuId=2272}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:14:43'),
(73,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2273','127.0.0.1','内网IP','{menuId=2273}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:14:45'),
(74,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2274','127.0.0.1','内网IP','{menuId=2274}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:14:48'),
(75,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2275','127.0.0.1','内网IP','{menuId=2275}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:14:50'),
(76,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2276','127.0.0.1','内网IP','{menuId=2276}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:14:53'),
(77,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2271','127.0.0.1','内网IP','{menuId=2271}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 09:15:17'),
(78,'字典类型',1,'com.ruoyi.web.controller.system.SysDictTypeController.add()','POST',1,'admin',NULL,'/system/dict/type','127.0.0.1','内网IP','{\"createBy\":1,\"dictName\":\"服务类型\",\"params\":{},\"dictType\":\"service_type\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 10:54:18'),
(79,'字典数据',1,'com.ruoyi.web.controller.system.SysDictDataController.add()','POST',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictLabel\":\"service_type\",\"dictValue\":\"日间服务\",\"listClass\":\"default\",\"createBy\":1,\"default\":false,\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 10:56:24'),
(80,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":\"\",\"createTime\":1764903547572,\"appointmentStatus\":\"0\",\"elderName\":\"65\",\"bookerName\":\"12\",\"bookerPhone\":\"23\",\"appointmentDate\":1765296000000}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Data truncated for column \'service_type\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,    service_type, appointment_date,  appointment_status,    create_time )  VALUES  ( ?, ?,  ?,    ?, ?,  ?,    ? )\r\n### Cause: java.sql.SQLException: Data truncated for column \'service_type\' at row 1\n; Data truncated for column \'service_type\' at row 1; nested exception is java.sql.SQLException: Data truncated for column \'service_type\' at row 1','2025-12-05 10:59:07'),
(81,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":\"\",\"createTime\":1764903549604,\"appointmentStatus\":\"0\",\"elderName\":\"65\",\"bookerName\":\"12\",\"bookerPhone\":\"23\",\"appointmentDate\":1765296000000}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Data truncated for column \'service_type\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,    service_type, appointment_date,  appointment_status,    create_time )  VALUES  ( ?, ?,  ?,    ?, ?,  ?,    ? )\r\n### Cause: java.sql.SQLException: Data truncated for column \'service_type\' at row 1\n; Data truncated for column \'service_type\' at row 1; nested exception is java.sql.SQLException: Data truncated for column \'service_type\' at row 1','2025-12-05 10:59:09'),
(82,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":\"\",\"createTime\":1764903552129,\"appointmentStatus\":\"0\",\"elderName\":\"65\",\"bookerName\":\"12\",\"bookerPhone\":\"23\",\"appointmentDate\":1765296000000}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Data truncated for column \'service_type\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,    service_type, appointment_date,  appointment_status,    create_time )  VALUES  ( ?, ?,  ?,    ?, ?,  ?,    ? )\r\n### Cause: java.sql.SQLException: Data truncated for column \'service_type\' at row 1\n; Data truncated for column \'service_type\' at row 1; nested exception is java.sql.SQLException: Data truncated for column \'service_type\' at row 1','2025-12-05 10:59:12'),
(83,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"0\",\"listClass\":\"default\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间服务\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:01:09'),
(84,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"0\",\"listClass\":\"default\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:01:59'),
(85,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"1\",\"listClass\":\"default\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:14:01'),
(86,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"日间照料\",\"listClass\":\"default\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:16:40'),
(87,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"日间照料\",\"listClass\":\"primary\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:19:32'),
(88,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"日间照料\",\"listClass\":\"default\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:19:41'),
(89,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"日间照料\",\"listClass\":\"primary\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:19:46'),
(90,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"0\",\"listClass\":\"primary\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:21:03'),
(91,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"请选择字典生成\",\"listClass\":\"primary\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:23:46'),
(92,'字典数据',2,'com.ruoyi.web.controller.system.SysDictDataController.edit()','PUT',1,'admin',NULL,'/system/dict/data','127.0.0.1','内网IP','{\"dictValue\":\"1\",\"listClass\":\"primary\",\"dictSort\":1,\"params\":{},\"dictType\":\"service_type\",\"dictLabel\":\"日间照料\",\"createBy\":1,\"default\":false,\"isDefault\":\"N\",\"createTime\":\"2025-12-05 10:56:24\",\"dictCode\":250,\"updateBy\":1,\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:24:27'),
(93,'代码生成',3,'com.ruoyi.generator.controller.GenController.remove()','DELETE',1,'admin',NULL,'/tool/gen/2','127.0.0.1','内网IP','{tableIds=2}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:31:46'),
(94,'代码生成',6,'com.ruoyi.generator.controller.GenController.importTableSave()','POST',1,'admin',NULL,'/tool/gen/importTable','127.0.0.1','内网IP','nursing_home_appointment','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:32:01'),
(95,'代码生成',2,'com.ruoyi.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"sub\":false,\"functionAuthor\":\"zcc\",\"functionName\":\"养老院用户预约表\",\"columns\":[{\"date\":false,\"capJavaField\":\"AppointmentId\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11677,\"isIncrement\":\"1\",\"queryField\":\"\",\"increment\":true,\"insert\":true,\"dictType\":\"\",\"required\":false,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"javaField\":\"appointmentId\",\"htmlType\":\"input\",\"edit\":false,\"query\":false,\"columnComment\":\"预约主键ID\",\"sort\":1,\"list\":false,\"params\":{},\"javaType\":\"Integer\",\"queryType\":\"EQ\",\"columnType\":\"int(10) unsigned\",\"createBy\":1,\"isPk\":\"1\",\"createTime\":\"2025-12-05 11:32:01\",\"tableId\":3,\"pk\":true,\"capColumnType\":\"INT(10)\",\"columnName\":\"appointment_id\"},{\"date\":false,\"capJavaField\":\"BookerName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11678,\"isIncrement\":\"0\",\"queryField\":\"Like\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"like\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerName\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人姓名（家属/本人）\",\"isQuery\":\"1\",\"sort\":2,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"LIKE\",\"columnType\":\"varchar(50)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-05 11:32:01\",\"isEdit\":\"1\",\"tableId\":3,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_name\"},{\"date\":false,\"capJavaField\":\"BookerPhone\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11679,\"isIncrement\":\"0\",\"queryField\":\"\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerPhone\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人联系电话（必填，用于通知）\",\"isQuery\":\"1\",\"sort\":3,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"EQ\",\"columnType\":\"varchar(11)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-05 11:32:01\",\"isEdit\":\"1\",\"tableId\":3,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_phone\"},{\"date\":false,','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:33:01'),
(96,'代码生成',8,'com.ruoyi.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{}',NULL,0,NULL,'2025-12-05 11:33:05'),
(97,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2278','127.0.0.1','内网IP','{menuId=2278}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:35:25'),
(98,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2279','127.0.0.1','内网IP','{menuId=2279}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:35:27'),
(99,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2280','127.0.0.1','内网IP','{menuId=2280}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:35:29'),
(100,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2281','127.0.0.1','内网IP','{menuId=2281}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:35:32'),
(101,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2282','127.0.0.1','内网IP','{menuId=2282}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:35:35'),
(102,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2277','127.0.0.1','内网IP','{menuId=2277}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:35:38'),
(103,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2294','127.0.0.1','内网IP','{menuId=2294}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:52:34'),
(104,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2290','127.0.0.1','内网IP','{menuId=2290}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:52:37'),
(105,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2289','127.0.0.1','内网IP','{menuId=2289}','{\"msg\":\"存在子菜单,不允许删除\",\"code\":500}',0,NULL,'2025-12-05 11:52:39'),
(106,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2291','127.0.0.1','内网IP','{menuId=2291}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:52:41'),
(107,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2292','127.0.0.1','内网IP','{menuId=2292}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:52:43'),
(108,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2293','127.0.0.1','内网IP','{menuId=2293}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:52:48'),
(109,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2289','127.0.0.1','内网IP','{menuId=2289}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:52:51'),
(110,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2288','127.0.0.1','内网IP','{menuId=2288}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:52:58'),
(111,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2287','127.0.0.1','内网IP','{menuId=2287}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:53:00'),
(112,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2285','127.0.0.1','内网IP','{menuId=2285}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:53:02'),
(113,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2286','127.0.0.1','内网IP','{menuId=2286}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:53:04'),
(114,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2284','127.0.0.1','内网IP','{menuId=2284}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:53:07'),
(115,'菜单管理',3,'com.ruoyi.web.controller.system.SysMenuController.remove()','DELETE',1,'admin',NULL,'/system/menu/2283','127.0.0.1','内网IP','{menuId=2283}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:53:11'),
(116,'代码生成',2,'com.ruoyi.generator.controller.GenController.editSave()','PUT',1,'admin',NULL,'/tool/gen','127.0.0.1','内网IP','{\"sub\":false,\"functionAuthor\":\"zcc\",\"functionName\":\"养老院用户预约表\",\"columns\":[{\"date\":false,\"capJavaField\":\"AppointmentId\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11677,\"isIncrement\":\"1\",\"queryField\":\"\",\"increment\":true,\"insert\":true,\"dictType\":\"\",\"required\":false,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"javaField\":\"appointmentId\",\"htmlType\":\"input\",\"edit\":false,\"query\":false,\"columnComment\":\"预约主键ID\",\"updateTime\":\"2025-12-05 11:33:01\",\"sort\":1,\"list\":false,\"params\":{},\"javaType\":\"Integer\",\"queryType\":\"EQ\",\"columnType\":\"int(10) unsigned\",\"createBy\":1,\"isPk\":\"1\",\"createTime\":\"2025-12-05 11:32:01\",\"tableId\":3,\"pk\":true,\"capColumnType\":\"INT(10)\",\"columnName\":\"appointment_id\"},{\"date\":false,\"capJavaField\":\"BookerName\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11678,\"isIncrement\":\"0\",\"queryField\":\"Like\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"like\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerName\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人姓名（家属/本人）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-05 11:33:01\",\"sort\":2,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"LIKE\",\"columnType\":\"varchar(50)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-05 11:32:01\",\"isEdit\":\"1\",\"tableId\":3,\"pk\":false,\"capColumnType\":\"VARCHAR\",\"columnName\":\"booker_name\"},{\"date\":false,\"capJavaField\":\"BookerPhone\",\"dateFormat\":\"\",\"usableColumn\":false,\"columnId\":11679,\"isIncrement\":\"0\",\"queryField\":\"\",\"increment\":false,\"insert\":true,\"isList\":\"1\",\"dictType\":\"\",\"required\":true,\"queryMethod\":\"eq\",\"superColumn\":false,\"isInsert\":\"1\",\"pct\":false,\"isRequired\":\"1\",\"javaField\":\"bookerPhone\",\"htmlType\":\"input\",\"edit\":true,\"query\":true,\"columnComment\":\"预约人联系电话（必填，用于通知）\",\"isQuery\":\"1\",\"updateTime\":\"2025-12-05 11:33:01\",\"sort\":3,\"list\":true,\"params\":{},\"javaType\":\"String\",\"queryType\":\"EQ\",\"columnType\":\"varchar(11)\",\"createBy\":1,\"isPk\":\"0\",\"createTime\":\"2025-12-05 11:32:01\",','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-05 11:54:05'),
(117,'代码生成',8,'com.ruoyi.generator.controller.GenController.batchGenCode()','GET',1,'admin',NULL,'/tool/gen/batchGenCode','127.0.0.1','内网IP','{}',NULL,0,NULL,'2025-12-05 11:54:08'),
(118,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906958537,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:55:58'),
(119,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906960192,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:00'),
(120,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906965133,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:05'),
(121,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906970087,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:10'),
(122,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906971570,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:11'),
(123,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906972994,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:13'),
(124,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906974521,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:14'),
(125,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906979051,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:19'),
(126,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1764906988618,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"bookerPhone\":\"345\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone,  elder_name,       appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?,  ?,       ?,    ?,  ? )\r\n### Cause: java.sql.SQLException: Field \'service_type\' doesn\'t have a default value\n; Field \'service_type\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'service_type\' doesn\'t have a default value','2025-12-05 11:56:28'),
(127,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":1212,\"handleTime\":1767024000000,\"appointmentStatus\":\"0\",\"elderName\":\"1237\",\"bookerName\":\"12\",\"handlerName\":\"1212\",\"bookerIdCard\":\"12\",\"delFlag\":0,\"elderIdCard\":\"1212\",\"createTime\":1764907066393,\"elderAge\":121,\"appointmentTimeSlot\":\"12121\",\"bookerPhone\":\"345\",\"appointmentDate\":1764777600000}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-05 11:57:46'),
(128,'供应商',1,'com.cyl.wms.controller.SupplierController.add()','POST',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小白\",\"createBy\":1,\"createTime\":\"2025-12-10 14:27:02\",\"level\":\"第二级\",\"supplierNo\":\"2\",\"id\":2,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:27:02'),
(129,'供应商',2,'com.cyl.wms.controller.SupplierController.edit()','PUT',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小白\",\"createBy\":1,\"createTime\":\"2025-12-10 14:27:02\",\"level\":\"第二级\",\"updateBy\":1,\"contact\":\"1324\",\"supplierNo\":\"2\",\"updateTime\":\"2025-12-10 14:27:18\",\"id\":2,\"delFlag\":0,\"payableAmount\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:27:18'),
(130,'供应商',2,'com.cyl.wms.controller.SupplierController.edit()','PUT',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小白\",\"createBy\":1,\"createTime\":\"2025-12-10 14:27:02\",\"level\":\"第二级\",\"updateBy\":1,\"contact\":\"1324\",\"supplierNo\":\"2\",\"remark\":\"0\",\"updateTime\":\"2025-12-10 14:27:28\",\"id\":2,\"delFlag\":0,\"payableAmount\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:27:28'),
(131,'供应商',1,'com.cyl.wms.controller.SupplierController.add()','POST',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小红\",\"createBy\":1,\"createTime\":\"2025-12-10 14:27:53\",\"level\":\"第二级\",\"contact\":\"8023\",\"supplierNo\":\"3\",\"remark\":\"0\",\"id\":3,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:27:53'),
(132,'供应商',1,'com.cyl.wms.controller.SupplierController.add()','POST',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小绿\",\"createBy\":1,\"createTime\":\"2025-12-10 14:28:15\",\"contact\":\"4525\",\"supplierNo\":\"4\",\"remark\":\"0\",\"id\":4,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:28:15'),
(133,'供应商',2,'com.cyl.wms.controller.SupplierController.edit()','PUT',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小绿\",\"createBy\":1,\"createTime\":\"2025-12-10 14:28:15\",\"level\":\"第三级\",\"updateBy\":1,\"contact\":\"4525\",\"supplierNo\":\"4\",\"remark\":\"0\",\"updateTime\":\"2025-12-10 14:28:21\",\"id\":4,\"delFlag\":0,\"payableAmount\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:28:22'),
(134,'供应商',1,'com.cyl.wms.controller.SupplierController.add()','POST',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小蓝\",\"createBy\":1,\"createTime\":\"2025-12-10 14:28:42\",\"level\":\"第三级\",\"contact\":\"7854\",\"supplierNo\":\"5\",\"remark\":\"0\",\"id\":5,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:28:42'),
(135,'供应商',1,'com.cyl.wms.controller.SupplierController.add()','POST',1,'admin',NULL,'/wms/supplier','127.0.0.1','内网IP','{\"supplierName\":\"小紫\",\"createBy\":1,\"createTime\":\"2025-12-10 14:29:02\",\"level\":\"第三级\",\"contact\":\"7353\",\"supplierNo\":\"6\",\"remark\":\"0\",\"id\":6,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:29:02'),
(136,'客户',1,'com.cyl.wms.controller.CustomerController.add()','POST',1,'admin',NULL,'/wms/customer','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:30:52\",\"id\":2,\"delFlag\":0,\"customerName\":\"小米\",\"customerNo\":\"2\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:30:52'),
(137,'客户',2,'com.cyl.wms.controller.CustomerController.edit()','PUT',1,'admin',NULL,'/wms/customer','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:30:52\",\"customerPerson\":\"1234\",\"updateBy\":1,\"receivableAmount\":0,\"remark\":\"0\",\"updateTime\":\"2025-12-10 14:31:07\",\"id\":2,\"delFlag\":0,\"customerLevel\":\"13113\",\"customerName\":\"小米\",\"customerNo\":\"2\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:31:07'),
(138,'客户',1,'com.cyl.wms.controller.CustomerController.add()','POST',1,'admin',NULL,'/wms/customer','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:31:36\",\"customerPerson\":\"23\",\"remark\":\"12\",\"id\":3,\"delFlag\":0,\"customerLevel\":\"332\",\"customerName\":\"小糯\",\"customerNo\":\"3\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:31:36'),
(139,'客户',1,'com.cyl.wms.controller.CustomerController.add()','POST',1,'admin',NULL,'/wms/customer','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:32:01\",\"customerPerson\":\"11\",\"remark\":\"112\",\"id\":4,\"delFlag\":0,\"customerLevel\":\"2311\",\"customerName\":\"小柠\",\"customerNo\":\"4\",\"email\":\"\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:32:01'),
(140,'客户',1,'com.cyl.wms.controller.CustomerController.add()','POST',1,'admin',NULL,'/wms/customer','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:32:17\",\"customerPerson\":\"1122\",\"remark\":\"12313123\",\"id\":5,\"delFlag\":0,\"customerLevel\":\"323413\",\"customerName\":\"小桃\",\"customerNo\":\"5\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:32:17'),
(141,'承运商',1,'com.cyl.wms.controller.CarrierController.add()','POST',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"createBy\":1,\"address\":\"2\",\"carrierName\":\"小软\",\"createTime\":\"2025-12-10 14:32:59\",\"level\":\"第二级\",\"carrierNo\":\"2\",\"mobile\":\"213\",\"remark\":\"13123\",\"tel\":\"1312\",\"id\":2,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:32:59'),
(142,'承运商',2,'com.cyl.wms.controller.CarrierController.edit()','PUT',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"address\":\"2\",\"level\":\"第二级\",\"mobile\":\"213\",\"remark\":\"0\",\"updateTime\":\"2025-12-10 14:33:12\",\"delFlag\":0,\"createBy\":1,\"carrierName\":\"小软\",\"createTime\":\"2025-12-10 14:32:59\",\"updateBy\":1,\"carrierNo\":\"2\",\"contact\":\"2324\",\"tel\":\"1312\",\"id\":2,\"email\":\"312313\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:33:12'),
(143,'承运商',1,'com.cyl.wms.controller.CarrierController.add()','POST',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"address\":\"233\",\"level\":\"第二级\",\"mobile\":\"423423\",\"remark\":\"0\",\"delFlag\":0,\"createBy\":1,\"carrierName\":\"小甜\",\"createTime\":\"2025-12-10 14:33:34\",\"carrierNo\":\"3\",\"contact\":\"423324\",\"tel\":\"1232434\",\"id\":3,\"email\":\"67887\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:33:34'),
(144,'承运商',1,'com.cyl.wms.controller.CarrierController.add()','POST',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"address\":\"8\",\"level\":\"第二级\",\"mobile\":\"2432\",\"remark\":\"0\",\"delFlag\":0,\"createBy\":1,\"carrierName\":\"小禾\",\"createTime\":\"2025-12-10 14:34:07\",\"carrierNo\":\"4\",\"contact\":\"34123\",\"tel\":\"1323\",\"id\":4,\"email\":\"3213\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:34:07'),
(145,'承运商',1,'com.cyl.wms.controller.CarrierController.add()','POST',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"address\":\"713\",\"level\":\"第二级\",\"mobile\":\"424\",\"remark\":\"0\",\"delFlag\":0,\"createBy\":1,\"carrierName\":\"小屿\",\"createTime\":\"2025-12-10 14:34:41\",\"carrierNo\":\"5\",\"contact\":\"2432556\",\"tel\":\"664565\",\"id\":5,\"email\":\"42321\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:34:41'),
(146,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":13213,\"handleTime\":1766592000000,\"appointmentStatus\":\"1\",\"elderName\":\"3123\",\"bookerName\":\"13\",\"handlerName\":\"12321\",\"remark\":\"13\",\"bookerIdCard\":\"12323\",\"delFlag\":0,\"elderIdCard\":\"123213\",\"createTime\":1765348529221,\"elderAge\":1323,\"appointmentTimeSlot\":\"12321312\",\"bookerPhone\":\"1321\",\"appointmentDate\":1764518400000}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type, appointment_date, appointment_time_slot, appointment_status, handler_name, handle_time, remark, create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:35:29'),
(147,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":13213,\"handleTime\":1765348532000,\"appointmentStatus\":\"1\",\"elderName\":\"3123\",\"bookerName\":\"13\",\"handlerName\":\"12321\",\"remark\":\"13\",\"bookerIdCard\":\"12323\",\"delFlag\":0,\"elderIdCard\":\"123213\",\"createTime\":1765348533765,\"elderAge\":1323,\"appointmentTimeSlot\":\"12321312\",\"bookerPhone\":\"1321\",\"appointmentDate\":1764518400000}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type, appointment_date, appointment_time_slot, appointment_status, handler_name, handle_time, remark, create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:35:33'),
(148,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":13213,\"handleTime\":1765348532000,\"appointmentStatus\":\"1\",\"elderName\":\"3123\",\"bookerName\":\"13\",\"handlerName\":\"12321\",\"remark\":\"13\",\"bookerIdCard\":\"12323\",\"delFlag\":0,\"elderIdCard\":\"123213\",\"createTime\":1765348539273,\"elderAge\":1323,\"appointmentTimeSlot\":\"12321312\",\"bookerPhone\":\"1321\",\"appointmentDate\":1765987200000}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type, appointment_date, appointment_time_slot, appointment_status, handler_name, handle_time, remark, create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:35:39'),
(149,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":13213,\"handleTime\":1765348532000,\"appointmentStatus\":\"1\",\"elderName\":\"3123\",\"bookerName\":\"13\",\"handlerName\":\"12321\",\"remark\":\"13\",\"bookerIdCard\":\"12323\",\"delFlag\":0,\"elderIdCard\":\"123213\",\"createTime\":1765348544376,\"elderAge\":1323,\"appointmentTimeSlot\":\"12321312\",\"bookerPhone\":\"1321\",\"appointmentDate\":1765987200000}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type, appointment_date, appointment_time_slot, appointment_status, handler_name, handle_time, remark, create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:35:44'),
(150,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":13213,\"handleTime\":1765348532000,\"appointmentStatus\":\"1\",\"elderName\":\"3123\",\"bookerName\":\"13\",\"handlerName\":\"12321\",\"remark\":\"13\",\"bookerIdCard\":\"12323\",\"delFlag\":0,\"elderIdCard\":\"123213\",\"createTime\":1765348545836,\"elderAge\":1323,\"appointmentTimeSlot\":\"12321312\",\"bookerPhone\":\"1321\",\"appointmentDate\":1765987200000}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type, appointment_date, appointment_time_slot, appointment_status, handler_name, handle_time, remark, create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:35:45'),
(151,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"createTime\":1765348557398,\"appointmentStatus\":\"0\",\"elderName\":\"233\",\"bookerName\":\"13\",\"bookerPhone\":\"23\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:35:57'),
(152,'养老院用户预约表',3,'com.cyl.wms.controller.NursingHomeAppointmentController.remove()','DELETE',1,'admin',NULL,'/wms/nursingHomeAppointment/2','127.0.0.1','内网IP','{appointmentIds=2}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\r\n### The error may exist in file [C:\\Users\\admin\\Documents\\java\\beadhouse\\beadhouse-ruoyi-v1\\wms\\target\\classes\\mapper\\NursingHomeAppointmentMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: update nursing_home_appointment set del_flag=1          WHERE id in (?)\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'','2025-12-10 14:36:22'),
(153,'养老院用户预约表',3,'com.cyl.wms.controller.NursingHomeAppointmentController.remove()','DELETE',1,'admin',NULL,'/wms/nursingHomeAppointment/2','127.0.0.1','内网IP','{appointmentIds=2}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\r\n### The error may exist in file [C:\\Users\\admin\\Documents\\java\\beadhouse\\beadhouse-ruoyi-v1\\wms\\target\\classes\\mapper\\NursingHomeAppointmentMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: update nursing_home_appointment set del_flag=1          WHERE id in (?)\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'','2025-12-10 14:36:34'),
(154,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":123,\"elderIdCard\":\"3123\",\"createTime\":1765348613112,\"elderAge\":132,\"appointmentStatus\":\"0\",\"elderName\":\"1323\",\"appointmentTimeSlot\":\"3213\",\"bookerName\":\"14\",\"bookerIdCard\":\"13223\",\"bookerPhone\":\"12312\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:36:53'),
(155,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":4324,\"elderIdCard\":\"53467\",\"createTime\":1765348630331,\"elderAge\":53454,\"appointmentStatus\":\"0\",\"elderName\":\"1233\",\"appointmentTimeSlot\":\"553453\",\"bookerName\":\"15\",\"bookerIdCard\":\"321325\",\"bookerPhone\":\"413\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type,  appointment_time_slot, appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?,  ?, ?,    ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:37:10'),
(156,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":4324,\"elderIdCard\":\"53467\",\"createTime\":1765348631781,\"elderAge\":53454,\"appointmentStatus\":\"0\",\"elderName\":\"1233\",\"appointmentTimeSlot\":\"553453\",\"bookerName\":\"15\",\"bookerIdCard\":\"321325\",\"bookerPhone\":\"413\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type,  appointment_time_slot, appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?,  ?, ?,    ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:37:11'),
(157,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":4324,\"elderIdCard\":\"53467\",\"createTime\":1765348636969,\"elderAge\":53454,\"appointmentStatus\":\"0\",\"elderName\":\"1233\",\"appointmentTimeSlot\":\"\",\"bookerName\":\"15\",\"bookerIdCard\":\"321325\",\"bookerPhone\":\"413\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type,  appointment_time_slot, appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?,  ?, ?,    ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:37:16'),
(158,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":4324,\"elderIdCard\":\"53467\",\"createTime\":1765348645494,\"elderAge\":53454,\"appointmentStatus\":\"0\",\"elderName\":\"1233\",\"appointmentTimeSlot\":\"\",\"bookerName\":\"15\",\"bookerIdCard\":\"321325\",\"bookerPhone\":\"413\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type,  appointment_time_slot, appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?,  ?, ?,    ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:37:25'),
(159,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":567567,\"elderIdCard\":\"5676\",\"createTime\":1765348662914,\"elderAge\":12312,\"appointmentStatus\":\"0\",\"elderName\":\"313\",\"bookerName\":\"14\",\"bookerIdCard\":\"123213\",\"bookerPhone\":\"43123\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type,   appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?,   ?,    ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 14:37:42'),
(160,'养老院用户预约表',3,'com.cyl.wms.controller.NursingHomeAppointmentController.remove()','DELETE',1,'admin',NULL,'/wms/nursingHomeAppointment/2','127.0.0.1','内网IP','{appointmentIds=2}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\r\n### The error may exist in file [C:\\Users\\admin\\Documents\\java\\beadhouse\\beadhouse-ruoyi-v1\\wms\\target\\classes\\mapper\\NursingHomeAppointmentMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: update nursing_home_appointment set del_flag=1          WHERE id in (?)\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'','2025-12-10 14:38:50'),
(161,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"supplierId\":3,\"updateTime\":\"2025-12-10 14:41:11\",\"delFlag\":0,\"payableAmount\":0,\"createBy\":1,\"createTime\":\"2025-12-03 20:19:14\",\"updateBy\":1,\"receiptOrderNo\":\"R-2025-12-03-201853\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[{\"itemId\":2,\"receiptOrderId\":2,\"areaId\":3,\"money\":0,\"warehouseId\":2,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0}],\"id\":2,\"items\":[{\"updateTime\":\"2025-12-03 20:23:02\",\"itemNo\":\"1\",\"delFlag\":0,\"warehouseName\":\"药品\",\"createBy\":1,\"itemName\":\"救心丸\",\"areaId\":3,\"areaName\":\"普通药\",\"createTime\":\"2025-12-03 20:03:19\",\"updateBy\":1,\"warehouseId\":2,\"id\":2,\"place\":[2,3]}]}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:41:11'),
(162,'仓库',1,'com.cyl.wms.controller.WarehouseController.add()','POST',1,'admin',NULL,'/wms/warehouse','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:43:27\",\"id\":3,\"delFlag\":0,\"warehouseName\":\"衣物\",\"warehouseNo\":\"3\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:43:27'),
(163,'仓库',1,'com.cyl.wms.controller.WarehouseController.add()','POST',1,'admin',NULL,'/wms/warehouse','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:43:46\",\"id\":4,\"delFlag\":0,\"warehouseName\":\"生活用品\",\"warehouseNo\":\"4\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:43:47'),
(164,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"大米\",\"areaNo\":\"3\",\"createTime\":\"2025-12-10 14:44:30\",\"warehouseId\":1,\"id\":4,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:44:30'),
(165,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"水\",\"areaNo\":\"4\",\"createTime\":\"2025-12-10 14:44:38\",\"warehouseId\":1,\"id\":5,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:44:38'),
(166,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"肉\",\"areaNo\":\"5\",\"createTime\":\"2025-12-10 14:44:56\",\"warehouseId\":1,\"id\":6,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:44:56'),
(167,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"特效药\",\"areaNo\":\"2\",\"createTime\":\"2025-12-10 14:45:13\",\"warehouseId\":2,\"id\":7,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:45:13'),
(168,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"特效药\",\"areaNo\":\"2\",\"createTime\":\"2025-12-10 14:45:13\",\"warehouseId\":2,\"id\":8,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:45:13'),
(169,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/8','127.0.0.1','内网IP','{ids=8}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:45:16'),
(170,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"感冒药\",\"areaNo\":\"3\",\"createTime\":\"2025-12-10 14:45:47\",\"warehouseId\":2,\"id\":9,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:45:47'),
(171,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"泻药\",\"areaNo\":\"4\",\"createTime\":\"2025-12-10 14:45:58\",\"warehouseId\":2,\"id\":10,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:45:58'),
(172,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"消炎药\",\"areaNo\":\"5\",\"createTime\":\"2025-12-10 14:46:22\",\"warehouseId\":2,\"id\":11,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:46:22'),
(173,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"秋裤\",\"areaNo\":\"1\",\"createTime\":\"2025-12-10 14:46:38\",\"warehouseId\":3,\"id\":12,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:46:38'),
(174,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"秋衣\",\"areaNo\":\"2\",\"createTime\":\"2025-12-10 14:46:47\",\"warehouseId\":3,\"id\":13,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:46:47'),
(175,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"棉袄\",\"areaNo\":\"3\",\"createTime\":\"2025-12-10 14:47:02\",\"warehouseId\":3,\"id\":14,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:47:02'),
(176,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"毛衣\",\"areaNo\":\"4\",\"createTime\":\"2025-12-10 14:47:12\",\"warehouseId\":3,\"id\":15,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:47:12'),
(177,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"内裤\",\"areaNo\":\"5\",\"createTime\":\"2025-12-10 14:47:21\",\"warehouseId\":3,\"id\":16,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:47:21'),
(178,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"被子\",\"areaNo\":\"1\",\"createTime\":\"2025-12-10 14:47:34\",\"warehouseId\":4,\"id\":17,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:47:34'),
(179,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"杯子\",\"areaNo\":\"2\",\"createTime\":\"2025-12-10 14:47:40\",\"warehouseId\":4,\"id\":18,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:47:40'),
(180,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"脸盆\",\"areaNo\":\"3\",\"createTime\":\"2025-12-10 14:47:46\",\"warehouseId\":4,\"id\":19,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:47:46'),
(181,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"牙刷\",\"areaNo\":\"4\",\"createTime\":\"2025-12-10 14:47:54\",\"warehouseId\":4,\"id\":20,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:47:54'),
(182,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"毛巾\",\"areaNo\":\"5\",\"createTime\":\"2025-12-10 14:48:02\",\"warehouseId\":4,\"id\":21,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:48:02'),
(183,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"仙丹\",\"areaId\":7,\"createTime\":\"2025-12-10 14:48:55\",\"warehouseId\":2,\"id\":3,\"itemNo\":\"2\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:48:55'),
(184,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"东风91\",\"areaId\":18,\"createTime\":\"2025-12-10 14:49:50\",\"warehouseId\":4,\"id\":4,\"itemNo\":\"3\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:49:50'),
(185,'养老院用户预约表',3,'com.cyl.wms.controller.NursingHomeAppointmentController.remove()','DELETE',1,'admin',NULL,'/wms/nursingHomeAppointment/3','127.0.0.1','内网IP','{appointmentIds=3}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\r\n### The error may exist in file [C:\\Users\\admin\\Documents\\java\\beadhouse\\beadhouse-ruoyi-v1\\wms\\target\\classes\\mapper\\NursingHomeAppointmentMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: update nursing_home_appointment set del_flag=1          WHERE id in (?)\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'','2025-12-10 14:49:59'),
(186,'养老院用户预约表',3,'com.cyl.wms.controller.NursingHomeAppointmentController.remove()','DELETE',1,'admin',NULL,'/wms/nursingHomeAppointment/3','127.0.0.1','内网IP','{appointmentIds=3}',NULL,1,'\r\n### Error updating database.  Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\r\n### The error may exist in file [C:\\Users\\admin\\Documents\\java\\beadhouse\\beadhouse-ruoyi-v1\\wms\\target\\classes\\mapper\\NursingHomeAppointmentMapper.xml]\r\n### The error may involve defaultParameterMap\r\n### The error occurred while setting parameters\r\n### SQL: update nursing_home_appointment set del_flag=1          WHERE id in (?)\r\n### Cause: java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'\n; bad SQL grammar []; nested exception is java.sql.SQLSyntaxErrorException: Unknown column \'id\' in \'where clause\'','2025-12-10 14:50:05'),
(187,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"AK-47\",\"areaId\":21,\"createTime\":\"2025-12-10 14:50:56\",\"warehouseId\":4,\"id\":5,\"itemNo\":\"5\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:50:56'),
(188,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"巴雷特\",\"areaId\":16,\"createTime\":\"2025-12-10 14:51:22\",\"warehouseId\":3,\"id\":6,\"itemNo\":\"6\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:51:22'),
(189,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"iPhone19ProMax\",\"areaId\":5,\"createTime\":\"2025-12-10 14:51:56\",\"warehouseId\":1,\"id\":7,\"itemNo\":\"7\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:51:56'),
(190,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"三鹿\",\"areaId\":2,\"createTime\":\"2025-12-10 14:52:35\",\"warehouseId\":1,\"id\":8,\"itemNo\":\"8\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:52:35'),
(191,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"可口可乐\",\"areaId\":5,\"createTime\":\"2025-12-10 14:52:54\",\"warehouseId\":1,\"id\":9,\"itemNo\":\"9\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:52:54'),
(192,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"Cos服\",\"areaId\":12,\"createTime\":\"2025-12-10 14:53:25\",\"warehouseId\":3,\"id\":10,\"itemNo\":\"10\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:53:25'),
(193,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"orderNo\":\"1233123\",\"supplierId\":3,\"createTime\":\"2025-12-10 14:55:37\",\"receiptOrderNo\":\"R-2025-12-10-145418\",\"receiptOrderStatus\":0,\"receiptOrderType\":2,\"details\":[{\"itemId\":6,\"receiptOrderId\":3,\"areaId\":9,\"money\":10,\"warehouseId\":2,\"planQuantity\":10,\"receiptOrderStatus\":0,\"delFlag\":0},{\"itemId\":8,\"receiptOrderId\":3,\"areaId\":2,\"money\":10,\"warehouseId\":1,\"planQuantity\":10,\"receiptOrderStatus\":0,\"delFlag\":0}],\"remark\":\"你好\",\"id\":3,\"delFlag\":0,\"payableAmount\":20}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:55:37'),
(194,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"orderNo\":\"\",\"supplierId\":3,\"remark\":\"\",\"updateTime\":\"2025-12-10 14:55:53\",\"delFlag\":0,\"payableAmount\":20,\"createBy\":1,\"createTime\":\"2025-12-10 14:55:37\",\"updateBy\":1,\"receiptOrderNo\":\"R-2025-12-10-145418\",\"receiptOrderStatus\":0,\"receiptOrderType\":2,\"details\":[{\"itemId\":6,\"receiptOrderId\":3,\"areaId\":9,\"money\":10,\"warehouseId\":2,\"planQuantity\":10,\"receiptOrderStatus\":0,\"delFlag\":0},{\"itemId\":8,\"receiptOrderId\":3,\"areaId\":2,\"money\":10,\"warehouseId\":1,\"planQuantity\":10,\"receiptOrderStatus\":0,\"delFlag\":0}],\"id\":3,\"items\":[{\"createBy\":1,\"itemName\":\"三鹿\",\"areaId\":2,\"areaName\":\"牛奶\",\"createTime\":\"2025-12-10 14:52:35\",\"warehouseId\":1,\"id\":8,\"itemNo\":\"8\",\"place\":[1,2],\"delFlag\":0,\"warehouseName\":\"食物\"},{\"createBy\":1,\"itemName\":\"巴雷特\",\"areaId\":9,\"areaName\":\"内裤\",\"createTime\":\"2025-12-10 14:51:22\",\"warehouseId\":2,\"id\":6,\"itemNo\":\"6\",\"place\":[3,16],\"delFlag\":0,\"warehouseName\":\"衣物\"}]}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:55:53'),
(195,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":4,\"createTime\":\"2025-12-10 14:56:07\",\"receiptOrderNo\":\"R-2025-12-10-145559\",\"receiptOrderStatus\":0,\"receiptOrderType\":2,\"details\":[],\"id\":4,\"delFlag\":0,\"payableAmount\":100}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:56:08'),
(196,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":5,\"createTime\":\"2025-12-10 14:56:18\",\"receiptOrderNo\":\"R-2025-12-10-145611\",\"receiptOrderStatus\":0,\"receiptOrderType\":3,\"details\":[],\"id\":5,\"delFlag\":0,\"payableAmount\":1}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:56:18'),
(197,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":6,\"createTime\":\"2025-12-10 14:56:28\",\"receiptOrderNo\":\"R-2025-12-10-145621\",\"receiptOrderStatus\":0,\"receiptOrderType\":3,\"details\":[],\"id\":6,\"delFlag\":0,\"payableAmount\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:56:28'),
(198,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":1,\"createTime\":\"2025-12-10 14:56:39\",\"receiptOrderNo\":\"R-2025-12-10-145633\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[],\"id\":7,\"delFlag\":0,\"payableAmount\":1}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:56:39'),
(199,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":3,\"createTime\":\"2025-12-10 14:56:47\",\"receiptOrderNo\":\"R-2025-12-10-145643\",\"receiptOrderStatus\":0,\"receiptOrderType\":2,\"details\":[],\"id\":8,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:56:47'),
(200,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":4,\"createTime\":\"2025-12-10 14:56:52\",\"receiptOrderNo\":\"R-2025-12-10-145649\",\"receiptOrderStatus\":0,\"receiptOrderType\":3,\"details\":[],\"id\":9,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:56:52'),
(201,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":3,\"createTime\":\"2025-12-10 14:57:24\",\"receiptOrderNo\":\"R-2025-12-10-145721\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[],\"id\":10,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:57:24'),
(202,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-10 14:57:39\",\"customerId\":1,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145736\",\"id\":2,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:57:39'),
(203,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-10 14:57:49\",\"customerId\":2,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145743\",\"id\":3,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:57:49'),
(204,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-10 14:57:55\",\"customerId\":2,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145752\",\"id\":4,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:57:55'),
(205,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-10 14:58:01\",\"customerId\":2,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145758\",\"id\":5,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:01'),
(206,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":12,\"createBy\":1,\"createTime\":\"2025-12-10 14:58:08\",\"customerId\":3,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145804\",\"id\":6,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:08'),
(207,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-10 14:58:14\",\"customerId\":4,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145811\",\"id\":7,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:14'),
(208,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":12,\"createBy\":1,\"createTime\":\"2025-12-10 14:58:20\",\"customerId\":5,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145817\",\"id\":8,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:20'),
(209,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":12,\"createBy\":1,\"createTime\":\"2025-12-10 14:58:26\",\"customerId\":1,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145823\",\"id\":9,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:26'),
(210,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-10 14:58:32\",\"customerId\":4,\"details\":[],\"shipmentOrderNo\":\"E-2025-12-10-145829\",\"id\":10,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:32'),
(211,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:58:42\",\"inventoryMovementNo\":\"M-2025-12-10-145836\",\"details\":[],\"id\":1,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:42'),
(212,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:58:47\",\"inventoryMovementNo\":\"M-2025-12-10-145846\",\"details\":[],\"id\":2,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:47'),
(213,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:58:50\",\"inventoryMovementNo\":\"M-2025-12-10-145849\",\"details\":[],\"id\":3,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:50'),
(214,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:58:53\",\"inventoryMovementNo\":\"M-2025-12-10-145852\",\"details\":[],\"id\":4,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:53'),
(215,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:58:56\",\"inventoryMovementNo\":\"M-2025-12-10-145855\",\"details\":[],\"id\":5,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:58:56'),
(216,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:59:10\",\"inventoryMovementNo\":\"M-2025-12-10-145908\",\"details\":[],\"id\":6,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:59:10'),
(217,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:59:21\",\"inventoryMovementNo\":\"M-2025-12-10-145920\",\"details\":[],\"id\":7,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:59:21'),
(218,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:59:28\",\"inventoryMovementNo\":\"M-2025-12-10-145927\",\"details\":[],\"id\":8,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:59:28'),
(219,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:59:31\",\"inventoryMovementNo\":\"M-2025-12-10-145930\",\"details\":[],\"id\":9,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:59:31'),
(220,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-10 14:59:34\",\"inventoryMovementNo\":\"M-2025-12-10-145933\",\"details\":[],\"id\":10,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 14:59:34'),
(221,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":3123,\"elderIdCard\":\"13213\",\"createTime\":1765350081417,\"elderAge\":1321,\"appointmentStatus\":\"0\",\"elderName\":\"4234\",\"bookerName\":\"15\",\"bookerIdCard\":\"3424\",\"bookerPhone\":\"123\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type,   appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?,   ?,    ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 15:01:21'),
(222,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"serviceType\":3123,\"elderIdCard\":\"13213\",\"createTime\":1765350082217,\"elderAge\":1321,\"appointmentStatus\":\"0\",\"elderName\":\"4234\",\"bookerName\":\"15\",\"bookerIdCard\":\"3424\",\"bookerPhone\":\"123\",\"delFlag\":0}',NULL,1,'\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\r\n### The error may exist in com/cyl/wms/mapper/NursingHomeAppointmentMapper.java (best guess)\r\n### The error may involve com.cyl.wms.mapper.NursingHomeAppointmentMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO nursing_home_appointment  ( booker_name, booker_phone, booker_id_card, elder_name,  elder_age, elder_id_card, service_type,   appointment_status,    create_time,  del_flag )  VALUES  ( ?, ?, ?, ?,  ?, ?, ?,   ?,    ?,  ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1\n; Data truncation: Out of range value for column \'elder_age\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Out of range value for column \'elder_age\' at row 1','2025-12-10 15:01:22'),
(223,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"波次\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave\",\"component\":\"wms/wave/index\",\"children\":[],\"createTime\":\"2023-08-16 05:24:03\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2244,\"menuType\":\"C\",\"perms\":\"wms:wave:list\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:23:09'),
(224,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"#\",\"orderNum\":\"6\",\"menuName\":\"批量入库\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave/receipt/status\",\"component\":\"wms/wave/receipt/status\",\"children\":[],\"createTime\":\"2023-09-05 10:09:55\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2251,\"menuType\":\"C\",\"perms\":\"\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:23:49'),
(225,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"波次\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave\",\"component\":\"wms/wave/index\",\"children\":[],\"createTime\":\"2023-08-16 05:24:03\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2244,\"menuType\":\"C\",\"perms\":\"wms:wave:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:24:01'),
(226,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"checkbox\",\"orderNum\":\"2\",\"menuName\":\"波次作业\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave/status\",\"component\":\"wms/wave/status\",\"children\":[],\"createTime\":\"2023-08-16 07:44:29\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2250,\"menuType\":\"C\",\"perms\":\"\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:24:50'),
(227,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"波次\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave\",\"component\":\"wms/wave/index\",\"children\":[],\"createTime\":\"2023-08-16 05:24:03\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2244,\"menuType\":\"C\",\"perms\":\"wms:wave:list\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:26:15'),
(228,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"example\",\"orderNum\":\"3\",\"menuName\":\"库存盘点\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"inventoryCheck\",\"component\":\"wms/inventoryCheck/index\",\"children\":[],\"createTime\":\"2023-04-20 13:24:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2201,\"menuType\":\"C\",\"perms\":\"wms:inventoryCheck:list\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:27:17'),
(229,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"example\",\"orderNum\":\"3\",\"menuName\":\"库存盘点\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"inventoryCheck\",\"component\":\"wms/inventoryCheck/index\",\"children\":[],\"createTime\":\"2023-04-20 13:24:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2201,\"menuType\":\"C\",\"perms\":\"wms:inventoryCheck:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:27:44'),
(230,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"example\",\"orderNum\":\"3\",\"menuName\":\"库存盘点\",\"params\":{},\"parentId\":0,\"isCache\":\"0\",\"path\":\"inventoryCheck\",\"component\":\"wms/inventoryCheck/index\",\"children\":[],\"createTime\":\"2023-04-20 13:24:37\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2201,\"menuType\":\"C\",\"perms\":\"wms:inventoryCheck:list\",\"status\":\"1\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:28:00'),
(231,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"波次\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave\",\"component\":\"wms/wave/index\",\"children\":[],\"createTime\":\"2023-08-16 05:24:03\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2244,\"menuType\":\"C\",\"perms\":\"wms:wave:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:28:34'),
(232,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"checkbox\",\"orderNum\":\"2\",\"menuName\":\"波次作业\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave/status\",\"component\":\"wms/wave/status\",\"children\":[],\"createTime\":\"2023-08-16 07:44:29\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2250,\"menuType\":\"C\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:28:40'),
(233,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"1\",\"icon\":\"#\",\"orderNum\":\"6\",\"menuName\":\"批量入库\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"wave/receipt/status\",\"component\":\"wms/wave/receipt/status\",\"children\":[],\"createTime\":\"2023-09-05 10:09:55\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2251,\"menuType\":\"C\",\"perms\":\"\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-10 15:28:51'),
(234,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765351774137\",\"createTime\":\"2025-12-10 15:29:34\",\"ids\":[10,9],\"id\":1,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:29:34'),
(235,'波次',3,'com.cyl.wms.controller.WaveController.removeForReceipt()','DELETE',1,'admin',NULL,'/wms/wave/receipt/1','127.0.0.1','内网IP','{ids=1}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:29:38'),
(236,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352034406\",\"createTime\":\"2025-12-10 15:33:54\",\"ids\":[10,9],\"id\":2,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:33:54'),
(237,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352038834\",\"createTime\":\"2025-12-10 15:33:58\",\"ids\":[7,8],\"id\":3,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:33:58'),
(238,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352043344\",\"createTime\":\"2025-12-10 15:34:03\",\"ids\":[5,4],\"id\":4,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:03'),
(239,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352050882\",\"createTime\":\"2025-12-10 15:34:10\",\"ids\":[3,4],\"id\":5,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145559已经分配批次，不能重复分配','2025-12-10 15:34:10'),
(240,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352055366\",\"createTime\":\"2025-12-10 15:34:15\",\"ids\":[3,2],\"id\":6,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:15'),
(241,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352060688\",\"createTime\":\"2025-12-10 15:34:20\",\"ids\":[1,2],\"id\":7,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-03-201853已经分配批次，不能重复分配','2025-12-10 15:34:20'),
(242,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352064334\",\"createTime\":\"2025-12-10 15:34:24\",\"ids\":[1,9],\"id\":8,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145649已经分配批次，不能重复分配','2025-12-10 15:34:24'),
(243,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352066817\",\"createTime\":\"2025-12-10 15:34:26\",\"ids\":[1,8],\"id\":9,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145643已经分配批次，不能重复分配','2025-12-10 15:34:26'),
(244,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352069285\",\"createTime\":\"2025-12-10 15:34:29\",\"ids\":[1,7],\"id\":10,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145633已经分配批次，不能重复分配','2025-12-10 15:34:29'),
(245,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352071768\",\"createTime\":\"2025-12-10 15:34:31\",\"ids\":[1,7,6],\"id\":11,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145633已经分配批次，不能重复分配','2025-12-10 15:34:31'),
(246,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352072806\",\"createTime\":\"2025-12-10 15:34:32\",\"ids\":[1,6],\"id\":12,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:32'),
(247,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352079826\",\"createTime\":\"2025-12-10 15:34:39\",\"ids\":[3,2],\"id\":13,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145418已经分配批次，不能重复分配','2025-12-10 15:34:39'),
(248,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352083967\",\"createTime\":\"2025-12-10 15:34:43\",\"ids\":[3,4],\"id\":14,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145418已经分配批次，不能重复分配','2025-12-10 15:34:44'),
(249,'波次',3,'com.cyl.wms.controller.WaveController.removeForReceipt()','DELETE',1,'admin',NULL,'/wms/wave/receipt/12','127.0.0.1','内网IP','{ids=12}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:50'),
(250,'波次',3,'com.cyl.wms.controller.WaveController.removeForReceipt()','DELETE',1,'admin',NULL,'/wms/wave/receipt/6','127.0.0.1','内网IP','{ids=6}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:51'),
(251,'波次',3,'com.cyl.wms.controller.WaveController.removeForReceipt()','DELETE',1,'admin',NULL,'/wms/wave/receipt/4','127.0.0.1','内网IP','{ids=4}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:53'),
(252,'波次',3,'com.cyl.wms.controller.WaveController.removeForReceipt()','DELETE',1,'admin',NULL,'/wms/wave/receipt/3','127.0.0.1','内网IP','{ids=3}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:54'),
(253,'波次',3,'com.cyl.wms.controller.WaveController.removeForReceipt()','DELETE',1,'admin',NULL,'/wms/wave/receipt/2','127.0.0.1','内网IP','{ids=2}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:34:56'),
(254,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352102134\",\"createTime\":\"2025-12-10 15:35:02\",\"ids\":[10,9],\"id\":15,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:02'),
(255,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352106595\",\"createTime\":\"2025-12-10 15:35:06\",\"ids\":[8,7],\"id\":16,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:06'),
(256,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352111586\",\"createTime\":\"2025-12-10 15:35:11\",\"ids\":[6,5],\"id\":17,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:11'),
(257,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352116698\",\"createTime\":\"2025-12-10 15:35:16\",\"ids\":[4,3],\"id\":18,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:16'),
(258,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352119839\",\"createTime\":\"2025-12-10 15:35:19\",\"ids\":[2,1],\"id\":19,\"delFlag\":0,\"type\":1,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:19'),
(259,'波次',1,'com.cyl.wms.controller.WaveController.add()','POST',1,'admin',NULL,'/wms/wave/shipment/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352146797\",\"createTime\":\"2025-12-10 15:35:46\",\"ids\":[10,9],\"id\":20,\"delFlag\":0,\"type\":2,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:46'),
(260,'波次',1,'com.cyl.wms.controller.WaveController.add()','POST',1,'admin',NULL,'/wms/wave/shipment/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352151468\",\"createTime\":\"2025-12-10 15:35:51\",\"ids\":[8,7],\"id\":21,\"delFlag\":0,\"type\":2,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:51'),
(261,'波次',1,'com.cyl.wms.controller.WaveController.add()','POST',1,'admin',NULL,'/wms/wave/shipment/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352155643\",\"createTime\":\"2025-12-10 15:35:55\",\"ids\":[6,5],\"id\":22,\"delFlag\":0,\"type\":2,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:35:55'),
(262,'波次',1,'com.cyl.wms.controller.WaveController.add()','POST',1,'admin',NULL,'/wms/wave/shipment/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352160341\",\"createTime\":\"2025-12-10 15:36:00\",\"ids\":[4,3],\"id\":23,\"delFlag\":0,\"type\":2,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:36:00'),
(263,'波次',1,'com.cyl.wms.controller.WaveController.add()','POST',1,'admin',NULL,'/wms/wave/shipment/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765352163922\",\"createTime\":\"2025-12-10 15:36:03\",\"ids\":[2,1],\"id\":24,\"delFlag\":0,\"type\":2,\"status\":\"1\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:36:03'),
(264,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/16','127.0.0.1','内网IP','{ids=16}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:22'),
(265,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/15','127.0.0.1','内网IP','{ids=15}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:24'),
(266,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/14','127.0.0.1','内网IP','{ids=14}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:25'),
(267,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/13','127.0.0.1','内网IP','{ids=13}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:27'),
(268,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/12','127.0.0.1','内网IP','{ids=12}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:29'),
(269,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"上衣\",\"areaNo\":\"1\",\"createTime\":\"2025-12-10 15:37:42\",\"warehouseId\":3,\"id\":22,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:42'),
(270,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"裤子\",\"areaNo\":\"2\",\"createTime\":\"2025-12-10 15:37:49\",\"warehouseId\":3,\"id\":23,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:49'),
(271,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"鞋子\",\"areaNo\":\"3\",\"createTime\":\"2025-12-10 15:37:56\",\"warehouseId\":3,\"id\":24,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:37:56'),
(272,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"帽子\",\"areaNo\":\"4\",\"createTime\":\"2025-12-10 15:38:02\",\"warehouseId\":3,\"id\":25,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:02'),
(273,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"内衣\",\"areaNo\":\"5\",\"createTime\":\"2025-12-10 15:38:11\",\"warehouseId\":3,\"id\":26,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:11'),
(274,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"饰品\",\"areaNo\":\"6\",\"createTime\":\"2025-12-10 15:38:27\",\"warehouseId\":3,\"id\":27,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:27'),
(275,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/21','127.0.0.1','内网IP','{ids=21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:37'),
(276,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/20','127.0.0.1','内网IP','{ids=20}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:39'),
(277,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/19','127.0.0.1','内网IP','{ids=19}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:40'),
(278,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/18','127.0.0.1','内网IP','{ids=18}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:43'),
(279,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/17','127.0.0.1','内网IP','{ids=17}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:45'),
(280,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"洗漱\",\"areaNo\":\"1\",\"createTime\":\"2025-12-10 15:38:55\",\"warehouseId\":4,\"id\":28,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:38:55'),
(281,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"餐具\",\"areaNo\":\"2\",\"createTime\":\"2025-12-10 15:39:10\",\"warehouseId\":4,\"id\":29,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:39:10'),
(282,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"卫生\",\"areaNo\":\"3\",\"createTime\":\"2025-12-10 15:39:21\",\"warehouseId\":4,\"id\":30,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:39:21'),
(283,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"普通的上衣\",\"areaId\":22,\"createTime\":\"2025-12-10 14:53:25\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:40:18\",\"id\":10,\"itemNo\":\"10\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:40:18'),
(284,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"短裤\",\"areaId\":26,\"createTime\":\"2025-12-10 14:52:54\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:40:30\",\"id\":9,\"itemNo\":\"9\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:40:30'),
(285,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"遮阳帽\",\"areaId\":25,\"createTime\":\"2025-12-10 14:52:35\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:40:48\",\"id\":8,\"itemNo\":\"8\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:40:48'),
(286,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"耐克\",\"areaId\":24,\"createTime\":\"2025-12-10 14:51:56\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:41:02\",\"id\":7,\"itemNo\":\"7\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:41:02'),
(287,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"足力健\",\"areaId\":24,\"createTime\":\"2025-12-10 14:51:56\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:41:27\",\"id\":7,\"itemNo\":\"7\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:41:27'),
(288,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"秋裤\",\"areaId\":23,\"createTime\":\"2025-12-10 14:51:22\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:41:46\",\"id\":6,\"itemNo\":\"6\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:41:46'),
(289,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"耳环\",\"areaId\":27,\"createTime\":\"2025-12-10 14:50:56\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:42:13\",\"id\":5,\"itemNo\":\"5\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:42:13'),
(290,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"999\",\"areaId\":9,\"createTime\":\"2025-12-10 14:49:50\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-10 15:42:39\",\"id\":4,\"itemNo\":\"3\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:42:39'),
(291,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"布洛芬\",\"areaId\":11,\"createTime\":\"2025-12-10 14:48:55\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-10 15:42:59\",\"id\":3,\"itemNo\":\"2\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:42:59'),
(292,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"救心丸\",\"areaId\":7,\"createTime\":\"2025-12-03 20:03:19\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-10 15:43:13\",\"id\":2,\"itemNo\":\"1\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:43:13'),
(293,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:44:25\",\"createBy\":1,\"itemName\":\"普通的上衣\",\"areaId\":22,\"quantity\":5,\"createTime\":\"2025-12-10 14:53:25\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:44:27\",\"id\":10,\"itemNo\":\"10\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:44:27'),
(294,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:44:32\",\"createBy\":1,\"itemName\":\"短裤\",\"areaId\":26,\"quantity\":5,\"createTime\":\"2025-12-10 14:52:54\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:44:34\",\"id\":9,\"itemNo\":\"9\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:44:34'),
(295,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:44:39\",\"createBy\":1,\"itemName\":\"遮阳帽\",\"areaId\":25,\"quantity\":5,\"createTime\":\"2025-12-10 14:52:35\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:44:40\",\"id\":8,\"itemNo\":\"8\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:44:40'),
(296,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:44:46\",\"createBy\":1,\"itemName\":\"足力健\",\"areaId\":24,\"quantity\":5,\"createTime\":\"2025-12-10 14:51:56\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:44:47\",\"id\":7,\"itemNo\":\"7\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:44:47'),
(297,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:44:53\",\"createBy\":1,\"itemName\":\"秋裤\",\"areaId\":23,\"quantity\":5,\"createTime\":\"2025-12-10 14:51:22\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:44:54\",\"id\":6,\"itemNo\":\"6\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:44:54'),
(298,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:45:00\",\"createBy\":1,\"itemName\":\"耳环\",\"areaId\":27,\"quantity\":5,\"createTime\":\"2025-12-10 14:50:56\",\"updateBy\":1,\"warehouseId\":3,\"updateTime\":\"2025-12-10 15:45:01\",\"id\":5,\"itemNo\":\"5\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:01'),
(299,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:45:05\",\"createBy\":1,\"itemName\":\"999\",\"areaId\":9,\"quantity\":5,\"createTime\":\"2025-12-10 14:49:50\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-10 15:45:06\",\"id\":4,\"itemNo\":\"3\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:06'),
(300,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:45:09\",\"createBy\":1,\"itemName\":\"布洛芬\",\"areaId\":11,\"quantity\":5,\"createTime\":\"2025-12-10 14:48:55\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-10 15:45:10\",\"id\":3,\"itemNo\":\"2\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:10'),
(301,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-10 15:45:14\",\"createBy\":1,\"itemName\":\"救心丸\",\"areaId\":7,\"quantity\":5,\"createTime\":\"2025-12-03 20:03:19\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-10 15:45:15\",\"id\":2,\"itemNo\":\"1\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:15'),
(302,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"itemType\":\"1\",\"quantity\":5,\"updateTime\":\"2025-12-10 15:45:21\",\"itemNo\":\"10\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:44:25\",\"createBy\":1,\"itemName\":\"普通的上衣\",\"areaId\":22,\"createTime\":\"2025-12-10 14:53:25\",\"updateBy\":1,\"warehouseId\":3,\"id\":10}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:21'),
(303,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"itemType\":\"1\",\"quantity\":5,\"updateTime\":\"2025-12-10 15:45:42\",\"itemNo\":\"10\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:44:25\",\"createBy\":1,\"itemName\":\"普通的上衣\",\"unit\":\"A\",\"areaId\":22,\"createTime\":\"2025-12-10 14:53:25\",\"updateBy\":1,\"warehouseId\":3,\"id\":10}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:42'),
(304,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:45:47\",\"itemNo\":\"9\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:44:32\",\"createBy\":1,\"itemName\":\"短裤\",\"unit\":\"A\",\"areaId\":26,\"createTime\":\"2025-12-10 14:52:54\",\"updateBy\":1,\"warehouseId\":3,\"id\":9}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:47'),
(305,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:45:52\",\"itemNo\":\"8\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:44:39\",\"createBy\":1,\"itemName\":\"遮阳帽\",\"unit\":\"A\",\"areaId\":25,\"createTime\":\"2025-12-10 14:52:35\",\"updateBy\":1,\"warehouseId\":3,\"id\":8}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:52'),
(306,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:45:58\",\"itemNo\":\"7\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:44:46\",\"createBy\":1,\"itemName\":\"足力健\",\"unit\":\"A\",\"areaId\":24,\"createTime\":\"2025-12-10 14:51:56\",\"updateBy\":1,\"warehouseId\":3,\"id\":7}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:45:58'),
(307,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:02\",\"itemNo\":\"6\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:44:53\",\"createBy\":1,\"itemName\":\"秋裤\",\"unit\":\"A\",\"areaId\":23,\"createTime\":\"2025-12-10 14:51:22\",\"updateBy\":1,\"warehouseId\":3,\"id\":6}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:46:02'),
(308,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:06\",\"itemNo\":\"5\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:45:00\",\"createBy\":1,\"itemName\":\"耳环\",\"unit\":\"A\",\"areaId\":27,\"createTime\":\"2025-12-10 14:50:56\",\"updateBy\":1,\"warehouseId\":3,\"id\":5}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:46:06'),
(309,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:11\",\"itemNo\":\"3\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:45:05\",\"createBy\":1,\"itemName\":\"999\",\"unit\":\"B\",\"areaId\":9,\"createTime\":\"2025-12-10 14:49:50\",\"updateBy\":1,\"warehouseId\":2,\"id\":4}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:46:11'),
(310,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:14\",\"itemNo\":\"2\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:45:09\",\"createBy\":1,\"itemName\":\"布洛芬\",\"unit\":\"B\",\"areaId\":11,\"createTime\":\"2025-12-10 14:48:55\",\"updateBy\":1,\"warehouseId\":2,\"id\":3}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:46:14'),
(311,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:17\",\"itemNo\":\"1\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:45:14\",\"createBy\":1,\"itemName\":\"救心丸\",\"unit\":\"B\",\"areaId\":7,\"createTime\":\"2025-12-03 20:03:19\",\"updateBy\":1,\"warehouseId\":2,\"id\":2}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 15:46:17'),
(312,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-10 16:47:54\",\"itemNo\":\"10\",\"delFlag\":0,\"expiryDate\":\"2025-12-10 15:44:25\",\"createBy\":1,\"itemName\":\"普通的上衣\",\"unit\":\"A\",\"areaId\":22,\"createTime\":\"2025-12-10 14:53:25\",\"updateBy\":1,\"warehouseId\":3,\"id\":10}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-10 16:47:54'),
(313,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/10','127.0.0.1','内网IP','{ids=10}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:38:02'),
(314,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/9','127.0.0.1','内网IP','{ids=9}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:38:04'),
(315,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/8','127.0.0.1','内网IP','{ids=8}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:38:06'),
(316,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/7','127.0.0.1','内网IP','{ids=7}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:38:09'),
(317,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/6','127.0.0.1','内网IP','{ids=6}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:38:11'),
(318,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/5','127.0.0.1','内网IP','{ids=5}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:38:13'),
(319,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"仁和可立克\",\"areaId\":9,\"createTime\":\"2025-12-11 11:39:23\",\"warehouseId\":2,\"id\":11,\"itemNo\":\"4\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:39:23'),
(320,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"createBy\":1,\"itemName\":\"仁和可立克\",\"areaId\":9,\"quantity\":5,\"createTime\":\"2025-12-11 11:39:23\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-11 11:39:30\",\"id\":11,\"itemNo\":\"4\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:39:30'),
(321,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"仁和可立克\",\"areaId\":9,\"quantity\":5,\"createTime\":\"2025-12-11 11:39:23\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-11 11:39:37\",\"id\":11,\"itemNo\":\"4\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:39:37'),
(322,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"物品入库\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"receiptOrder\",\"component\":\"wms/receiptOrder/index\",\"children\":[],\"createTime\":\"2022-07-29 16:35:29\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2156,\"menuType\":\"C\",\"perms\":\"wms:receiptOrder:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-11 11:40:50'),
(323,'菜单管理',2,'com.ruoyi.web.controller.system.SysMenuController.edit()','PUT',1,'admin',NULL,'/system/menu','127.0.0.1','内网IP','{\"visible\":\"0\",\"icon\":\"#\",\"orderNum\":\"1\",\"menuName\":\"入库\",\"params\":{},\"parentId\":2192,\"isCache\":\"0\",\"path\":\"receiptOrder\",\"component\":\"wms/receiptOrder/index\",\"children\":[],\"createTime\":\"2022-07-29 16:35:29\",\"updateBy\":1,\"isFrame\":\"1\",\"menuId\":2156,\"menuType\":\"C\",\"perms\":\"wms:receiptOrder:list\",\"status\":\"0\"}','{\"msg\":\"操作成功\",\"code\":200}',0,NULL,'2025-12-11 11:41:12'),
(324,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-11 11:41:28\",\"itemNo\":\"4\",\"delFlag\":0,\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"仁和可立克\",\"unit\":\"A\",\"areaId\":9,\"createTime\":\"2025-12-11 11:39:23\",\"updateBy\":1,\"warehouseId\":2,\"id\":11}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:41:28'),
(325,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"开塞露\",\"areaId\":10,\"quantity\":5,\"createTime\":\"2025-12-11 11:42:10\",\"warehouseId\":2,\"id\":12,\"itemNo\":\"5\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:42:10'),
(326,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-11 11:42:16\",\"itemNo\":\"5\",\"delFlag\":0,\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"开塞露\",\"unit\":\"a\",\"areaId\":10,\"createTime\":\"2025-12-11 11:42:10\",\"updateBy\":1,\"warehouseId\":2,\"id\":12}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:42:16'),
(327,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":5,\"updateTime\":\"2025-12-11 11:42:25\",\"itemNo\":\"5\",\"delFlag\":0,\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"开塞露\",\"unit\":\"A\",\"areaId\":10,\"createTime\":\"2025-12-11 11:42:10\",\"updateBy\":1,\"warehouseId\":2,\"id\":12}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 11:42:25'),
(328,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":1,\"createTime\":\"2025-12-11 15:31:29\",\"receiptOrderNo\":\"R-2025-12-11-153109\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[{\"itemId\":11,\"receiptOrderId\":11,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0},{\"itemId\":4,\"receiptOrderId\":11,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0}],\"id\":11,\"delFlag\":0,\"payableAmount\":155}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:31:30'),
(329,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"orderNo\":\"3123131313\",\"supplierId\":1,\"updateTime\":\"2025-12-11 15:31:42\",\"delFlag\":0,\"payableAmount\":155,\"createBy\":1,\"createTime\":\"2025-12-11 15:31:29\",\"updateBy\":1,\"receiptOrderNo\":\"R-2025-12-11-153109\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[{\"itemId\":11,\"receiptOrderId\":11,\"money\":0,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0},{\"itemId\":4,\"receiptOrderId\":11,\"money\":0,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0}],\"id\":11,\"items\":[{\"quantity\":5,\"updateTime\":\"2025-12-11 11:41:28\",\"itemNo\":\"4\",\"delFlag\":0,\"warehouseName\":\"药品\",\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"仁和可立克\",\"unit\":\"A\",\"areaName\":\"感冒药\",\"createTime\":\"2025-12-11 11:39:23\",\"updateBy\":1,\"id\":11,\"place\":[2,9]},{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:11\",\"itemNo\":\"3\",\"delFlag\":0,\"warehouseName\":\"药品\",\"expiryDate\":\"2025-12-10 15:45:05\",\"createBy\":1,\"itemName\":\"999\",\"unit\":\"B\",\"areaName\":\"感冒药\",\"createTime\":\"2025-12-10 14:49:50\",\"updateBy\":1,\"id\":4,\"place\":[2,9]}]}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:31:42'),
(330,'入库单',3,'com.cyl.wms.controller.ReceiptOrderController.remove()','DELETE',1,'admin',NULL,'/wms/receiptOrder/11','127.0.0.1','内网IP','{ids=11}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:31:47'),
(331,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765438321853\",\"createTime\":\"2025-12-11 15:32:01\",\"ids\":[10,8],\"id\":25,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145721已经分配批次，不能重复分配','2025-12-11 15:32:01'),
(332,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765438326803\",\"createTime\":\"2025-12-11 15:32:06\",\"ids\":[10,7],\"id\":26,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145721已经分配批次，不能重复分配','2025-12-11 15:32:06'),
(333,'入库单',1,'com.cyl.wms.controller.ReceiptOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/receiptOrder/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"supplierId\":1,\"createTime\":\"2025-12-11 15:32:34\",\"receiptOrderNo\":\"R-2025-12-11-153210\",\"receiptOrderStatus\":0,\"receiptOrderType\":1,\"details\":[{\"itemId\":4,\"receiptOrderId\":12,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0},{\"itemId\":3,\"receiptOrderId\":12,\"planQuantity\":1,\"receiptOrderStatus\":0,\"delFlag\":0}],\"id\":12,\"delFlag\":0,\"payableAmount\":11}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:32:34'),
(334,'波次',1,'com.cyl.wms.controller.WaveController.addForReceipt()','POST',1,'admin',NULL,'/wms/wave/receipt/add','127.0.0.1','内网IP','{\"createBy\":1,\"waveNo\":\"WV1765438362470\",\"createTime\":\"2025-12-11 15:32:42\",\"ids\":[12,10],\"id\":27,\"delFlag\":0,\"type\":1,\"status\":\"1\"}',NULL,1,'订单R-2025-12-10-145721已经分配批次，不能重复分配','2025-12-11 15:32:42'),
(335,'入库单',3,'com.cyl.wms.controller.ReceiptOrderController.remove()','DELETE',1,'admin',NULL,'/wms/receiptOrder/12','127.0.0.1','内网IP','{ids=12}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:32:50'),
(336,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-11 15:33:22\",\"customerId\":1,\"receivableAmount\":123,\"details\":[{\"shipmentOrderId\":11,\"shipmentOrderStatus\":11,\"itemId\":11,\"planQuantity\":1,\"delFlag\":0},{\"shipmentOrderId\":11,\"shipmentOrderStatus\":11,\"itemId\":4,\"planQuantity\":1,\"delFlag\":0}],\"shipmentOrderNo\":\"E-2025-12-11-153302\",\"id\":11,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:33:22'),
(337,'出库单',1,'com.cyl.wms.controller.ShipmentOrderController.addOrUpdate()','POST',1,'admin',NULL,'/wms/shipmentOrder/add-or-update','127.0.0.1','内网IP','{\"delivery\":[],\"orderNo\":\"1323134\",\"receivableAmount\":123,\"updateTime\":\"2025-12-11 15:33:30\",\"delFlag\":0,\"shipmentOrderStatus\":11,\"shipmentOrderType\":11,\"createBy\":1,\"createTime\":\"2025-12-11 15:33:22\",\"updateBy\":1,\"customerId\":1,\"details\":[{\"shipmentOrderId\":11,\"shipmentOrderStatus\":11,\"itemId\":11,\"money\":0,\"planQuantity\":1,\"delFlag\":0},{\"shipmentOrderId\":11,\"shipmentOrderStatus\":11,\"itemId\":4,\"money\":0,\"planQuantity\":1,\"delFlag\":0}],\"shipmentOrderNo\":\"E-2025-12-11-153302\",\"id\":11,\"items\":[{\"quantity\":5,\"updateTime\":\"2025-12-11 11:41:28\",\"itemNo\":\"4\",\"delFlag\":0,\"warehouseName\":\"药品\",\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"仁和可立克\",\"unit\":\"A\",\"areaName\":\"感冒药\",\"createTime\":\"2025-12-11 11:39:23\",\"updateBy\":1,\"id\":11,\"place\":[2,9]},{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:11\",\"itemNo\":\"3\",\"delFlag\":0,\"warehouseName\":\"药品\",\"expiryDate\":\"2025-12-10 15:45:05\",\"createBy\":1,\"itemName\":\"999\",\"unit\":\"B\",\"areaName\":\"感冒药\",\"createTime\":\"2025-12-10 14:49:50\",\"updateBy\":1,\"id\":4,\"place\":[2,9]}]}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:33:30'),
(338,'出库单',3,'com.cyl.wms.controller.ShipmentOrderController.remove()','DELETE',1,'admin',NULL,'/wms/shipmentOrder/11','127.0.0.1','内网IP','{ids=11}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:33:35'),
(339,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-11 15:34:37\",\"inventoryMovementNo\":\"M-2025-12-11-153402\",\"details\":[{\"itemId\":11,\"sourceWarehouseId\":2,\"planQuantity\":1,\"moveStatus\":21,\"targetAreaId\":3,\"sourceAreaId\":9,\"targetWarehouseId\":2,\"delFlag\":0,\"inventoryMovementId\":11},{\"itemId\":3,\"sourceWarehouseId\":2,\"planQuantity\":1,\"moveStatus\":21,\"targetAreaId\":11,\"sourceAreaId\":3,\"targetWarehouseId\":2,\"delFlag\":0,\"inventoryMovementId\":11}],\"id\":11,\"delFlag\":0,\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:34:37'),
(340,'库存移动',1,'com.cyl.wms.controller.InventoryMovementController.addOrUpdate()','POST',1,'admin',NULL,'/wms/inventoryMovement/add-or-update','127.0.0.1','内网IP','{\"createBy\":1,\"createTime\":\"2025-12-11 15:34:37\",\"updateBy\":1,\"inventoryMovementNo\":\"M-2025-12-11-153402\",\"details\":[{\"itemId\":11,\"sourceWarehouseId\":2,\"planQuantity\":1,\"moveStatus\":21,\"targetAreaId\":3,\"sourceAreaId\":11,\"targetWarehouseId\":2,\"delFlag\":0,\"inventoryMovementId\":11},{\"itemId\":3,\"sourceWarehouseId\":2,\"planQuantity\":1,\"moveStatus\":21,\"targetAreaId\":11,\"sourceAreaId\":3,\"targetWarehouseId\":2,\"delFlag\":0,\"inventoryMovementId\":11}],\"updateTime\":\"2025-12-11 15:34:45\",\"id\":11,\"delFlag\":0,\"items\":[{\"quantity\":5,\"updateTime\":\"2025-12-11 11:41:28\",\"itemNo\":\"4\",\"delFlag\":0,\"warehouseName\":\"药品\",\"expiryDate\":\"2025-12-12 00:00:00\",\"createBy\":1,\"itemName\":\"仁和可立克\",\"unit\":\"A\",\"areaId\":9,\"areaName\":\"感冒药\",\"createTime\":\"2025-12-11 11:39:23\",\"updateBy\":1,\"warehouseId\":2,\"id\":11,\"place\":[2,9]},{\"quantity\":5,\"updateTime\":\"2025-12-10 15:46:14\",\"itemNo\":\"2\",\"delFlag\":0,\"warehouseName\":\"药品\",\"expiryDate\":\"2025-12-10 15:45:09\",\"createBy\":1,\"itemName\":\"布洛芬\",\"unit\":\"B\",\"areaId\":11,\"areaName\":\"消炎药\",\"createTime\":\"2025-12-10 14:48:55\",\"updateBy\":1,\"warehouseId\":2,\"id\":3,\"place\":[2,11]}],\"status\":21}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:34:45'),
(341,'库存移动',3,'com.cyl.wms.controller.InventoryMovementController.remove()','DELETE',1,'admin',NULL,'/wms/inventoryMovement/11','127.0.0.1','内网IP','{ids=11}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:34:50'),
(342,'养老院用户预约表',1,'com.cyl.wms.controller.NursingHomeAppointmentController.add()','POST',1,'admin',NULL,'/wms/nursingHomeAppointment','127.0.0.1','内网IP','{\"handleTime\":1765900800000,\"elderIdCard\":\"1231\",\"createTime\":1765438626033,\"elderAge\":71,\"appointmentStatus\":\"1\",\"elderName\":\"老文\",\"bookerName\":\"小文\",\"handlerName\":\"文文\",\"bookerIdCard\":\"1213\",\"bookerPhone\":\"1213\",\"delFlag\":0,\"appointmentDate\":1765814400000}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:37:06'),
(343,'物料',1,'com.cyl.wms.controller.ItemController.add()','POST',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-17 00:00:00\",\"createBy\":1,\"itemName\":\"阿莫西林\",\"areaId\":11,\"quantity\":5,\"createTime\":\"2025-12-11 15:38:30\",\"warehouseId\":2,\"id\":13,\"itemNo\":\"6\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:38:30'),
(344,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"expiryDate\":\"2025-12-19 00:00:00\",\"createBy\":1,\"itemName\":\"阿莫西林\",\"areaId\":11,\"quantity\":9,\"createTime\":\"2025-12-11 15:38:30\",\"updateBy\":1,\"warehouseId\":2,\"updateTime\":\"2025-12-11 15:38:40\",\"id\":13,\"itemNo\":\"6\",\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:38:40'),
(345,'物料',2,'com.cyl.wms.controller.ItemController.edit()','PUT',1,'admin',NULL,'/wms/item','127.0.0.1','内网IP','{\"quantity\":9,\"updateTime\":\"2025-12-11 15:38:47\",\"itemNo\":\"6\",\"delFlag\":0,\"expiryDate\":\"2025-12-19 00:00:00\",\"createBy\":1,\"itemName\":\"阿莫西林\",\"unit\":\"D\",\"areaId\":11,\"createTime\":\"2025-12-11 15:38:30\",\"updateBy\":1,\"warehouseId\":2,\"id\":13}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:38:47'),
(346,'物料',3,'com.cyl.wms.controller.ItemController.remove()','DELETE',1,'admin',NULL,'/wms/item/13','127.0.0.1','内网IP','{ids=13}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:38:49'),
(347,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"鱼\",\"areaNo\":\"6\",\"createTime\":\"2025-12-11 15:39:08\",\"warehouseId\":1,\"id\":31,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:39:08'),
(348,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/31','127.0.0.1','内网IP','{ids=31}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:39:12'),
(349,'货区',1,'com.cyl.wms.controller.AreaController.add()','POST',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"鱼\",\"areaNo\":\"6\",\"createTime\":\"2025-12-11 15:39:37\",\"warehouseId\":1,\"id\":32,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:39:37'),
(350,'货区',2,'com.cyl.wms.controller.AreaController.edit()','PUT',1,'admin',NULL,'/wms/area','127.0.0.1','内网IP','{\"createBy\":1,\"areaName\":\"虾\",\"areaNo\":\"6\",\"createTime\":\"2025-12-11 15:39:37\",\"updateBy\":1,\"warehouseId\":1,\"updateTime\":\"2025-12-11 15:39:52\",\"id\":32,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:39:52'),
(351,'货区',3,'com.cyl.wms.controller.AreaController.remove()','DELETE',1,'admin',NULL,'/wms/area/32','127.0.0.1','内网IP','{ids=32}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:39:54'),
(352,'供应商账户流水',1,'com.cyl.wms.controller.SupplierTransactionController.add()','POST',1,'admin',NULL,'/wms/supplierTransaction','127.0.0.1','内网IP','{\"transactionType\":\"22\",\"receiptOrderId\":0,\"supplierId\":\"1\",\"createTime\":\"2025-12-11 15:40:14\",\"currentBalance\":347.00,\"transactionAmount\":180,\"id\":9,\"transactionCode\":\"TS-2025-12-11-154004\",\"previousBalance\":167.00}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:40:14'),
(353,'客户账户流水',1,'com.cyl.wms.controller.CustomerTransactionController.add()','POST',1,'admin',NULL,'/wms/customerTransaction','127.0.0.1','内网IP','{\"shipmentOrderId\":0,\"transactionType\":\"22\",\"createTime\":\"2025-12-11 15:40:29\",\"currentBalance\":76.00,\"transactionAmount\":76,\"customerId\":\"2\",\"id\":3,\"transactionCode\":\"TS-2025-12-11-154023\",\"previousBalance\":0.00}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:40:29'),
(354,'客户账户流水',1,'com.cyl.wms.controller.CustomerTransactionController.add()','POST',1,'admin',NULL,'/wms/customerTransaction','127.0.0.1','内网IP','{\"shipmentOrderId\":0,\"transactionType\":\"11\",\"createTime\":\"2025-12-11 15:40:36\",\"currentBalance\":30.00,\"transactionAmount\":46,\"customerId\":\"2\",\"id\":4,\"transactionCode\":\"TS-2025-12-11-154031\",\"previousBalance\":76.00}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:40:36'),
(355,'承运商',2,'com.cyl.wms.controller.CarrierController.edit()','PUT',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"address\":\"12\",\"level\":\"第二级\",\"mobile\":\"23\",\"remark\":\"0\",\"updateTime\":\"2025-12-11 15:40:48\",\"delFlag\":0,\"createBy\":1,\"carrierName\":\"小沈\",\"createTime\":\"2025-12-03 18:07:17\",\"updateBy\":1,\"carrierNo\":\"1\",\"contact\":\"2345\",\"tel\":\"123\",\"id\":1,\"email\":\"23456\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:40:48'),
(356,'承运商',1,'com.cyl.wms.controller.CarrierController.add()','POST',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"createBy\":1,\"carrierName\":\"小肖\",\"createTime\":\"2025-12-11 15:41:00\",\"level\":\"第一级\",\"carrierNo\":\"6\",\"id\":6,\"delFlag\":0}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:41:00'),
(357,'承运商',2,'com.cyl.wms.controller.CarrierController.edit()','PUT',1,'admin',NULL,'/wms/carrier','127.0.0.1','内网IP','{\"address\":\"12\",\"level\":\"第一级\",\"mobile\":\"31\",\"remark\":\"212\",\"updateTime\":\"2025-12-11 15:41:10\",\"delFlag\":0,\"createBy\":1,\"carrierName\":\"小肖\",\"createTime\":\"2025-12-11 15:41:00\",\"updateBy\":1,\"carrierNo\":\"6\",\"contact\":\"32\",\"tel\":\"21\",\"id\":6,\"email\":\"12313\"}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:41:10'),
(358,'承运商',3,'com.cyl.wms.controller.CarrierController.remove()','DELETE',1,'admin',NULL,'/wms/carrier/6','127.0.0.1','内网IP','{ids=6}','{\"body\":1,\"headers\":{},\"statusCode\":\"OK\",\"statusCodeValue\":200}',0,NULL,'2025-12-11 15:41:15');

/*Table structure for table `sys_post` */

DROP TABLE IF EXISTS `sys_post`;

CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='岗位信息表';

/*Data for the table `sys_post` */

insert  into `sys_post`(`post_id`,`post_code`,`post_name`,`post_sort`,`status`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,'ceo','董事长',1,'0',1,'2022-06-17 17:20:20.000',NULL,NULL,''),
(2,'se','项目经理',2,'0',1,'2022-06-17 17:20:20.000',NULL,NULL,''),
(3,'hr','人力资源',3,'0',1,'2022-06-17 17:20:20.000',NULL,NULL,''),
(4,'user','普通员工',4,'0',1,'2022-06-17 17:20:20.000',1,'2023-01-06 12:45:30','');

/*Table structure for table `sys_role` */

DROP TABLE IF EXISTS `sys_role`;

CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色信息表';

/*Data for the table `sys_role` */

insert  into `sys_role`(`role_id`,`role_name`,`role_key`,`role_sort`,`data_scope`,`menu_check_strictly`,`dept_check_strictly`,`status`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,'超级管理员','admin',1,'1',1,1,'0','0',1,'2022-06-17 17:20:20',NULL,NULL,'超级管理员'),
(3,'管理员','super',3,'1',1,1,'0','0',1,'2022-06-28 15:57:51',NULL,NULL,'管理员'),
(100,'普通用户','common',2,'2',0,0,'0','0',NULL,'2022-06-20 09:52:16',1,'2023-08-22 09:30:59.000',NULL),
(101,'浏览者','viewer',4,'1',1,1,'0','0',1,'2022-11-01 17:52:33',1,'2022-11-01 17:55:33.000',NULL);

/*Table structure for table `sys_role_dept` */

DROP TABLE IF EXISTS `sys_role_dept`;

CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色和部门关联表';

/*Data for the table `sys_role_dept` */

insert  into `sys_role_dept`(`role_id`,`dept_id`) values 
(2,100),
(2,101),
(2,105);

/*Table structure for table `sys_role_menu` */

DROP TABLE IF EXISTS `sys_role_menu`;

CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色和菜单关联表';

/*Data for the table `sys_role_menu` */

insert  into `sys_role_menu`(`role_id`,`menu_id`) values 
(2,1),
(2,2),
(2,3),
(2,4),
(2,100),
(2,101),
(2,102),
(2,103),
(2,104),
(2,105),
(2,106),
(2,107),
(2,108),
(2,109),
(2,110),
(2,111),
(2,112),
(2,113),
(2,114),
(2,115),
(2,116),
(2,500),
(2,501),
(2,1000),
(2,1001),
(2,1002),
(2,1003),
(2,1004),
(2,1005),
(2,1006),
(2,1007),
(2,1008),
(2,1009),
(2,1010),
(2,1011),
(2,1012),
(2,1013),
(2,1014),
(2,1015),
(2,1016),
(2,1017),
(2,1018),
(2,1019),
(2,1020),
(2,1021),
(2,1022),
(2,1023),
(2,1024),
(2,1025),
(2,1026),
(2,1027),
(2,1028),
(2,1029),
(2,1030),
(2,1031),
(2,1032),
(2,1033),
(2,1034),
(2,1035),
(2,1036),
(2,1037),
(2,1038),
(2,1039),
(2,1040),
(2,1041),
(2,1042),
(2,1043),
(2,1044),
(2,1045),
(2,1046),
(2,1047),
(2,1048),
(2,1049),
(2,1050),
(2,1051),
(2,1052),
(2,1053),
(2,1054),
(2,1055),
(2,1056),
(2,1057),
(2,1058),
(2,1059),
(2,1060),
(100,105),
(100,1008),
(100,1026),
(100,2096),
(100,2097),
(100,2098),
(100,2099),
(100,2100),
(100,2101),
(100,2102),
(100,2103),
(100,2104),
(100,2105),
(100,2106),
(100,2107),
(100,2108),
(100,2109),
(100,2110),
(100,2111),
(100,2112),
(100,2113),
(100,2114),
(100,2115),
(100,2116),
(100,2117),
(100,2118),
(100,2119),
(100,2120),
(100,2121),
(100,2122),
(100,2123),
(100,2124),
(100,2125),
(100,2126),
(100,2127),
(100,2128),
(100,2129),
(100,2130),
(100,2131),
(100,2132),
(100,2133),
(100,2134),
(100,2135),
(100,2136),
(100,2137),
(100,2138),
(100,2139),
(100,2140),
(100,2141),
(100,2142),
(100,2143),
(100,2144),
(100,2145),
(100,2146),
(100,2147),
(100,2148),
(100,2149),
(100,2150),
(100,2151),
(100,2152),
(100,2153),
(100,2154),
(100,2155),
(100,2156),
(100,2157),
(100,2158),
(100,2159),
(100,2160),
(100,2161),
(100,2162),
(100,2163),
(100,2164),
(100,2165),
(100,2166),
(100,2167),
(100,2168),
(100,2169),
(100,2170),
(100,2171),
(100,2172),
(100,2173),
(100,2174),
(100,2175),
(100,2176),
(100,2177),
(100,2178),
(100,2179),
(100,2180),
(100,2181),
(100,2182),
(100,2183),
(100,2184),
(100,2185),
(100,2186),
(100,2187),
(100,2188),
(100,2189),
(100,2190),
(100,2191),
(100,2192),
(100,2193),
(100,2194),
(100,2195),
(100,2196),
(100,2197),
(100,2198),
(100,2199),
(100,2200),
(100,2201),
(100,2202),
(100,2203),
(100,2204),
(100,2205),
(100,2206),
(100,2207),
(100,2208),
(100,2209),
(100,2210),
(100,2216),
(100,2217),
(100,2218),
(100,2219),
(100,2220),
(100,2221),
(100,2222),
(100,2223),
(100,2224),
(100,2225),
(100,2226),
(100,2227),
(100,2228),
(100,2229),
(100,2230),
(100,2231),
(100,2232),
(100,2233),
(100,2234),
(100,2244),
(100,2245),
(100,2246),
(100,2247),
(100,2248),
(100,2249),
(100,2250),
(101,1),
(101,105),
(101,1026),
(101,2096),
(101,2097),
(101,2098),
(101,2099),
(101,2100),
(101,2101),
(101,2102),
(101,2103),
(101,2104),
(101,2105),
(101,2106),
(101,2107),
(101,2108),
(101,2109),
(101,2110),
(101,2111),
(101,2112),
(101,2113),
(101,2114),
(101,2115),
(101,2116),
(101,2117),
(101,2118),
(101,2119),
(101,2120),
(101,2121),
(101,2122),
(101,2123),
(101,2124),
(101,2125),
(101,2126),
(101,2127),
(101,2128),
(101,2129),
(101,2130),
(101,2131),
(101,2132),
(101,2133),
(101,2134),
(101,2135),
(101,2136),
(101,2137),
(101,2138),
(101,2139),
(101,2140),
(101,2141),
(101,2142),
(101,2143),
(101,2144),
(101,2145),
(101,2146),
(101,2147),
(101,2148),
(101,2149),
(101,2150),
(101,2151),
(101,2152),
(101,2153),
(101,2154),
(101,2155),
(101,2156),
(101,2157),
(101,2158),
(101,2159),
(101,2160),
(101,2161),
(101,2162),
(101,2163),
(101,2164),
(101,2165),
(101,2166),
(101,2167),
(101,2168),
(101,2169),
(101,2170),
(101,2171),
(101,2172),
(101,2173),
(101,2174),
(101,2175),
(101,2176),
(101,2177),
(101,2178),
(101,2179),
(101,2180),
(101,2181),
(101,2182),
(101,2183),
(101,2184),
(101,2185),
(101,2186),
(101,2187),
(101,2188),
(101,2189),
(101,2190),
(101,2191),
(101,2192),
(101,2193),
(101,2194),
(101,2195),
(101,2196),
(101,2197),
(101,2198);

/*Table structure for table `sys_user` */

DROP TABLE IF EXISTS `sys_user`;

CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) DEFAULT NULL COMMENT '用户昵称',
  `user_type` varchar(2) DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) DEFAULT '' COMMENT '手机号码',
  `sex` char(1) DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) DEFAULT '' COMMENT '密码',
  `status` char(1) DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户信息表';

/*Data for the table `sys_user` */

insert  into `sys_user`(`user_id`,`dept_id`,`user_name`,`nick_name`,`user_type`,`email`,`phonenumber`,`sex`,`avatar`,`password`,`status`,`del_flag`,`login_ip`,`login_date`,`create_by`,`create_time`,`update_by`,`update_time`,`remark`) values 
(1,103,'admin','若依','00','ry@163.com','15888888888','1','','$2a$10$XTBg.o5w5/cHtvjRe5yy7eqSgvjWBKgztwp67wmWSx6ITKhN40rEq','0','0','127.0.0.1','2025-12-24 14:28:14',1,'2022-06-17 17:20:19.000',NULL,'2025-12-24 14:28:14.000','管理员');

/*Table structure for table `sys_user_post` */

DROP TABLE IF EXISTS `sys_user_post`;

CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户与岗位关联表';

/*Data for the table `sys_user_post` */

insert  into `sys_user_post`(`user_id`,`post_id`) values 
(1,1),
(115,1);

/*Table structure for table `sys_user_role` */

DROP TABLE IF EXISTS `sys_user_role`;

CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户和角色关联表';

/*Data for the table `sys_user_role` */

insert  into `sys_user_role`(`user_id`,`role_id`) values 
(1,1),
(113,100),
(114,100),
(115,100),
(118,3);

/*Table structure for table `wms_area` */

DROP TABLE IF EXISTS `wms_area`;

CREATE TABLE `wms_area` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `area_no` varchar(20) NOT NULL COMMENT '编号',
  `area_name` varchar(60) NOT NULL COMMENT '名称',
  `warehouse_id` bigint NOT NULL COMMENT '所属仓库ID',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库区';

/*Data for the table `wms_area` */

insert  into `wms_area`(`id`,`area_no`,`area_name`,`warehouse_id`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'1','鸡蛋',1,NULL,0,1,'2025-12-03 16:52:09.187',NULL,NULL),
(2,'2','牛奶',1,NULL,0,1,'2025-12-03 16:52:25.513',NULL,NULL),
(3,'1','普通药',2,NULL,0,1,'2025-12-03 20:18:42.725',NULL,NULL),
(4,'3','大米',1,NULL,0,1,'2025-12-10 14:44:30.790',NULL,NULL),
(5,'4','水',1,NULL,0,1,'2025-12-10 14:44:38.358',NULL,NULL),
(6,'5','肉',1,NULL,0,1,'2025-12-10 14:44:56.460',NULL,NULL),
(7,'2','特效药',2,NULL,0,1,'2025-12-10 14:45:13.099',NULL,NULL),
(8,'2','特效药',2,NULL,1,1,'2025-12-10 14:45:13.434',NULL,NULL),
(9,'3','感冒药',2,NULL,0,1,'2025-12-10 14:45:47.972',NULL,NULL),
(10,'4','泻药',2,NULL,0,1,'2025-12-10 14:45:58.724',NULL,NULL),
(11,'5','消炎药',2,NULL,0,1,'2025-12-10 14:46:22.397',NULL,NULL),
(12,'1','秋裤',3,NULL,1,1,'2025-12-10 14:46:38.608',NULL,NULL),
(13,'2','秋衣',3,NULL,1,1,'2025-12-10 14:46:47.620',NULL,NULL),
(14,'3','棉袄',3,NULL,1,1,'2025-12-10 14:47:02.264',NULL,NULL),
(15,'4','毛衣',3,NULL,1,1,'2025-12-10 14:47:12.447',NULL,NULL),
(16,'5','内裤',3,NULL,1,1,'2025-12-10 14:47:21.731',NULL,NULL),
(17,'1','被子',4,NULL,1,1,'2025-12-10 14:47:34.423',NULL,NULL),
(18,'2','杯子',4,NULL,1,1,'2025-12-10 14:47:40.222',NULL,NULL),
(19,'3','脸盆',4,NULL,1,1,'2025-12-10 14:47:46.596',NULL,NULL),
(20,'4','牙刷',4,NULL,1,1,'2025-12-10 14:47:54.652',NULL,NULL),
(21,'5','毛巾',4,NULL,1,1,'2025-12-10 14:48:02.435',NULL,NULL),
(22,'1','上衣',3,NULL,0,1,'2025-12-10 15:37:42.651',NULL,NULL),
(23,'2','裤子',3,NULL,0,1,'2025-12-10 15:37:49.189',NULL,NULL),
(24,'3','鞋子',3,NULL,0,1,'2025-12-10 15:37:56.095',NULL,NULL),
(25,'4','帽子',3,NULL,0,1,'2025-12-10 15:38:02.136',NULL,NULL),
(26,'5','内衣',3,NULL,0,1,'2025-12-10 15:38:11.225',NULL,NULL),
(27,'6','饰品',3,NULL,0,1,'2025-12-10 15:38:27.768',NULL,NULL),
(28,'1','洗漱',4,NULL,0,1,'2025-12-10 15:38:55.447',NULL,NULL),
(29,'2','餐具',4,NULL,0,1,'2025-12-10 15:39:10.584',NULL,NULL),
(30,'3','卫生',4,NULL,0,1,'2025-12-10 15:39:21.706',NULL,NULL),
(31,'6','鱼',1,NULL,1,1,'2025-12-11 15:39:08.568',NULL,NULL),
(32,'6','虾',1,NULL,1,1,'2025-12-11 15:39:37.000',1,'2025-12-11 15:39:52.094');

/*Table structure for table `wms_carrier` */

DROP TABLE IF EXISTS `wms_carrier`;

CREATE TABLE `wms_carrier` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `carrier_no` varchar(20) NOT NULL COMMENT '编号',
  `carrier_name` varchar(60) NOT NULL COMMENT '名称',
  `address` varchar(80) DEFAULT NULL COMMENT '地址',
  `mobile` varchar(13) DEFAULT NULL COMMENT '手机号',
  `tel` varchar(13) DEFAULT NULL COMMENT '座机号',
  `contact` varchar(30) DEFAULT NULL COMMENT '联系人',
  `level` varchar(10) DEFAULT NULL COMMENT '级别',
  `email` varchar(50) DEFAULT NULL COMMENT 'Email',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='承运商';

/*Data for the table `wms_carrier` */

insert  into `wms_carrier`(`id`,`carrier_no`,`carrier_name`,`address`,`mobile`,`tel`,`contact`,`level`,`email`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'1','小沈','12','23','123','2345','第二级','23456','0',0,1,'2025-12-03 18:07:17.000',1,'2025-12-11 15:40:48.337'),
(2,'2','小软','2','213','1312','2324','第二级','312313','0',0,1,'2025-12-10 14:32:59.000',1,'2025-12-10 14:33:12.620'),
(3,'3','小甜','233','423423','1232434','423324','第二级','67887','0',0,1,'2025-12-10 14:33:34.654',NULL,NULL),
(4,'4','小禾','8','2432','1323','34123','第二级','3213','0',0,1,'2025-12-10 14:34:07.253',NULL,NULL),
(5,'5','小屿','713','424','664565','2432556','第二级','42321','0',0,1,'2025-12-10 14:34:41.406',NULL,NULL),
(6,'6','小肖','12','31','21','32','第一级','12313','212',1,1,'2025-12-11 15:41:00.000',1,'2025-12-11 15:41:10.630');

/*Table structure for table `wms_customer` */

DROP TABLE IF EXISTS `wms_customer`;

CREATE TABLE `wms_customer` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `customer_no` varchar(20) NOT NULL COMMENT '编号',
  `customer_name` varchar(60) NOT NULL COMMENT '名称',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(40) DEFAULT NULL COMMENT '银行账户',
  `receivable_amount` decimal(10,2) DEFAULT '0.00' COMMENT '应收款',
  `address` varchar(200) DEFAULT NULL COMMENT '地址',
  `mobile` varchar(13) DEFAULT NULL COMMENT '手机号',
  `tel` varchar(13) DEFAULT NULL COMMENT '座机号',
  `customer_person` varchar(30) DEFAULT NULL COMMENT '联系人',
  `customer_level` varchar(10) DEFAULT NULL COMMENT '级别',
  `email` varchar(50) DEFAULT NULL COMMENT 'Email',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='客户';

/*Data for the table `wms_customer` */

insert  into `wms_customer`(`id`,`customer_no`,`customer_name`,`bank_name`,`bank_account`,`receivable_amount`,`address`,`mobile`,`tel`,`customer_person`,`customer_level`,`email`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'1','小明','1234','4567',138.00,'456','123','12345','45678','123456','456789','0',0,1,'2025-12-03 18:04:47.138',1,'2025-12-11 15:33:22.358'),
(2,'2','小米',NULL,NULL,30.00,NULL,NULL,NULL,'1234','13113',NULL,'0',0,1,'2025-12-10 14:30:52.000',1,'2025-12-11 15:40:36.520'),
(3,'3','小糯',NULL,NULL,0.00,NULL,NULL,NULL,'23','332',NULL,'12',0,1,'2025-12-10 14:31:36.472',NULL,NULL),
(4,'4','小柠',NULL,NULL,0.00,NULL,NULL,NULL,'11','2311','','112',0,1,'2025-12-10 14:32:01.345',NULL,NULL),
(5,'5','小桃',NULL,NULL,0.00,NULL,NULL,NULL,'1122','323413',NULL,'12313123',0,1,'2025-12-10 14:32:17.859',NULL,NULL);

/*Table structure for table `wms_customer_transaction` */

DROP TABLE IF EXISTS `wms_customer_transaction`;

CREATE TABLE `wms_customer_transaction` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `transaction_code` varchar(32) NOT NULL COMMENT '交易编号',
  `customer_id` varchar(32) NOT NULL COMMENT '用户编号',
  `transaction_type` varchar(2) NOT NULL COMMENT '交易类型  1：结款  2：应付 ',
  `transaction_amount` decimal(18,2) NOT NULL COMMENT '交易金额',
  `previous_balance` decimal(18,2) NOT NULL COMMENT '上期余额',
  `current_balance` decimal(18,2) NOT NULL COMMENT '当前余额',
  `shipment_order_id` bigint DEFAULT NULL COMMENT '出库单号',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标志',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='客户账户流水';

/*Data for the table `wms_customer_transaction` */

insert  into `wms_customer_transaction`(`id`,`transaction_code`,`customer_id`,`transaction_type`,`transaction_amount`,`previous_balance`,`current_balance`,`shipment_order_id`,`remark`,`del_flag`,`create_time`,`update_time`) values 
(1,'TS-2025-12-03-202047','1','33',15.00,0.00,15.00,1,NULL,0,'2025-12-03 20:20:48','2025-12-03 20:20:47'),
(2,'TS-2025-12-11-153322','1','33',123.00,15.00,138.00,11,NULL,0,'2025-12-11 15:33:22','2025-12-11 15:33:22'),
(3,'TS-2025-12-11-154023','2','22',76.00,0.00,76.00,0,NULL,0,'2025-12-11 15:40:30','2025-12-11 15:40:29'),
(4,'TS-2025-12-11-154031','2','11',46.00,76.00,30.00,0,NULL,0,'2025-12-11 15:40:37','2025-12-11 15:40:36');

/*Table structure for table `wms_delivery` */

DROP TABLE IF EXISTS `wms_delivery`;

CREATE TABLE `wms_delivery` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `shipment_order_id` bigint DEFAULT NULL COMMENT '出库单主表Id',
  `carrier_id` bigint DEFAULT NULL COMMENT '承运商Id',
  `delivery_date` datetime(3) DEFAULT NULL COMMENT '发货日期',
  `tracking_no` varchar(50) DEFAULT NULL COMMENT '快递单号',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='发货记录';

/*Data for the table `wms_delivery` */

/*Table structure for table `wms_inventory` */

DROP TABLE IF EXISTS `wms_inventory`;

CREATE TABLE `wms_inventory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `item_id` bigint NOT NULL COMMENT '物料ID',
  `rack_id` bigint DEFAULT NULL COMMENT '货架id',
  `quantity` decimal(20,2) DEFAULT NULL COMMENT '库存',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  `warehouse_id` bigint DEFAULT NULL COMMENT '所属仓库',
  `area_id` bigint DEFAULT NULL COMMENT '所属库区',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存';

/*Data for the table `wms_inventory` */

/*Table structure for table `wms_inventory_check` */

DROP TABLE IF EXISTS `wms_inventory_check`;

CREATE TABLE `wms_inventory_check` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inventory_check_no` varchar(22) DEFAULT NULL COMMENT '库存盘点单号，系统自动生成',
  `inventory_check_type` int DEFAULT NULL COMMENT '库存盘点类型',
  `inventory_check_status` tinyint DEFAULT '11' COMMENT '库存盘点单状态11：盘点中 22：已完成',
  `inventory_check_total` decimal(20,2) DEFAULT NULL COMMENT '盈亏数',
  `check_status` tinyint DEFAULT NULL COMMENT '审核状态',
  `check_user_id` bigint DEFAULT NULL COMMENT '审核人',
  `check_time` datetime(3) DEFAULT NULL COMMENT '审核时间',
  `warehouse_id` bigint DEFAULT NULL COMMENT '所属仓库',
  `area_id` bigint DEFAULT NULL COMMENT '所属库区',
  `rack_id` bigint DEFAULT NULL COMMENT '货架',
  `attachment` varchar(255) DEFAULT NULL COMMENT '附件文件',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存盘点单据';

/*Data for the table `wms_inventory_check` */

insert  into `wms_inventory_check`(`id`,`inventory_check_no`,`inventory_check_type`,`inventory_check_status`,`inventory_check_total`,`check_status`,`check_user_id`,`check_time`,`warehouse_id`,`area_id`,`rack_id`,`attachment`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'IV-2025-12-03-200331',NULL,22,0.00,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,1,'2025-12-03 20:03:38.064',NULL,NULL);

/*Table structure for table `wms_inventory_check_detail` */

DROP TABLE IF EXISTS `wms_inventory_check_detail`;

CREATE TABLE `wms_inventory_check_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inventory_check_id` bigint DEFAULT NULL COMMENT '库存盘点单',
  `item_id` bigint NOT NULL COMMENT '物料',
  `quantity` decimal(20,2) DEFAULT NULL COMMENT '库存数量',
  `check_quantity` decimal(20,2) DEFAULT NULL COMMENT '盘点数量',
  `warehouse_id` bigint DEFAULT NULL COMMENT '所属仓库',
  `area_id` bigint DEFAULT NULL COMMENT '所属库区',
  `rack_id` bigint DEFAULT NULL COMMENT '货架',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存盘点单据详情';

/*Data for the table `wms_inventory_check_detail` */

insert  into `wms_inventory_check_detail`(`id`,`inventory_check_id`,`item_id`,`quantity`,`check_quantity`,`warehouse_id`,`area_id`,`rack_id`,`del_flag`,`remark`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,1,2,0.00,0.00,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL);

/*Table structure for table `wms_inventory_history` */

DROP TABLE IF EXISTS `wms_inventory_history`;

CREATE TABLE `wms_inventory_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `form_id` bigint DEFAULT NULL COMMENT '操作id（出库、入库、库存移动表单id）',
  `form_type` int DEFAULT NULL COMMENT '操作类型',
  `item_id` bigint DEFAULT NULL COMMENT '物料ID',
  `rack_id` bigint DEFAULT NULL COMMENT '货架id',
  `quantity` decimal(20,2) DEFAULT NULL COMMENT '库存变化',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  `warehouse_id` bigint DEFAULT NULL COMMENT '所属仓库',
  `area_id` bigint DEFAULT NULL COMMENT '所属库区',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存记录';

/*Data for the table `wms_inventory_history` */

/*Table structure for table `wms_inventory_movement` */

DROP TABLE IF EXISTS `wms_inventory_movement`;

CREATE TABLE `wms_inventory_movement` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inventory_movement_no` varchar(30) DEFAULT NULL COMMENT '编号',
  `source_rack_id` bigint DEFAULT NULL COMMENT '原货架Id',
  `target_rack_id` bigint DEFAULT NULL COMMENT '目标货架',
  `status` tinyint DEFAULT NULL COMMENT '状态',
  `check_status` tinyint DEFAULT NULL COMMENT '审核状态',
  `check_user_id` bigint DEFAULT NULL COMMENT '审核人',
  `check_time` datetime(3) DEFAULT NULL COMMENT '审核时间',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存移动';

/*Data for the table `wms_inventory_movement` */

insert  into `wms_inventory_movement`(`id`,`inventory_movement_no`,`source_rack_id`,`target_rack_id`,`status`,`check_status`,`check_user_id`,`check_time`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'M-2025-12-10-145836',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:58:42.104',NULL,NULL),
(2,'M-2025-12-10-145846',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:58:47.556',NULL,NULL),
(3,'M-2025-12-10-145849',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:58:50.738',NULL,NULL),
(4,'M-2025-12-10-145852',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:58:53.336',NULL,NULL),
(5,'M-2025-12-10-145855',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:58:56.211',NULL,NULL),
(6,'M-2025-12-10-145908',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:59:10.876',NULL,NULL),
(7,'M-2025-12-10-145920',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:59:21.858',NULL,NULL),
(8,'M-2025-12-10-145927',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:59:28.469',NULL,NULL),
(9,'M-2025-12-10-145930',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:59:31.798',NULL,NULL),
(10,'M-2025-12-10-145933',NULL,NULL,21,NULL,NULL,NULL,NULL,0,1,'2025-12-10 14:59:34.448',NULL,NULL),
(11,'M-2025-12-11-153402',NULL,NULL,21,NULL,NULL,NULL,NULL,1,1,'2025-12-11 15:34:37.000',1,'2025-12-11 15:34:45.877');

/*Table structure for table `wms_inventory_movement_detail` */

DROP TABLE IF EXISTS `wms_inventory_movement_detail`;

CREATE TABLE `wms_inventory_movement_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inventory_movement_id` bigint DEFAULT NULL COMMENT '库存移动Id',
  `item_id` bigint DEFAULT NULL COMMENT '物料',
  `plan_quantity` decimal(20,2) DEFAULT NULL COMMENT '计划数量',
  `real_quantity` decimal(20,2) DEFAULT NULL COMMENT '实际数量',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  `source_rack_id` bigint DEFAULT NULL COMMENT '源货架',
  `source_warehouse_id` bigint DEFAULT NULL COMMENT '源仓库',
  `source_area_id` bigint DEFAULT NULL COMMENT '源库区',
  `move_status` tinyint DEFAULT NULL COMMENT '移库状态',
  `target_rack_id` bigint DEFAULT NULL COMMENT '目标货架',
  `target_warehouse_id` bigint DEFAULT NULL COMMENT '目标仓库',
  `target_area_id` bigint DEFAULT NULL COMMENT '目标库区',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存移动详情';

/*Data for the table `wms_inventory_movement_detail` */

insert  into `wms_inventory_movement_detail`(`id`,`inventory_movement_id`,`item_id`,`plan_quantity`,`real_quantity`,`del_flag`,`remark`,`create_by`,`create_time`,`update_by`,`update_time`,`source_rack_id`,`source_warehouse_id`,`source_area_id`,`move_status`,`target_rack_id`,`target_warehouse_id`,`target_area_id`) values 
(3,11,11,1.00,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,2,11,21,NULL,2,3),
(4,11,3,1.00,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,2,3,21,NULL,2,11);

/*Table structure for table `wms_inventory_settlement` */

DROP TABLE IF EXISTS `wms_inventory_settlement`;

CREATE TABLE `wms_inventory_settlement` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inventory_settlement_no` varchar(22) DEFAULT NULL COMMENT '库存结算单号',
  `inventory_settlement_status` tinyint DEFAULT '11' COMMENT '库存结算单状态11：结算中 22：已完成',
  `inventory_settlement_start_time` datetime DEFAULT NULL COMMENT '库存结算周期开始时间',
  `inventory_settlement_end_time` datetime DEFAULT NULL COMMENT '库存结算周期结束时间',
  `settlement_type` int NOT NULL COMMENT '结算类型,1:月结，2:年结',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存结算单';

/*Data for the table `wms_inventory_settlement` */

/*Table structure for table `wms_inventory_settlement_detail` */

DROP TABLE IF EXISTS `wms_inventory_settlement_detail`;

CREATE TABLE `wms_inventory_settlement_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `settlement_id` bigint NOT NULL COMMENT '结算单id',
  `settlement_type` int DEFAULT NULL COMMENT '结算类型,1:月结，2:年结',
  `item_id` bigint NOT NULL COMMENT '物料id',
  `item_no` varchar(20) NOT NULL COMMENT '编号',
  `item_name` varchar(60) NOT NULL COMMENT '名称',
  `warehouse_id` bigint DEFAULT NULL COMMENT '仓库id',
  `warehouse_no` varchar(20) DEFAULT NULL COMMENT '仓库编号',
  `warehouse_name` varchar(50) DEFAULT NULL COMMENT '仓库名称',
  `area_id` bigint DEFAULT NULL COMMENT '库区id',
  `area_no` varchar(20) DEFAULT NULL COMMENT '库区编号',
  `area_name` varchar(60) DEFAULT NULL COMMENT '库区名称',
  `previous_balance` decimal(20,2) DEFAULT NULL COMMENT '上期结存',
  `current_enter` decimal(20,2) DEFAULT NULL COMMENT '本期入库',
  `current_out` decimal(20,2) DEFAULT NULL COMMENT '本期出库',
  `current_check` decimal(20,2) DEFAULT NULL COMMENT '本期盘点',
  `current_balance` decimal(20,2) DEFAULT NULL COMMENT '本期结存',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='库存结算明细';

/*Data for the table `wms_inventory_settlement_detail` */

/*Table structure for table `wms_item` */

DROP TABLE IF EXISTS `wms_item`;

CREATE TABLE `wms_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `item_no` varchar(20) NOT NULL COMMENT '编号',
  `item_name` varchar(60) NOT NULL COMMENT '名称',
  `specification` varchar(255) DEFAULT NULL COMMENT '规格',
  `item_type` varchar(20) DEFAULT NULL COMMENT '分类',
  `unit` varchar(20) DEFAULT NULL COMMENT '单位类别',
  `unit_price` decimal(10,2) DEFAULT NULL COMMENT '单价',
  `rack_id` bigint DEFAULT NULL COMMENT '所属货架',
  `area_id` bigint DEFAULT NULL COMMENT '所属库区',
  `warehouse_id` bigint DEFAULT NULL COMMENT '所属仓库',
  `quantity` decimal(20,2) DEFAULT NULL COMMENT '安全库存',
  `production_date` datetime(3) DEFAULT NULL COMMENT '生产日期',
  `expiry_date` datetime(3) DEFAULT NULL COMMENT '有效期',
  `batch` varchar(255) DEFAULT NULL COMMENT '批次',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料';

/*Data for the table `wms_item` */

insert  into `wms_item`(`id`,`item_no`,`item_name`,`specification`,`item_type`,`unit`,`unit_price`,`rack_id`,`area_id`,`warehouse_id`,`quantity`,`production_date`,`expiry_date`,`batch`,`del_flag`,`remark`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'1','救心丸',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,1,'2025-12-03 20:03:19.226',NULL,NULL),
(2,'1','救心丸',NULL,NULL,'B',NULL,NULL,7,2,5.00,NULL,'2025-12-10 15:45:14.000',NULL,0,NULL,1,'2025-12-03 20:03:19.000',1,'2025-12-10 15:46:17.638'),
(3,'2','布洛芬',NULL,NULL,'B',NULL,NULL,11,2,5.00,NULL,'2025-12-10 15:45:09.000',NULL,0,NULL,1,'2025-12-10 14:48:55.000',1,'2025-12-10 15:46:14.180'),
(4,'3','999',NULL,NULL,'B',NULL,NULL,9,2,5.00,NULL,'2025-12-10 15:45:05.000',NULL,0,NULL,1,'2025-12-10 14:49:50.000',1,'2025-12-10 15:46:11.455'),
(5,'5','耳环',NULL,NULL,'A',NULL,NULL,27,3,5.00,NULL,'2025-12-10 15:45:00.000',NULL,1,NULL,1,'2025-12-10 14:50:56.000',1,'2025-12-10 15:46:06.875'),
(6,'6','秋裤',NULL,NULL,'A',NULL,NULL,23,3,5.00,NULL,'2025-12-10 15:44:53.000',NULL,1,NULL,1,'2025-12-10 14:51:22.000',1,'2025-12-10 15:46:02.882'),
(7,'7','足力健',NULL,NULL,'A',NULL,NULL,24,3,5.00,NULL,'2025-12-10 15:44:46.000',NULL,1,NULL,1,'2025-12-10 14:51:56.000',1,'2025-12-10 15:45:58.942'),
(8,'8','遮阳帽',NULL,NULL,'A',NULL,NULL,25,3,5.00,NULL,'2025-12-10 15:44:39.000',NULL,1,NULL,1,'2025-12-10 14:52:35.000',1,'2025-12-10 15:45:52.875'),
(9,'9','短裤',NULL,NULL,'A',NULL,NULL,26,3,5.00,NULL,'2025-12-10 15:44:32.000',NULL,1,NULL,1,'2025-12-10 14:52:54.000',1,'2025-12-10 15:45:47.616'),
(10,'10','普通的上衣',NULL,NULL,'A',NULL,NULL,22,3,5.00,NULL,'2025-12-10 15:44:25.000',NULL,1,NULL,1,'2025-12-10 14:53:25.000',1,'2025-12-10 16:47:54.680'),
(11,'4','仁和可立克',NULL,NULL,'A',NULL,NULL,9,2,5.00,NULL,'2025-12-12 00:00:00.000',NULL,0,NULL,1,'2025-12-11 11:39:23.000',1,'2025-12-11 11:41:28.097'),
(12,'5','开塞露',NULL,NULL,'A',NULL,NULL,10,2,5.00,NULL,'2025-12-12 00:00:00.000',NULL,0,NULL,1,'2025-12-11 11:42:10.000',1,'2025-12-11 11:42:25.012'),
(13,'6','阿莫西林',NULL,NULL,'D',NULL,NULL,11,2,9.00,NULL,'2025-12-19 00:00:00.000',NULL,1,NULL,1,'2025-12-11 15:38:30.000',1,'2025-12-11 15:38:47.255');

/*Table structure for table `wms_item_type` */

DROP TABLE IF EXISTS `wms_item_type`;

CREATE TABLE `wms_item_type` (
  `item_type_id` bigint NOT NULL AUTO_INCREMENT COMMENT '物料类型id',
  `parent_id` bigint DEFAULT '0' COMMENT '父物料类型id',
  `ancestors` varchar(50) DEFAULT '' COMMENT '祖级列表',
  `type_name` varchar(30) DEFAULT '' COMMENT '物料类型名称',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `status` char(1) DEFAULT '0' COMMENT '物料类型状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` bigint DEFAULT NULL COMMENT '创建者',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新者',
  `update_time` datetime(3) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`item_type_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='物料类型表';

/*Data for the table `wms_item_type` */

insert  into `wms_item_type`(`item_type_id`,`parent_id`,`ancestors`,`type_name`,`order_num`,`status`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,0,'','安神',0,'0','0',1,'2025-12-03 20:02:56.551',NULL,NULL);

/*Table structure for table `wms_rack` */

DROP TABLE IF EXISTS `wms_rack`;

CREATE TABLE `wms_rack` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rack_no` varchar(20) NOT NULL COMMENT '编号',
  `rack_name` varchar(60) DEFAULT NULL COMMENT '名称',
  `area_id` bigint NOT NULL COMMENT '所属库区',
  `warehouse_id` bigint NOT NULL COMMENT '所属仓库',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='货架';

/*Data for the table `wms_rack` */

/*Table structure for table `wms_receipt_order` */

DROP TABLE IF EXISTS `wms_receipt_order`;

CREATE TABLE `wms_receipt_order` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `receipt_order_no` varchar(32) DEFAULT NULL COMMENT '入库单号',
  `receipt_order_type` int DEFAULT NULL COMMENT '入库类型',
  `supplier_id` bigint DEFAULT NULL COMMENT '供应商',
  `order_no` varchar(32) DEFAULT NULL COMMENT '订单号',
  `payable_amount` decimal(10,2) DEFAULT NULL COMMENT '订单金额',
  `receipt_order_status` tinyint DEFAULT NULL COMMENT '入库状态',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  `wave_no` varchar(32) DEFAULT NULL COMMENT '波次号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='入库单';

/*Data for the table `wms_receipt_order` */

insert  into `wms_receipt_order`(`id`,`receipt_order_no`,`receipt_order_type`,`supplier_id`,`order_no`,`payable_amount`,`receipt_order_status`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`,`wave_no`) values 
(1,'R-2025-12-03-201211',1,1,NULL,NULL,0,NULL,0,1,'2025-12-03 20:12:38.487',1,'2025-12-10 15:35:19.849','WV1765352119839'),
(2,'R-2025-12-03-201853',1,3,NULL,0.00,0,NULL,0,1,'2025-12-03 20:19:14.000',1,'2025-12-10 15:35:19.844','WV1765352119839'),
(3,'R-2025-12-10-145418',2,3,'',20.00,0,'',0,1,'2025-12-10 14:55:37.000',1,'2025-12-10 15:35:16.708','WV1765352116698'),
(4,'R-2025-12-10-145559',2,4,NULL,100.00,0,NULL,0,1,'2025-12-10 14:56:07.993',1,'2025-12-10 15:35:16.703','WV1765352116698'),
(5,'R-2025-12-10-145611',3,5,NULL,1.00,0,NULL,0,1,'2025-12-10 14:56:18.691',1,'2025-12-10 15:35:11.597','WV1765352111586'),
(6,'R-2025-12-10-145621',3,6,NULL,0.00,0,NULL,0,1,'2025-12-10 14:56:28.571',1,'2025-12-10 15:35:11.592','WV1765352111586'),
(7,'R-2025-12-10-145633',1,1,NULL,1.00,0,NULL,0,1,'2025-12-10 14:56:39.579',1,'2025-12-10 15:35:06.606','WV1765352106595'),
(8,'R-2025-12-10-145643',2,3,NULL,NULL,0,NULL,0,1,'2025-12-10 14:56:47.286',1,'2025-12-10 15:35:06.600','WV1765352106595'),
(9,'R-2025-12-10-145649',3,4,NULL,NULL,0,NULL,0,1,'2025-12-10 14:56:52.465',1,'2025-12-10 15:35:02.137','WV1765352102134'),
(10,'R-2025-12-10-145721',1,3,NULL,NULL,0,NULL,0,1,'2025-12-10 14:57:24.560',1,'2025-12-10 15:35:02.136','WV1765352102134'),
(11,'R-2025-12-11-153109',1,1,'3123131313',155.00,0,NULL,1,1,'2025-12-11 15:31:29.000',1,'2025-12-11 15:31:42.276',NULL),
(12,'R-2025-12-11-153210',1,1,NULL,11.00,0,NULL,1,1,'2025-12-11 15:32:34.008',NULL,NULL,NULL);

/*Table structure for table `wms_receipt_order_detail` */

DROP TABLE IF EXISTS `wms_receipt_order_detail`;

CREATE TABLE `wms_receipt_order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `receipt_order_id` bigint DEFAULT NULL COMMENT '入库单号',
  `item_id` bigint DEFAULT NULL COMMENT '物料',
  `plan_quantity` decimal(20,2) DEFAULT NULL COMMENT '计划数量',
  `real_quantity` decimal(20,2) DEFAULT NULL COMMENT '实际数量',
  `rack_id` bigint DEFAULT NULL COMMENT '所属货架',
  `money` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  `warehouse_id` bigint DEFAULT NULL COMMENT '所属仓库',
  `area_id` bigint DEFAULT NULL COMMENT '所属库区',
  `receipt_order_status` tinyint DEFAULT NULL COMMENT '入库状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='入库单详情';

/*Data for the table `wms_receipt_order_detail` */

insert  into `wms_receipt_order_detail`(`id`,`receipt_order_id`,`item_id`,`plan_quantity`,`real_quantity`,`rack_id`,`money`,`del_flag`,`remark`,`create_by`,`create_time`,`update_by`,`update_time`,`warehouse_id`,`area_id`,`receipt_order_status`) values 
(1,1,2,1.00,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),
(3,2,2,1.00,NULL,NULL,0.00,0,NULL,NULL,NULL,NULL,NULL,2,3,0),
(6,3,6,10.00,NULL,NULL,10.00,0,NULL,NULL,NULL,NULL,NULL,2,9,0),
(7,3,8,10.00,NULL,NULL,10.00,0,NULL,NULL,NULL,NULL,NULL,1,2,0),
(10,11,11,1.00,NULL,NULL,0.00,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),
(11,11,4,1.00,NULL,NULL,0.00,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),
(12,12,4,1.00,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0),
(13,12,3,1.00,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0);

/*Table structure for table `wms_shipment_order` */

DROP TABLE IF EXISTS `wms_shipment_order`;

CREATE TABLE `wms_shipment_order` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `shipment_order_no` varchar(22) DEFAULT NULL COMMENT '出库单号，系统自动生成',
  `shipment_order_type` int DEFAULT NULL COMMENT '出库类型',
  `order_no` varchar(50) DEFAULT NULL COMMENT '出库订单',
  `customer_id` bigint DEFAULT NULL COMMENT '客户',
  `receivable_amount` decimal(10,2) DEFAULT NULL COMMENT '订单金额',
  `shipment_order_status` tinyint DEFAULT NULL COMMENT '出库单状态',
  `check_status` tinyint DEFAULT NULL COMMENT '审核状态',
  `check_user_id` bigint DEFAULT NULL COMMENT '审核人',
  `check_time` datetime(3) DEFAULT NULL COMMENT '审核时间',
  `wave_no` varchar(32) DEFAULT NULL COMMENT '波次号',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='出库单';

/*Data for the table `wms_shipment_order` */

insert  into `wms_shipment_order`(`id`,`shipment_order_no`,`shipment_order_type`,`order_no`,`customer_id`,`receivable_amount`,`shipment_order_status`,`check_status`,`check_user_id`,`check_time`,`wave_no`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'E-2025-12-03-201941',11,NULL,1,15.00,11,NULL,NULL,NULL,'WV1765352163922',NULL,0,1,'2025-12-03 20:20:47.657',1,'2025-12-10 15:36:03.938'),
(2,'E-2025-12-10-145736',11,NULL,1,NULL,11,NULL,NULL,NULL,'WV1765352163922',NULL,0,1,'2025-12-10 14:57:39.938',1,'2025-12-10 15:36:03.932'),
(3,'E-2025-12-10-145743',11,NULL,2,NULL,11,NULL,NULL,NULL,'WV1765352160341',NULL,0,1,'2025-12-10 14:57:49.145',1,'2025-12-10 15:36:00.352'),
(4,'E-2025-12-10-145752',11,NULL,2,NULL,11,NULL,NULL,NULL,'WV1765352160341',NULL,0,1,'2025-12-10 14:57:55.942',1,'2025-12-10 15:36:00.346'),
(5,'E-2025-12-10-145758',11,NULL,2,NULL,11,NULL,NULL,NULL,'WV1765352155643',NULL,0,1,'2025-12-10 14:58:01.654',1,'2025-12-10 15:35:55.658'),
(6,'E-2025-12-10-145804',12,NULL,3,NULL,11,NULL,NULL,NULL,'WV1765352155643',NULL,0,1,'2025-12-10 14:58:08.576',1,'2025-12-10 15:35:55.650'),
(7,'E-2025-12-10-145811',11,NULL,4,NULL,11,NULL,NULL,NULL,'WV1765352151468',NULL,0,1,'2025-12-10 14:58:14.024',1,'2025-12-10 15:35:51.478'),
(8,'E-2025-12-10-145817',12,NULL,5,NULL,11,NULL,NULL,NULL,'WV1765352151468',NULL,0,1,'2025-12-10 14:58:20.292',1,'2025-12-10 15:35:51.473'),
(9,'E-2025-12-10-145823',12,NULL,1,NULL,11,NULL,NULL,NULL,'WV1765352146797',NULL,0,1,'2025-12-10 14:58:26.191',1,'2025-12-10 15:35:46.808'),
(10,'E-2025-12-10-145829',11,NULL,4,NULL,11,NULL,NULL,NULL,'WV1765352146797',NULL,0,1,'2025-12-10 14:58:32.154',1,'2025-12-10 15:35:46.803'),
(11,'E-2025-12-11-153302',11,'1323134',1,123.00,11,NULL,NULL,NULL,NULL,NULL,1,1,'2025-12-11 15:33:22.000',1,'2025-12-11 15:33:30.468');

/*Table structure for table `wms_shipment_order_detail` */

DROP TABLE IF EXISTS `wms_shipment_order_detail`;

CREATE TABLE `wms_shipment_order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `shipment_order_id` bigint DEFAULT NULL COMMENT '出库单',
  `item_id` bigint DEFAULT NULL COMMENT '物料',
  `plan_quantity` decimal(20,2) DEFAULT NULL COMMENT '计划数量',
  `real_quantity` decimal(20,2) DEFAULT NULL COMMENT '实际数量',
  `rack_id` bigint DEFAULT NULL COMMENT '货架',
  `money` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  `warehouse_id` bigint DEFAULT NULL COMMENT '所属仓库',
  `area_id` bigint DEFAULT NULL COMMENT '所属库区',
  `shipment_order_status` tinyint DEFAULT NULL COMMENT '出库状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='出库单详情';

/*Data for the table `wms_shipment_order_detail` */

insert  into `wms_shipment_order_detail`(`id`,`shipment_order_id`,`item_id`,`plan_quantity`,`real_quantity`,`rack_id`,`money`,`del_flag`,`remark`,`create_by`,`create_time`,`update_by`,`update_time`,`warehouse_id`,`area_id`,`shipment_order_status`) values 
(1,1,2,3.00,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,2,3,11),
(4,11,11,1.00,NULL,NULL,0.00,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,11),
(5,11,4,1.00,NULL,NULL,0.00,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,11);

/*Table structure for table `wms_supplier` */

DROP TABLE IF EXISTS `wms_supplier`;

CREATE TABLE `wms_supplier` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `supplier_no` varchar(20) NOT NULL COMMENT '编号',
  `supplier_name` varchar(60) NOT NULL COMMENT '名称',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '开户行',
  `bank_account` varchar(40) DEFAULT NULL COMMENT '银行账户',
  `payable_amount` decimal(10,2) DEFAULT '0.00' COMMENT '应付款',
  `address` varchar(80) DEFAULT NULL COMMENT '地址',
  `mobile_no` varchar(13) DEFAULT NULL COMMENT '手机号',
  `tel_no` varchar(13) DEFAULT NULL COMMENT '座机号',
  `contact` varchar(30) DEFAULT NULL COMMENT '联系人',
  `level` varchar(10) DEFAULT NULL COMMENT '级别',
  `email` varchar(50) DEFAULT NULL COMMENT 'Email',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='供应商';

/*Data for the table `wms_supplier` */

insert  into `wms_supplier`(`id`,`supplier_no`,`supplier_name`,`bank_name`,`bank_account`,`payable_amount`,`address`,`mobile_no`,`tel_no`,`contact`,`level`,`email`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'1','小王','123','234',347.00,'12','23','1234','2345','第一级','23456','0',0,1,'2025-12-03 18:06:26.065',1,'2025-12-11 15:40:14.075'),
(2,'2','小白',NULL,NULL,0.00,NULL,NULL,NULL,'1324','第二级',NULL,'0',0,1,'2025-12-10 14:27:02.000',1,'2025-12-10 14:27:28.767'),
(3,'3','小红',NULL,NULL,20.00,NULL,NULL,NULL,'8023','第二级',NULL,'0',0,1,'2025-12-10 14:27:53.256',1,'2025-12-10 14:55:37.448'),
(4,'4','小绿',NULL,NULL,100.00,NULL,NULL,NULL,'4525','第三级',NULL,'0',0,1,'2025-12-10 14:28:15.000',1,'2025-12-10 14:56:07.998'),
(5,'5','小蓝',NULL,NULL,1.00,NULL,NULL,NULL,'7854','第三级',NULL,'0',0,1,'2025-12-10 14:28:42.790',1,'2025-12-10 14:56:18.702'),
(6,'6','小紫',NULL,NULL,0.00,NULL,NULL,NULL,'7353','第三级',NULL,'0',0,1,'2025-12-10 14:29:02.302',1,'2025-12-10 14:56:28.576');

/*Table structure for table `wms_supplier_transaction` */

DROP TABLE IF EXISTS `wms_supplier_transaction`;

CREATE TABLE `wms_supplier_transaction` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `transaction_code` varchar(32) NOT NULL COMMENT '交易编号',
  `supplier_id` varchar(32) NOT NULL COMMENT '供应商编号',
  `transaction_type` varchar(2) NOT NULL COMMENT '交易类型  1：结款  2：应付 ',
  `transaction_amount` decimal(18,2) NOT NULL COMMENT '交易金额',
  `previous_balance` decimal(18,2) NOT NULL COMMENT '上期余额',
  `current_balance` decimal(18,2) NOT NULL COMMENT '当前余额',
  `receipt_order_id` bigint DEFAULT NULL COMMENT '入库单号',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标志',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='供应商账户流水';

/*Data for the table `wms_supplier_transaction` */

insert  into `wms_supplier_transaction`(`id`,`transaction_code`,`supplier_id`,`transaction_type`,`transaction_amount`,`previous_balance`,`current_balance`,`receipt_order_id`,`remark`,`del_flag`,`create_time`,`update_time`) values 
(1,'TS-2025-12-10-144111','3','33',0.00,0.00,0.00,2,NULL,0,'2025-12-10 14:41:12','2025-12-10 14:41:11'),
(2,'TS-2025-12-10-145537','3','33',20.00,0.00,20.00,3,NULL,0,'2025-12-10 14:55:37','2025-12-10 14:55:37'),
(3,'TS-2025-12-10-145607','4','33',100.00,0.00,100.00,4,NULL,0,'2025-12-10 14:56:08','2025-12-10 14:56:08'),
(4,'TS-2025-12-10-145618','5','33',1.00,0.00,1.00,5,NULL,0,'2025-12-10 14:56:19','2025-12-10 14:56:18'),
(5,'TS-2025-12-10-145628','6','33',0.00,0.00,0.00,6,NULL,0,'2025-12-10 14:56:29','2025-12-10 14:56:28'),
(6,'TS-2025-12-10-145639','1','33',1.00,0.00,1.00,7,NULL,0,'2025-12-10 14:56:40','2025-12-10 14:56:39'),
(7,'TS-2025-12-11-153129','1','33',155.00,1.00,156.00,11,NULL,0,'2025-12-11 15:31:30','2025-12-11 15:31:29'),
(8,'TS-2025-12-11-153234','1','33',11.00,156.00,167.00,12,NULL,0,'2025-12-11 15:32:34','2025-12-11 15:32:34'),
(9,'TS-2025-12-11-154004','1','22',180.00,167.00,347.00,0,NULL,0,'2025-12-11 15:40:14','2025-12-11 15:40:14');

/*Table structure for table `wms_warehouse` */

DROP TABLE IF EXISTS `wms_warehouse`;

CREATE TABLE `wms_warehouse` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `warehouse_no` varchar(20) NOT NULL COMMENT '编号',
  `warehouse_name` varchar(50) NOT NULL COMMENT '名称',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='仓库';

/*Data for the table `wms_warehouse` */

insert  into `wms_warehouse`(`id`,`warehouse_no`,`warehouse_name`,`del_flag`,`remark`,`create_by`,`create_time`,`update_by`,`update_time`) values 
(1,'1','食物',0,NULL,1,'2025-12-03 16:51:51.862',NULL,NULL),
(2,'2','药品',0,NULL,1,'2025-12-03 20:18:24.587',NULL,NULL),
(3,'3','衣物',0,NULL,1,'2025-12-10 14:43:27.943',NULL,NULL),
(4,'4','生活用品',0,NULL,1,'2025-12-10 14:43:46.989',NULL,NULL);

/*Table structure for table `wms_wave` */

DROP TABLE IF EXISTS `wms_wave`;

CREATE TABLE `wms_wave` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `wave_no` varchar(32) NOT NULL COMMENT '波次号',
  `status` varchar(255) DEFAULT NULL COMMENT '状态',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint NOT NULL DEFAULT '0' COMMENT '删除标识',
  `create_by` bigint DEFAULT NULL COMMENT '创建人',
  `create_time` datetime(3) DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人',
  `update_time` datetime(3) DEFAULT NULL COMMENT '修改时间',
  `type` int DEFAULT '2' COMMENT '1：入库单  2：出库单',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='波次';

/*Data for the table `wms_wave` */

insert  into `wms_wave`(`id`,`wave_no`,`status`,`remark`,`del_flag`,`create_by`,`create_time`,`update_by`,`update_time`,`type`) values 
(1,'WV1765351774137','1',NULL,1,1,'2025-12-10 15:29:34.142',NULL,NULL,1),
(2,'WV1765352034406','1',NULL,1,1,'2025-12-10 15:33:54.406',NULL,NULL,1),
(3,'WV1765352038834','1',NULL,1,1,'2025-12-10 15:33:58.834',NULL,NULL,1),
(4,'WV1765352043344','1',NULL,1,1,'2025-12-10 15:34:03.344',NULL,NULL,1),
(6,'WV1765352055366','1',NULL,1,1,'2025-12-10 15:34:15.366',NULL,NULL,1),
(12,'WV1765352072806','1',NULL,1,1,'2025-12-10 15:34:32.806',NULL,NULL,1),
(15,'WV1765352102134','1',NULL,0,1,'2025-12-10 15:35:02.134',NULL,NULL,1),
(16,'WV1765352106595','1',NULL,0,1,'2025-12-10 15:35:06.595',NULL,NULL,1),
(17,'WV1765352111586','1',NULL,0,1,'2025-12-10 15:35:11.587',NULL,NULL,1),
(18,'WV1765352116698','1',NULL,0,1,'2025-12-10 15:35:16.698',NULL,NULL,1),
(19,'WV1765352119839','1',NULL,0,1,'2025-12-10 15:35:19.839',NULL,NULL,1),
(20,'WV1765352146797','1',NULL,0,1,'2025-12-10 15:35:46.797',NULL,NULL,2),
(21,'WV1765352151468','1',NULL,0,1,'2025-12-10 15:35:51.470',NULL,NULL,2),
(22,'WV1765352155643','1',NULL,0,1,'2025-12-10 15:35:55.643',NULL,NULL,2),
(23,'WV1765352160341','1',NULL,0,1,'2025-12-10 15:36:00.341',NULL,NULL,2),
(24,'WV1765352163922','1',NULL,0,1,'2025-12-10 15:36:03.922',NULL,NULL,2);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
