/*
Navicat MySQL Data Transfer

Source Server         : test
Source Server Version : 80028
Source Host           : localhost:3306
Source Database       : ry-vue

Target Server Type    : MYSQL
Target Server Version : 80028
File Encoding         : 65001

Date: 2026-03-20 09:38:58
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for customer
-- ----------------------------
DROP TABLE IF EXISTS `customer`;
CREATE TABLE `customer` (
  `customer_id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '客户唯一ID（主键）',
  `customer_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '客户手机号（唯一）',
  `gender` tinyint DEFAULT NULL COMMENT '性别：1-男，2-女，0-未知',
  `id_card` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '身份证号',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '客户常住地址',
  `intention_car_model` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '意向车型（关联car_model表的车型名称）',
  `customer_source` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '客户来源：自然进店/抖音/老客户介绍/电话营销',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`customer_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='客户基础信息表';

-- ----------------------------
-- Records of customer
-- ----------------------------
INSERT INTO `customer` VALUES ('1', '张三123', '13800138000', '1', '110101199001011234', '北京市朝阳区建国路88号', '丰田凯美瑞 2025款 2.0G 豪华版', '自然进店', '2026-03-16 15:42:39', '2026-03-16 19:12:56');
INSERT INTO `customer` VALUES ('2', '李四', '13900139000', '1', '310101198802025678', '上海市浦东新区张江路100号', '本田CR-V 2025款 240TURBO 两驱智领版', '抖音', '2026-03-16 15:42:39', '2026-03-16 15:42:39');
INSERT INTO `customer` VALUES ('3', '王五', '13700137000', '2', '440101199203038901', '广州市天河区天河路385号', '比亚迪宋PLUS DM-i 2025款 110KM 旗舰型', '老客户介绍', '2026-03-16 15:42:39', '2026-03-16 15:42:39');
INSERT INTO `customer` VALUES ('4', '赵六', '13600136000', '1', '210101199504042345', '沈阳市和平区南京街156号', '大众迈腾 2025款 330TSI 豪华型', '电话营销', '2026-03-16 15:42:39', '2026-03-16 15:42:39');
INSERT INTO `customer` VALUES ('6', '绘梨衣', '13054845692', '2', '130488523256521457', '北京', '比亚迪', '自然进店', '2026-03-16 19:25:25', '2026-03-16 19:25:55');

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table` (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) COLLATE utf8mb4_general_ci DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表';

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES ('6', 'park_area', '停车区域表', null, null, 'ParkArea', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'area', '区域管理', 'ruoyi', '0', '/', '{}', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58', null);
INSERT INTO `gen_table` VALUES ('7', 'park_order', '停车收费订单表', null, null, 'ParkOrder', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'order', '订单管理', 'ruoyi', '0', '/', '{\"parentMenuId\":0}', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17', null);
INSERT INTO `gen_table` VALUES ('8', 'park_record', '进出记录表', null, null, 'ParkRecord', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'record', '进出记录', 'ruoyi', '0', '/', '{}', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46', null);
INSERT INTO `gen_table` VALUES ('9', 'park_space', '停车位表', null, null, 'ParkSpace', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'space', '车位管理', 'ruoyi', '0', '/', '{}', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05', null);
INSERT INTO `gen_table` VALUES ('10', 'park_vehicle', '车辆信息表', null, null, 'ParkVehicle', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'vehicle', '车辆管理', 'ruoyi', '0', '/', '{}', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10', null);
INSERT INTO `gen_table` VALUES ('11', 'customer', '客户基础信息表', null, null, 'Customer', 'crud', 'element-plus', 'com.ruoyi.sell', 'sell', 'customer', '客户基础信息', 'ruoyi', '0', '/', '{}', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30', null);
INSERT INTO `gen_table` VALUES ('12', 'park_booth', '岗亭信息表', null, null, 'ParkBooth', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'booth', '岗亭信息', 'ruoyi', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38', null);
INSERT INTO `gen_table` VALUES ('13', 'park_schedule', '员工排班表', null, null, 'ParkSchedule', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'schedule', '员工排班', 'ruoyi', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49', null);
INSERT INTO `gen_table` VALUES ('14', 'park_shift', '班次信息表', null, null, 'ParkShift', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'shift', '班次信息', 'ruoyi', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58', null);
INSERT INTO `gen_table` VALUES ('15', 'park_staff', '停车场员工表', null, null, 'ParkStaff', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'staff', '停车场员工', 'ruoyi', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09', null);
INSERT INTO `gen_table` VALUES ('16', 'park_coupon', '停车优惠券表', null, null, 'ParkCoupon', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'coupon', '停车优惠券', 'ruoyi', '0', '/', '{\"parentMenuId\":2123}', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51', null);
INSERT INTO `gen_table` VALUES ('17', 'park_roster', '黑白名单表', null, null, 'ParkRoster', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'roster', '黑白名单', 'ruoyi', '0', '/', '{\"parentMenuId\":2123}', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21', null);
INSERT INTO `gen_table` VALUES ('18', 'park_vip_package', '停车套餐规则表', null, null, 'ParkVipPackage', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'package', '停车套餐规则', 'ruoyi', '0', '/', '{\"parentMenuId\":2123}', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47', null);
INSERT INTO `gen_table` VALUES ('19', 'park_vip_vehicle', '长租/VIP车辆表', null, null, 'ParkVipVehicle', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'vehicle', '长租/VIP车辆', 'ruoyi', '0', '/', '{\"parentMenuId\":2123}', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38', null);
INSERT INTO `gen_table` VALUES ('20', 'park_customer', 'C端客户信息表', null, null, 'ParkCustomer', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'customer', 'C端客户信息', 'ruoyi', '0', '/', '{\"parentMenuId\":2073}', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34', null);
INSERT INTO `gen_table` VALUES ('21', 'park_customer_vehicle', '客户与车辆绑定关系表', null, null, 'ParkCustomerVehicle', 'crud', 'element-plus', 'com.ruoyi.parking', 'parking', 'vehicle', '客户与车辆绑定关系', 'ruoyi', '0', '/', '{\"parentMenuId\":2073}', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:59', null);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column` (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB AUTO_INCREMENT=229 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='代码生成业务表字段';

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES ('61', '6', 'area_id', '区域ID', 'bigint', 'Long', 'areaId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('62', '6', 'area_name', '区域名称(如A区, 地下车库)', 'varchar(50)', 'String', 'areaName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', '2', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('63', '6', 'capacity', '车位总数', 'int', 'Long', 'capacity', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('64', '6', 'status', '状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', 'park_area_status', '4', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('65', '6', 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '5', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('66', '6', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '6', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('67', '6', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '7', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('68', '6', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '8', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('69', '6', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '9', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('70', '6', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '10', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:33:58');
INSERT INTO `gen_table_column` VALUES ('71', '7', 'order_id', '订单ID', 'bigint', 'Long', 'orderId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('72', '7', 'order_no', '订单流水号', 'varchar(64)', 'String', 'orderNo', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('73', '7', 'record_id', '关联进出记录ID', 'bigint', 'Long', 'recordId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('74', '7', 'license_plate', '车牌号码', 'varchar(20)', 'String', 'licensePlate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('75', '7', 'payable_amount', '应付金额', 'decimal(10,2)', 'BigDecimal', 'payableAmount', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '5', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('76', '7', 'paid_amount', '实付金额', 'decimal(10,2)', 'BigDecimal', 'paidAmount', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '6', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('77', '7', 'pay_status', '支付状态（0未支付 1已支付 2已退款）', 'char(1)', 'String', 'payStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', 'park_pay_status', '7', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('78', '7', 'pay_method', '支付方式（1微信 2支付宝 3现金）', 'char(1)', 'String', 'payMethod', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', 'park_pay_method', '8', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('79', '7', 'pay_time', '支付时间', 'datetime', 'Date', 'payTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '9', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('80', '7', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '10', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('81', '7', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '11', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('82', '7', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '12', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('83', '7', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '13', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('84', '7', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '14', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 15:20:17');
INSERT INTO `gen_table_column` VALUES ('85', '8', 'record_id', '记录ID', 'bigint', 'Long', 'recordId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('86', '8', 'license_plate', '车牌号码', 'varchar(20)', 'String', 'licensePlate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('87', '8', 'entry_time', '入场时间', 'datetime', 'Date', 'entryTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', '3', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('88', '8', 'entry_image', '入场抓拍图片', 'varchar(255)', 'String', 'entryImage', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'imageUpload', '', '4', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('89', '8', 'exit_time', '出场时间', 'datetime', 'Date', 'exitTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '5', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('90', '8', 'exit_image', '出场抓拍图片', 'varchar(255)', 'String', 'exitImage', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'imageUpload', '', '6', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('91', '8', 'record_status', '状态（0场内 1已出场）', 'char(1)', 'String', 'recordStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', 'park_record_status', '7', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('92', '8', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '8', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('93', '8', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '9', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('94', '8', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '10', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('95', '8', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '11', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('96', '8', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '12', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:46');
INSERT INTO `gen_table_column` VALUES ('97', '9', 'space_id', '车位ID', 'bigint', 'Long', 'spaceId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('98', '9', 'area_id', '所属区域ID', 'bigint', 'Long', 'areaId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('99', '9', 'space_no', '车位编号(如A-001)', 'varchar(50)', 'String', 'spaceNo', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('100', '9', 'space_type', '车位类型（0普通 1新能源 2子母车位）', 'char(1)', 'String', 'spaceType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', '4', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('101', '9', 'space_status', '车位状态（0空闲 1占用 2维护）', 'char(1)', 'String', 'spaceStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', 'park_space_status', '5', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('102', '9', 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '6', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('103', '9', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '7', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('104', '9', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '8', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('105', '9', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '9', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('106', '9', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '10', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('107', '9', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '11', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:31:05');
INSERT INTO `gen_table_column` VALUES ('108', '10', 'vehicle_id', '车辆ID', 'bigint', 'Long', 'vehicleId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('109', '10', 'license_plate', '车牌号码', 'varchar(20)', 'String', 'licensePlate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('110', '10', 'owner_name', '车主姓名', 'varchar(50)', 'String', 'ownerName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', '3', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('111', '10', 'owner_phone', '车主手机号', 'varchar(20)', 'String', 'ownerPhone', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('112', '10', 'vehicle_type', '车辆类型（0临时车 1月租车 2免费车）', 'char(1)', 'String', 'vehicleType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_vehicle_type', '5', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('113', '10', 'valid_start_time', '月租有效起期', 'date', 'Date', 'validStartTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '6', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('114', '10', 'valid_end_time', '月租有效止期', 'date', 'Date', 'validEndTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '7', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('115', '10', 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '8', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('116', '10', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '9', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('117', '10', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '10', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('118', '10', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '11', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('119', '10', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '12', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('120', '10', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '13', 'admin', '2026-03-16 14:28:34', '', '2026-03-16 14:35:10');
INSERT INTO `gen_table_column` VALUES ('121', '11', 'customer_id', '客户唯一ID（主键）', 'bigint unsigned', 'String', 'customerId', '1', '1', '0', '1', null, null, null, 'EQ', null, '', '1', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('122', '11', 'customer_name', '客户姓名', 'varchar(50)', 'String', 'customerName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', '2', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('123', '11', 'phone', '客户手机号（唯一）', 'varchar(20)', 'String', 'phone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('124', '11', 'gender', '性别：1-男，2-女，0-未知', 'tinyint', 'Long', 'gender', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'sell_customer_gender', '4', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('125', '11', 'id_card', '身份证号', 'varchar(18)', 'String', 'idCard', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '5', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('126', '11', 'address', '客户常住地址', 'varchar(255)', 'String', 'address', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '6', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('127', '11', 'intention_car_model', '意向车型（关联car_model表的车型名称）', 'varchar(100)', 'String', 'intentionCarModel', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '7', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('128', '11', 'customer_source', '客户来源：自然进店/抖音/老客户介绍/电话营销', 'varchar(50)', 'String', 'customerSource', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '8', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('129', '11', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '9', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('130', '11', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '10', 'admin', '2026-03-16 18:59:18', '', '2026-03-16 19:02:30');
INSERT INTO `gen_table_column` VALUES ('131', '12', 'booth_id', '岗亭ID', 'bigint', 'Long', 'boothId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('132', '12', 'booth_name', '岗亭名称', 'varchar(100)', 'String', 'boothName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', '2', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('133', '12', 'status', '状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_booth_status', '3', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('134', '12', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '4', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('135', '12', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '5', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('136', '12', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '6', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('137', '12', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '7', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('138', '12', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '8', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:38');
INSERT INTO `gen_table_column` VALUES ('139', '13', 'schedule_id', '排班ID', 'bigint', 'Long', 'scheduleId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('140', '13', 'staff_id', '员工ID', 'bigint', 'Long', 'staffId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('141', '13', 'booth_id', '岗亭ID', 'bigint', 'Long', 'boothId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('142', '13', 'shift_id', '班次ID', 'bigint', 'Long', 'shiftId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('143', '13', 'work_date', '值班日期', 'date', 'Date', 'workDate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', '5', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('144', '13', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '6', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('145', '13', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '7', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('146', '13', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '8', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('147', '13', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '9', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('148', '13', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '10', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:49');
INSERT INTO `gen_table_column` VALUES ('149', '14', 'shift_id', '班次ID', 'bigint', 'Long', 'shiftId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('150', '14', 'shift_name', '班次名称(如早班、中班)', 'varchar(50)', 'String', 'shiftName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', '2', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('151', '14', 'start_time', '上班时间', 'time', 'Date', 'startTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', '3', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('152', '14', 'end_time', '下班时间', 'time', 'Date', 'endTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', '4', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('153', '14', 'status', '状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_shift_status', '5', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('154', '14', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '6', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('155', '14', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '7', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('156', '14', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '8', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('157', '14', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '9', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('158', '14', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '10', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:28:58');
INSERT INTO `gen_table_column` VALUES ('159', '15', 'staff_id', '员工ID', 'bigint', 'Long', 'staffId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('160', '15', 'user_id', '系统用户ID(关联sys_user)', 'bigint', 'Long', 'userId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('161', '15', 'staff_name', '员工姓名', 'varchar(50)', 'String', 'staffName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', '3', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('162', '15', 'phone', '手机号码', 'varchar(20)', 'String', 'phone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('163', '15', 'staff_type', '员工类型（1收费员 2保安 3维修员）', 'char(1)', 'String', 'staffType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_staff_type', '5', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('164', '15', 'status', '状态（0在职 1离职）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_staff_stauts', '6', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('165', '15', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '7', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('166', '15', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '8', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('167', '15', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '9', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('168', '15', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '10', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('169', '15', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '11', 'admin', '2026-03-19 10:10:16', '', '2026-03-19 10:29:09');
INSERT INTO `gen_table_column` VALUES ('170', '16', 'coupon_id', '优惠券ID', 'bigint', 'Long', 'couponId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('171', '16', 'plate_number', '发放目标车牌号', 'varchar(20)', 'String', 'plateNumber', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('172', '16', 'coupon_type', '类型（1金额减免 2时间减免 3全免）', 'char(1)', 'String', 'couponType', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'park_coupon_type', '3', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('173', '16', 'deduct_value', '抵扣值(根据类型代表金额或小时数)', 'decimal(10,2)', 'BigDecimal', 'deductValue', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('174', '16', 'is_used', '使用状态（0未使用 1已使用 2已过期）', 'char(1)', 'String', 'isUsed', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '5', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('175', '16', 'valid_end_time', '有效期至', 'datetime', 'Date', 'validEndTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', '6', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('176', '16', 'used_time', '使用/核销时间', 'datetime', 'Date', 'usedTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '7', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('177', '16', 'order_id', '核销关联的停车订单ID', 'bigint', 'Long', 'orderId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '8', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('178', '16', 'create_by', '发券人(商户/管理员)', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '9', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('179', '16', 'create_time', '发券时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '10', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('180', '16', 'remark', '备注(如:海底捞消费满200赠送)', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '11', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:01:51');
INSERT INTO `gen_table_column` VALUES ('181', '17', 'roster_id', '主键ID', 'bigint', 'Long', 'rosterId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('182', '17', 'plate_number', '车牌号', 'varchar(20)', 'String', 'plateNumber', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('183', '17', 'roster_type', '名单类型（1白名单 2黑名单）', 'char(1)', 'String', 'rosterType', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'park_roster_type', '3', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('184', '17', 'reason', '加入原因(如:恶意逃单, 内部公车)', 'varchar(255)', 'String', 'reason', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('185', '17', 'status', '状态（0启用 1禁用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_roster_status', '5', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('186', '17', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '6', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('187', '17', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '7', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('188', '17', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '8', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('189', '17', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '9', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('190', '17', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '10', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:21');
INSERT INTO `gen_table_column` VALUES ('191', '18', 'package_id', '套餐ID', 'bigint', 'Long', 'packageId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('192', '18', 'package_name', '套餐名称(如:普通月卡,尊享年卡)', 'varchar(100)', 'String', 'packageName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', '2', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('193', '18', 'price', '套餐价格', 'decimal(10,2)', 'BigDecimal', 'price', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('194', '18', 'duration_days', '有效天数', 'int', 'Long', 'durationDays', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('195', '18', 'status', '状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_package_status', '5', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('196', '18', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '6', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('197', '18', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '7', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('198', '18', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '8', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('199', '18', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '9', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('200', '18', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '10', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:02:47');
INSERT INTO `gen_table_column` VALUES ('201', '19', 'vip_id', '主键ID', 'bigint', 'Long', 'vipId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('202', '19', 'plate_number', '车牌号', 'varchar(20)', 'String', 'plateNumber', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('203', '19', 'owner_name', '车主姓名', 'varchar(50)', 'String', 'ownerName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', '3', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('204', '19', 'owner_phone', '联系电话', 'varchar(20)', 'String', 'ownerPhone', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('205', '19', 'package_id', '关联套餐ID', 'bigint', 'Long', 'packageId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '5', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('206', '19', 'start_time', '生效开始时间', 'datetime', 'Date', 'startTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', '6', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('207', '19', 'end_time', '生效结束时间', 'datetime', 'Date', 'endTime', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', '7', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('208', '19', 'status', '状态（0有效 1过期）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_is_used', '8', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('209', '19', 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', null, null, null, 'EQ', 'input', '', '9', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('210', '19', 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', null, null, null, 'EQ', 'datetime', '', '10', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('211', '19', 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', null, null, 'EQ', 'input', '', '11', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('212', '19', 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', null, null, 'EQ', 'datetime', '', '12', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('213', '19', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '13', 'admin', '2026-03-19 10:59:51', '', '2026-03-19 11:03:38');
INSERT INTO `gen_table_column` VALUES ('214', '20', 'customer_id', '客户ID', 'bigint', 'Long', 'customerId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('215', '20', 'customer_name', '客户姓名/昵称', 'varchar(50)', 'String', 'customerName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', '2', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('216', '20', 'phone', '手机号码(通常作为登录账号)', 'varchar(20)', 'String', 'phone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('217', '20', 'password', '登录密码(小程序若用手机号验证码可不填)', 'varchar(100)', 'String', 'password', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '4', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('218', '20', 'wechat_openid', '微信OpenID(用于小程序快捷登录)', 'varchar(100)', 'String', 'wechatOpenid', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '5', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('219', '20', 'balance', '账户余额(可选，用于预充值扣费)', 'decimal(10,2)', 'BigDecimal', 'balance', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', '6', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('220', '20', 'status', '状态（0正常 1冻结）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_customer_status', '7', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('221', '20', 'register_time', '注册时间', 'datetime', 'Date', 'registerTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '8', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('222', '20', 'last_login_time', '最后登录时间', 'datetime', 'Date', 'lastLoginTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '9', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('223', '20', 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', null, 'EQ', 'textarea', '', '10', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:34');
INSERT INTO `gen_table_column` VALUES ('224', '21', 'bind_id', '主键ID', 'bigint', 'Long', 'bindId', '1', '1', '0', '1', null, null, null, 'EQ', 'input', '', '1', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:59');
INSERT INTO `gen_table_column` VALUES ('225', '21', 'customer_id', '关联客户ID', 'bigint', 'Long', 'customerId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '2', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:59');
INSERT INTO `gen_table_column` VALUES ('226', '21', 'plate_number', '绑定的车牌号', 'varchar(20)', 'String', 'plateNumber', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', '3', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:59');
INSERT INTO `gen_table_column` VALUES ('227', '21', 'bind_time', '绑定时间', 'datetime', 'Date', 'bindTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', '4', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:59');
INSERT INTO `gen_table_column` VALUES ('228', '21', 'is_default', '是否默认车辆（0否 1是）', 'char(1)', 'String', 'isDefault', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', 'park_vehicle_status', '5', 'admin', '2026-03-19 11:17:09', '', '2026-03-19 11:17:59');

-- ----------------------------
-- Table structure for park_area
-- ----------------------------
DROP TABLE IF EXISTS `park_area`;
CREATE TABLE `park_area` (
  `area_id` bigint NOT NULL AUTO_INCREMENT COMMENT '区域ID',
  `area_name` varchar(50) NOT NULL COMMENT '区域名称(如A区, 地下车库)',
  `capacity` int DEFAULT '0' COMMENT '车位总数',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`area_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='停车区域表';

-- ----------------------------
-- Records of park_area
-- ----------------------------
INSERT INTO `park_area` VALUES ('100', 'A区地面临停区', '80', '0', '0', 'admin', '2026-03-16 15:00:05', 'admin', '2026-03-20 08:10:12', '靠近商场北门，主要承载临停车辆');
INSERT INTO `park_area` VALUES ('101', 'B区地下月租区', '120', '0', '0', 'admin', '2026-03-19 09:15:00', 'admin', '2026-03-20 08:12:45', '主要服务月租与VIP车辆');
INSERT INTO `park_area` VALUES ('102', 'C区新能源专区', '36', '0', '0', 'admin', '2026-03-19 09:16:20', 'admin', '2026-03-20 08:13:11', '含充电车位与快充桩');
INSERT INTO `park_area` VALUES ('103', 'D区设备维护区', '12', '1', '0', 'admin', '2026-03-19 09:18:10', 'admin', '2026-03-20 08:14:06', '临时关闭维护，不对外开放');

-- ----------------------------
-- Table structure for park_booth
-- ----------------------------
DROP TABLE IF EXISTS `park_booth`;
CREATE TABLE `park_booth` (
  `booth_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗亭ID',
  `booth_name` varchar(100) NOT NULL COMMENT '岗亭名称',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`booth_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='岗亭信息表';

-- ----------------------------
-- Records of park_booth
-- ----------------------------
INSERT INTO `park_booth` VALUES ('100', '北门入口岗亭', '0', 'admin', '2026-03-19 10:30:01', 'admin', '2026-03-20 08:20:18', '负责北门入口识别与放行');
INSERT INTO `park_booth` VALUES ('101', '南门出口岗亭', '0', 'admin', '2026-03-19 10:30:28', 'admin', '2026-03-20 08:20:44', '负责南门出口收费与人工干预');
INSERT INTO `park_booth` VALUES ('102', '地下车库岗亭', '0', 'admin', '2026-03-19 10:31:02', 'admin', '2026-03-20 08:21:07', '服务月租区与VIP区');

-- ----------------------------
-- Table structure for park_coupon
-- ----------------------------
DROP TABLE IF EXISTS `park_coupon`;
CREATE TABLE `park_coupon` (
  `coupon_id` bigint NOT NULL AUTO_INCREMENT COMMENT '优惠券ID',
  `plate_number` varchar(20) NOT NULL COMMENT '发放目标车牌号',
  `coupon_type` char(1) NOT NULL COMMENT '类型（1金额减免 2时间减免 3全免）',
  `deduct_value` decimal(10,2) NOT NULL COMMENT '抵扣值(根据类型代表金额或小时数)',
  `is_used` char(1) DEFAULT '0' COMMENT '使用状态（0未使用 1已使用 2已过期）',
  `valid_end_time` datetime NOT NULL COMMENT '有效期至',
  `used_time` datetime DEFAULT NULL COMMENT '使用/核销时间',
  `order_id` bigint DEFAULT NULL COMMENT '核销关联的停车订单ID',
  `create_by` varchar(64) DEFAULT '' COMMENT '发券人(商户/管理员)',
  `create_time` datetime DEFAULT NULL COMMENT '发券时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注(如:海底捞消费满200赠送)',
  PRIMARY KEY (`coupon_id`),
  KEY `idx_plate_valid` (`plate_number`,`is_used`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='停车优惠券表';

-- ----------------------------
-- Records of park_coupon
-- ----------------------------
INSERT INTO `park_coupon` VALUES ('100', '沪A10001', '1', '5.00', '1', '2026-03-31 23:59:59', '2026-03-19 11:42:11', '100', 'merchant_kfc', '2026-03-19 10:50:00', '肯德基消费满50减5元停车券');
INSERT INTO `park_coupon` VALUES ('101', '沪A10006', '2', '2.00', '0', '2026-03-25 23:59:59', null, null, 'merchant_cinema', '2026-03-19 15:10:00', '影院赠送2小时停车券，未核销');
INSERT INTO `park_coupon` VALUES ('102', '沪A10007', '3', '0.00', '2', '2026-03-18 23:59:59', null, null, 'merchant_hotel', '2026-03-17 09:00:00', '酒店全免券，已过期');
INSERT INTO `park_coupon` VALUES ('103', '沪A10002', '1', '10.00', '0', '2026-03-28 23:59:59', null, null, 'merchant_mall', '2026-03-20 09:30:00', '商场活动券，可直接抵扣10元');
INSERT INTO `park_coupon` VALUES ('104', '沪A10010', '2', '1.00', '0', '2026-03-30 23:59:59', null, null, 'merchant_coffee', '2026-03-20 09:45:00', '咖啡店赠送1小时减免券');

-- ----------------------------
-- Table structure for park_customer
-- ----------------------------
DROP TABLE IF EXISTS `park_customer`;
CREATE TABLE `park_customer` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT COMMENT '客户ID',
  `customer_name` varchar(50) DEFAULT NULL COMMENT '客户姓名/昵称',
  `phone` varchar(20) NOT NULL COMMENT '手机号码(通常作为登录账号)',
  `password` varchar(100) DEFAULT NULL COMMENT '登录密码(小程序若用手机号验证码可不填)',
  `wechat_openid` varchar(100) DEFAULT NULL COMMENT '微信OpenID(用于小程序快捷登录)',
  `balance` decimal(10,2) DEFAULT '0.00' COMMENT '账户余额(可选，用于预充值扣费)',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1冻结）',
  `register_time` datetime DEFAULT NULL COMMENT '注册时间',
  `last_login_time` datetime DEFAULT NULL COMMENT '最后登录时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `idx_customer_phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='C端客户信息表';

-- ----------------------------
-- Records of park_customer
-- ----------------------------
INSERT INTO `park_customer` VALUES ('100', '张明', '13800138001', 'e10adc3949ba59abbe56e057f20f883e', 'wx_openid_zhangming', '200.00', '0', '2026-03-17 09:20:00', '2026-03-20 08:45:00', '月租车主，绑定两台车辆');
INSERT INTO `park_customer` VALUES ('101', '李雪', '13800138002', 'e10adc3949ba59abbe56e057f20f883e', 'wx_openid_lixue', '88.50', '0', '2026-03-17 10:00:00', '2026-03-19 19:10:00', '常驻商场用户');
INSERT INTO `park_customer` VALUES ('102', '王磊', '13800138003', 'e10adc3949ba59abbe56e057f20f883e', 'wx_openid_wanglei', '0.00', '1', '2026-03-17 11:15:00', '2026-03-18 09:05:00', '账户冻结，VIP已过期');
INSERT INTO `park_customer` VALUES ('103', '陈静', '13800138004', 'e10adc3949ba59abbe56e057f20f883e', 'wx_openid_chenjing', '35.00', '0', '2026-03-18 09:30:00', '2026-03-20 07:50:00', '内部员工家属车辆');
INSERT INTO `park_customer` VALUES ('104', '赵凯', '13800138005', 'e10adc3949ba59abbe56e057f20f883e', 'wx_openid_zhaokai', '520.00', '0', '2026-03-18 14:00:00', '2026-03-20 08:25:00', '高频VIP车主');

-- ----------------------------
-- Table structure for park_customer_vehicle
-- ----------------------------
DROP TABLE IF EXISTS `park_customer_vehicle`;
CREATE TABLE `park_customer_vehicle` (
  `bind_id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `customer_id` bigint NOT NULL COMMENT '关联客户ID',
  `plate_number` varchar(20) NOT NULL COMMENT '绑定的车牌号',
  `bind_time` datetime DEFAULT NULL COMMENT '绑定时间',
  `is_default` char(1) DEFAULT '0' COMMENT '是否默认车辆（0否 1是）',
  PRIMARY KEY (`bind_id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_plate_number` (`plate_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='客户与车辆绑定关系表';

-- ----------------------------
-- Records of park_customer_vehicle
-- ----------------------------
INSERT INTO `park_customer_vehicle` VALUES ('100', '100', '沪A10003', '2026-03-17 09:25:00', '1');
INSERT INTO `park_customer_vehicle` VALUES ('101', '100', '沪A10010', '2026-03-17 09:26:00', '0');
INSERT INTO `park_customer_vehicle` VALUES ('102', '101', '沪A10002', '2026-03-17 10:05:00', '1');
INSERT INTO `park_customer_vehicle` VALUES ('103', '102', '沪A10008', '2026-03-17 11:20:00', '1');
INSERT INTO `park_customer_vehicle` VALUES ('104', '103', '沪A10004', '2026-03-18 09:35:00', '1');
INSERT INTO `park_customer_vehicle` VALUES ('105', '104', '沪A10012', '2026-03-18 14:05:00', '1');
INSERT INTO `park_customer_vehicle` VALUES ('106', '104', '沪A10013', '2026-03-18 14:06:00', '0');

-- ----------------------------
-- Table structure for park_order
-- ----------------------------
DROP TABLE IF EXISTS `park_order`;
CREATE TABLE `park_order` (
  `order_id` bigint NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(64) NOT NULL COMMENT '订单流水号',
  `record_id` bigint DEFAULT NULL COMMENT '关联进出记录ID',
  `license_plate` varchar(20) NOT NULL COMMENT '车牌号码',
  `payable_amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '应付金额',
  `paid_amount` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '实付金额',
  `pay_status` char(1) DEFAULT '0' COMMENT '支付状态（0未支付 1已支付 2已退款）',
  `pay_method` char(1) DEFAULT NULL COMMENT '支付方式（1微信 2支付宝 3现金）',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `idx_order_no` (`order_no`),
  KEY `idx_record_id` (`record_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='停车收费订单表';

-- ----------------------------
-- Records of park_order
-- ----------------------------
INSERT INTO `park_order` VALUES ('100', 'PO202603190001', '100', '沪A10001', '18.00', '13.00', '1', '1', '2026-03-19 11:42:11', 'system', '2026-03-19 11:40:00', 'system', '2026-03-19 11:42:11', '临停3小时25分钟，叠加5元优惠券');
INSERT INTO `park_order` VALUES ('101', 'PO202603190002', '101', '沪A10006', '26.00', '0.00', '0', null, null, 'system', '2026-03-19 18:22:00', '', null, '临停超时待支付，预留测试扫码支付场景');
INSERT INTO `park_order` VALUES ('102', 'PO202603180001', '105', '沪A10008', '32.00', '32.00', '1', '3', '2026-03-18 20:11:08', 'system', '2026-03-18 20:10:00', 'system', '2026-03-18 20:11:08', 'VIP已过期，按临停车计费并现金补缴');
INSERT INTO `park_order` VALUES ('103', 'PO202603200001', '107', '沪A10007', '12.00', '0.00', '2', '2', '2026-03-20 07:55:16', 'system', '2026-03-20 07:50:00', 'system', '2026-03-20 08:10:00', '测试退款订单，用于支付状态流转');

-- ----------------------------
-- Table structure for park_record
-- ----------------------------
DROP TABLE IF EXISTS `park_record`;
CREATE TABLE `park_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `license_plate` varchar(20) NOT NULL COMMENT '车牌号码',
  `entry_time` datetime NOT NULL COMMENT '入场时间',
  `entry_image` varchar(255) DEFAULT NULL COMMENT '入场抓拍图片',
  `exit_time` datetime DEFAULT NULL COMMENT '出场时间',
  `exit_image` varchar(255) DEFAULT NULL COMMENT '出场抓拍图片',
  `record_status` char(1) DEFAULT '0' COMMENT '状态（0场内 1已出场）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`record_id`),
  KEY `idx_license_plate_record` (`license_plate`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='进出记录表';

-- ----------------------------
-- Records of park_record
-- ----------------------------
INSERT INTO `park_record` VALUES ('100', '沪A10001', '2026-03-19 08:15:00', '/profile/entry/20260319/huA10001-in.jpg', '2026-03-19 11:40:00', '/profile/exit/20260319/huA10001-out.jpg', '1', 'system', '2026-03-19 08:15:00', 'system', '2026-03-19 11:40:00', '普通临停车，已完成支付');
INSERT INTO `park_record` VALUES ('101', '沪A10006', '2026-03-19 14:05:00', '/profile/entry/20260319/huA10006-in.jpg', '2026-03-19 18:22:00', '/profile/exit/20260319/huA10006-out.jpg', '1', 'system', '2026-03-19 14:05:00', 'system', '2026-03-19 18:22:00', '已出场待支付，适合测试离场补缴');
INSERT INTO `park_record` VALUES ('102', '沪A10003', '2026-03-20 07:55:00', '/profile/entry/20260320/huA10003-in.jpg', '2026-03-20 18:05:00', '/profile/exit/20260320/huA10003-out.jpg', '1', 'system', '2026-03-20 07:55:00', 'system', '2026-03-20 18:05:00', '有效VIP车辆，进出直接放行');
INSERT INTO `park_record` VALUES ('103', '沪A10009', '2026-03-20 09:10:00', '/profile/entry/20260320/huA10009-in.jpg', null, null, '0', 'system', '2026-03-20 09:10:00', 'system', '2026-03-20 09:10:00', '车辆仍在场内，未触发出场计费');
INSERT INTO `park_record` VALUES ('104', '沪A10004', '2026-03-20 08:02:00', '/profile/entry/20260320/huA10004-in.jpg', '2026-03-20 17:58:00', '/profile/exit/20260320/huA10004-out.jpg', '1', 'system', '2026-03-20 08:02:00', 'system', '2026-03-20 17:58:00', '白名单车辆，理论上应直接放行');
INSERT INTO `park_record` VALUES ('105', '沪A10008', '2026-03-18 09:20:00', '/profile/entry/20260318/huA10008-in.jpg', '2026-03-18 20:10:00', '/profile/exit/20260318/huA10008-out.jpg', '1', 'system', '2026-03-18 09:20:00', 'system', '2026-03-18 20:10:00', 'VIP已过期，按临停收费');
INSERT INTO `park_record` VALUES ('106', '沪A10002', '2026-03-20 10:15:00', '/profile/entry/20260320/huA10002-in.jpg', null, null, '0', 'system', '2026-03-20 10:15:00', 'system', '2026-03-20 10:15:00', '已入场，预留给优惠券核销场景');
INSERT INTO `park_record` VALUES ('107', '沪A10007', '2026-03-20 06:20:00', '/profile/entry/20260320/huA10007-in.jpg', '2026-03-20 07:50:00', '/profile/exit/20260320/huA10007-out.jpg', '1', 'system', '2026-03-20 06:20:00', 'system', '2026-03-20 07:50:00', '测试退款订单对应记录');

-- ----------------------------
-- Table structure for park_roster
-- ----------------------------
DROP TABLE IF EXISTS `park_roster`;
CREATE TABLE `park_roster` (
  `roster_id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `plate_number` varchar(20) NOT NULL COMMENT '车牌号',
  `roster_type` char(1) NOT NULL COMMENT '名单类型（1白名单 2黑名单）',
  `reason` varchar(255) DEFAULT NULL COMMENT '加入原因(如:恶意逃单, 内部公车)',
  `status` char(1) DEFAULT '0' COMMENT '状态（0启用 1禁用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`roster_id`),
  KEY `idx_plate_roster` (`plate_number`,`roster_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='黑白名单表';

-- ----------------------------
-- Records of park_roster
-- ----------------------------
INSERT INTO `park_roster` VALUES ('100', '沪A10004', '1', '内部白名单车辆，免费放行', '0', 'admin', '2026-03-19 11:05:00', 'admin', '2026-03-20 08:35:00', '商场行政用车');
INSERT INTO `park_roster` VALUES ('101', '沪A10005', '2', '历史逃费车辆，禁止自动抬杆', '0', 'admin', '2026-03-19 11:06:00', 'admin', '2026-03-20 08:35:25', '需人工核验后处理');
INSERT INTO `park_roster` VALUES ('102', '沪A10011', '2', '涉嫌套牌，加入黑名单', '1', 'admin', '2026-03-19 11:07:00', 'admin', '2026-03-20 08:35:46', '当前已禁用，仅保留记录');
INSERT INTO `park_roster` VALUES ('103', '沪A10012', '1', '年度VIP车主白名单补录', '0', 'admin', '2026-03-19 11:08:00', 'admin', '2026-03-20 08:36:02', '与VIP策略并存，用于人工审核');

-- ----------------------------
-- Table structure for park_schedule
-- ----------------------------
DROP TABLE IF EXISTS `park_schedule`;
CREATE TABLE `park_schedule` (
  `schedule_id` bigint NOT NULL AUTO_INCREMENT COMMENT '排班ID',
  `staff_id` bigint NOT NULL COMMENT '员工ID',
  `booth_id` bigint NOT NULL COMMENT '岗亭ID',
  `shift_id` bigint NOT NULL COMMENT '班次ID',
  `work_date` date NOT NULL COMMENT '值班日期',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`schedule_id`),
  UNIQUE KEY `uk_staff_date` (`staff_id`,`work_date`) COMMENT '防止同一个员工同一天排多次班'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='员工排班表';

-- ----------------------------
-- Records of park_schedule
-- ----------------------------
INSERT INTO `park_schedule` VALUES ('100', '100', '100', '100', '2026-03-20', 'admin', '2026-03-19 18:00:00', 'admin', '2026-03-19 18:00:00', '北门早班收费岗');
INSERT INTO `park_schedule` VALUES ('101', '101', '101', '101', '2026-03-20', 'admin', '2026-03-19 18:01:00', 'admin', '2026-03-19 18:01:00', '南门中班收费岗');
INSERT INTO `park_schedule` VALUES ('102', '102', '102', '100', '2026-03-20', 'admin', '2026-03-19 18:02:00', 'admin', '2026-03-19 18:02:00', '地下岗亭早班保安');
INSERT INTO `park_schedule` VALUES ('103', '103', '100', '102', '2026-03-20', 'admin', '2026-03-19 18:03:00', 'admin', '2026-03-19 18:03:00', '夜间巡检维护');
INSERT INTO `park_schedule` VALUES ('104', '104', '101', '100', '2026-03-21', 'admin', '2026-03-19 18:04:00', 'admin', '2026-03-19 18:04:00', '周末支援收费岗');
INSERT INTO `park_schedule` VALUES ('105', '100', '100', '100', '2026-03-21', 'admin', '2026-03-19 18:05:00', 'admin', '2026-03-19 18:05:00', '连续值班测试数据');

-- ----------------------------
-- Table structure for park_shift
-- ----------------------------
DROP TABLE IF EXISTS `park_shift`;
CREATE TABLE `park_shift` (
  `shift_id` bigint NOT NULL AUTO_INCREMENT COMMENT '班次ID',
  `shift_name` varchar(50) NOT NULL COMMENT '班次名称(如早班、中班)',
  `start_time` time NOT NULL COMMENT '上班时间',
  `end_time` time NOT NULL COMMENT '下班时间',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`shift_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='班次信息表';

-- ----------------------------
-- Records of park_shift
-- ----------------------------
INSERT INTO `park_shift` VALUES ('100', '早班', '06:00:00', '14:00:00', '0', 'admin', '2026-03-19 10:32:10', 'admin', '2026-03-19 10:32:10', '早高峰车辆入场较多');
INSERT INTO `park_shift` VALUES ('101', '中班', '14:00:00', '22:00:00', '0', 'admin', '2026-03-19 10:32:36', 'admin', '2026-03-19 10:32:36', '晚高峰出场与缴费集中');
INSERT INTO `park_shift` VALUES ('102', '夜班', '22:00:00', '06:00:00', '0', 'admin', '2026-03-19 10:33:02', 'admin', '2026-03-19 10:33:02', '夜间安保与设备巡检');

-- ----------------------------
-- Table structure for park_space
-- ----------------------------
DROP TABLE IF EXISTS `park_space`;
CREATE TABLE `park_space` (
  `space_id` bigint NOT NULL AUTO_INCREMENT COMMENT '车位ID',
  `area_id` bigint NOT NULL COMMENT '所属区域ID',
  `space_no` varchar(50) NOT NULL COMMENT '车位编号(如A-001)',
  `space_type` char(1) DEFAULT '0' COMMENT '车位类型（0普通 1新能源 2子母车位）',
  `space_status` char(1) DEFAULT '0' COMMENT '车位状态（0空闲 1占用 2维护）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`space_id`),
  KEY `idx_area_id` (`area_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='停车位表';

-- ----------------------------
-- Records of park_space
-- ----------------------------
INSERT INTO `park_space` VALUES ('100', '100', 'A-001', '0', '0', '0', 'admin', '2026-03-16 15:05:00', 'admin', '2026-03-20 08:40:00', '北门近入口');
INSERT INTO `park_space` VALUES ('101', '100', 'A-002', '0', '1', '0', 'admin', '2026-03-16 15:05:30', 'admin', '2026-03-20 09:10:00', '当前停放沪A10009');
INSERT INTO `park_space` VALUES ('102', '100', 'A-003', '0', '0', '0', 'admin', '2026-03-16 15:06:00', 'admin', '2026-03-20 08:41:00', '普通临停车位');
INSERT INTO `park_space` VALUES ('103', '100', 'A-004', '2', '2', '0', 'admin', '2026-03-16 15:06:30', 'admin', '2026-03-20 08:41:30', '子母车位，地锁维护中');
INSERT INTO `park_space` VALUES ('104', '101', 'B-001', '0', '0', '0', 'admin', '2026-03-19 09:25:00', 'admin', '2026-03-20 08:42:00', '月租区固定车位');
INSERT INTO `park_space` VALUES ('105', '101', 'B-002', '0', '1', '0', 'admin', '2026-03-19 09:25:30', 'admin', '2026-03-20 08:42:30', '当前预留给VIP车辆');
INSERT INTO `park_space` VALUES ('106', '101', 'B-003', '0', '0', '0', 'admin', '2026-03-19 09:26:00', 'admin', '2026-03-20 08:43:00', '月租备用车位');
INSERT INTO `park_space` VALUES ('107', '102', 'C-001', '1', '0', '0', 'admin', '2026-03-19 09:26:30', 'admin', '2026-03-20 08:43:30', '新能源快充位');
INSERT INTO `park_space` VALUES ('108', '102', 'C-002', '1', '1', '0', 'admin', '2026-03-19 09:27:00', 'admin', '2026-03-20 08:44:00', '当前充电中');
INSERT INTO `park_space` VALUES ('109', '102', 'C-003', '1', '0', '0', 'admin', '2026-03-19 09:27:30', 'admin', '2026-03-20 08:44:30', '新能源慢充位');
INSERT INTO `park_space` VALUES ('110', '103', 'D-001', '0', '2', '0', 'admin', '2026-03-19 09:28:00', 'admin', '2026-03-20 08:45:00', '维护区封控');
INSERT INTO `park_space` VALUES ('111', '103', 'D-002', '0', '2', '0', 'admin', '2026-03-19 09:28:30', 'admin', '2026-03-20 08:45:30', '维护区封控');

-- ----------------------------
-- Table structure for park_staff
-- ----------------------------
DROP TABLE IF EXISTS `park_staff`;
CREATE TABLE `park_staff` (
  `staff_id` bigint NOT NULL AUTO_INCREMENT COMMENT '员工ID',
  `user_id` bigint DEFAULT NULL COMMENT '系统用户ID(关联sys_user)',
  `staff_name` varchar(50) NOT NULL COMMENT '员工姓名',
  `phone` varchar(20) NOT NULL COMMENT '手机号码',
  `staff_type` char(1) DEFAULT '1' COMMENT '员工类型（1收费员 2保安 3维修员）',
  `status` char(1) DEFAULT '0' COMMENT '状态（0在职 1离职）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`staff_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='停车场员工表';

-- ----------------------------
-- Records of park_staff
-- ----------------------------
INSERT INTO `park_staff` VALUES ('100', '2', '周涛', '13900010001', '1', '0', 'admin', '2026-03-19 10:34:10', 'admin', '2026-03-20 08:50:00', '北门收费员');
INSERT INTO `park_staff` VALUES ('101', '3', '孙倩', '13900010002', '1', '0', 'admin', '2026-03-19 10:34:35', 'admin', '2026-03-20 08:50:20', '南门收费员');
INSERT INTO `park_staff` VALUES ('102', '4', '高峰', '13900010003', '2', '0', 'admin', '2026-03-19 10:35:00', 'admin', '2026-03-20 08:50:40', '地下车库保安');
INSERT INTO `park_staff` VALUES ('103', '5', '刘洋', '13900010004', '3', '0', 'admin', '2026-03-19 10:35:25', 'admin', '2026-03-20 08:51:00', '设备维修员');
INSERT INTO `park_staff` VALUES ('104', null, '何敏', '13900010005', '1', '1', 'admin', '2026-03-19 10:35:50', 'admin', '2026-03-20 08:51:20', '离职员工，保留历史记录');

-- ----------------------------
-- Table structure for park_vehicle
-- ----------------------------
DROP TABLE IF EXISTS `park_vehicle`;
CREATE TABLE `park_vehicle` (
  `vehicle_id` bigint NOT NULL AUTO_INCREMENT COMMENT '车辆ID',
  `license_plate` varchar(20) NOT NULL COMMENT '车牌号码',
  `owner_name` varchar(50) DEFAULT NULL COMMENT '车主姓名',
  `owner_phone` varchar(20) DEFAULT NULL COMMENT '车主手机号',
  `vehicle_type` char(1) DEFAULT '0' COMMENT '车辆类型（0临时车 1月租车 2免费车）',
  `valid_start_time` date DEFAULT NULL COMMENT '月租有效起期',
  `valid_end_time` date DEFAULT NULL COMMENT '月租有效止期',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`vehicle_id`),
  UNIQUE KEY `idx_license_plate` (`license_plate`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='车辆信息表';

-- ----------------------------
-- Records of park_vehicle
-- ----------------------------
INSERT INTO `park_vehicle` VALUES ('100', '沪A10001', '张强', '13711110001', '0', null, null, '0', 'admin', '2026-03-16 14:40:00', 'admin', '2026-03-20 08:55:00', '临停车辆');
INSERT INTO `park_vehicle` VALUES ('101', '沪A10002', '李雪', '13800138002', '0', null, null, '0', 'admin', '2026-03-16 14:41:00', 'admin', '2026-03-20 08:55:20', '已绑定C端客户');
INSERT INTO `park_vehicle` VALUES ('102', '沪A10003', '张明', '13800138001', '1', '2026-03-01', '2026-03-31', '0', 'admin', '2026-03-16 14:42:00', 'admin', '2026-03-20 08:55:40', '有效月租车');
INSERT INTO `park_vehicle` VALUES ('103', '沪A10004', '陈静', '13800138004', '2', '2026-01-01', '2026-12-31', '0', 'admin', '2026-03-16 14:43:00', 'admin', '2026-03-20 08:56:00', '内部免费车');
INSERT INTO `park_vehicle` VALUES ('104', '沪A10005', '未知', '13600000005', '0', null, null, '0', 'admin', '2026-03-16 14:44:00', 'admin', '2026-03-20 08:56:20', '黑名单测试车辆');
INSERT INTO `park_vehicle` VALUES ('105', '沪A10006', '王海', '13711110006', '0', null, null, '0', 'admin', '2026-03-16 14:45:00', 'admin', '2026-03-20 08:56:40', '离场待支付测试车辆');
INSERT INTO `park_vehicle` VALUES ('106', '沪A10007', '赵宇', '13711110007', '0', null, null, '0', 'admin', '2026-03-19 09:00:00', 'admin', '2026-03-20 08:57:00', '退款订单测试车辆');
INSERT INTO `park_vehicle` VALUES ('107', '沪A10008', '王磊', '13800138003', '1', '2026-02-01', '2026-03-10', '0', 'admin', '2026-03-19 09:01:00', 'admin', '2026-03-20 08:57:20', '已过期月租车');
INSERT INTO `park_vehicle` VALUES ('108', '沪A10009', '钱瑞', '13711110009', '0', null, null, '0', 'admin', '2026-03-19 09:02:00', 'admin', '2026-03-20 08:57:40', '当前在场内');
INSERT INTO `park_vehicle` VALUES ('109', '沪A10010', '张明', '13800138001', '0', null, null, '0', 'admin', '2026-03-19 09:03:00', 'admin', '2026-03-20 08:58:00', '客户副车辆');
INSERT INTO `park_vehicle` VALUES ('110', '沪A10012', '赵凯', '13800138005', '1', '2026-03-15', '2027-03-14', '0', 'admin', '2026-03-19 09:04:00', 'admin', '2026-03-20 08:58:20', '年度VIP车辆');
INSERT INTO `park_vehicle` VALUES ('111', '沪A10013', '赵凯', '13800138005', '0', null, null, '0', 'admin', '2026-03-19 09:05:00', 'admin', '2026-03-20 08:58:40', '客户家庭第二辆车');

-- ----------------------------
-- Table structure for park_vip_package
-- ----------------------------
DROP TABLE IF EXISTS `park_vip_package`;
CREATE TABLE `park_vip_package` (
  `package_id` bigint NOT NULL AUTO_INCREMENT COMMENT '套餐ID',
  `package_name` varchar(100) NOT NULL COMMENT '套餐名称(如:普通月卡,尊享年卡)',
  `price` decimal(10,2) NOT NULL COMMENT '套餐价格',
  `duration_days` int NOT NULL COMMENT '有效天数',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`package_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='停车套餐规则表';

-- ----------------------------
-- Records of park_vip_package
-- ----------------------------
INSERT INTO `park_vip_package` VALUES ('100', '普通月卡', '300.00', '30', '0', 'admin', '2026-03-19 11:03:10', 'admin', '2026-03-20 09:00:00', '适合小区常驻车主');
INSERT INTO `park_vip_package` VALUES ('101', '季度畅停卡', '850.00', '90', '0', 'admin', '2026-03-19 11:03:36', 'admin', '2026-03-20 09:00:20', '适合高频商务用户');
INSERT INTO `park_vip_package` VALUES ('102', '尊享年卡', '3200.00', '365', '0', 'admin', '2026-03-19 11:04:02', 'admin', '2026-03-20 09:00:40', '全年不限次出入');

-- ----------------------------
-- Table structure for park_vip_vehicle
-- ----------------------------
DROP TABLE IF EXISTS `park_vip_vehicle`;
CREATE TABLE `park_vip_vehicle` (
  `vip_id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `plate_number` varchar(20) NOT NULL COMMENT '车牌号',
  `owner_name` varchar(50) DEFAULT NULL COMMENT '车主姓名',
  `owner_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `package_id` bigint NOT NULL COMMENT '关联套餐ID',
  `start_time` datetime NOT NULL COMMENT '生效开始时间',
  `end_time` datetime NOT NULL COMMENT '生效结束时间',
  `status` char(1) DEFAULT '0' COMMENT '状态（0有效 1过期）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`vip_id`),
  KEY `idx_plate_number` (`plate_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='长租/VIP车辆表';

-- ----------------------------
-- Records of park_vip_vehicle
-- ----------------------------
INSERT INTO `park_vip_vehicle` VALUES ('100', '沪A10003', '张明', '13800138001', '100', '2026-03-01 00:00:00', '2026-03-31 23:59:59', '0', 'admin', '2026-03-19 11:04:30', 'admin', '2026-03-20 09:05:00', '普通月卡生效中');
INSERT INTO `park_vip_vehicle` VALUES ('101', '沪A10008', '王磊', '13800138003', '100', '2026-02-01 00:00:00', '2026-03-10 23:59:59', '1', 'admin', '2026-03-19 11:05:00', 'admin', '2026-03-20 09:05:25', '已过期，测试过期月租逻辑');
INSERT INTO `park_vip_vehicle` VALUES ('102', '沪A10012', '赵凯', '13800138005', '102', '2026-03-15 00:00:00', '2027-03-14 23:59:59', '0', 'admin', '2026-03-19 11:05:30', 'admin', '2026-03-20 09:05:48', '尊享年卡用户');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Blob类型的触发器表';

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`,`calendar_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='日历信息表';

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='Cron类型的触发器表';

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`,`entry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='已触发的触发器表';

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`job_name`,`job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='任务详细信息表';

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`,`lock_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='存储的悲观锁信息表';

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='暂停的触发器表';

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`,`instance_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='调度器状态表';

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='简单触发器的信息表';

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13,4) DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='同步机制的行锁表';

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers` (
  `sched_name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  KEY `sched_name` (`sched_name`,`job_name`,`job_group`),
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='触发器详细信息表';

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config` (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='参数配置表';

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES ('1', '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES ('2', '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '初始化密码 123456');
INSERT INTO `sys_config` VALUES ('3', '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES ('4', '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES ('5', '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES ('6', '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES ('7', '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES ('8', '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2026-03-16 14:02:21', '', null, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept` (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `leader` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='部门表';

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES ('100', '0', '0', '若依科技', '0', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('101', '100', '0,100', '深圳总公司', '1', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('102', '100', '0,100', '长沙分公司', '2', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('103', '101', '0,100,101', '研发部门', '1', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('104', '101', '0,100,101', '市场部门', '2', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('105', '101', '0,100,101', '测试部门', '3', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('106', '101', '0,100,101', '财务部门', '4', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('107', '101', '0,100,101', '运维部门', '5', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('108', '102', '0,100,102', '市场部门', '1', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);
INSERT INTO `sys_dept` VALUES ('109', '102', '0,100,102', '财务部门', '2', '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-03-16 14:02:21', '', null);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data` (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`)
) ENGINE=InnoDB AUTO_INCREMENT=150 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典数据表';

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES ('1', '1', '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '性别男');
INSERT INTO `sys_dict_data` VALUES ('2', '2', '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '性别女');
INSERT INTO `sys_dict_data` VALUES ('3', '3', '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '性别未知');
INSERT INTO `sys_dict_data` VALUES ('4', '1', '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '显示菜单');
INSERT INTO `sys_dict_data` VALUES ('5', '2', '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES ('6', '1', '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '正常状态');
INSERT INTO `sys_dict_data` VALUES ('7', '2', '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '停用状态');
INSERT INTO `sys_dict_data` VALUES ('8', '1', '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '正常状态');
INSERT INTO `sys_dict_data` VALUES ('9', '2', '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '停用状态');
INSERT INTO `sys_dict_data` VALUES ('10', '1', '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '默认分组');
INSERT INTO `sys_dict_data` VALUES ('11', '2', '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '系统分组');
INSERT INTO `sys_dict_data` VALUES ('12', '1', '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '系统默认是');
INSERT INTO `sys_dict_data` VALUES ('13', '2', '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '系统默认否');
INSERT INTO `sys_dict_data` VALUES ('14', '1', '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '通知');
INSERT INTO `sys_dict_data` VALUES ('15', '2', '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '公告');
INSERT INTO `sys_dict_data` VALUES ('16', '1', '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2026-03-16 14:02:21', '', null, '正常状态');
INSERT INTO `sys_dict_data` VALUES ('17', '2', '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '关闭状态');
INSERT INTO `sys_dict_data` VALUES ('18', '99', '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '其他操作');
INSERT INTO `sys_dict_data` VALUES ('19', '1', '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '新增操作');
INSERT INTO `sys_dict_data` VALUES ('20', '2', '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '修改操作');
INSERT INTO `sys_dict_data` VALUES ('21', '3', '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '删除操作');
INSERT INTO `sys_dict_data` VALUES ('22', '4', '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '授权操作');
INSERT INTO `sys_dict_data` VALUES ('23', '5', '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '导出操作');
INSERT INTO `sys_dict_data` VALUES ('24', '6', '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '导入操作');
INSERT INTO `sys_dict_data` VALUES ('25', '7', '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '强退操作');
INSERT INTO `sys_dict_data` VALUES ('26', '8', '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '生成操作');
INSERT INTO `sys_dict_data` VALUES ('27', '9', '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '清空操作');
INSERT INTO `sys_dict_data` VALUES ('28', '1', '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '正常状态');
INSERT INTO `sys_dict_data` VALUES ('29', '2', '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2026-03-16 14:02:21', '', null, '停用状态');
INSERT INTO `sys_dict_data` VALUES ('100', '0', '空闲', '0', 'park_space_status', null, 'primary', 'N', '0', 'admin', '2026-03-16 14:18:17', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('101', '0', '占用', '1', 'park_space_status', null, 'danger', 'N', '0', 'admin', '2026-03-16 14:18:32', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('102', '0', '维护', '2', 'park_space_status', null, 'warning', 'N', '0', 'admin', '2026-03-16 14:18:47', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('103', '0', '正常', '0', 'park_area_status', null, 'primary', 'N', '0', 'admin', '2026-03-16 14:21:55', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('104', '0', '停用', '1', 'park_area_status', null, 'danger', 'N', '0', 'admin', '2026-03-16 14:22:07', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('105', '0', '普通', '0', 'park_space_type', null, 'primary', 'N', '0', 'admin', '2026-03-16 14:22:40', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('106', '0', '新能源', '1', 'park_space_type', null, 'success', 'N', '0', 'admin', '2026-03-16 14:22:49', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('107', '0', '子母车位', '2', 'park_space_type', null, 'warning', 'N', '0', 'admin', '2026-03-16 14:23:00', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('108', '0', '临时车', '0', 'park_vehicle_type', null, 'info', 'N', '0', 'admin', '2026-03-16 14:23:35', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('109', '0', '月租车', '1', 'park_vehicle_type', null, 'success', 'N', '0', 'admin', '2026-03-16 14:23:45', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('110', '0', '免费车', '2', 'park_vehicle_type', null, 'warning', 'N', '0', 'admin', '2026-03-16 14:23:54', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('111', '0', '场内', '0', 'park_record_status', null, 'primary', 'N', '0', 'admin', '2026-03-16 14:24:18', 'admin', '2026-03-16 14:24:33', null);
INSERT INTO `sys_dict_data` VALUES ('112', '0', '已出场', '1', 'park_record_status', null, 'success', 'N', '0', 'admin', '2026-03-16 14:24:29', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('113', '0', '未支付', '0', 'park_pay_status', null, 'danger', 'N', '0', 'admin', '2026-03-16 14:24:59', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('114', '0', '已支付', '1', 'park_pay_status', null, 'success', 'N', '0', 'admin', '2026-03-16 14:25:11', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('115', '0', '已退款', '2', 'park_pay_status', null, 'warning', 'N', '0', 'admin', '2026-03-16 14:25:22', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('116', '0', '微信', '1', 'park_pay_method', null, 'success', 'N', '0', 'admin', '2026-03-16 14:25:50', 'admin', '2026-03-16 15:14:43', null);
INSERT INTO `sys_dict_data` VALUES ('117', '0', '支付宝', '2', 'park_pay_method', null, 'primary', 'N', '0', 'admin', '2026-03-16 14:26:03', 'admin', '2026-03-16 14:26:24', null);
INSERT INTO `sys_dict_data` VALUES ('118', '0', '现金', '3', 'park_pay_method', null, 'info', 'N', '0', 'admin', '2026-03-16 14:26:12', 'admin', '2026-03-16 14:26:28', null);
INSERT INTO `sys_dict_data` VALUES ('119', '0', '未知', '0', 'sell_customer_gender', null, 'warning', 'N', '0', 'admin', '2026-03-16 19:00:25', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('120', '0', '男', '1', 'sell_customer_gender', null, 'success', 'N', '0', 'admin', '2026-03-16 19:00:32', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('121', '0', '女', '2', 'sell_customer_gender', null, 'primary', 'N', '0', 'admin', '2026-03-16 19:00:41', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('122', '0', '正常', '0', 'park_booth_status', null, 'success', 'N', '0', 'admin', '2026-03-19 10:04:16', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('123', '0', '停用', '1', 'park_booth_status', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:04:31', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('125', '0', '正常', '0', 'park_shift_status', null, 'success', 'N', '0', 'admin', '2026-03-19 10:07:05', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('126', '0', '停用', '1', 'park_shift_status', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:07:17', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('127', '0', '收费', '1', 'park_staff_type', null, 'primary', 'N', '0', 'admin', '2026-03-19 10:08:17', 'admin', '2026-03-19 10:08:37', null);
INSERT INTO `sys_dict_data` VALUES ('128', '0', '保安', '2', 'park_staff_type', null, 'success', 'N', '0', 'admin', '2026-03-19 10:08:23', 'admin', '2026-03-19 10:08:39', null);
INSERT INTO `sys_dict_data` VALUES ('129', '0', '维修员', '3', 'park_staff_type', null, 'info', 'N', '0', 'admin', '2026-03-19 10:08:30', 'admin', '2026-03-19 10:08:42', null);
INSERT INTO `sys_dict_data` VALUES ('130', '0', '在职', '0', 'park_staff_stauts', null, 'success', 'N', '0', 'admin', '2026-03-19 10:09:21', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('131', '0', '离职', '1', 'park_staff_stauts', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:09:31', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('132', '0', '正常', '0', 'park_package_status', null, 'success', 'N', '0', 'admin', '2026-03-19 10:51:51', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('133', '0', '停用', '1', 'park_package_status', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:51:58', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('134', '0', '有效', '0', 'park_register_stauts', null, 'success', 'N', '0', 'admin', '2026-03-19 10:53:43', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('135', '0', '过期', '1', 'park_register_stauts', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:53:49', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('136', '0', '启用', '0', 'park_roster_status', null, 'success', 'N', '0', 'admin', '2026-03-19 10:56:01', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('137', '0', '禁用', '1', 'park_roster_status', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:56:12', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('138', '0', '白名单', '1', 'park_roster_type', null, 'success', 'N', '0', 'admin', '2026-03-19 10:56:58', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('139', '0', '黑名单', '2', 'park_roster_type', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:57:04', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('140', '0', '金额减免', '1', 'park_coupon_type', null, 'primary', 'N', '0', 'admin', '2026-03-19 10:57:57', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('141', '0', '时间减免', '2', 'park_coupon_type', null, 'info', 'N', '0', 'admin', '2026-03-19 10:58:10', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('142', '0', '全免', '3', 'park_coupon_type', null, 'success', 'N', '0', 'admin', '2026-03-19 10:58:18', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('143', '0', '未使用', '0', 'park_is_used', null, 'primary', 'N', '0', 'admin', '2026-03-19 10:59:07', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('144', '0', '已使用', '1', 'park_is_used', null, 'info', 'N', '0', 'admin', '2026-03-19 10:59:16', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('145', '0', '已过期', '2', 'park_is_used', null, 'danger', 'N', '0', 'admin', '2026-03-19 10:59:25', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('146', '0', '正常', '0', 'park_customer_status', null, 'success', 'N', '0', 'admin', '2026-03-19 11:15:34', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('147', '0', '冻结', '1', 'park_customer_status', null, 'danger', 'N', '0', 'admin', '2026-03-19 11:15:41', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('148', '0', '否', '0', 'park_vehicle_status', null, 'primary', 'N', '0', 'admin', '2026-03-19 11:16:41', '', null, null);
INSERT INTO `sys_dict_data` VALUES ('149', '0', '是', '1', 'park_vehicle_status', null, 'success', 'N', '0', 'admin', '2026-03-19 11:16:47', '', null, null);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type` (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`),
  UNIQUE KEY `dict_type` (`dict_type`)
) ENGINE=InnoDB AUTO_INCREMENT=121 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典类型表';

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES ('1', '用户性别', 'sys_user_sex', '0', 'admin', '2026-03-16 14:02:21', '', null, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES ('2', '菜单状态', 'sys_show_hide', '0', 'admin', '2026-03-16 14:02:21', '', null, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES ('3', '系统开关', 'sys_normal_disable', '0', 'admin', '2026-03-16 14:02:21', '', null, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES ('4', '任务状态', 'sys_job_status', '0', 'admin', '2026-03-16 14:02:21', '', null, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES ('5', '任务分组', 'sys_job_group', '0', 'admin', '2026-03-16 14:02:21', '', null, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES ('6', '系统是否', 'sys_yes_no', '0', 'admin', '2026-03-16 14:02:21', '', null, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES ('7', '通知类型', 'sys_notice_type', '0', 'admin', '2026-03-16 14:02:21', '', null, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES ('8', '通知状态', 'sys_notice_status', '0', 'admin', '2026-03-16 14:02:21', '', null, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES ('9', '操作类型', 'sys_oper_type', '0', 'admin', '2026-03-16 14:02:21', '', null, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES ('10', '系统状态', 'sys_common_status', '0', 'admin', '2026-03-16 14:02:21', '', null, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES ('100', '车位状态', 'park_space_status', '0', 'admin', '2026-03-16 14:16:44', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('101', '区域状态', 'park_area_status', '0', 'admin', '2026-03-16 14:21:41', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('102', '车位类型', 'park_space_type', '0', 'admin', '2026-03-16 14:22:28', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('103', '车辆类型', 'park_vehicle_type', '0', 'admin', '2026-03-16 14:23:17', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('104', '进出状态', 'park_record_status', '0', 'admin', '2026-03-16 14:24:07', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('105', '支付状态', 'park_pay_status', '0', 'admin', '2026-03-16 14:24:47', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('106', '支付方式', 'park_pay_method', '0', 'admin', '2026-03-16 14:25:38', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('107', '顾客性别', 'sell_customer_gender', '0', 'admin', '2026-03-16 18:59:52', 'admin', '2026-03-16 19:01:32', null);
INSERT INTO `sys_dict_type` VALUES ('108', '岗亭状态', 'park_booth_status', '0', 'admin', '2026-03-19 10:03:52', 'admin', '2026-03-19 10:03:56', null);
INSERT INTO `sys_dict_type` VALUES ('110', '排班状态', 'park_shift_status', '0', 'admin', '2026-03-19 10:06:47', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('111', '员工类型', 'park_staff_type', '0', 'admin', '2026-03-19 10:07:59', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('112', '员工状态', 'park_staff_stauts', '0', 'admin', '2026-03-19 10:09:09', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('113', '停车套餐状态', 'park_package_status', '0', 'admin', '2026-03-19 10:51:30', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('114', '车辆登记状态', 'park_register_stauts', '0', 'admin', '2026-03-19 10:53:29', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('115', '车辆安防状态', 'park_roster_status', '0', 'admin', '2026-03-19 10:55:41', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('116', '名单类型', 'park_roster_type', '0', 'admin', '2026-03-19 10:56:41', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('117', '停车优惠类型', 'park_coupon_type', '0', 'admin', '2026-03-19 10:57:38', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('118', '停车优惠使用状态', 'park_is_used', '0', 'admin', '2026-03-19 10:58:51', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('119', '车主信息状态', 'park_customer_status', '0', 'admin', '2026-03-19 11:15:23', '', null, null);
INSERT INTO `sys_dict_type` VALUES ('120', '是否默认车辆', 'park_vehicle_status', '0', 'admin', '2026-03-19 11:16:29', '', null, null);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job` (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) COLLATE utf8mb4_general_ci DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务调度表';

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES ('1', '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_job` VALUES ('2', '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_job` VALUES ('3', '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2026-03-16 14:02:21', '', null, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log` (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日志信息',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务调度日志表';

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor` (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作系统',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`),
  KEY `idx_sys_logininfor_s` (`status`),
  KEY `idx_sys_logininfor_lt` (`login_time`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统访问记录';

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES ('100', 'admin', '127.0.0.1', '内网IP', 'Chrome 145', 'Windows10', '0', '登录成功', '2026-03-16 14:12:32');
INSERT INTO `sys_logininfor` VALUES ('101', 'admin', '127.0.0.1', '内网IP', 'Chrome 145', 'Windows10', '0', '登录成功', '2026-03-16 18:58:09');
INSERT INTO `sys_logininfor` VALUES ('102', 'admin', '127.0.0.1', '内网IP', 'Chrome 145', 'Windows10', '0', '登录成功', '2026-03-17 13:37:15');
INSERT INTO `sys_logininfor` VALUES ('103', 'admin', '127.0.0.1', '内网IP', 'Chrome 145', 'Windows10', '1', '验证码错误', '2026-03-17 13:37:15');
INSERT INTO `sys_logininfor` VALUES ('104', 'admin', '127.0.0.1', '内网IP', 'Chrome 145', 'Windows10', '0', '登录成功', '2026-03-18 09:01:48');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint DEFAULT '0' COMMENT '父菜单ID',
  `order_num` int DEFAULT '0' COMMENT '显示顺序',
  `path` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由名称',
  `is_frame` int DEFAULT '1' COMMENT '是否为外链（0是 1否）',
  `is_cache` int DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2154 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单权限表';

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES ('1', '系统管理', '0', '1', 'system', null, '', '', '1', '0', 'M', '0', '0', '', 'system', 'admin', '2026-03-16 14:02:21', '', null, '系统管理目录');
INSERT INTO `sys_menu` VALUES ('2', '系统监控', '0', '2', 'monitor', null, '', '', '1', '0', 'M', '0', '0', '', 'monitor', 'admin', '2026-03-16 14:02:21', '', null, '系统监控目录');
INSERT INTO `sys_menu` VALUES ('3', '系统工具', '0', '3', 'tool', null, '', '', '1', '0', 'M', '0', '0', '', 'tool', 'admin', '2026-03-16 14:02:21', '', null, '系统工具目录');
INSERT INTO `sys_menu` VALUES ('4', '若依官网', '0', '4', 'http://ruoyi.vip', null, '', '', '0', '0', 'M', '0', '0', '', 'guide', 'admin', '2026-03-16 14:02:21', '', null, '若依官网地址');
INSERT INTO `sys_menu` VALUES ('100', '用户管理', '1', '1', 'user', 'system/user/index', '', '', '1', '0', 'C', '0', '0', 'system:user:list', 'user', 'admin', '2026-03-16 14:02:21', '', null, '用户管理菜单');
INSERT INTO `sys_menu` VALUES ('101', '角色管理', '1', '2', 'role', 'system/role/index', '', '', '1', '0', 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2026-03-16 14:02:21', '', null, '角色管理菜单');
INSERT INTO `sys_menu` VALUES ('102', '菜单管理', '1', '3', 'menu', 'system/menu/index', '', '', '1', '0', 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2026-03-16 14:02:21', '', null, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES ('103', '部门管理', '1', '4', 'dept', 'system/dept/index', '', '', '1', '0', 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2026-03-16 14:02:21', '', null, '部门管理菜单');
INSERT INTO `sys_menu` VALUES ('104', '岗位管理', '1', '5', 'post', 'system/post/index', '', '', '1', '0', 'C', '0', '0', 'system:post:list', 'post', 'admin', '2026-03-16 14:02:21', '', null, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES ('105', '字典管理', '1', '6', 'dict', 'system/dict/index', '', '', '1', '0', 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2026-03-16 14:02:21', '', null, '字典管理菜单');
INSERT INTO `sys_menu` VALUES ('106', '参数设置', '1', '7', 'config', 'system/config/index', '', '', '1', '0', 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2026-03-16 14:02:21', '', null, '参数设置菜单');
INSERT INTO `sys_menu` VALUES ('107', '通知公告', '1', '8', 'notice', 'system/notice/index', '', '', '1', '0', 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2026-03-16 14:02:21', '', null, '通知公告菜单');
INSERT INTO `sys_menu` VALUES ('108', '日志管理', '1', '9', 'log', '', '', '', '1', '0', 'M', '0', '0', '', 'log', 'admin', '2026-03-16 14:02:21', '', null, '日志管理菜单');
INSERT INTO `sys_menu` VALUES ('109', '在线用户', '2', '1', 'online', 'monitor/online/index', '', '', '1', '0', 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2026-03-16 14:02:21', '', null, '在线用户菜单');
INSERT INTO `sys_menu` VALUES ('110', '定时任务', '2', '2', 'job', 'monitor/job/index', '', '', '1', '0', 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2026-03-16 14:02:21', '', null, '定时任务菜单');
INSERT INTO `sys_menu` VALUES ('111', '数据监控', '2', '3', 'druid', 'monitor/druid/index', '', '', '1', '0', 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2026-03-16 14:02:21', '', null, '数据监控菜单');
INSERT INTO `sys_menu` VALUES ('112', '服务监控', '2', '4', 'server', 'monitor/server/index', '', '', '1', '0', 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2026-03-16 14:02:21', '', null, '服务监控菜单');
INSERT INTO `sys_menu` VALUES ('113', '缓存监控', '2', '5', 'cache', 'monitor/cache/index', '', '', '1', '0', 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2026-03-16 14:02:21', '', null, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES ('114', '缓存列表', '2', '6', 'cacheList', 'monitor/cache/list', '', '', '1', '0', 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2026-03-16 14:02:21', '', null, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES ('115', '表单构建', '3', '1', 'build', 'tool/build/index', '', '', '1', '0', 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2026-03-16 14:02:21', '', null, '表单构建菜单');
INSERT INTO `sys_menu` VALUES ('116', '代码生成', '3', '2', 'gen', 'tool/gen/index', '', '', '1', '0', 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2026-03-16 14:02:21', '', null, '代码生成菜单');
INSERT INTO `sys_menu` VALUES ('117', '系统接口', '3', '3', 'swagger', 'tool/swagger/index', '', '', '1', '0', 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2026-03-16 14:02:21', '', null, '系统接口菜单');
INSERT INTO `sys_menu` VALUES ('500', '操作日志', '108', '1', 'operlog', 'monitor/operlog/index', '', '', '1', '0', 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2026-03-16 14:02:21', '', null, '操作日志菜单');
INSERT INTO `sys_menu` VALUES ('501', '登录日志', '108', '2', 'logininfor', 'monitor/logininfor/index', '', '', '1', '0', 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2026-03-16 14:02:21', '', null, '登录日志菜单');
INSERT INTO `sys_menu` VALUES ('1000', '用户查询', '100', '1', '', '', '', '', '1', '0', 'F', '0', '0', 'system:user:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1001', '用户新增', '100', '2', '', '', '', '', '1', '0', 'F', '0', '0', 'system:user:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1002', '用户修改', '100', '3', '', '', '', '', '1', '0', 'F', '0', '0', 'system:user:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1003', '用户删除', '100', '4', '', '', '', '', '1', '0', 'F', '0', '0', 'system:user:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1004', '用户导出', '100', '5', '', '', '', '', '1', '0', 'F', '0', '0', 'system:user:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1005', '用户导入', '100', '6', '', '', '', '', '1', '0', 'F', '0', '0', 'system:user:import', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1006', '重置密码', '100', '7', '', '', '', '', '1', '0', 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1007', '角色查询', '101', '1', '', '', '', '', '1', '0', 'F', '0', '0', 'system:role:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1008', '角色新增', '101', '2', '', '', '', '', '1', '0', 'F', '0', '0', 'system:role:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1009', '角色修改', '101', '3', '', '', '', '', '1', '0', 'F', '0', '0', 'system:role:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1010', '角色删除', '101', '4', '', '', '', '', '1', '0', 'F', '0', '0', 'system:role:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1011', '角色导出', '101', '5', '', '', '', '', '1', '0', 'F', '0', '0', 'system:role:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1012', '菜单查询', '102', '1', '', '', '', '', '1', '0', 'F', '0', '0', 'system:menu:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1013', '菜单新增', '102', '2', '', '', '', '', '1', '0', 'F', '0', '0', 'system:menu:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1014', '菜单修改', '102', '3', '', '', '', '', '1', '0', 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1015', '菜单删除', '102', '4', '', '', '', '', '1', '0', 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1016', '部门查询', '103', '1', '', '', '', '', '1', '0', 'F', '0', '0', 'system:dept:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1017', '部门新增', '103', '2', '', '', '', '', '1', '0', 'F', '0', '0', 'system:dept:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1018', '部门修改', '103', '3', '', '', '', '', '1', '0', 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1019', '部门删除', '103', '4', '', '', '', '', '1', '0', 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1020', '岗位查询', '104', '1', '', '', '', '', '1', '0', 'F', '0', '0', 'system:post:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1021', '岗位新增', '104', '2', '', '', '', '', '1', '0', 'F', '0', '0', 'system:post:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1022', '岗位修改', '104', '3', '', '', '', '', '1', '0', 'F', '0', '0', 'system:post:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1023', '岗位删除', '104', '4', '', '', '', '', '1', '0', 'F', '0', '0', 'system:post:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1024', '岗位导出', '104', '5', '', '', '', '', '1', '0', 'F', '0', '0', 'system:post:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1025', '字典查询', '105', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:dict:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1026', '字典新增', '105', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:dict:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1027', '字典修改', '105', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1028', '字典删除', '105', '4', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1029', '字典导出', '105', '5', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:dict:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1030', '参数查询', '106', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:config:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1031', '参数新增', '106', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:config:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1032', '参数修改', '106', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:config:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1033', '参数删除', '106', '4', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:config:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1034', '参数导出', '106', '5', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:config:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1035', '公告查询', '107', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:notice:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1036', '公告新增', '107', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:notice:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1037', '公告修改', '107', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1038', '公告删除', '107', '4', '#', '', '', '', '1', '0', 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1039', '操作查询', '500', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1040', '操作删除', '500', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1041', '日志导出', '500', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1042', '登录查询', '501', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1043', '登录删除', '501', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1044', '日志导出', '501', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1045', '账户解锁', '501', '4', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1046', '在线查询', '109', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1047', '批量强退', '109', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1048', '单条强退', '109', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1049', '任务查询', '110', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1050', '任务新增', '110', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1051', '任务修改', '110', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1052', '任务删除', '110', '4', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1053', '状态修改', '110', '5', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1054', '任务导出', '110', '6', '#', '', '', '', '1', '0', 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1055', '生成查询', '116', '1', '#', '', '', '', '1', '0', 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1056', '生成修改', '116', '2', '#', '', '', '', '1', '0', 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1057', '生成删除', '116', '3', '#', '', '', '', '1', '0', 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1058', '导入代码', '116', '4', '#', '', '', '', '1', '0', 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1059', '预览代码', '116', '5', '#', '', '', '', '1', '0', 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('1060', '生成代码', '116', '6', '#', '', '', '', '1', '0', 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('2000', '停车场管理', '0', '0', 'parking', null, null, '', '1', '0', 'M', '0', '0', null, 'guide', 'admin', '2026-03-16 14:42:06', '', null, '');
INSERT INTO `sys_menu` VALUES ('2037', '区域管理', '2000', '1', 'area', 'parking/area/index', null, '', '1', '0', 'C', '0', '0', 'parking:area:list', 'list', 'admin', '2026-03-16 14:52:56', 'admin', '2026-03-16 19:22:22', '区域管理菜单');
INSERT INTO `sys_menu` VALUES ('2038', '区域管理查询', '2037', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:area:query', '#', 'admin', '2026-03-16 14:52:56', '', null, '');
INSERT INTO `sys_menu` VALUES ('2039', '区域管理新增', '2037', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:area:add', '#', 'admin', '2026-03-16 14:52:56', '', null, '');
INSERT INTO `sys_menu` VALUES ('2040', '区域管理修改', '2037', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:area:edit', '#', 'admin', '2026-03-16 14:52:56', '', null, '');
INSERT INTO `sys_menu` VALUES ('2041', '区域管理删除', '2037', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:area:remove', '#', 'admin', '2026-03-16 14:52:56', '', null, '');
INSERT INTO `sys_menu` VALUES ('2042', '区域管理导出', '2037', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:area:export', '#', 'admin', '2026-03-16 14:52:56', '', null, '');
INSERT INTO `sys_menu` VALUES ('2043', '订单管理', '2000', '1', 'order', 'parking/order/index', null, '', '1', '0', 'C', '0', '0', 'parking:order:list', 'money', 'admin', '2026-03-16 14:53:17', 'admin', '2026-03-16 19:22:33', '订单管理菜单');
INSERT INTO `sys_menu` VALUES ('2044', '订单管理查询', '2043', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:order:query', '#', 'admin', '2026-03-16 14:53:17', '', null, '');
INSERT INTO `sys_menu` VALUES ('2045', '订单管理新增', '2043', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:order:add', '#', 'admin', '2026-03-16 14:53:17', '', null, '');
INSERT INTO `sys_menu` VALUES ('2046', '订单管理修改', '2043', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:order:edit', '#', 'admin', '2026-03-16 14:53:17', '', null, '');
INSERT INTO `sys_menu` VALUES ('2047', '订单管理删除', '2043', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:order:remove', '#', 'admin', '2026-03-16 14:53:17', '', null, '');
INSERT INTO `sys_menu` VALUES ('2048', '订单管理导出', '2043', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:order:export', '#', 'admin', '2026-03-16 14:53:17', '', null, '');
INSERT INTO `sys_menu` VALUES ('2049', '进出记录', '2000', '1', 'record', 'parking/record/index', null, '', '1', '0', 'C', '0', '0', 'parking:record:list', 'enter', 'admin', '2026-03-16 14:53:25', 'admin', '2026-03-16 19:22:40', '进出记录菜单');
INSERT INTO `sys_menu` VALUES ('2050', '进出记录查询', '2049', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:record:query', '#', 'admin', '2026-03-16 14:53:25', '', null, '');
INSERT INTO `sys_menu` VALUES ('2051', '进出记录新增', '2049', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:record:add', '#', 'admin', '2026-03-16 14:53:25', '', null, '');
INSERT INTO `sys_menu` VALUES ('2052', '进出记录修改', '2049', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:record:edit', '#', 'admin', '2026-03-16 14:53:25', '', null, '');
INSERT INTO `sys_menu` VALUES ('2053', '进出记录删除', '2049', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:record:remove', '#', 'admin', '2026-03-16 14:53:25', '', null, '');
INSERT INTO `sys_menu` VALUES ('2054', '进出记录导出', '2049', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:record:export', '#', 'admin', '2026-03-16 14:53:25', '', null, '');
INSERT INTO `sys_menu` VALUES ('2055', '车位管理', '2000', '1', 'space', 'parking/space/index', null, '', '1', '0', 'C', '0', '0', 'parking:space:list', 'excel', 'admin', '2026-03-16 14:53:31', 'admin', '2026-03-16 19:22:46', '车位管理菜单');
INSERT INTO `sys_menu` VALUES ('2056', '车位管理查询', '2055', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:space:query', '#', 'admin', '2026-03-16 14:53:31', '', null, '');
INSERT INTO `sys_menu` VALUES ('2057', '车位管理新增', '2055', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:space:add', '#', 'admin', '2026-03-16 14:53:31', '', null, '');
INSERT INTO `sys_menu` VALUES ('2058', '车位管理修改', '2055', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:space:edit', '#', 'admin', '2026-03-16 14:53:31', '', null, '');
INSERT INTO `sys_menu` VALUES ('2059', '车位管理删除', '2055', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:space:remove', '#', 'admin', '2026-03-16 14:53:31', '', null, '');
INSERT INTO `sys_menu` VALUES ('2060', '车位管理导出', '2055', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:space:export', '#', 'admin', '2026-03-16 14:53:31', '', null, '');
INSERT INTO `sys_menu` VALUES ('2061', '车辆管理', '2000', '1', 'vehicle', 'parking/vehicle/index', null, '', '1', '0', 'C', '0', '0', 'parking:vehicle:list', 'druid', 'admin', '2026-03-16 14:53:37', 'admin', '2026-03-16 19:23:12', '车辆管理菜单');
INSERT INTO `sys_menu` VALUES ('2062', '车辆管理查询', '2061', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:vehicle:query', '#', 'admin', '2026-03-16 14:53:37', '', null, '');
INSERT INTO `sys_menu` VALUES ('2063', '车辆管理新增', '2061', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:vehicle:add', '#', 'admin', '2026-03-16 14:53:37', '', null, '');
INSERT INTO `sys_menu` VALUES ('2064', '车辆管理修改', '2061', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:vehicle:edit', '#', 'admin', '2026-03-16 14:53:37', '', null, '');
INSERT INTO `sys_menu` VALUES ('2065', '车辆管理删除', '2061', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:vehicle:remove', '#', 'admin', '2026-03-16 14:53:37', '', null, '');
INSERT INTO `sys_menu` VALUES ('2066', '车辆管理导出', '2061', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:vehicle:export', '#', 'admin', '2026-03-16 14:53:37', '', null, '');
INSERT INTO `sys_menu` VALUES ('2073', '客户信息', '0', '0', 'custromer', null, null, '', '1', '0', 'M', '0', '0', null, 'peoples', 'admin', '2026-03-16 19:10:04', '', null, '');
INSERT INTO `sys_menu` VALUES ('2098', '岗亭信息', '2122', '1', 'booth', 'parking/booth/index', null, '', '1', '0', 'C', '0', '0', 'parking:booth:list', 'clipboard', 'admin', '2026-03-19 10:32:19', 'admin', '2026-03-19 10:39:05', '岗亭信息菜单');
INSERT INTO `sys_menu` VALUES ('2099', '岗亭信息查询', '2098', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:booth:query', '#', 'admin', '2026-03-19 10:32:19', '', null, '');
INSERT INTO `sys_menu` VALUES ('2100', '岗亭信息新增', '2098', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:booth:add', '#', 'admin', '2026-03-19 10:32:19', '', null, '');
INSERT INTO `sys_menu` VALUES ('2101', '岗亭信息修改', '2098', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:booth:edit', '#', 'admin', '2026-03-19 10:32:19', '', null, '');
INSERT INTO `sys_menu` VALUES ('2102', '岗亭信息删除', '2098', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:booth:remove', '#', 'admin', '2026-03-19 10:32:19', '', null, '');
INSERT INTO `sys_menu` VALUES ('2103', '岗亭信息导出', '2098', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:booth:export', '#', 'admin', '2026-03-19 10:32:19', '', null, '');
INSERT INTO `sys_menu` VALUES ('2104', '员工排班', '2122', '1', 'schedule', 'parking/schedule/index', null, '', '1', '0', 'C', '0', '0', 'parking:schedule:list', 'dict', 'admin', '2026-03-19 10:32:24', 'admin', '2026-03-19 10:39:11', '员工排班菜单');
INSERT INTO `sys_menu` VALUES ('2105', '员工排班查询', '2104', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:schedule:query', '#', 'admin', '2026-03-19 10:32:24', '', null, '');
INSERT INTO `sys_menu` VALUES ('2106', '员工排班新增', '2104', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:schedule:add', '#', 'admin', '2026-03-19 10:32:24', '', null, '');
INSERT INTO `sys_menu` VALUES ('2107', '员工排班修改', '2104', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:schedule:edit', '#', 'admin', '2026-03-19 10:32:24', '', null, '');
INSERT INTO `sys_menu` VALUES ('2108', '员工排班删除', '2104', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:schedule:remove', '#', 'admin', '2026-03-19 10:32:24', '', null, '');
INSERT INTO `sys_menu` VALUES ('2109', '员工排班导出', '2104', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:schedule:export', '#', 'admin', '2026-03-19 10:32:24', '', null, '');
INSERT INTO `sys_menu` VALUES ('2110', '班次信息', '2122', '1', 'shift', 'parking/shift/index', null, '', '1', '0', 'C', '0', '0', 'parking:shift:list', 'log', 'admin', '2026-03-19 10:32:29', 'admin', '2026-03-19 10:39:19', '班次信息菜单');
INSERT INTO `sys_menu` VALUES ('2111', '班次信息查询', '2110', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:shift:query', '#', 'admin', '2026-03-19 10:32:29', '', null, '');
INSERT INTO `sys_menu` VALUES ('2112', '班次信息新增', '2110', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:shift:add', '#', 'admin', '2026-03-19 10:32:29', '', null, '');
INSERT INTO `sys_menu` VALUES ('2113', '班次信息修改', '2110', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:shift:edit', '#', 'admin', '2026-03-19 10:32:29', '', null, '');
INSERT INTO `sys_menu` VALUES ('2114', '班次信息删除', '2110', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:shift:remove', '#', 'admin', '2026-03-19 10:32:29', '', null, '');
INSERT INTO `sys_menu` VALUES ('2115', '班次信息导出', '2110', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:shift:export', '#', 'admin', '2026-03-19 10:32:29', '', null, '');
INSERT INTO `sys_menu` VALUES ('2116', '停车场员工', '2122', '1', 'staff', 'parking/staff/index', null, '', '1', '0', 'C', '0', '0', 'parking:staff:list', 'tree-table', 'admin', '2026-03-19 10:32:34', 'admin', '2026-03-19 10:39:26', '停车场员工菜单');
INSERT INTO `sys_menu` VALUES ('2117', '停车场员工查询', '2116', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:staff:query', '#', 'admin', '2026-03-19 10:32:34', '', null, '');
INSERT INTO `sys_menu` VALUES ('2118', '停车场员工新增', '2116', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:staff:add', '#', 'admin', '2026-03-19 10:32:34', '', null, '');
INSERT INTO `sys_menu` VALUES ('2119', '停车场员工修改', '2116', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:staff:edit', '#', 'admin', '2026-03-19 10:32:34', '', null, '');
INSERT INTO `sys_menu` VALUES ('2120', '停车场员工删除', '2116', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:staff:remove', '#', 'admin', '2026-03-19 10:32:34', '', null, '');
INSERT INTO `sys_menu` VALUES ('2121', '停车场员工导出', '2116', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:staff:export', '#', 'admin', '2026-03-19 10:32:34', '', null, '');
INSERT INTO `sys_menu` VALUES ('2122', '员工与排班', '0', '0', 'kkk', null, null, '', '1', '0', 'M', '0', '0', null, 'druid', 'admin', '2026-03-19 10:36:47', '', null, '');
INSERT INTO `sys_menu` VALUES ('2123', '停车管理', '0', '0', 'aaa', null, null, '', '1', '0', 'M', '0', '0', null, 'tree', 'admin', '2026-03-19 11:01:21', '', null, '');
INSERT INTO `sys_menu` VALUES ('2124', '停车优惠券', '2123', '1', 'coupon', 'parking/coupon/index', null, '', '1', '0', 'C', '0', '0', 'parking:coupon:list', '#', 'admin', '2026-03-19 11:11:16', '', null, '停车优惠券菜单');
INSERT INTO `sys_menu` VALUES ('2125', '停车优惠券查询', '2124', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:coupon:query', '#', 'admin', '2026-03-19 11:11:16', '', null, '');
INSERT INTO `sys_menu` VALUES ('2126', '停车优惠券新增', '2124', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:coupon:add', '#', 'admin', '2026-03-19 11:11:16', '', null, '');
INSERT INTO `sys_menu` VALUES ('2127', '停车优惠券修改', '2124', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:coupon:edit', '#', 'admin', '2026-03-19 11:11:16', '', null, '');
INSERT INTO `sys_menu` VALUES ('2128', '停车优惠券删除', '2124', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:coupon:remove', '#', 'admin', '2026-03-19 11:11:16', '', null, '');
INSERT INTO `sys_menu` VALUES ('2129', '停车优惠券导出', '2124', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:coupon:export', '#', 'admin', '2026-03-19 11:11:16', '', null, '');
INSERT INTO `sys_menu` VALUES ('2130', '停车套餐规则', '2123', '1', 'package', 'parking/package/index', null, '', '1', '0', 'C', '0', '0', 'parking:package:list', '#', 'admin', '2026-03-19 11:11:22', '', null, '停车套餐规则菜单');
INSERT INTO `sys_menu` VALUES ('2131', '停车套餐规则查询', '2130', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:package:query', '#', 'admin', '2026-03-19 11:11:22', '', null, '');
INSERT INTO `sys_menu` VALUES ('2132', '停车套餐规则新增', '2130', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:package:add', '#', 'admin', '2026-03-19 11:11:22', '', null, '');
INSERT INTO `sys_menu` VALUES ('2133', '停车套餐规则修改', '2130', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:package:edit', '#', 'admin', '2026-03-19 11:11:22', '', null, '');
INSERT INTO `sys_menu` VALUES ('2134', '停车套餐规则删除', '2130', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:package:remove', '#', 'admin', '2026-03-19 11:11:22', '', null, '');
INSERT INTO `sys_menu` VALUES ('2135', '停车套餐规则导出', '2130', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:package:export', '#', 'admin', '2026-03-19 11:11:22', '', null, '');
INSERT INTO `sys_menu` VALUES ('2136', '黑白名单', '2123', '1', 'roster', 'parking/roster/index', null, '', '1', '0', 'C', '0', '0', 'parking:roster:list', '#', 'admin', '2026-03-19 11:11:28', '', null, '黑白名单菜单');
INSERT INTO `sys_menu` VALUES ('2137', '黑白名单查询', '2136', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:roster:query', '#', 'admin', '2026-03-19 11:11:28', '', null, '');
INSERT INTO `sys_menu` VALUES ('2138', '黑白名单新增', '2136', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:roster:add', '#', 'admin', '2026-03-19 11:11:28', '', null, '');
INSERT INTO `sys_menu` VALUES ('2139', '黑白名单修改', '2136', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:roster:edit', '#', 'admin', '2026-03-19 11:11:28', '', null, '');
INSERT INTO `sys_menu` VALUES ('2140', '黑白名单删除', '2136', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:roster:remove', '#', 'admin', '2026-03-19 11:11:28', '', null, '');
INSERT INTO `sys_menu` VALUES ('2141', '黑白名单导出', '2136', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:roster:export', '#', 'admin', '2026-03-19 11:11:28', '', null, '');
INSERT INTO `sys_menu` VALUES ('2142', 'C端客户信息', '2073', '1', 'customer', 'parking/customer/index', null, '', '1', '0', 'C', '0', '0', 'parking:customer:list', '#', 'admin', '2026-03-19 11:20:45', '', null, 'C端客户信息菜单');
INSERT INTO `sys_menu` VALUES ('2143', 'C端客户信息查询', '2142', '1', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:customer:query', '#', 'admin', '2026-03-19 11:20:45', '', null, '');
INSERT INTO `sys_menu` VALUES ('2144', 'C端客户信息新增', '2142', '2', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:customer:add', '#', 'admin', '2026-03-19 11:20:45', '', null, '');
INSERT INTO `sys_menu` VALUES ('2145', 'C端客户信息修改', '2142', '3', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:customer:edit', '#', 'admin', '2026-03-19 11:20:45', '', null, '');
INSERT INTO `sys_menu` VALUES ('2146', 'C端客户信息删除', '2142', '4', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:customer:remove', '#', 'admin', '2026-03-19 11:20:45', '', null, '');
INSERT INTO `sys_menu` VALUES ('2147', 'C端客户信息导出', '2142', '5', '#', '', null, '', '1', '0', 'F', '0', '0', 'parking:customer:export', '#', 'admin', '2026-03-19 11:20:45', '', null, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice` (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob COMMENT '公告内容',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='通知公告表';

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES ('1', '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2026-03-16 14:02:21', '', null, '管理员');
INSERT INTO `sys_notice` VALUES ('2', '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2026-03-16 14:02:21', '', null, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log` (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '模块标题',
  `business_type` int DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求方式',
  `operator_type` int DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '返回参数',
  `status` int DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint DEFAULT '0' COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`),
  KEY `idx_sys_oper_log_bt` (`business_type`),
  KEY `idx_sys_oper_log_s` (`status`),
  KEY `idx_sys_oper_log_ot` (`oper_time`)
) ENGINE=InnoDB AUTO_INCREMENT=342 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='操作日志记录';

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES ('100', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"车位状态\",\"dictType\":\"park_space_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:16:44', '24');
INSERT INTO `sys_oper_log` VALUES ('101', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"空闲\",\"dictSort\":0,\"dictType\":\"park_space_status\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:18:17', '10');
INSERT INTO `sys_oper_log` VALUES ('102', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"占用\",\"dictSort\":0,\"dictType\":\"park_space_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:18:32', '9');
INSERT INTO `sys_oper_log` VALUES ('103', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"维护\",\"dictSort\":0,\"dictType\":\"park_space_status\",\"dictValue\":\"2\",\"listClass\":\"warning\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:18:47', '9');
INSERT INTO `sys_oper_log` VALUES ('104', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"区域状态\",\"dictType\":\"park_area_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:21:41', '8');
INSERT INTO `sys_oper_log` VALUES ('105', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"正常\",\"dictSort\":0,\"dictType\":\"park_area_status\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:21:55', '9');
INSERT INTO `sys_oper_log` VALUES ('106', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"停用\",\"dictSort\":0,\"dictType\":\"park_area_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:22:07', '10');
INSERT INTO `sys_oper_log` VALUES ('107', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"车位类型\",\"dictType\":\"park_space_type\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:22:28', '12');
INSERT INTO `sys_oper_log` VALUES ('108', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"普通\",\"dictSort\":0,\"dictType\":\"park_space_type\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:22:40', '9');
INSERT INTO `sys_oper_log` VALUES ('109', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"新能源\",\"dictSort\":0,\"dictType\":\"park_space_type\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:22:49', '8');
INSERT INTO `sys_oper_log` VALUES ('110', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"子母车位\",\"dictSort\":0,\"dictType\":\"park_space_type\",\"dictValue\":\"2\",\"listClass\":\"warning\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:23:00', '8');
INSERT INTO `sys_oper_log` VALUES ('111', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"车辆类型\",\"dictType\":\"park_vehicle_type\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:23:17', '7');
INSERT INTO `sys_oper_log` VALUES ('112', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"临时车\",\"dictSort\":0,\"dictType\":\"park_vehicle_type\",\"dictValue\":\"0\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:23:35', '8');
INSERT INTO `sys_oper_log` VALUES ('113', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"月租车\",\"dictSort\":0,\"dictType\":\"park_vehicle_type\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:23:45', '9');
INSERT INTO `sys_oper_log` VALUES ('114', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"免费车\",\"dictSort\":0,\"dictType\":\"park_vehicle_type\",\"dictValue\":\"2\",\"listClass\":\"warning\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:23:54', '7');
INSERT INTO `sys_oper_log` VALUES ('115', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"进出状态\",\"dictType\":\"park_record_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:24:07', '8');
INSERT INTO `sys_oper_log` VALUES ('116', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"场内\",\"dictSort\":0,\"dictType\":\"park_record_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:24:18', '9');
INSERT INTO `sys_oper_log` VALUES ('117', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已出场\",\"dictSort\":0,\"dictType\":\"park_record_status\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:24:29', '9');
INSERT INTO `sys_oper_log` VALUES ('118', '字典数据', '2', 'com.ruoyi.web.controller.system.SysDictDataController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:24:18\",\"default\":false,\"dictCode\":111,\"dictLabel\":\"场内\",\"dictSort\":0,\"dictType\":\"park_record_status\",\"dictValue\":\"0\",\"isDefault\":\"N\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:24:33', '10');
INSERT INTO `sys_oper_log` VALUES ('119', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"支付状态\",\"dictType\":\"park_pay_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:24:47', '8');
INSERT INTO `sys_oper_log` VALUES ('120', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未支付\",\"dictSort\":0,\"dictType\":\"park_pay_status\",\"dictValue\":\"0\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:24:59', '8');
INSERT INTO `sys_oper_log` VALUES ('121', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已支付\",\"dictSort\":0,\"dictType\":\"park_pay_status\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:25:11', '8');
INSERT INTO `sys_oper_log` VALUES ('122', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已退款\",\"dictSort\":0,\"dictType\":\"park_pay_status\",\"dictValue\":\"2\",\"listClass\":\"warning\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:25:22', '8');
INSERT INTO `sys_oper_log` VALUES ('123', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"支付方式\",\"dictType\":\"park_pay_method\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:25:38', '7');
INSERT INTO `sys_oper_log` VALUES ('124', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"微信\",\"dictSort\":0,\"dictType\":\"park_pay_method\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:25:50', '7');
INSERT INTO `sys_oper_log` VALUES ('125', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"支付宝\",\"dictSort\":0,\"dictType\":\"park_pay_method\",\"dictValue\":\"1\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:26:03', '6');
INSERT INTO `sys_oper_log` VALUES ('126', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"现金\",\"dictSort\":0,\"dictType\":\"park_pay_method\",\"dictValue\":\"2\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:26:12', '8');
INSERT INTO `sys_oper_log` VALUES ('127', '字典数据', '2', 'com.ruoyi.web.controller.system.SysDictDataController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:26:03\",\"default\":false,\"dictCode\":117,\"dictLabel\":\"支付宝\",\"dictSort\":0,\"dictType\":\"park_pay_method\",\"dictValue\":\"2\",\"isDefault\":\"N\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:26:24', '7');
INSERT INTO `sys_oper_log` VALUES ('128', '字典数据', '2', 'com.ruoyi.web.controller.system.SysDictDataController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:26:12\",\"default\":false,\"dictCode\":118,\"dictLabel\":\"现金\",\"dictSort\":0,\"dictType\":\"park_pay_method\",\"dictValue\":\"3\",\"isDefault\":\"N\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:26:28', '8');
INSERT INTO `sys_oper_log` VALUES ('129', '代码生成', '6', 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', '1', 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"park_order,park_area,park_space,park_vehicle\",\"tplWebType\":\"element-plus\"}', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:04', '128');
INSERT INTO `sys_oper_log` VALUES ('130', '代码生成', '6', 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', '1', 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"park_record\",\"tplWebType\":\"element-plus\"}', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:14', '31');
INSERT INTO `sys_oper_log` VALUES ('131', '代码生成', '3', 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', '1', 'admin', '研发部门', '/tool/gen/5', '127.0.0.1', '内网IP', '[5] ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:21', '11');
INSERT INTO `sys_oper_log` VALUES ('132', '代码生成', '3', 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', '1', 'admin', '研发部门', '/tool/gen/1', '127.0.0.1', '内网IP', '[1] ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:23', '7');
INSERT INTO `sys_oper_log` VALUES ('133', '代码生成', '3', 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', '1', 'admin', '研发部门', '/tool/gen/2', '127.0.0.1', '内网IP', '[2] ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:24', '7');
INSERT INTO `sys_oper_log` VALUES ('134', '代码生成', '3', 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', '1', 'admin', '研发部门', '/tool/gen/3', '127.0.0.1', '内网IP', '[3] ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:25', '7');
INSERT INTO `sys_oper_log` VALUES ('135', '代码生成', '3', 'com.ruoyi.generator.controller.GenController.remove()', 'DELETE', '1', 'admin', '研发部门', '/tool/gen/4', '127.0.0.1', '内网IP', '[4] ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:27', '8');
INSERT INTO `sys_oper_log` VALUES ('136', '代码生成', '6', 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', '1', 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"park_area,park_order,park_record,park_space,park_vehicle\",\"tplWebType\":\"element-plus\"}', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:28:34', '119');
INSERT INTO `sys_oper_log` VALUES ('137', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"space\",\"className\":\"ParkSpace\",\"columns\":[{\"capJavaField\":\"SpaceId\",\"columnComment\":\"车位ID\",\"columnId\":97,\"columnName\":\"space_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"spaceId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"AreaId\",\"columnComment\":\"所属区域ID\",\"columnId\":98,\"columnName\":\"area_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"areaId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SpaceNo\",\"columnComment\":\"车位编号(如A-001)\",\"columnId\":99,\"columnName\":\"space_no\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"spaceNo\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"SpaceType\",\"columnComment\":\"车位类型（0普通 1新能源 2子母车位）\",\"columnId\":100,\"columnName\":\"space_type\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:31:05', '41');
INSERT INTO `sys_oper_log` VALUES ('138', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"area\",\"className\":\"ParkArea\",\"columns\":[{\"capJavaField\":\"AreaId\",\"columnComment\":\"区域ID\",\"columnId\":61,\"columnName\":\"area_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"areaId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"AreaName\",\"columnComment\":\"区域名称(如A区, 地下车库)\",\"columnId\":62,\"columnName\":\"area_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"areaName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Capacity\",\"columnComment\":\"车位总数\",\"columnId\":63,\"columnName\":\"capacity\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"capacity\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"状态（0正常 1停用）\",\"columnId\":64,\"columnName\":\"status\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"park_area_status\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:33:58', '16');
INSERT INTO `sys_oper_log` VALUES ('139', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"vehicle\",\"className\":\"ParkVehicle\",\"columns\":[{\"capJavaField\":\"VehicleId\",\"columnComment\":\"车辆ID\",\"columnId\":108,\"columnName\":\"vehicle_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"vehicleId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LicensePlate\",\"columnComment\":\"车牌号码\",\"columnId\":109,\"columnName\":\"license_plate\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"licensePlate\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OwnerName\",\"columnComment\":\"车主姓名\",\"columnId\":110,\"columnName\":\"owner_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"ownerName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OwnerPhone\",\"columnComment\":\"车主手机号\",\"columnId\":111,\"columnName\":\"owner_phone\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:35:10', '20');
INSERT INTO `sys_oper_log` VALUES ('140', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"record\",\"className\":\"ParkRecord\",\"columns\":[{\"capJavaField\":\"RecordId\",\"columnComment\":\"记录ID\",\"columnId\":85,\"columnName\":\"record_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"recordId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LicensePlate\",\"columnComment\":\"车牌号码\",\"columnId\":86,\"columnName\":\"license_plate\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"licensePlate\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"EntryTime\",\"columnComment\":\"入场时间\",\"columnId\":87,\"columnName\":\"entry_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"entryTime\",\"javaType\":\"Date\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"EntryImage\",\"columnComment\":\"入场抓拍图片\",\"columnId\":88,\"columnName\":\"entry_image\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:35:46', '19');
INSERT INTO `sys_oper_log` VALUES ('141', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"ParkOrder\",\"columns\":[{\"capJavaField\":\"OrderId\",\"columnComment\":\"订单ID\",\"columnId\":71,\"columnName\":\"order_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"orderId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OrderNo\",\"columnComment\":\"订单流水号\",\"columnId\":72,\"columnName\":\"order_no\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"orderNo\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"RecordId\",\"columnComment\":\"关联进出记录ID\",\"columnId\":73,\"columnName\":\"record_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"recordId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LicensePlate\",\"columnComment\":\"车牌号码\",\"columnId\":74,\"columnName\":\"license_plate\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:36:47', '23');
INSERT INTO `sys_oper_log` VALUES ('142', '菜单管理', '1', 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"guide\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"停车场管理\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"parking\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 14:42:06', '45');
INSERT INTO `sys_oper_log` VALUES ('143', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"park_area,park_order,park_record,park_space,park_vehicle\"}', null, '0', null, '2026-03-16 14:43:34', '500');
INSERT INTO `sys_oper_log` VALUES ('144', '区域管理', '1', 'com.ruoyi.parking.controller.ParkAreaController.add()', 'POST', '1', 'admin', '研发部门', '/parking/area', '127.0.0.1', '内网IP', '{\"areaId\":100,\"areaName\":\"aaa\",\"createTime\":\"2026-03-16 15:00:04\",\"params\":{}} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:00:04', '185');
INSERT INTO `sys_oper_log` VALUES ('145', '区域管理', '2', 'com.ruoyi.parking.controller.ParkAreaController.edit()', 'PUT', '1', 'admin', '研发部门', '/parking/area', '127.0.0.1', '内网IP', '{\"areaId\":100,\"areaName\":\"aaa\",\"capacity\":0,\"createBy\":\"\",\"createTime\":\"2026-03-16 15:00:05\",\"delFlag\":\"0\",\"params\":{},\"status\":\"0\",\"updateBy\":\"\",\"updateTime\":\"2026-03-16 15:00:12\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:00:12', '7');
INSERT INTO `sys_oper_log` VALUES ('146', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2007', '127.0.0.1', '内网IP', '2007 ', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', '0', null, '2026-03-16 15:02:23', '4');
INSERT INTO `sys_oper_log` VALUES ('147', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2018', '127.0.0.1', '内网IP', '2018 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:37', '11');
INSERT INTO `sys_oper_log` VALUES ('148', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2017', '127.0.0.1', '内网IP', '2017 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:40', '7');
INSERT INTO `sys_oper_log` VALUES ('149', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2016', '127.0.0.1', '内网IP', '2016 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:42', '13');
INSERT INTO `sys_oper_log` VALUES ('150', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2015', '127.0.0.1', '内网IP', '2015 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:44', '10');
INSERT INTO `sys_oper_log` VALUES ('151', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2014', '127.0.0.1', '内网IP', '2014 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:45', '11');
INSERT INTO `sys_oper_log` VALUES ('152', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2013', '127.0.0.1', '内网IP', '2013 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:48', '10');
INSERT INTO `sys_oper_log` VALUES ('153', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2008', '127.0.0.1', '内网IP', '2008 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:51', '13');
INSERT INTO `sys_oper_log` VALUES ('154', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2009', '127.0.0.1', '内网IP', '2009 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:53', '9');
INSERT INTO `sys_oper_log` VALUES ('155', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2010', '127.0.0.1', '内网IP', '2010 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:54', '8');
INSERT INTO `sys_oper_log` VALUES ('156', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2011', '127.0.0.1', '内网IP', '2011 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:55', '9');
INSERT INTO `sys_oper_log` VALUES ('157', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2012', '127.0.0.1', '内网IP', '2012 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:02:57', '7');
INSERT INTO `sys_oper_log` VALUES ('158', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2007', '127.0.0.1', '内网IP', '2007 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:00', '10');
INSERT INTO `sys_oper_log` VALUES ('159', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2036', '127.0.0.1', '内网IP', '2036 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:18', '8');
INSERT INTO `sys_oper_log` VALUES ('160', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2035', '127.0.0.1', '内网IP', '2035 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:19', '8');
INSERT INTO `sys_oper_log` VALUES ('161', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2034', '127.0.0.1', '内网IP', '2034 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:21', '8');
INSERT INTO `sys_oper_log` VALUES ('162', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2033', '127.0.0.1', '内网IP', '2033 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:22', '9');
INSERT INTO `sys_oper_log` VALUES ('163', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2032', '127.0.0.1', '内网IP', '2032 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:24', '8');
INSERT INTO `sys_oper_log` VALUES ('164', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2031', '127.0.0.1', '内网IP', '2031 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:25', '9');
INSERT INTO `sys_oper_log` VALUES ('165', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2025', '127.0.0.1', '内网IP', '2025 ', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', '0', null, '2026-03-16 15:03:31', '2');
INSERT INTO `sys_oper_log` VALUES ('166', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2030', '127.0.0.1', '内网IP', '2030 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:36', '7');
INSERT INTO `sys_oper_log` VALUES ('167', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2029', '127.0.0.1', '内网IP', '2029 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:38', '10');
INSERT INTO `sys_oper_log` VALUES ('168', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2028', '127.0.0.1', '内网IP', '2028 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:39', '8');
INSERT INTO `sys_oper_log` VALUES ('169', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2027', '127.0.0.1', '内网IP', '2027 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:41', '8');
INSERT INTO `sys_oper_log` VALUES ('170', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2026', '127.0.0.1', '内网IP', '2026 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:42', '7');
INSERT INTO `sys_oper_log` VALUES ('171', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2025', '127.0.0.1', '内网IP', '2025 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:43', '7');
INSERT INTO `sys_oper_log` VALUES ('172', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2024', '127.0.0.1', '内网IP', '2024 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:49', '7');
INSERT INTO `sys_oper_log` VALUES ('173', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2023', '127.0.0.1', '内网IP', '2023 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:51', '7');
INSERT INTO `sys_oper_log` VALUES ('174', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2022', '127.0.0.1', '内网IP', '2022 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:52', '6');
INSERT INTO `sys_oper_log` VALUES ('175', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2021', '127.0.0.1', '内网IP', '2021 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:54', '8');
INSERT INTO `sys_oper_log` VALUES ('176', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2020', '127.0.0.1', '内网IP', '2020 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:55', '8');
INSERT INTO `sys_oper_log` VALUES ('177', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2019', '127.0.0.1', '内网IP', '2019 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:03:57', '7');
INSERT INTO `sys_oper_log` VALUES ('178', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2006', '127.0.0.1', '内网IP', '2006 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:04:00', '7');
INSERT INTO `sys_oper_log` VALUES ('179', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2005', '127.0.0.1', '内网IP', '2005 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:04:02', '7');
INSERT INTO `sys_oper_log` VALUES ('180', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2004', '127.0.0.1', '内网IP', '2004 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:04:03', '9');
INSERT INTO `sys_oper_log` VALUES ('181', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2003', '127.0.0.1', '内网IP', '2003 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:04:04', '9');
INSERT INTO `sys_oper_log` VALUES ('182', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2002', '127.0.0.1', '内网IP', '2002 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:04:06', '7');
INSERT INTO `sys_oper_log` VALUES ('183', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2001', '127.0.0.1', '内网IP', '2001 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:04:07', '6');
INSERT INTO `sys_oper_log` VALUES ('184', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/area/index\",\"createTime\":\"2026-03-16 14:52:56\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2037,\"menuName\":\"区域管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"area\",\"perms\":\"parking:area:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:05:04', '23');
INSERT INTO `sys_oper_log` VALUES ('185', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/order/index\",\"createTime\":\"2026-03-16 14:53:17\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2043,\"menuName\":\"订单管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"order\",\"perms\":\"parking:order:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:05:43', '10');
INSERT INTO `sys_oper_log` VALUES ('186', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/space/index\",\"createTime\":\"2026-03-16 14:53:31\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2055,\"menuName\":\"车位管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"space\",\"perms\":\"parking:space:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:05:50', '9');
INSERT INTO `sys_oper_log` VALUES ('187', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/record/index\",\"createTime\":\"2026-03-16 14:53:25\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2049,\"menuName\":\"进出记录\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"record\",\"perms\":\"parking:record:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:05:59', '12');
INSERT INTO `sys_oper_log` VALUES ('188', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/vehicle/index\",\"createTime\":\"2026-03-16 14:53:37\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2061,\"menuName\":\"车辆管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"vehicle\",\"perms\":\"parking:vehicle:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:06:04', '12');
INSERT INTO `sys_oper_log` VALUES ('189', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"ParkOrder\",\"columns\":[{\"capJavaField\":\"OrderId\",\"columnComment\":\"订单ID\",\"columnId\":71,\"columnName\":\"order_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"orderId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"updateTime\":\"2026-03-16 14:36:47\",\"usableColumn\":false},{\"capJavaField\":\"OrderNo\",\"columnComment\":\"订单流水号\",\"columnId\":72,\"columnName\":\"order_no\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"orderNo\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"updateTime\":\"2026-03-16 14:36:47\",\"usableColumn\":false},{\"capJavaField\":\"RecordId\",\"columnComment\":\"关联进出记录ID\",\"columnId\":73,\"columnName\":\"record_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"recordId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"updateTime\":\"2026-03-16 14:36:47\",\"usableColumn\":false},{\"capJavaField\":\"LicensePlate\",\"columnComment\":\"车牌号码\",\"columnId\":74,\"columnName\":\"license_plate\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:12:37', '64');
INSERT INTO `sys_oper_log` VALUES ('190', '字典数据', '2', 'com.ruoyi.web.controller.system.SysDictDataController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:25:50\",\"default\":false,\"dictCode\":116,\"dictLabel\":\"微信\",\"dictSort\":0,\"dictType\":\"park_pay_method\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:14:43', '8');
INSERT INTO `sys_oper_log` VALUES ('191', '字典类型', '9', 'com.ruoyi.web.controller.system.SysDictTypeController.refreshCache()', 'DELETE', '1', 'admin', '研发部门', '/system/dict/type/refreshCache', '127.0.0.1', '内网IP', '', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:15:26', '10');
INSERT INTO `sys_oper_log` VALUES ('192', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"ParkOrder\",\"columns\":[{\"capJavaField\":\"OrderId\",\"columnComment\":\"订单ID\",\"columnId\":71,\"columnName\":\"order_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"orderId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"updateTime\":\"2026-03-16 15:12:37\",\"usableColumn\":false},{\"capJavaField\":\"OrderNo\",\"columnComment\":\"订单流水号\",\"columnId\":72,\"columnName\":\"order_no\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"orderNo\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"updateTime\":\"2026-03-16 15:12:37\",\"usableColumn\":false},{\"capJavaField\":\"RecordId\",\"columnComment\":\"关联进出记录ID\",\"columnId\":73,\"columnName\":\"record_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"recordId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"updateTime\":\"2026-03-16 15:12:37\",\"usableColumn\":false},{\"capJavaField\":\"LicensePlate\",\"columnComment\":\"车牌号码\",\"columnId\":74,\"columnName\":\"license_plate\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 14:28:34\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:20:17', '39');
INSERT INTO `sys_oper_log` VALUES ('193', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"park_order\"}', null, '0', null, '2026-03-16 15:20:28', '45');
INSERT INTO `sys_oper_log` VALUES ('194', '订单管理', '1', 'com.ruoyi.parking.controller.ParkOrderController.add()', 'POST', '1', 'admin', '研发部门', '/parking/order', '127.0.0.1', '内网IP', '{\"createTime\":\"2026-03-16 15:23:40\",\"licensePlate\":\"22222\",\"orderId\":100,\"orderNo\":\"01\",\"paidAmount\":5,\"params\":{},\"payMethod\":\"1\",\"payStatus\":\"1\",\"payTime\":\"2026-03-16\",\"payableAmount\":10} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 15:23:41', '14');
INSERT INTO `sys_oper_log` VALUES ('195', '代码生成', '6', 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', '1', 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"customer\",\"tplWebType\":\"element-plus\"}', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 18:59:18', '77');
INSERT INTO `sys_oper_log` VALUES ('196', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"gender\",\"dictType\":\"sell_customer_gender\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 18:59:52', '10');
INSERT INTO `sys_oper_log` VALUES ('197', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未知\",\"dictSort\":0,\"dictType\":\"sell_customer_gender\",\"dictValue\":\"0\",\"listClass\":\"warning\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:00:25', '9');
INSERT INTO `sys_oper_log` VALUES ('198', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"男\",\"dictSort\":0,\"dictType\":\"sell_customer_gender\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:00:32', '12');
INSERT INTO `sys_oper_log` VALUES ('199', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"女\",\"dictSort\":0,\"dictType\":\"sell_customer_gender\",\"dictValue\":\"2\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:00:41', '9');
INSERT INTO `sys_oper_log` VALUES ('200', '字典类型', '2', 'com.ruoyi.web.controller.system.SysDictTypeController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-16 18:59:52\",\"dictId\":107,\"dictName\":\"顾客性别\",\"dictType\":\"sell_customer_gender\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:01:32', '13');
INSERT INTO `sys_oper_log` VALUES ('201', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"customer\",\"className\":\"Customer\",\"columns\":[{\"capJavaField\":\"CustomerId\",\"columnComment\":\"客户唯一ID（主键）\",\"columnId\":121,\"columnName\":\"customer_id\",\"columnType\":\"bigint unsigned\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 18:59:18\",\"dictType\":\"\",\"edit\":false,\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"customerId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CustomerName\",\"columnComment\":\"客户姓名\",\"columnId\":122,\"columnName\":\"customer_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 18:59:18\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"customerName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Phone\",\"columnComment\":\"客户手机号（唯一）\",\"columnId\":123,\"columnName\":\"phone\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 18:59:18\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"phone\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Gender\",\"columnComment\":\"性别：1-男，2-女，0-未知\",\"columnId\":124,\"columnName\":\"gender\",\"columnType\":\"tinyint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-16 18:59:18\",\"dictType\":\"sell_customer_gender\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:02:30', '37');
INSERT INTO `sys_oper_log` VALUES ('202', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"customer\"}', null, '0', null, '2026-03-16 19:02:35', '207');
INSERT INTO `sys_oper_log` VALUES ('203', '菜单管理', '1', 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"客户信息\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"custromer\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:10:04', '167');
INSERT INTO `sys_oper_log` VALUES ('204', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"sell/customer/index\",\"createTime\":\"2026-03-16 19:05:16\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2067,\"menuName\":\"客户基础信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2073,\"path\":\"customer\",\"perms\":\"sell:customer:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:10:25', '13');
INSERT INTO `sys_oper_log` VALUES ('205', '客户基础信息', '2', 'com.ruoyi.sell.controller.CustomerController.edit()', 'PUT', '1', 'admin', '研发部门', '/sell/customer', '127.0.0.1', '内网IP', '{\"address\":\"北京市朝阳区建国路88号\",\"createTime\":\"2026-03-16 15:42:39\",\"customerId\":\"1\",\"customerName\":\"张三123\",\"customerSource\":\"自然进店\",\"gender\":1,\"idCard\":\"110101199001011234\",\"intentionCarModel\":\"丰田凯美瑞 2025款 2.0G 豪华版\",\"params\":{},\"phone\":\"13800138000\",\"updateTime\":\"2026-03-16 19:12:56\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:12:56', '16');
INSERT INTO `sys_oper_log` VALUES ('206', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"sell/customer/index\",\"createTime\":\"2026-03-16 19:05:16\",\"icon\":\"people\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2067,\"menuName\":\"客户基础信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2073,\"path\":\"customer\",\"perms\":\"sell:customer:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:21:34', '12');
INSERT INTO `sys_oper_log` VALUES ('207', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/area/index\",\"createTime\":\"2026-03-16 14:52:56\",\"icon\":\"list\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2037,\"menuName\":\"区域管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"area\",\"perms\":\"parking:area:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:22:22', '9');
INSERT INTO `sys_oper_log` VALUES ('208', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/order/index\",\"createTime\":\"2026-03-16 14:53:17\",\"icon\":\"money\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2043,\"menuName\":\"订单管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"order\",\"perms\":\"parking:order:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:22:33', '10');
INSERT INTO `sys_oper_log` VALUES ('209', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/record/index\",\"createTime\":\"2026-03-16 14:53:25\",\"icon\":\"enter\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2049,\"menuName\":\"进出记录\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"record\",\"perms\":\"parking:record:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:22:40', '9');
INSERT INTO `sys_oper_log` VALUES ('210', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/space/index\",\"createTime\":\"2026-03-16 14:53:31\",\"icon\":\"excel\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2055,\"menuName\":\"车位管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"space\",\"perms\":\"parking:space:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:22:46', '9');
INSERT INTO `sys_oper_log` VALUES ('211', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/vehicle/index\",\"createTime\":\"2026-03-16 14:53:37\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2061,\"menuName\":\"车辆管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"vehicle\",\"perms\":\"parking:vehicle:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:23:03', '9');
INSERT INTO `sys_oper_log` VALUES ('212', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/vehicle/index\",\"createTime\":\"2026-03-16 14:53:37\",\"icon\":\"druid\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2061,\"menuName\":\"车辆管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2000,\"path\":\"vehicle\",\"perms\":\"parking:vehicle:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:23:12', '10');
INSERT INTO `sys_oper_log` VALUES ('213', '客户基础信息', '1', 'com.ruoyi.sell.controller.CustomerController.add()', 'POST', '1', 'admin', '研发部门', '/sell/customer', '127.0.0.1', '内网IP', '{\"address\":\"北京\",\"createTime\":\"2026-03-16 19:25:24\",\"customerId\":\"6\",\"customerName\":\"绘梨衣\",\"customerSource\":\"自然进店\",\"gender\":1,\"idCard\":\"13048852325652145\",\"intentionCarModel\":\"比亚迪\",\"params\":{},\"phone\":\"13054845692\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:25:24', '10');
INSERT INTO `sys_oper_log` VALUES ('214', '客户基础信息', '2', 'com.ruoyi.sell.controller.CustomerController.edit()', 'PUT', '1', 'admin', '研发部门', '/sell/customer', '127.0.0.1', '内网IP', '{\"address\":\"北京\",\"createTime\":\"2026-03-16 19:25:25\",\"customerId\":\"6\",\"customerName\":\"绘梨衣\",\"customerSource\":\"自然进店\",\"gender\":2,\"idCard\":\"13048852325652145\",\"intentionCarModel\":\"比亚迪\",\"params\":{},\"phone\":\"13054845692\",\"updateTime\":\"2026-03-16 19:25:44\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:25:45', '6');
INSERT INTO `sys_oper_log` VALUES ('215', '客户基础信息', '2', 'com.ruoyi.sell.controller.CustomerController.edit()', 'PUT', '1', 'admin', '研发部门', '/sell/customer', '127.0.0.1', '内网IP', '{\"address\":\"北京\",\"createTime\":\"2026-03-16 19:25:25\",\"customerId\":\"6\",\"customerName\":\"绘梨衣\",\"customerSource\":\"自然进店\",\"gender\":2,\"idCard\":\"130488523256521457\",\"intentionCarModel\":\"比亚迪\",\"params\":{},\"phone\":\"13054845692\",\"updateTime\":\"2026-03-16 19:25:54\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-16 19:25:54', '6');
INSERT INTO `sys_oper_log` VALUES ('216', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"岗亭状态\",\"dictType\":\"park_booth_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:03:52', '200');
INSERT INTO `sys_oper_log` VALUES ('217', '字典类型', '2', 'com.ruoyi.web.controller.system.SysDictTypeController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:03:52\",\"dictId\":108,\"dictName\":\"岗亭状态\",\"dictType\":\"park_booth_status\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:03:56', '34');
INSERT INTO `sys_oper_log` VALUES ('218', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"正常\",\"dictSort\":0,\"dictType\":\"park_booth_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:04:16', '23');
INSERT INTO `sys_oper_log` VALUES ('219', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"停用\",\"dictSort\":0,\"dictType\":\"park_booth_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:04:31', '19');
INSERT INTO `sys_oper_log` VALUES ('220', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"班次名称\",\"dictType\":\"park_shift_name\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:05:28', '19');
INSERT INTO `sys_oper_log` VALUES ('221', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"早班\",\"dictSort\":0,\"dictType\":\"park_shift_name\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:05:37', '19');
INSERT INTO `sys_oper_log` VALUES ('222', '字典类型', '3', 'com.ruoyi.web.controller.system.SysDictDataController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/dict/data/124', '127.0.0.1', '内网IP', '[124] ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:06:07', '13');
INSERT INTO `sys_oper_log` VALUES ('223', '字典类型', '3', 'com.ruoyi.web.controller.system.SysDictTypeController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/dict/type/109', '127.0.0.1', '内网IP', '[109] ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:06:11', '24');
INSERT INTO `sys_oper_log` VALUES ('224', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"排班状态\",\"dictType\":\"park_shift_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:06:48', '18');
INSERT INTO `sys_oper_log` VALUES ('225', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"正常\",\"dictSort\":0,\"dictType\":\"park_shift_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:07:05', '19');
INSERT INTO `sys_oper_log` VALUES ('226', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"停用\",\"dictSort\":0,\"dictType\":\"park_shift_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:07:17', '10');
INSERT INTO `sys_oper_log` VALUES ('227', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"员工类型\",\"dictType\":\"park_staff_type\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:07:59', '17');
INSERT INTO `sys_oper_log` VALUES ('228', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"收费\",\"dictSort\":0,\"dictType\":\"park_staff_type\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:08:17', '20');
INSERT INTO `sys_oper_log` VALUES ('229', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"保安\",\"dictSort\":0,\"dictType\":\"park_staff_type\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:08:23', '8');
INSERT INTO `sys_oper_log` VALUES ('230', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"维修员\",\"dictSort\":0,\"dictType\":\"park_staff_type\",\"dictValue\":\"2\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:08:30', '8');
INSERT INTO `sys_oper_log` VALUES ('231', '字典数据', '2', 'com.ruoyi.web.controller.system.SysDictDataController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:08:17\",\"default\":false,\"dictCode\":127,\"dictLabel\":\"收费\",\"dictSort\":0,\"dictType\":\"park_staff_type\",\"dictValue\":\"1\",\"isDefault\":\"N\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:08:37', '19');
INSERT INTO `sys_oper_log` VALUES ('232', '字典数据', '2', 'com.ruoyi.web.controller.system.SysDictDataController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:08:23\",\"default\":false,\"dictCode\":128,\"dictLabel\":\"保安\",\"dictSort\":0,\"dictType\":\"park_staff_type\",\"dictValue\":\"2\",\"isDefault\":\"N\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:08:39', '12');
INSERT INTO `sys_oper_log` VALUES ('233', '字典数据', '2', 'com.ruoyi.web.controller.system.SysDictDataController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:08:30\",\"default\":false,\"dictCode\":129,\"dictLabel\":\"维修员\",\"dictSort\":0,\"dictType\":\"park_staff_type\",\"dictValue\":\"3\",\"isDefault\":\"N\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\",\"updateBy\":\"admin\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:08:42', '11');
INSERT INTO `sys_oper_log` VALUES ('234', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"员工状态\",\"dictType\":\"park_staff_stauts\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:09:09', '16');
INSERT INTO `sys_oper_log` VALUES ('235', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"在职\",\"dictSort\":0,\"dictType\":\"park_staff_stauts\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:09:21', '18');
INSERT INTO `sys_oper_log` VALUES ('236', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"离职\",\"dictSort\":0,\"dictType\":\"park_staff_stauts\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:09:31', '20');
INSERT INTO `sys_oper_log` VALUES ('237', '代码生成', '6', 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', '1', 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"park_shift,park_staff,park_schedule,park_booth\",\"tplWebType\":\"element-plus\"}', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:10:16', '112');
INSERT INTO `sys_oper_log` VALUES ('238', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"booth\",\"className\":\"ParkBooth\",\"columns\":[{\"capJavaField\":\"BoothId\",\"columnComment\":\"岗亭ID\",\"columnId\":131,\"columnName\":\"booth_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"boothId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BoothName\",\"columnComment\":\"岗亭名称\",\"columnId\":132,\"columnName\":\"booth_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"boothName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"状态（0正常 1停用）\",\"columnId\":133,\"columnName\":\"status\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"park_booth_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"status\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreateBy\",\"columnComment\":\"创建者\",\"columnId\":134,\"columnName\":\"create_by\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"0\",\"isRequired\":\"0\",\"javaF', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:10:57', '43');
INSERT INTO `sys_oper_log` VALUES ('239', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"shift\",\"className\":\"ParkShift\",\"columns\":[{\"capJavaField\":\"ShiftId\",\"columnComment\":\"班次ID\",\"columnId\":149,\"columnName\":\"shift_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"shiftId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ShiftName\",\"columnComment\":\"班次名称(如早班、中班)\",\"columnId\":150,\"columnName\":\"shift_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"shiftName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StartTime\",\"columnComment\":\"上班时间\",\"columnId\":151,\"columnName\":\"start_time\",\"columnType\":\"time\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"startTime\",\"javaType\":\"Date\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"EndTime\",\"columnComment\":\"下班时间\",\"columnId\":152,\"columnName\":\"end_time\",\"columnType\":\"time\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:12:04', '34');
INSERT INTO `sys_oper_log` VALUES ('240', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"staff\",\"className\":\"ParkStaff\",\"columns\":[{\"capJavaField\":\"StaffId\",\"columnComment\":\"员工ID\",\"columnId\":159,\"columnName\":\"staff_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"staffId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"系统用户ID(关联sys_user)\",\"columnId\":160,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StaffName\",\"columnComment\":\"员工姓名\",\"columnId\":161,\"columnName\":\"staff_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"staffName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Phone\",\"columnComment\":\"手机号码\",\"columnId\":162,\"columnName\":\"phone\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isR', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:12:33', '23');
INSERT INTO `sys_oper_log` VALUES ('241', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"park_booth,park_schedule,park_shift,park_staff\"}', null, '0', null, '2026-03-19 10:12:43', '373');
INSERT INTO `sys_oper_log` VALUES ('242', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"schedule\",\"className\":\"ParkSchedule\",\"columns\":[{\"capJavaField\":\"ScheduleId\",\"columnComment\":\"排班ID\",\"columnId\":139,\"columnName\":\"schedule_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"scheduleId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"StaffId\",\"columnComment\":\"员工ID\",\"columnId\":140,\"columnName\":\"staff_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"staffId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BoothId\",\"columnComment\":\"岗亭ID\",\"columnId\":141,\"columnName\":\"booth_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"boothId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ShiftId\",\"columnComment\":\"班次ID\",\"columnId\":142,\"columnName\":\"shift_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:15:50', '31');
INSERT INTO `sys_oper_log` VALUES ('243', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"shift\",\"className\":\"ParkShift\",\"columns\":[{\"capJavaField\":\"ShiftId\",\"columnComment\":\"班次ID\",\"columnId\":149,\"columnName\":\"shift_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"shiftId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:12:04\",\"usableColumn\":false},{\"capJavaField\":\"ShiftName\",\"columnComment\":\"班次名称(如早班、中班)\",\"columnId\":150,\"columnName\":\"shift_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"shiftName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:12:04\",\"usableColumn\":false},{\"capJavaField\":\"StartTime\",\"columnComment\":\"上班时间\",\"columnId\":151,\"columnName\":\"start_time\",\"columnType\":\"time\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"startTime\",\"javaType\":\"Date\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:12:04\",\"usableColumn\":false},{\"capJavaField\":\"EndTime\",\"columnComment\":\"下班时间\",\"columnId\":152,\"columnName\":\"end_time\",\"columnType\":\"time\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:16:00', '19');
INSERT INTO `sys_oper_log` VALUES ('244', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"staff\",\"className\":\"ParkStaff\",\"columns\":[{\"capJavaField\":\"StaffId\",\"columnComment\":\"员工ID\",\"columnId\":159,\"columnName\":\"staff_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"staffId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:12:33\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"系统用户ID(关联sys_user)\",\"columnId\":160,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:12:33\",\"usableColumn\":false},{\"capJavaField\":\"StaffName\",\"columnComment\":\"员工姓名\",\"columnId\":161,\"columnName\":\"staff_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"staffName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:12:33\",\"usableColumn\":false},{\"capJavaField\":\"Phone\",\"columnComment\":\"手机号码\",\"columnId\":162,\"columnName\":\"phone\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":fal', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:16:09', '34');
INSERT INTO `sys_oper_log` VALUES ('245', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"park_booth,park_schedule,park_shift,park_staff\"}', null, '0', null, '2026-03-19 10:16:15', '139');
INSERT INTO `sys_oper_log` VALUES ('246', '个人信息', '2', 'com.ruoyi.web.controller.system.SysProfileController.updatePwd()', 'PUT', '1', 'admin', '研发部门', '/system/user/profile/updatePwd', '127.0.0.1', '内网IP', '{} ', '{\"msg\":\"新密码不能与旧密码相同\",\"code\":500}', '0', null, '2026-03-19 10:26:27', '156');
INSERT INTO `sys_oper_log` VALUES ('247', '个人信息', '2', 'com.ruoyi.web.controller.system.SysProfileController.updatePwd()', 'PUT', '1', 'admin', '研发部门', '/system/user/profile/updatePwd', '127.0.0.1', '内网IP', '{} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:26:34', '234');
INSERT INTO `sys_oper_log` VALUES ('248', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"booth\",\"className\":\"ParkBooth\",\"columns\":[{\"capJavaField\":\"BoothId\",\"columnComment\":\"岗亭ID\",\"columnId\":131,\"columnName\":\"booth_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"boothId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:10:57\",\"usableColumn\":false},{\"capJavaField\":\"BoothName\",\"columnComment\":\"岗亭名称\",\"columnId\":132,\"columnName\":\"booth_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"boothName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:10:57\",\"usableColumn\":false},{\"capJavaField\":\"Status\",\"columnComment\":\"状态（0正常 1停用）\",\"columnId\":133,\"columnName\":\"status\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"park_booth_status\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"status\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:10:57\",\"usableColumn\":false},{\"capJavaField\":\"CreateBy\",\"columnComment\":\"创建者\",\"columnId\":134,\"columnName\":\"create_by\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"i', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:28:38', '80');
INSERT INTO `sys_oper_log` VALUES ('249', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"schedule\",\"className\":\"ParkSchedule\",\"columns\":[{\"capJavaField\":\"ScheduleId\",\"columnComment\":\"排班ID\",\"columnId\":139,\"columnName\":\"schedule_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"scheduleId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:15:50\",\"usableColumn\":false},{\"capJavaField\":\"StaffId\",\"columnComment\":\"员工ID\",\"columnId\":140,\"columnName\":\"staff_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"staffId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:15:50\",\"usableColumn\":false},{\"capJavaField\":\"BoothId\",\"columnComment\":\"岗亭ID\",\"columnId\":141,\"columnName\":\"booth_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"boothId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:15:50\",\"usableColumn\":false},{\"capJavaField\":\"ShiftId\",\"columnComment\":\"班次ID\",\"columnId\":142,\"columnName\":\"shift_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:28:50', '51');
INSERT INTO `sys_oper_log` VALUES ('250', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"shift\",\"className\":\"ParkShift\",\"columns\":[{\"capJavaField\":\"ShiftId\",\"columnComment\":\"班次ID\",\"columnId\":149,\"columnName\":\"shift_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"shiftId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:16:00\",\"usableColumn\":false},{\"capJavaField\":\"ShiftName\",\"columnComment\":\"班次名称(如早班、中班)\",\"columnId\":150,\"columnName\":\"shift_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"shiftName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:16:00\",\"usableColumn\":false},{\"capJavaField\":\"StartTime\",\"columnComment\":\"上班时间\",\"columnId\":151,\"columnName\":\"start_time\",\"columnType\":\"time\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"startTime\",\"javaType\":\"Date\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:16:00\",\"usableColumn\":false},{\"capJavaField\":\"EndTime\",\"columnComment\":\"下班时间\",\"columnId\":152,\"columnName\":\"end_time\",\"columnType\":\"time\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:28:58', '28');
INSERT INTO `sys_oper_log` VALUES ('251', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"staff\",\"className\":\"ParkStaff\",\"columns\":[{\"capJavaField\":\"StaffId\",\"columnComment\":\"员工ID\",\"columnId\":159,\"columnName\":\"staff_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"staffId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:16:09\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"系统用户ID(关联sys_user)\",\"columnId\":160,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:16:09\",\"usableColumn\":false},{\"capJavaField\":\"StaffName\",\"columnComment\":\"员工姓名\",\"columnId\":161,\"columnName\":\"staff_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"staffName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"updateTime\":\"2026-03-19 10:16:09\",\"usableColumn\":false},{\"capJavaField\":\"Phone\",\"columnComment\":\"手机号码\",\"columnId\":162,\"columnName\":\"phone\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:10:16\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":fal', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:29:09', '29');
INSERT INTO `sys_oper_log` VALUES ('252', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"park_booth,park_schedule,park_shift,park_staff\"}', null, '0', null, '2026-03-19 10:29:13', '385');
INSERT INTO `sys_oper_log` VALUES ('253', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2074', '127.0.0.1', '内网IP', '2074 ', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', '0', null, '2026-03-19 10:30:53', '13');
INSERT INTO `sys_oper_log` VALUES ('254', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2097', '127.0.0.1', '内网IP', '2097 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:02', '23');
INSERT INTO `sys_oper_log` VALUES ('255', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2095', '127.0.0.1', '内网IP', '2095 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:03', '12');
INSERT INTO `sys_oper_log` VALUES ('256', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2094', '127.0.0.1', '内网IP', '2094 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:05', '10');
INSERT INTO `sys_oper_log` VALUES ('257', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2093', '127.0.0.1', '内网IP', '2093 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:06', '9');
INSERT INTO `sys_oper_log` VALUES ('258', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2096', '127.0.0.1', '内网IP', '2096 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:09', '10');
INSERT INTO `sys_oper_log` VALUES ('259', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2092', '127.0.0.1', '内网IP', '2092 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:12', '8');
INSERT INTO `sys_oper_log` VALUES ('260', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2091', '127.0.0.1', '内网IP', '2091 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:14', '19');
INSERT INTO `sys_oper_log` VALUES ('261', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2090', '127.0.0.1', '内网IP', '2090 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:15', '19');
INSERT INTO `sys_oper_log` VALUES ('262', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2089', '127.0.0.1', '内网IP', '2089 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:16', '19');
INSERT INTO `sys_oper_log` VALUES ('263', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2088', '127.0.0.1', '内网IP', '2088 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:18', '14');
INSERT INTO `sys_oper_log` VALUES ('264', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2087', '127.0.0.1', '内网IP', '2087 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:19', '18');
INSERT INTO `sys_oper_log` VALUES ('265', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2086', '127.0.0.1', '内网IP', '2086 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:20', '17');
INSERT INTO `sys_oper_log` VALUES ('266', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2075', '127.0.0.1', '内网IP', '2075 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:24', '8');
INSERT INTO `sys_oper_log` VALUES ('267', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2077', '127.0.0.1', '内网IP', '2077 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:25', '9');
INSERT INTO `sys_oper_log` VALUES ('268', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2079', '127.0.0.1', '内网IP', '2079 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:27', '18');
INSERT INTO `sys_oper_log` VALUES ('269', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2078', '127.0.0.1', '内网IP', '2078 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:28', '8');
INSERT INTO `sys_oper_log` VALUES ('270', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2076', '127.0.0.1', '内网IP', '2076 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:30', '18');
INSERT INTO `sys_oper_log` VALUES ('271', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2074', '127.0.0.1', '内网IP', '2074 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:33', '8');
INSERT INTO `sys_oper_log` VALUES ('272', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2085', '127.0.0.1', '内网IP', '2085 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:40', '20');
INSERT INTO `sys_oper_log` VALUES ('273', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2084', '127.0.0.1', '内网IP', '2084 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:42', '18');
INSERT INTO `sys_oper_log` VALUES ('274', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2083', '127.0.0.1', '内网IP', '2083 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:43', '19');
INSERT INTO `sys_oper_log` VALUES ('275', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2082', '127.0.0.1', '内网IP', '2082 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:44', '17');
INSERT INTO `sys_oper_log` VALUES ('276', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2081', '127.0.0.1', '内网IP', '2081 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:49', '19');
INSERT INTO `sys_oper_log` VALUES ('277', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2080', '127.0.0.1', '内网IP', '2080 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:31:52', '8');
INSERT INTO `sys_oper_log` VALUES ('278', '菜单管理', '1', 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"icon\":\"druid\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"员工与排班\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"parking\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"新增菜单\'员工与排班\'失败，路由名称或地址已存在\",\"code\":500}', '0', null, '2026-03-19 10:36:11', '39');
INSERT INTO `sys_oper_log` VALUES ('279', '菜单管理', '1', 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"icon\":\"druid\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"员工与排班\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"staff\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"新增菜单\'员工与排班\'失败，路由名称或地址已存在\",\"code\":500}', '0', null, '2026-03-19 10:36:41', '7');
INSERT INTO `sys_oper_log` VALUES ('280', '菜单管理', '1', 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"druid\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"员工与排班\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"kkk\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:36:48', '15');
INSERT INTO `sys_oper_log` VALUES ('281', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/booth/index\",\"createTime\":\"2026-03-19 10:32:19\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2098,\"menuName\":\"岗亭信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"booth\",\"perms\":\"parking:booth:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:38:18', '25');
INSERT INTO `sys_oper_log` VALUES ('282', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/schedule/index\",\"createTime\":\"2026-03-19 10:32:24\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2104,\"menuName\":\"员工排班\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"schedule\",\"perms\":\"parking:schedule:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:38:28', '17');
INSERT INTO `sys_oper_log` VALUES ('283', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/shift/index\",\"createTime\":\"2026-03-19 10:32:29\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2110,\"menuName\":\"班次信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"shift\",\"perms\":\"parking:shift:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:38:35', '12');
INSERT INTO `sys_oper_log` VALUES ('284', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/staff/index\",\"createTime\":\"2026-03-19 10:32:34\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2116,\"menuName\":\"停车场员工\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"staff\",\"perms\":\"parking:staff:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:38:41', '14');
INSERT INTO `sys_oper_log` VALUES ('285', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/booth/index\",\"createTime\":\"2026-03-19 10:32:19\",\"icon\":\"clipboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2098,\"menuName\":\"岗亭信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"booth\",\"perms\":\"parking:booth:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:39:05', '15');
INSERT INTO `sys_oper_log` VALUES ('286', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/schedule/index\",\"createTime\":\"2026-03-19 10:32:24\",\"icon\":\"dict\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2104,\"menuName\":\"员工排班\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"schedule\",\"perms\":\"parking:schedule:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:39:11', '20');
INSERT INTO `sys_oper_log` VALUES ('287', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/shift/index\",\"createTime\":\"2026-03-19 10:32:29\",\"icon\":\"log\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2110,\"menuName\":\"班次信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"shift\",\"perms\":\"parking:shift:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:39:19', '13');
INSERT INTO `sys_oper_log` VALUES ('288', '菜单管理', '2', 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"parking/staff/index\",\"createTime\":\"2026-03-19 10:32:34\",\"icon\":\"tree-table\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2116,\"menuName\":\"停车场员工\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2122,\"path\":\"staff\",\"perms\":\"parking:staff:list\",\"routeName\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:39:26', '13');
INSERT INTO `sys_oper_log` VALUES ('289', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"停车套餐状态\",\"dictType\":\"park_package_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:51:30', '21');
INSERT INTO `sys_oper_log` VALUES ('290', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"正常\",\"dictSort\":0,\"dictType\":\"park_package_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:51:51', '18');
INSERT INTO `sys_oper_log` VALUES ('291', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"停用\",\"dictSort\":0,\"dictType\":\"park_package_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:51:58', '11');
INSERT INTO `sys_oper_log` VALUES ('292', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"dictName\":\"车辆登记状态\",\"dictType\":\"park_package_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"新增字典\'车辆登记状态\'失败，字典类型已存在\",\"code\":500}', '0', null, '2026-03-19 10:52:47', '3');
INSERT INTO `sys_oper_log` VALUES ('293', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"车辆登记状态\",\"dictType\":\"park_register_stauts\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:53:29', '12');
INSERT INTO `sys_oper_log` VALUES ('294', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"有效\",\"dictSort\":0,\"dictType\":\"park_register_stauts\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:53:43', '20');
INSERT INTO `sys_oper_log` VALUES ('295', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"过期\",\"dictSort\":0,\"dictType\":\"park_register_stauts\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:53:49', '10');
INSERT INTO `sys_oper_log` VALUES ('296', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"车辆安防状态\",\"dictType\":\"park_roster_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:55:41', '20');
INSERT INTO `sys_oper_log` VALUES ('297', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"启用\",\"dictSort\":0,\"dictType\":\"park_roster_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:56:01', '9');
INSERT INTO `sys_oper_log` VALUES ('298', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"禁用\",\"dictSort\":0,\"dictType\":\"park_roster_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:56:12', '19');
INSERT INTO `sys_oper_log` VALUES ('299', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"名单类型\",\"dictType\":\"park_roster_type\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:56:41', '17');
INSERT INTO `sys_oper_log` VALUES ('300', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"白名单\",\"dictSort\":0,\"dictType\":\"park_roster_type\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:56:58', '18');
INSERT INTO `sys_oper_log` VALUES ('301', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"黑名单\",\"dictSort\":0,\"dictType\":\"park_roster_type\",\"dictValue\":\"2\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:57:04', '8');
INSERT INTO `sys_oper_log` VALUES ('302', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"停车优惠类型\",\"dictType\":\"park_coupon_type\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:57:38', '16');
INSERT INTO `sys_oper_log` VALUES ('303', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"金额减免\",\"dictSort\":0,\"dictType\":\"park_coupon_type\",\"dictValue\":\"1\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:57:57', '7');
INSERT INTO `sys_oper_log` VALUES ('304', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"时间减免\",\"dictSort\":0,\"dictType\":\"park_coupon_type\",\"dictValue\":\"2\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:58:10', '19');
INSERT INTO `sys_oper_log` VALUES ('305', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"全免\",\"dictSort\":0,\"dictType\":\"park_coupon_type\",\"dictValue\":\"3\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:58:18', '17');
INSERT INTO `sys_oper_log` VALUES ('306', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"停车优惠使用状态\",\"dictType\":\"park_is_used\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:58:51', '18');
INSERT INTO `sys_oper_log` VALUES ('307', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"未使用\",\"dictSort\":0,\"dictType\":\"park_is_used\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:59:07', '18');
INSERT INTO `sys_oper_log` VALUES ('308', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已使用\",\"dictSort\":0,\"dictType\":\"park_is_used\",\"dictValue\":\"1\",\"listClass\":\"info\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:59:16', '18');
INSERT INTO `sys_oper_log` VALUES ('309', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"已过期\",\"dictSort\":0,\"dictType\":\"park_is_used\",\"dictValue\":\"2\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:59:25', '8');
INSERT INTO `sys_oper_log` VALUES ('310', '代码生成', '6', 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', '1', 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"park_coupon,park_roster,park_vip_package,park_vip_vehicle\",\"tplWebType\":\"element-plus\"}', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 10:59:51', '168');
INSERT INTO `sys_oper_log` VALUES ('311', '菜单管理', '1', 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', '1', 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"tree\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"停车管理\",\"menuType\":\"M\",\"orderNum\":0,\"params\":{},\"parentId\":0,\"path\":\"aaa\",\"status\":\"0\",\"visible\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:01:21', '11');
INSERT INTO `sys_oper_log` VALUES ('312', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"coupon\",\"className\":\"ParkCoupon\",\"columns\":[{\"capJavaField\":\"CouponId\",\"columnComment\":\"优惠券ID\",\"columnId\":170,\"columnName\":\"coupon_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"couponId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PlateNumber\",\"columnComment\":\"发放目标车牌号\",\"columnId\":171,\"columnName\":\"plate_number\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"plateNumber\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CouponType\",\"columnComment\":\"类型（1金额减免 2时间减免 3全免）\",\"columnId\":172,\"columnName\":\"coupon_type\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"park_coupon_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"couponType\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":16,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DeductValue\",\"columnComment\":\"抵扣值(根据类型代表金额或小时数)\",\"columnId\":173,\"columnName\":\"deduct_value\",\"columnType\":\"decimal(10,2)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"i', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:01:52', '47');
INSERT INTO `sys_oper_log` VALUES ('313', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"roster\",\"className\":\"ParkRoster\",\"columns\":[{\"capJavaField\":\"RosterId\",\"columnComment\":\"主键ID\",\"columnId\":181,\"columnName\":\"roster_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"rosterId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PlateNumber\",\"columnComment\":\"车牌号\",\"columnId\":182,\"columnName\":\"plate_number\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"plateNumber\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"RosterType\",\"columnComment\":\"名单类型（1白名单 2黑名单）\",\"columnId\":183,\"columnName\":\"roster_type\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"park_roster_type\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"rosterType\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":17,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Reason\",\"columnComment\":\"加入原因(如:恶意逃单, 内部公车)\",\"columnId\":184,\"columnName\":\"reason\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isI', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:02:21', '27');
INSERT INTO `sys_oper_log` VALUES ('314', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"package\",\"className\":\"ParkVipPackage\",\"columns\":[{\"capJavaField\":\"PackageId\",\"columnComment\":\"套餐ID\",\"columnId\":191,\"columnName\":\"package_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"packageId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PackageName\",\"columnComment\":\"套餐名称(如:普通月卡,尊享年卡)\",\"columnId\":192,\"columnName\":\"package_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"packageName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Price\",\"columnComment\":\"套餐价格\",\"columnId\":193,\"columnName\":\"price\",\"columnType\":\"decimal(10,2)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"price\",\"javaType\":\"BigDecimal\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":18,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"DurationDays\",\"columnComment\":\"有效天数\",\"columnId\":194,\"columnName\":\"duration_days\",\"columnType\":\"int\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:02:47', '30');
INSERT INTO `sys_oper_log` VALUES ('315', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"vehicle\",\"className\":\"ParkVipVehicle\",\"columns\":[{\"capJavaField\":\"VipId\",\"columnComment\":\"主键ID\",\"columnId\":201,\"columnName\":\"vip_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"vipId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PlateNumber\",\"columnComment\":\"车牌号\",\"columnId\":202,\"columnName\":\"plate_number\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"plateNumber\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OwnerName\",\"columnComment\":\"车主姓名\",\"columnId\":203,\"columnName\":\"owner_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"ownerName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":19,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OwnerPhone\",\"columnComment\":\"联系电话\",\"columnId\":204,\"columnName\":\"owner_phone\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 10:59:51\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:03:38', '33');
INSERT INTO `sys_oper_log` VALUES ('316', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"park_coupon,park_roster,park_vip_package,park_vip_vehicle\"}', null, '0', null, '2026-03-19 11:03:44', '352');
INSERT INTO `sys_oper_log` VALUES ('317', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2067', '127.0.0.1', '内网IP', '2067 ', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', '0', null, '2026-03-19 11:13:56', '20');
INSERT INTO `sys_oper_log` VALUES ('318', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2068', '127.0.0.1', '内网IP', '2068 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:14:03', '12');
INSERT INTO `sys_oper_log` VALUES ('319', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2069', '127.0.0.1', '内网IP', '2069 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:14:05', '12');
INSERT INTO `sys_oper_log` VALUES ('320', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2070', '127.0.0.1', '内网IP', '2070 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:14:06', '22');
INSERT INTO `sys_oper_log` VALUES ('321', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2071', '127.0.0.1', '内网IP', '2071 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:14:08', '20');
INSERT INTO `sys_oper_log` VALUES ('322', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2072', '127.0.0.1', '内网IP', '2072 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:14:09', '8');
INSERT INTO `sys_oper_log` VALUES ('323', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2067', '127.0.0.1', '内网IP', '2067 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:14:11', '9');
INSERT INTO `sys_oper_log` VALUES ('324', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"车主信息状态\",\"dictType\":\"park_customer_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:15:23', '17');
INSERT INTO `sys_oper_log` VALUES ('325', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"正常\",\"dictSort\":0,\"dictType\":\"park_customer_status\",\"dictValue\":\"0\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:15:34', '10');
INSERT INTO `sys_oper_log` VALUES ('326', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"冻结\",\"dictSort\":0,\"dictType\":\"park_customer_status\",\"dictValue\":\"1\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:15:41', '13');
INSERT INTO `sys_oper_log` VALUES ('327', '字典类型', '1', 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"是否默认车辆\",\"dictType\":\"park_vehicle_status\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:16:29', '13');
INSERT INTO `sys_oper_log` VALUES ('328', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"否\",\"dictSort\":0,\"dictType\":\"park_vehicle_status\",\"dictValue\":\"0\",\"listClass\":\"primary\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:16:41', '14');
INSERT INTO `sys_oper_log` VALUES ('329', '字典数据', '1', 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', '1', 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"是\",\"dictSort\":0,\"dictType\":\"park_vehicle_status\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"} ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:16:47', '13');
INSERT INTO `sys_oper_log` VALUES ('330', '代码生成', '6', 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', '1', 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"park_customer,park_customer_vehicle\",\"tplWebType\":\"element-plus\"}', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:17:09', '84');
INSERT INTO `sys_oper_log` VALUES ('331', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"customer\",\"className\":\"ParkCustomer\",\"columns\":[{\"capJavaField\":\"CustomerId\",\"columnComment\":\"客户ID\",\"columnId\":214,\"columnName\":\"customer_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"customerId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CustomerName\",\"columnComment\":\"客户姓名/昵称\",\"columnId\":215,\"columnName\":\"customer_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"customerName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Phone\",\"columnComment\":\"手机号码(通常作为登录账号)\",\"columnId\":216,\"columnName\":\"phone\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"phone\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":20,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Password\",\"columnComment\":\"登录密码(小程序若用手机号验证码可不填)\",\"columnId\":217,\"columnName\":\"password\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInser', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:17:34', '51');
INSERT INTO `sys_oper_log` VALUES ('332', '代码生成', '2', 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', '1', 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"vehicle\",\"className\":\"ParkCustomerVehicle\",\"columns\":[{\"capJavaField\":\"BindId\",\"columnComment\":\"主键ID\",\"columnId\":224,\"columnName\":\"bind_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"bindId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CustomerId\",\"columnComment\":\"关联客户ID\",\"columnId\":225,\"columnName\":\"customer_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"customerId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"PlateNumber\",\"columnComment\":\"绑定的车牌号\",\"columnId\":226,\"columnName\":\"plate_number\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"plateNumber\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":21,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BindTime\",\"columnComment\":\"绑定时间\",\"columnId\":227,\"columnName\":\"bind_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2026-03-19 11:17:09\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:18:00', '21');
INSERT INTO `sys_oper_log` VALUES ('333', '代码生成', '8', 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', '1', 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"park_customer,park_customer_vehicle\"}', null, '0', null, '2026-03-19 11:18:04', '275');
INSERT INTO `sys_oper_log` VALUES ('334', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2153', '127.0.0.1', '内网IP', '2153 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:27:36', '34');
INSERT INTO `sys_oper_log` VALUES ('335', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2122', '127.0.0.1', '内网IP', '2122 ', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', '0', null, '2026-03-19 11:27:37', '3');
INSERT INTO `sys_oper_log` VALUES ('336', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2122', '127.0.0.1', '内网IP', '2122 ', '{\"msg\":\"存在子菜单,不允许删除\",\"code\":601}', '0', null, '2026-03-19 11:27:39', '2');
INSERT INTO `sys_oper_log` VALUES ('337', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2152', '127.0.0.1', '内网IP', '2152 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:27:41', '10');
INSERT INTO `sys_oper_log` VALUES ('338', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2151', '127.0.0.1', '内网IP', '2151 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:27:43', '11');
INSERT INTO `sys_oper_log` VALUES ('339', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2150', '127.0.0.1', '内网IP', '2150 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:27:45', '23');
INSERT INTO `sys_oper_log` VALUES ('340', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2149', '127.0.0.1', '内网IP', '2149 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:27:46', '18');
INSERT INTO `sys_oper_log` VALUES ('341', '菜单管理', '3', 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', '1', 'admin', '研发部门', '/system/menu/2148', '127.0.0.1', '内网IP', '2148 ', '{\"msg\":\"操作成功\",\"code\":200}', '0', null, '2026-03-19 11:27:49', '13');

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post` (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='岗位信息表';

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES ('1', 'ceo', '董事长', '1', '0', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_post` VALUES ('2', 'se', '项目经理', '2', '0', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_post` VALUES ('3', 'hr', '人力资源', '3', '0', 'admin', '2026-03-16 14:02:21', '', null, '');
INSERT INTO `sys_post` VALUES ('4', 'user', '普通员工', '4', '0', 'admin', '2026-03-16 14:02:21', '', null, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色信息表';

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES ('1', '超级管理员', 'admin', '1', '1', '1', '1', '0', '0', 'admin', '2026-03-16 14:02:21', '', null, '超级管理员');
INSERT INTO `sys_role` VALUES ('2', '普通角色', 'common', '2', '2', '1', '1', '0', '0', 'admin', '2026-03-16 14:02:21', '', null, '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和部门关联表';

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES ('2', '100');
INSERT INTO `sys_role_dept` VALUES ('2', '101');
INSERT INTO `sys_role_dept` VALUES ('2', '105');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和菜单关联表';

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES ('2', '1');
INSERT INTO `sys_role_menu` VALUES ('2', '2');
INSERT INTO `sys_role_menu` VALUES ('2', '3');
INSERT INTO `sys_role_menu` VALUES ('2', '4');
INSERT INTO `sys_role_menu` VALUES ('2', '100');
INSERT INTO `sys_role_menu` VALUES ('2', '101');
INSERT INTO `sys_role_menu` VALUES ('2', '102');
INSERT INTO `sys_role_menu` VALUES ('2', '103');
INSERT INTO `sys_role_menu` VALUES ('2', '104');
INSERT INTO `sys_role_menu` VALUES ('2', '105');
INSERT INTO `sys_role_menu` VALUES ('2', '106');
INSERT INTO `sys_role_menu` VALUES ('2', '107');
INSERT INTO `sys_role_menu` VALUES ('2', '108');
INSERT INTO `sys_role_menu` VALUES ('2', '109');
INSERT INTO `sys_role_menu` VALUES ('2', '110');
INSERT INTO `sys_role_menu` VALUES ('2', '111');
INSERT INTO `sys_role_menu` VALUES ('2', '112');
INSERT INTO `sys_role_menu` VALUES ('2', '113');
INSERT INTO `sys_role_menu` VALUES ('2', '114');
INSERT INTO `sys_role_menu` VALUES ('2', '115');
INSERT INTO `sys_role_menu` VALUES ('2', '116');
INSERT INTO `sys_role_menu` VALUES ('2', '117');
INSERT INTO `sys_role_menu` VALUES ('2', '500');
INSERT INTO `sys_role_menu` VALUES ('2', '501');
INSERT INTO `sys_role_menu` VALUES ('2', '1000');
INSERT INTO `sys_role_menu` VALUES ('2', '1001');
INSERT INTO `sys_role_menu` VALUES ('2', '1002');
INSERT INTO `sys_role_menu` VALUES ('2', '1003');
INSERT INTO `sys_role_menu` VALUES ('2', '1004');
INSERT INTO `sys_role_menu` VALUES ('2', '1005');
INSERT INTO `sys_role_menu` VALUES ('2', '1006');
INSERT INTO `sys_role_menu` VALUES ('2', '1007');
INSERT INTO `sys_role_menu` VALUES ('2', '1008');
INSERT INTO `sys_role_menu` VALUES ('2', '1009');
INSERT INTO `sys_role_menu` VALUES ('2', '1010');
INSERT INTO `sys_role_menu` VALUES ('2', '1011');
INSERT INTO `sys_role_menu` VALUES ('2', '1012');
INSERT INTO `sys_role_menu` VALUES ('2', '1013');
INSERT INTO `sys_role_menu` VALUES ('2', '1014');
INSERT INTO `sys_role_menu` VALUES ('2', '1015');
INSERT INTO `sys_role_menu` VALUES ('2', '1016');
INSERT INTO `sys_role_menu` VALUES ('2', '1017');
INSERT INTO `sys_role_menu` VALUES ('2', '1018');
INSERT INTO `sys_role_menu` VALUES ('2', '1019');
INSERT INTO `sys_role_menu` VALUES ('2', '1020');
INSERT INTO `sys_role_menu` VALUES ('2', '1021');
INSERT INTO `sys_role_menu` VALUES ('2', '1022');
INSERT INTO `sys_role_menu` VALUES ('2', '1023');
INSERT INTO `sys_role_menu` VALUES ('2', '1024');
INSERT INTO `sys_role_menu` VALUES ('2', '1025');
INSERT INTO `sys_role_menu` VALUES ('2', '1026');
INSERT INTO `sys_role_menu` VALUES ('2', '1027');
INSERT INTO `sys_role_menu` VALUES ('2', '1028');
INSERT INTO `sys_role_menu` VALUES ('2', '1029');
INSERT INTO `sys_role_menu` VALUES ('2', '1030');
INSERT INTO `sys_role_menu` VALUES ('2', '1031');
INSERT INTO `sys_role_menu` VALUES ('2', '1032');
INSERT INTO `sys_role_menu` VALUES ('2', '1033');
INSERT INTO `sys_role_menu` VALUES ('2', '1034');
INSERT INTO `sys_role_menu` VALUES ('2', '1035');
INSERT INTO `sys_role_menu` VALUES ('2', '1036');
INSERT INTO `sys_role_menu` VALUES ('2', '1037');
INSERT INTO `sys_role_menu` VALUES ('2', '1038');
INSERT INTO `sys_role_menu` VALUES ('2', '1039');
INSERT INTO `sys_role_menu` VALUES ('2', '1040');
INSERT INTO `sys_role_menu` VALUES ('2', '1041');
INSERT INTO `sys_role_menu` VALUES ('2', '1042');
INSERT INTO `sys_role_menu` VALUES ('2', '1043');
INSERT INTO `sys_role_menu` VALUES ('2', '1044');
INSERT INTO `sys_role_menu` VALUES ('2', '1045');
INSERT INTO `sys_role_menu` VALUES ('2', '1046');
INSERT INTO `sys_role_menu` VALUES ('2', '1047');
INSERT INTO `sys_role_menu` VALUES ('2', '1048');
INSERT INTO `sys_role_menu` VALUES ('2', '1049');
INSERT INTO `sys_role_menu` VALUES ('2', '1050');
INSERT INTO `sys_role_menu` VALUES ('2', '1051');
INSERT INTO `sys_role_menu` VALUES ('2', '1052');
INSERT INTO `sys_role_menu` VALUES ('2', '1053');
INSERT INTO `sys_role_menu` VALUES ('2', '1054');
INSERT INTO `sys_role_menu` VALUES ('2', '1055');
INSERT INTO `sys_role_menu` VALUES ('2', '1056');
INSERT INTO `sys_role_menu` VALUES ('2', '1057');
INSERT INTO `sys_role_menu` VALUES ('2', '1058');
INSERT INTO `sys_role_menu` VALUES ('2', '1059');
INSERT INTO `sys_role_menu` VALUES ('2', '1060');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) COLLATE utf8mb4_general_ci DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '密码',
  `status` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户信息表';

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES ('1', '103', 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7BbQbIBY5YXaftHlJlbeaeoQNfuanufOoc8ci2BDX5PRXk1a6BTka', '0', '0', '127.0.0.1', '2026-03-18 09:01:48', '2026-03-19 10:26:34', 'admin', '2026-03-16 14:02:21', '', '2026-03-19 10:26:34', '管理员');
INSERT INTO `sys_user` VALUES ('2', '105', 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-03-16 14:02:21', '2026-03-16 14:02:21', 'admin', '2026-03-16 14:02:21', '', null, '测试员');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户与岗位关联表';

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES ('1', '1');
INSERT INTO `sys_user_post` VALUES ('2', '2');

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户和角色关联表';

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES ('1', '1');
INSERT INTO `sys_user_role` VALUES ('2', '2');
