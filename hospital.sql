/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80100 (8.1.0)
 Source Host           : localhost:3306
 Source Schema         : hospital

 Target Server Type    : MySQL
 Target Server Version : 80100 (8.1.0)
 File Encoding         : 65001

 Date: 29/06/2026 09:12:12
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `blob_data` blob NULL,
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `calendar` blob NOT NULL,
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `fired_time` bigint NOT NULL,
  `sched_time` bigint NOT NULL,
  `priority` int NOT NULL,
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `job_data` blob NULL,
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `last_checkin_time` bigint NOT NULL,
  `checkin_interval` bigint NOT NULL,
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `repeat_count` bigint NOT NULL,
  `repeat_interval` bigint NOT NULL,
  `times_triggered` bigint NOT NULL,
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `int_prop_1` int NULL DEFAULT NULL,
  `int_prop_2` int NULL DEFAULT NULL,
  `long_prop_1` bigint NULL DEFAULT NULL,
  `long_prop_2` bigint NULL DEFAULT NULL,
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL,
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL,
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `next_fire_time` bigint NULL DEFAULT NULL,
  `prev_fire_time` bigint NULL DEFAULT NULL,
  `priority` int NULL DEFAULT NULL,
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `start_time` bigint NOT NULL,
  `end_time` bigint NULL DEFAULT NULL,
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `misfire_instr` smallint NULL DEFAULT NULL,
  `job_data` blob NULL,
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_app_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_app_menu`;
CREATE TABLE `sys_app_menu`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `menu_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单编码',
  `menu_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单类型:（M目录 C菜单 F按钮）',
  `parent_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '父级菜单id',
  `order_num` int UNSIGNED NOT NULL COMMENT '显示顺序',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '菜单状态: 0:显示 1:隐藏',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'APP 菜单控制' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_app_menu
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2021-05-29 17:21:52', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2021-05-29 17:21:52', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2021-05-29 17:21:52', '', NULL, '深色主题theme-dark，浅色主题theme-light');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '互联网医院', 0, '管理员', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2021-05-29 17:21:51', 'admin', '2022-03-03 11:05:30');

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (19, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (20, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (21, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (22, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (23, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (24, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (25, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (26, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (27, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (28, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (29, 0, '门诊', '1', 'dept_type', NULL, NULL, 'N', '0', 'admin', '2021-06-08 16:29:03', NULL, NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (30, 0, '住院', '2', 'dept_type', NULL, NULL, 'N', '0', 'admin', '2021-06-08 16:29:30', NULL, NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (31, 0, '执行(医技) ', '3', 'dept_type', NULL, NULL, 'N', '0', 'admin', '2021-06-08 16:29:52', NULL, NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (32, 0, '行政', '4', 'dept_type', NULL, NULL, 'N', '0', 'admin', '2021-06-08 16:30:00', NULL, NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (33, 0, '启用', '0', 'common_status', NULL, NULL, 'N', '0', 'admin', '2021-06-08 16:39:56', NULL, NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (34, 0, '禁用', '1', 'common_status', NULL, NULL, 'N', '0', 'admin', '2021-06-08 16:40:13', NULL, NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (35, 1, '本人', '1', 'sys_patient_relationship', NULL, NULL, 'N', '0', 'admin', '2024-05-16 14:03:59', 'admin', '2024-05-16 14:04:27', NULL);
INSERT INTO `sys_dict_data` VALUES (36, 2, '子女', '2', 'sys_patient_relationship', NULL, NULL, 'N', '0', 'admin', '2024-05-16 14:04:20', 'admin', '2024-05-16 14:04:39', NULL);
INSERT INTO `sys_dict_data` VALUES (37, 3, '父母', '3', 'sys_patient_relationship', NULL, NULL, 'N', '0', 'admin', '2024-05-16 14:04:47', NULL, NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (38, 4, '其他', '4', 'sys_patient_relationship', NULL, NULL, 'N', '0', 'admin', '2024-05-16 14:04:47', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 104 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2021-05-29 17:21:52', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (101, '科室类型', 'dept_type', '0', 'admin', '2021-06-08 16:28:18', NULL, NULL, 'his 科室类型');
INSERT INTO `sys_dict_type` VALUES (102, '通用状态', 'common_status', '0', 'admin', '2021-06-08 16:39:40', NULL, NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (103, '就诊人关系', 'sys_patient_relationship', '0', 'admin', '2024-05-16 14:03:07', 'admin', '2024-05-30 17:46:23', '就诊人关系');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2021-05-29 17:21:52', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2021-05-29 17:21:52', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2021-05-29 17:21:52', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2044 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, 1, 0, 'M', '0', '0', '', 'system', 'admin', '2021-05-29 17:21:51', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2021-05-29 17:21:51', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2021-05-29 17:21:51', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2021-05-29 17:21:51', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2021-05-29 17:21:51', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2021-05-29 17:21:51', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2021-05-29 17:21:51', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (1001, '用户查询', 100, 1, '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户新增', 100, 2, '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户修改', 100, 3, '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户删除', 100, 4, '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导出', 100, 5, '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '用户导入', 100, 6, '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '重置密码', 100, 7, '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色查询', 101, 1, '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色新增', 101, 2, '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色修改', 101, 3, '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色删除', 101, 4, '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '角色导出', 101, 5, '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单查询', 102, 1, '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单新增', 102, 2, '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单修改', 102, 3, '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '菜单删除', 102, 4, '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门查询', 103, 1, '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门新增', 103, 2, '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门修改', 103, 3, '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '部门删除', 103, 4, '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典查询', 105, 1, '#', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典新增', 105, 2, '#', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典修改', 105, 3, '#', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典删除', 105, 4, '#', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '字典导出', 105, 5, '#', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数查询', 106, 1, '#', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数新增', 106, 2, '#', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数修改', 106, 3, '#', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数删除', 106, 4, '#', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '参数导出', 106, 5, '#', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '医院管理', 0, 4, 'hospital', NULL, 1, 0, 'M', '0', '0', NULL, '医院管理 14', 'admin', '2021-06-01 17:52:47', 'admin', '2021-08-04 18:21:10', '');
INSERT INTO `sys_menu` VALUES (2001, '医院信息', 2000, 1, 'hospital-info', 'hospital/index', 1, 0, 'C', '0', '0', 't:hospital:list', '医院信息 18', 'admin', '2021-06-01 17:55:40', 'admin', '2021-06-01 17:56:02', '');
INSERT INTO `sys_menu` VALUES (2002, '科室信息', 2000, 2, 'department', 'department/index', 1, 0, 'C', '0', '0', 't:department:list', '科室 1', 'admin', '2021-06-02 21:37:35', 'admin', '2021-06-02 21:48:57', '');
INSERT INTO `sys_menu` VALUES (2003, '医生信息', 2000, 3, 'doctor', 'doctor/index', 1, 1, 'C', '0', '0', 't:doctor:list', '医生 12', 'admin', '2021-06-07 20:38:24', 'admin', '2021-06-07 20:38:54', '');
INSERT INTO `sys_menu` VALUES (2004, '挂号类别', 2000, 4, 'register-type', 'register-type/index', 1, 1, 'C', '0', '0', 't:register-type:list', 'button', 'admin', '2021-06-08 11:49:20', 'admin', '2021-06-08 11:50:40', '');
INSERT INTO `sys_menu` VALUES (2005, '排班管理', 0, 5, 'schedule', NULL, 1, 0, 'M', '0', '0', NULL, '排班管理 5', 'admin', '2021-06-16 11:20:42', 'admin', '2021-06-16 15:29:13', '');
INSERT INTO `sys_menu` VALUES (2006, '排班表', 2005, 1, 'schedule-info', 'schedule/index', 1, 1, 'C', '0', '0', 't:schedule:planlist', '排班 10', 'admin', '2021-06-16 11:21:50', 'admin', '2021-06-16 15:29:24', '');
INSERT INTO `sys_menu` VALUES (2007, '停诊记录', 2005, 2, 'stop', 'schedule/stop/index', 1, 1, 'C', '0', '0', 't:schedule:stop:list', '门诊医生停诊 15', 'admin', '2021-06-19 17:00:34', 'admin', '2021-08-04 18:23:09', '');
INSERT INTO `sys_menu` VALUES (2008, '替诊记录', 2005, 3, 'replace', 'schedule/replace/index', 1, 1, 'C', '0', '0', 't:schedule:replace:list', '门诊医生替诊 16', 'admin', '2021-06-19 17:01:37', 'admin', '2021-08-04 18:23:17', '');
INSERT INTO `sys_menu` VALUES (2009, '客户管理', 0, 6, 'customer', NULL, 1, 0, 'M', '0', '0', NULL, '客户管理 8', 'admin', '2021-06-19 17:03:23', 'admin', '2021-08-04 18:23:27', '');
INSERT INTO `sys_menu` VALUES (2010, '用户列表', 2009, 1, 'user-info', 'user/index', 1, 1, 'C', '0', '0', 't:user:list', '用户列表 2', 'admin', '2021-06-23 17:14:25', 'admin', '2021-06-30 18:31:48', '');
INSERT INTO `sys_menu` VALUES (2011, '医院公告', 2000, 2, 'notice', 'hospital/notice', 1, 0, 'C', '0', '0', 't:hospital:notice:list', '公告 3', 'admin', '2021-06-25 14:37:49', 'admin', '2021-08-04 18:22:02', '');
INSERT INTO `sys_menu` VALUES (2012, '健康资讯', 2000, 6, 'information', 'information/index', 1, 1, 'C', '0', '0', 't:information:list', '健康 0', 'admin', '2021-06-25 16:28:01', 'admin', '2021-06-25 16:29:37', '');
INSERT INTO `sys_menu` VALUES (2013, '就诊人列表', 2009, 2, 'patient', 'patient/index', 1, 0, 'C', '0', '0', 't:patient:list', 'date', 'admin', '2021-06-26 18:51:31', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2014, '挂号记录', 2009, 3, 'register-record', 'register-record/index', 1, 0, 'C', '0', '0', 't:register-record:list', '挂号记录 9', 'admin', '2021-06-26 21:05:29', 'admin', '2021-08-04 18:23:52', '');
INSERT INTO `sys_menu` VALUES (2022, '缴费记录', 2009, 4, 'pay-record', 'pay-record/index', 1, 0, 'C', '0', '0', 't:pay-record:list', '缴费记录 11', 'admin', '2021-06-26 21:15:20', 'admin', '2021-06-27 16:54:42', '');
INSERT INTO `sys_menu` VALUES (2023, '退费记录', 2009, 5, 'refund-record', 'refund-record/index', 1, 0, 'C', '0', '0', 't:refund-record:list', '退费记录 4', 'admin', '2021-06-27 16:56:08', 'admin', '2021-06-27 16:57:12', '');
INSERT INTO `sys_menu` VALUES (2024, '排班配置', 2005, 0, 'schedule-config', 'schedule/config/index', 1, 1, 'C', '0', '0', 't:schedule:config:list', 'eye', 'admin', '2021-06-29 17:09:36', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2025, '修改', 2002, 1, '', NULL, 1, 0, 'F', '0', '0', 't:department:update', '#', 'admin', '2021-07-23 15:09:28', 'admin', '2021-07-23 15:11:05', '');
INSERT INTO `sys_menu` VALUES (2026, '修改', 2003, 1, '', NULL, 1, 0, 'F', '0', '0', 't:doctor:update', '#', 'admin', '2021-07-23 15:09:47', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2027, '新增', 2001, 1, '', NULL, 1, 0, 'F', '0', '0', 't:hospital:save', '#', 'admin', '2021-07-23 15:30:10', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2028, '修改', 2001, 2, '', NULL, 1, 0, 'F', '0', '0', 't:hospital:update', '#', 'admin', '2021-07-23 15:30:46', 'admin', '2021-07-23 15:31:14', '');
INSERT INTO `sys_menu` VALUES (2029, '删除', 2001, 3, '', NULL, 1, 0, 'F', '0', '0', 't:hospital:remove', '#', 'admin', '2021-07-23 15:31:00', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2030, '同步科室', 2002, 2, '', NULL, 1, 0, 'F', '0', '0', 't:department:sync', '#', 'admin', '2021-07-23 15:31:49', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2031, '同步医生', 2003, 2, '', NULL, 1, 0, 'F', '0', '0', 't:doctor:sync', '#', 'admin', '2021-07-23 15:32:14', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2032, '新增', 2011, 1, '', NULL, 1, 0, 'F', '0', '0', 't:hospital:notice:save', '#', 'admin', '2021-07-23 15:33:00', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2033, '修改', 2011, 2, '', NULL, 1, 0, 'F', '0', '0', 't:hospital:notice:update', '#', 'admin', '2021-07-23 15:33:20', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2034, '删除', 2011, 3, '', NULL, 1, 0, 'F', '0', '0', 't:hospital:notice:remove', '#', 'admin', '2021-07-23 15:33:35', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2035, '同步', 2004, 1, '', NULL, 1, 0, 'F', '0', '0', 't:register-type:sync', '#', 'admin', '2021-07-23 15:34:01', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2036, '新增', 2012, 1, '', NULL, 1, 0, 'F', '0', '0', 't:information:save', '#', 'admin', '2021-07-23 15:34:56', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2037, '修改', 2012, 2, '', NULL, 1, 0, 'F', '0', '0', 't:information:update', '#', 'admin', '2021-07-23 15:35:12', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2038, '删除', 2012, 3, '', NULL, 1, 0, 'F', '0', '0', 't:information:remove', '#', 'admin', '2021-07-23 15:35:27', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2039, '新增', 2024, 1, '', NULL, 1, 0, 'F', '0', '0', 't:schedule:config:save', '#', 'admin', '2021-07-23 15:36:35', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2040, '修改', 2024, 2, '', NULL, 1, 0, 'F', '0', '0', 't:schedule:config:update', '#', 'admin', '2021-07-23 15:36:57', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2041, '删除', 2024, 3, '', NULL, 1, 0, 'F', '0', '0', 't:schedule:config:remove', '#', 'admin', '2021-07-23 15:37:09', NULL, NULL, '');
INSERT INTO `sys_menu` VALUES (2042, '问卷管理', 0, 7, 'questionnaire', NULL, 1, 0, 'M', '0', '0', NULL, '问卷管理 13', 'admin', '2021-08-03 16:02:37', 'admin', '2021-08-03 16:02:52', '');
INSERT INTO `sys_menu` VALUES (2043, '问卷列表', 2042, 1, 'questionnaire/list', 'questionnaire/index', 1, 0, 'C', '0', '0', 't:questionnaire:list', '问卷 6', 'admin', '2021-08-03 16:03:57', 'admin', '2021-08-03 16:04:19', '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`oper_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2021-05-29 17:21:51', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2021-05-29 17:21:51', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2021-05-29 17:21:51', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '医院管理员', 'hosadmin', 2, '2', 1, 0, '0', '1', 'admin', '2021-05-29 17:21:51', 'admin', '2021-06-07 21:34:45', '医院管理员');
INSERT INTO `sys_role` VALUES (3, '门诊部管理员', 'rzfymzb', 3, '1', 1, 1, '0', '1', 'admin', '2021-07-21 10:20:06', 'admin', '2021-07-21 10:19:33', NULL);
INSERT INTO `sys_role` VALUES (4, '门诊部管理员', '门诊部管理员', 3, '1', 1, 1, '0', '1', 'admin', '2021-07-21 10:20:06', NULL, NULL, NULL);
INSERT INTO `sys_role` VALUES (5, '护理部', 'hulibu', 2, '1', 1, 1, '0', '0', 'admin', '2022-06-08 15:19:46', 'admin', '2022-06-08 15:22:06', NULL);
INSERT INTO `sys_role` VALUES (6, '111', 'admin1', 3, '1', 1, 1, '0', '1', 'admin', '2022-06-08 17:32:34', 'admin', '2022-06-08 17:37:51', NULL);

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (5, 2042);
INSERT INTO `sys_role_menu` VALUES (5, 2043);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 100, 'admin', '管理员', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$A/uH6didvi7UUsa8ga2B.uK23YJJLzWGdd6icBuaTbgJj7cbc7d2m', '0', '0', '127.0.0.1', '2026-06-29 08:48:12', 'admin', '2021-05-29 17:21:51', 'admin', '2026-06-29 08:48:12', '管理员');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (9, 5);
INSERT INTO `sys_user_role` VALUES (10, 5);

-- ----------------------------
-- Table structure for t_alipay_commerce_medical_record
-- ----------------------------
DROP TABLE IF EXISTS `t_alipay_commerce_medical_record`;
CREATE TABLE `t_alipay_commerce_medical_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键',
  `pay_user_id` int NULL DEFAULT NULL COMMENT '支付者ID',
  `pay_auth_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '线上支付授权编码',
  `auth_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '线上身份验证授权码',
  `medical_card_inst_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '医保电子凭证机构编码',
  `medical_card_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户医保电子凭证授权码',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_alipay_commerce_medical_record
-- ----------------------------

-- ----------------------------
-- Table structure for t_covid19test_record
-- ----------------------------
DROP TABLE IF EXISTS `t_covid19test_record`;
CREATE TABLE `t_covid19test_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL COMMENT '用户Id',
  `patient_id` int NULL DEFAULT NULL COMMENT '就诊人ID',
  `patient_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '就诊人名称',
  `calc_flag` int NULL DEFAULT NULL COMMENT '计量方式',
  `fee_item_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '收费项目ID',
  `item_check_type_id` int NULL DEFAULT NULL COMMENT '检查类型ID',
  `item_class_type_id` int NULL DEFAULT NULL COMMENT '诊疗项目类型ID',
  `item_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '诊疗项目ID',
  `item_sample_tube_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标本采集管类型ID',
  `item_type_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '诊疗项目目录ID',
  `f_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '诊疗项目目录ID',
  `f_number` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '诊疗项目编码',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '疗项目价格',
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '疗项目单位',
  `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '业务订单号',
  `out_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付订单号',
  `register_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '门诊ID',
  `register_mz_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '门诊编号',
  `source` int NULL DEFAULT NULL COMMENT '订单来源',
  `fee_bill_ids` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '费用单据id',
  `pay_model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付模式',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `status` int NULL DEFAULT NULL COMMENT '支付状态',
  `sync_status` int NULL DEFAULT NULL COMMENT 'HIS数据同步状态',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_covid19test_record
-- ----------------------------

-- ----------------------------
-- Table structure for t_department
-- ----------------------------
DROP TABLE IF EXISTS `t_department`;
CREATE TABLE `t_department`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `his_dept_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `dept_type` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '科室类型: 1:门诊 2:住院 3:执行(医技) 4:行政',
  `code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `image_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '科室图片',
  `telephone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `position` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `status` tinyint UNSIGNED NULL DEFAULT 0,
  `special` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '是否专科: 0:否  1:是',
  `iseq` int UNSIGNED NULL DEFAULT NULL,
  `parent_id` int NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `his_dept_id`(`his_dept_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 343 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_department
-- ----------------------------
INSERT INTO `t_department` VALUES (273, 'e9e81599-2f82-421f-b702-96bd9a215493', '院委', 4, '0001', '', '', '', '', 1, 0, 0, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-03 16:23:45');
INSERT INTO `t_department` VALUES (274, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '医政科', 4, '0040', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-02 16:33:51');
INSERT INTO `t_department` VALUES (275, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', '两癌筛查室', 0, '0023', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">医学检验科集临床检验、妇幼保健筛查、科研教学于一体的综合性医学实验室，按国家生物安全二级标准规范建设。科室布局科学合理，流程严谨有序，下设采血室、常规室、生化室及艾滋病筛查实验室四大功能区域，精准覆盖妇幼人群全周期检验需求，为妇女儿童健康筑牢第一道防线。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室现有专业技术人员10名，均具备扎实的专业素养与丰富的临床经验，形成结构合理、业务精湛的专业团队。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">依托先进硬件支撑精准检测，科室配备迈瑞全自动生化分析仪、新产业全自动发光分析仪、迈瑞全自动血液常规分析仪、迈瑞全自动尿沉渣分析仪等一系列高端检验设备。设备自动化程度高、检测效率快、精准度强，能有效满足临床快速诊疗需求，为检验结果的准确性与时效性提供硬核保障，适配妇幼人群高频检验项目与特殊检测需求。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p><span style=\"font-family: 仿宋; font-size: 16pt;\">（一）常规临床检验：开展血液检验、体液检验、生化肝肾功能检验等基础项目，覆盖血尿便常规、凝血功能、电解质、肝肾功能等全维度检测，为临床常见病、多发病诊断提供核心数据支撑。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p><span style=\"font-family: 仿宋; font-size: 16pt;\">（二）妇幼特色免疫检测：检验科三大常规项目、生化免疫、重点开展免疫发光激素六项、肿瘤抗原、甲状腺功能等女性及儿童专属检测项目，涵盖女性内分泌评估、儿童生长发育指标监测、甲状腺功能筛查等关键内容，精准护航孕期保健、产后康复与儿童健康成长。并承担多项国家级及省级免费公共卫生筛查任务，包括产前免费两癌筛查、免费血清筛查、免费婚检筛查等，助力早期疾病筛查与干预，降低妇幼人群健康风险，推动妇幼健康事业高质量发展。目前科室累计开展检验项目150余项，项目覆盖全面、特色鲜明，既能满足日常临床诊疗需求，又能精准匹配妇幼人群特殊健康需求，实现全周期、全方位检验服务覆盖。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-05-09 12:43:04');
INSERT INTO `t_department` VALUES (276, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', '听力筛查室', 0, '0024', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, NULL);
INSERT INTO `t_department` VALUES (277, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '后勤', 4, '0016', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-03 16:21:39');
INSERT INTO `t_department` VALUES (278, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '病案室', 4, '0034', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-03 16:21:44');
INSERT INTO `t_department` VALUES (279, '2ee60a3b-590e-4c03-a210-d3d019670862', '农合办', 4, '0017', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-03 16:21:49');
INSERT INTO `t_department` VALUES (280, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', '财务科', 4, '0012', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-03 16:21:54');
INSERT INTO `t_department` VALUES (281, '60134edd-5960-4d9a-a948-ca3d4f114301', '外科门诊', 1, '0020', '', '', '', '', 1, 0, 0, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-10 14:47:26');
INSERT INTO `t_department` VALUES (282, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '产后康复科', 1, '0028', '', '', '', '<p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院产后康复科（又称盆底与产后康复中心）是医院重点特色专科，由常爱娜主任领衔，专注女性产后全周期健康修复与盆底功能障碍防治，集评估、治疗、康复、保健于一体，采用现代康复技术+中医传统理疗结合模式，为产后妈妈、生育期女性提供专业、安全、个性化康复服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">分区规范，设盆底筛查室、治疗室、产后42天复查门诊、中药理疗室、手法康复室等，环境温馨舒适</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">妇产科、中医、康复专业医护组成，经验丰富、手法专业，定期赴省市级医院进修学习</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">配备生物反馈电刺激/磁刺激盆底治疗仪、中药熏蒸仪、艾灸床、形体矫正设备等</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">核心服务范围</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">1.&nbsp;盆底功能康复- 盆底肌修复、压力性尿失禁（咳嗽/大笑漏尿）、阴道松弛、子宫/阴道壁脱垂、性功能改善</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">2.&nbsp;产后形体与体态修复- 腹直肌分离闭合、骨盆矫正、耻骨联合分离、腹部塑形、腰背痛/颈肩痛调理、体态矫正（高低肩、长短腿）</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">3.&nbsp;产后生殖与体质调理- 子宫复旧、恶露不尽、产后体虚、气血不足、宫寒、产后失眠、月子病、产后痔疮</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">4.&nbsp;乳腺与哺乳支持- 催乳通乳、乳腺疏通、哺乳期乳腺炎、乳房保养、科学回奶</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">5.&nbsp;中医特色理疗- 中药熏蒸（满月发汗）、督脉灸、脐灸、艾灸、穴位贴敷、经络疏通、中药洗头</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">6.&nbsp;私密与美容修复- 淡化妊娠纹、私密紧致、面部提升淡斑、头疗养生</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 妇幼专科精准定位：专注女性产后与盆底，区别于普通美容院，医疗级安全、专业、规范</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 中西医结合：现代康复技术+中医外治，标本兼顾，温和无副作用</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全周期管理：覆盖产后42天复查→盆底筛查→方案定制→疗程治疗→效果评估→长期保健</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"><font>- 疗效可靠：盆底康复有效率达98%，深受本地宝妈认可</font></span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-03 15:29:29');
INSERT INTO `t_department` VALUES (283, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '妇保门诊', 1, '0021', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院妇科是医院核心重点科室，集医疗、保健、教学于一体，以“女性全生命周期健康管理”为理念，专注妇科疾病诊治与妇幼健康服务，设备先进、团队专业，为区域女性提供安全、高效、贴心的诊疗体验。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开放床位20张，团队经验丰富，擅长妇科常见病、多发病及急危重症救治。常年引入省妇幼保健院、市妇产医院专家坐诊、手术，让本地患者不出祥符区即可享受省级优质医疗资源。门诊位于门诊二楼，设规范诊室、治疗室；配备腹腔镜、宫腔镜、阴道镜、超声设备等先进诊疗仪器，保障精准诊断与手术治疗。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">核心诊疗范围</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">1.&nbsp;妇科常见病诊治</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">涵盖阴道炎、宫颈炎、盆腔炎等炎症，月经不调、痛经、多囊卵巢综合征等内分泌疾病，子宫肌瘤、卵巢囊肿等良性肿瘤，以及更年期综合征调理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">2.&nbsp;微创手术与高端手术- 腹腔镜手术：子宫全切、肌瘤剔除、卵巢囊肿剔除、宫外孕等，微创创伤小、恢复快。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫腔镜手术：宫腔粘连分离、子宫纵隔切除、内膜息肉切除等，精准处理宫腔病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 阴式手术：阴式子宫全切等，无腹部疤痕、术后疼痛轻。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫颈疾病：LEEP刀手术、宫颈锥形切除，高效治疗宫颈病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">3.&nbsp;计划生育与不孕不育</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开展超导可视无痛人流、输卵管造影、不孕不育诊治，为备孕女性提供专业指导与治疗方案。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">4.&nbsp;乳腺疾病专项</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">诊治乳腺增生、急性乳腺炎、乳腺良性肿瘤，提供乳腺超声、触诊、中药调理等一体化服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 微创为主：以腹腔镜、宫腔镜等微创技术为核心，减少创伤、缩短住院时间，兼顾美观与疗效。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 妇幼专科定位：依托妇幼医院背景，联动产科、产后康复科，实现“孕前-孕期-产后”全周期健康管理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 中西医结合：在手术治疗基础上，结合中药调理、穴位贴敷等，改善术后恢复、慢性炎症等问题。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全程关怀：从门诊筛查、治疗到术后随访，提供一对一诊疗服务，注重患者隐私与心理关怀。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 1, 0, 0, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-10 14:48:12');
INSERT INTO `t_department` VALUES (284, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '新生儿科门诊', 1, '0031', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院新生儿科是专注于新生儿疾病诊疗与重症监护的专业科室，科室技术力量雄厚，人才梯队配置合理，现有副高级职称医师1名、主治医师2名、住院医师2名，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">护理人员</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">7</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人，其中主管护师</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人，护师</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">6</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">,</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">组建了一支专业素养过硬、临床经验丰富的医</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">护</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">团队。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室配备无创呼吸机</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">T组合</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">新生儿多功能</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">暖箱、血气分析仪、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">超净台</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">等先进诊疗设备，可全面开展新生儿常见疾病、多发病诊治，以及早产儿、低体重儿、新生儿窒息等急危重症的早期救治与监护工作。团队始终秉持以患儿为中心的理念，凭借规范的诊疗流程、精细化的护理服务，全力守护新生儿生命健康，为辖区内新生儿提供安全、专业、优质的医疗保障。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-05-21 17:38:06');
INSERT INTO `t_department` VALUES (285, '72283e05-f6e0-4e75-86b4-cb08952d200f', '中医科', 1, '0022', '', '', '', '', 1, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, '2026-06-10 14:46:33');
INSERT INTO `t_department` VALUES (286, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '控感科', 0, '0025', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:20', NULL, NULL);
INSERT INTO `t_department` VALUES (287, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '发热门诊', 1, '0026', '', '', '', '', 1, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-10 14:46:59');
INSERT INTO `t_department` VALUES (288, 'feef91e3-e8f8-4620-9239-d64aab22514c', '婚检门诊', 1, '0004', '', '', '', '', 1, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-10 14:47:06');
INSERT INTO `t_department` VALUES (289, '78c0ef58-f108-4456-87a0-f954872e3710', '儿保门诊', 1, '0005', '', '', '', '', 1, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-10 14:47:14');
INSERT INTO `t_department` VALUES (290, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '口腔科门诊', 1, '0006', '', '', '', '<p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">开封市祥符区妇幼保健院口腔科，是本院重点打造的特色诊疗科室之一，致力于为全区妇女儿童及广大群众提供专业、安全、温馨的口腔健康服务。</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">科室配备2台先进牙科综合治疗椅，拥有一支技术过硬、经验丰富的专业医疗团队：现有2名执业医师、2名专业护士，团队成员均具备扎实的口腔医学理论基础与丰富的临床诊疗经验，始终以严谨负责的态度对待每一位患者，确保诊疗过程规范、高效、舒适。</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">科室诊疗范围全面覆盖各类基础口腔项目与特色保健服务：</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">✅ 基础诊疗项目：镶牙、补牙、拔牙、各类牙痛诊疗，针对龋齿、牙髓炎、根尖周炎、牙周炎等常见口腔疾病提供精准治疗，解决各类牙齿疼痛与缺损问题；</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">✅ 特色诊疗项目：牙齿矫正，为儿童、青少年及成人提供个性化正畸方案，改善牙列不齐、咬合异常等问题，重塑健康美观的牙列形态；</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">✅ 口腔保健服务：儿童口腔涂氟、窝沟封闭、口腔健康检查、口腔卫生指导、牙周护理等，尤其关注儿童口腔健康，助力孩子养成良好护牙习惯，预防龋齿等儿童常见口腔问题；</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">✅ 健康宣教推广：定期开展口腔健康科普宣传，走进社区、校园普及口腔保健知识，提升群众口腔健康意识，帮助大家树立科学护牙理念。</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\">科室始终秉持“以患者为中心，以健康为根本”的服务理念，坚持规范诊疗、用心服务，以专业的技术、舒适的环境和贴心的服务，守护每一位患者的口腔健康，为您的牙齿保驾护航。</span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:12.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 1, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-09 16:15:06');
INSERT INTO `t_department` VALUES (291, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '儿科门诊', 1, '0007', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院儿内科创建于1990年</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">共</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">床位30张，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">医护人员1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">5</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">主要开展开展中药贴敷、中药洗浴、小儿推拿、艾灸、耳穴压豆等，治疗各种小儿呼吸系统疾病（如：肺炎、急性支气管炎、急性喉炎、急慢性扁桃体炎、鼻窦炎等） 消化系统疾病：（如口炎‘溃疡性口炎、疱疹性口炎、鹅口疮等’，病毒性肠炎、细菌性肠炎、急慢性肠系膜淋巴结炎、不完全性肠梗阻等）</span><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:仿宋;\nmso-bidi-font-family:仿宋;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">配备有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">中频治疗仪、心电监护仪、红外线治疗仪、深度机械排痰仪、低负压吸引器等多种中西医诊疗设备，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 15:11:24');
INSERT INTO `t_department` VALUES (292, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '产科门诊', 1, '0008', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">开封市祥符区妇幼保健院产科</span><span style=\"font-family: 仿宋; font-size: 16pt;\">是</span><span style=\"font-family: 仿宋; font-size: 16pt;\">一个</span><span style=\"font-family: 仿宋; font-size: 16pt;\">集医疗、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">预防、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">保健于一体的</span><span style=\"font-family: 仿宋; font-size: 16pt;\">专业技术全面</span><span style=\"font-family: 仿宋; font-size: 16pt;\">科室，专注于孕产妇全周期健康管理与高危妊娠规范化诊疗，技术力量雄厚、服务体系完善，为母婴安全提供全方位保障。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室拥有一支经验丰富、技术精湛的专业医护团队，擅长正常妊娠管理、高危妊娠（妊娠期高血压、妊娠期糖尿病、前置胎盘、胎盘早剥、多胎妊娠等）诊治、难产处理、剖宫产手术、无痛分娩、导乐陪伴分娩、产后康复指导等。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室设有普通产科门诊、高危妊娠门诊、孕期保健门诊、产后康复门诊</span><span style=\"font-family: 仿宋; font-size: 16pt;\">、营养门诊、早孕门诊、产前筛查门诊等，</span><span style=\"font-family: 仿宋; font-size: 16pt;\">配备胎心监护室、待产室、分娩室、母婴同室病房、新生儿抚触室等完善诊疗区域，推行“孕前—孕期—分娩—产后”一体化服务，注重人文关怀，保障分娩安全与舒适体验。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">始终坚持“母婴安全至上、优质服务为本”的理念，以规范诊疗、精准管理、温馨服务为核心，为每一位孕产妇提供专业、安全、贴心的产科医疗服务。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-02 16:34:53');
INSERT INTO `t_department` VALUES (293, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '妇科门诊', 1, '0033', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院妇科是医院核心重点科室，集医疗、保健、教学于一体，以“女性全生命周期健康管理”为理念，专注妇科疾病诊治与妇幼健康服务，设备先进、团队专业，为区域女性提供安全、高效、贴心的诊疗体验。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开放床位20张，团队经验丰富，擅长妇科常见病、多发病及急危重症救治。常年引入省妇幼保健院、市妇产医院专家坐诊、手术，让本地患者不出祥符区即可享受省级优质医疗资源。门诊位于门诊二楼，设规范诊室、治疗室；配备腹腔镜、宫腔镜、阴道镜、超声设备等先进诊疗仪器，保障精准诊断与手术治疗。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">核心诊疗范围</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">1.&nbsp;妇科常见病诊治</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">涵盖阴道炎、宫颈炎、盆腔炎等炎症，月经不调、痛经、多囊卵巢综合征等内分泌疾病，子宫肌瘤、卵巢囊肿等良性肿瘤，以及更年期综合征调理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">2.&nbsp;微创手术与高端手术- 腹腔镜手术：子宫全切、肌瘤剔除、卵巢囊肿剔除、宫外孕等，微创创伤小、恢复快。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫腔镜手术：宫腔粘连分离、子宫纵隔切除、内膜息肉切除等，精准处理宫腔病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 阴式手术：阴式子宫全切等，无腹部疤痕、术后疼痛轻。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫颈疾病：LEEP刀手术、宫颈锥形切除，高效治疗宫颈病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">3.&nbsp;计划生育与不孕不育</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开展超导可视无痛人流、输卵管造影、不孕不育诊治，为备孕女性提供专业指导与治疗方案。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">4.&nbsp;乳腺疾病专项</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">诊治乳腺增生、急性乳腺炎、乳腺良性肿瘤，提供乳腺超声、触诊、中药调理等一体化服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 微创为主：以腹腔镜、宫腔镜等微创技术为核心，减少创伤、缩短住院时间，兼顾美观与疗效。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 妇幼专科定位：依托妇幼医院背景，联动产科、产后康复科，实现“孕前-孕期-产后”全周期健康管理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 中西医结合：在手术治疗基础上，结合中药调理、穴位贴敷等，改善术后恢复、慢性炎症等问题。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全程关怀：从门诊筛查、治疗到术后随访，提供一对一诊疗服务，注重患者隐私与心理关怀。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-02 16:34:59');
INSERT INTO `t_department` VALUES (294, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '儿童康复门诊', 1, '0046', '', '', '', '<p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;text-align:center;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">祥符区妇幼保健院儿童康复科简介</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:15.0000pt;mso-char-indent-count:1.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">祥符区妇幼保健院儿童康复科是医院重点发展科室，同时为祥符区残联定点康复机构、祥符区儿童康复质量控制中心。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">科室现有专业技术人员15人，设有感觉统合训练室、多感官教室、情景训练室、言语治疗室、沙盘游戏治疗室、评估室等多个功能教室。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">科室主要诊疗范围包括：言语和语言发育障碍、儿童孤独症、精神发育迟滞、智力障碍、生长发育迟缓、多动症、构音障碍、脑瘫后遗症等。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-align:justify;text-justify:inter-ideograph;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:18.0000pt;\nmso-font-kerning:0.0000pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-weight:normal;\nfont-size:15.0000pt;mso-font-kerning:0.0000pt;\"><font>配备经颅磁治疗仪、听觉统合训练仪、脑电生物反馈治疗仪、蜡疗仪等先进设备，开展物理治疗、作业治疗、言语治疗、认知训练、感觉统合训练、引导式教育、多感官训练、情景教学、运动治疗等综合康复服务</font></span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-weight:normal;\nfont-size:15.0000pt;mso-font-kerning:0.0000pt;\"></span></p>', 1, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-10 14:49:55');
INSERT INTO `t_department` VALUES (295, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '急诊科', 0, '0039', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (296, '5ad515ed-ee73-4925-b955-941065e47345', '儿科综合门诊', 1, '0047', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院儿内科创建于1990年</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">共</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">床位30张，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">医护人员1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">5</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">主要开展开展中药贴敷、中药洗浴、小儿推拿、艾灸、耳穴压豆等，治疗各种小儿呼吸系统疾病（如：肺炎、急性支气管炎、急性喉炎、急慢性扁桃体炎、鼻窦炎等） 消化系统疾病：（如口炎‘溃疡性口炎、疱疹性口炎、鹅口疮等’，病毒性肠炎、细菌性肠炎、急慢性肠系膜淋巴结炎、不完全性肠梗阻等）</span><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:仿宋;\nmso-bidi-font-family:仿宋;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">配备有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">中频治疗仪、心电监护仪、红外线治疗仪、深度机械排痰仪、低负压吸引器等多种中西医诊疗设备，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 1, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-10 14:49:44');
INSERT INTO `t_department` VALUES (297, '6478a094-4922-45c2-ab6f-8385debb6b56', '供应室', 4, '0019', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:38');
INSERT INTO `t_department` VALUES (298, 'edf99637-a046-48d5-85fa-730308656cd2', '收费室', 4, '0009', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:43');
INSERT INTO `t_department` VALUES (299, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', '阅片室', 4, '0043', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:47');
INSERT INTO `t_department` VALUES (300, '6aecf925-b705-4b0b-ad48-c758ceeefec8', '托育中心', 0, '0041', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (301, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '药库', 4, '0002', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:54');
INSERT INTO `t_department` VALUES (302, '89c93959-1473-46a2-ae74-135dc968d24c', '东院区药房', 4, '0003', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:58');
INSERT INTO `t_department` VALUES (303, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'DR室', 3, '0035', '', '', '', '', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:23:17');
INSERT INTO `t_department` VALUES (304, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'B超室', 3, '0011', '', '', '', '<p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院超声科是医院核心医技科室，集检查诊断、健康保健于一体，以“精准超声护航妇幼全周期健康”为理念，专注妇幼超声诊断与健康筛查服务，设备先进、团队专业，为区域妇女儿童提供安全、高效、贴心的超声诊疗检查。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室团队由经验丰富的超声医师组成，深耕妇幼超声领域，擅长各类妇产科、儿科常见病、多发病及疑难病例的超声诊断，常年邀请省、市级妇幼保健院超声专家坐诊、带教，让本地患者不出祥符区即可享受省级优质超声医疗资源。科室位于门诊二楼，配备高端彩色多普勒超声诊断仪器（如美国GE、迈瑞R9、韩国三星等）及三维/四维超声成像系统检查。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">服务项目：</span></b><b><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></b></p><p style=\"margin-left: 8pt; text-indent: 0pt;\"><!--[if--><span style=\"font-family:仿宋;font-size:16.0000pt;mso-font-kerning:1.0000pt;\">1.&nbsp;</span><!--[endif]--><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">妇产科超声检查</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">产科超声：早中晚孕期检查、NT筛查、中孕期系统超声（大排畸）、晚孕期胎儿生长发育评估、四维超声成像、高危妊娠专项监测、产后子宫复旧超声评估等。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">妇科超声：子宫附件常规超声检查，子宫肌瘤、卵巢囊肿、子宫内膜病变、盆腔包块等妇科疾病诊断，多囊卵巢综合征、子宫腺肌病等内分泌相关疾病超声评估，盆底超声检查（盆底肌损伤、脏器脱垂评估），经阴道超声三维精准检查等。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;2. 儿童与新生儿超声检查</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">新生儿颅脑超声、心脏超声筛查，婴幼儿腹部超声（肝、胆、胰、脾、肾等脏器检查），儿童髋关节超声筛查（发育性髋关节发育不良筛查），儿童浅表器官超声（甲状腺、淋巴结、阴囊等）检查。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;3. 其他专项超声检查</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">乳腺超声检查（乳腺增生、乳腺结节、乳腺炎症等疾病筛查与诊断），甲状腺超声检查，腹部脏器超声（肝、胆、胰、脾、肾等），血管超声检查，超声引导操作等。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色</span></b><b><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></b></p><p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">超声产前诊断、胎儿四维畸形筛查、免费NT筛查、免费两癌筛查、盆底超声及各种优惠的超声检查套餐等。其中NT筛查和两癌筛查属于免费的筛查服务，我院是祥符区唯一的免费筛查定点医院，为河南户籍符合条件的孕妇提供提供NT超声筛查（孕11周-13+6周）或中孕早期超声筛查（孕16周-19+6周）。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent: 32pt;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">其中四维超声检查是我们科室的亮点，特在科室内配备了观影项目，并免费赠送宝宝的可爱视频及照片。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:23:21');
INSERT INTO `t_department` VALUES (305, '7459780b-4bf8-4012-9117-194183bd9068', '化验室', 3, '0013', '', '', '开封市祥符区妇幼保健院化验室', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">医学检验科集临床检验、妇幼保健筛查、科研教学于一体的综合性医学实验室，按国家生物安全二级标准规范建设。科室布局科学合理，流程严谨有序，下设采血室、常规室、生化室及艾滋病筛查实验室四大功能区域，精准覆盖妇幼人群全周期检验需求，为妇女儿童健康筑牢第一道防线。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室现有专业技术人员10名，均具备扎实的专业素养与丰富的临床经验，形成结构合理、业务精湛的专业团队。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">依托先进硬件支撑精准检测，科室配备迈瑞全自动生化分析仪、新产业全自动发光分析仪、迈瑞全自动血液常规分析仪、迈瑞全自动尿沉渣分析仪等一系列高端检验设备。设备自动化程度高、检测效率快、精准度强，能有效满足临床快速诊疗需求，为检验结果的准确性与时效性提供硬核保障，适配妇幼人群高频检验项目与特殊检测需求。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p><span style=\"font-family: 仿宋; font-size: 16pt;\">（一）常规临床检验：开展血液检验、体液检验、生化肝肾功能检验等基础项目，覆盖血尿便常规、凝血功能、电解质、肝肾功能等全维度检测，为临床常见病、多发病诊断提供核心数据支撑。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p><span style=\"font-family: 仿宋; font-size: 16pt;\">（二）妇幼特色免疫检测：检验科三大常规项目、生化免疫、重点开展免疫发光激素六项、肿瘤抗原、甲状腺功能等女性及儿童专属检测项目，涵盖女性内分泌评估、儿童生长发育指标监测、甲状腺功能筛查等关键内容，精准护航孕期保健、产后康复与儿童健康成长。并承担多项国家级及省级免费公共卫生筛查任务，包括产前免费两癌筛查、免费血清筛查、免费婚检筛查等，助力早期疾病筛查与干预，降低妇幼人群健康风险，推动妇幼健康事业高质量发展。目前科室累计开展检验项目150余项，项目覆盖全面、特色鲜明，既能满足日常临床诊疗需求，又能精准匹配妇幼人群特殊健康需求，实现全周期、全方位检验服务覆盖。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:23:25');
INSERT INTO `t_department` VALUES (306, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '新生儿科', 2, '0029', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院新生儿科是专注于新生儿疾病诊疗与重症监护的专业科室，科室技术力量雄厚，人才梯队配置合理，现有副高级职称医师1名、主治医师2名、住院医师2名，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">护理人员</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">7</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人，其中主管护师</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人，护师</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">6</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">,</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">组建了一支专业素养过硬、临床经验丰富的医</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">护</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">团队。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室配备无创呼吸机</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">T组合</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">新生儿多功能</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">暖箱、血气分析仪、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">超净台</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">等先进诊疗设备，可全面开展新生儿常见疾病、多发病诊治，以及早产儿、低体重儿、新生儿窒息等急危重症的早期救治与监护工作。团队始终秉持以患儿为中心的理念，凭借规范的诊疗流程、精细化的护理服务，全力守护新生儿生命健康，为辖区内新生儿提供安全、专业、优质的医疗保障。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:23:32');
INSERT INTO `t_department` VALUES (307, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', '洗衣房', 4, '0027', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:01');
INSERT INTO `t_department` VALUES (308, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '信息科', 4, '0042', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:23:08');
INSERT INTO `t_department` VALUES (309, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', '报补中心', 4, '0044', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:21:32');
INSERT INTO `t_department` VALUES (310, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '妇二科', 0, '0036', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院妇科是医院核心重点科室，集医疗、保健、教学于一体，以“女性全生命周期健康管理”为理念，专注妇科疾病诊治与妇幼健康服务，设备先进、团队专业，为区域女性提供安全、高效、贴心的诊疗体验。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开放床位20张，团队经验丰富，擅长妇科常见病、多发病及急危重症救治。常年引入省妇幼保健院、市妇产医院专家坐诊、手术，让本地患者不出祥符区即可享受省级优质医疗资源。门诊位于门诊二楼，设规范诊室、治疗室；配备腹腔镜、宫腔镜、阴道镜、超声设备等先进诊疗仪器，保障精准诊断与手术治疗。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">核心诊疗范围</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">1.&nbsp;妇科常见病诊治</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">涵盖阴道炎、宫颈炎、盆腔炎等炎症，月经不调、痛经、多囊卵巢综合征等内分泌疾病，子宫肌瘤、卵巢囊肿等良性肿瘤，以及更年期综合征调理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">2.&nbsp;微创手术与高端手术- 腹腔镜手术：子宫全切、肌瘤剔除、卵巢囊肿剔除、宫外孕等，微创创伤小、恢复快。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫腔镜手术：宫腔粘连分离、子宫纵隔切除、内膜息肉切除等，精准处理宫腔病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 阴式手术：阴式子宫全切等，无腹部疤痕、术后疼痛轻。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫颈疾病：LEEP刀手术、宫颈锥形切除，高效治疗宫颈病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">3.&nbsp;计划生育与不孕不育</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开展超导可视无痛人流、输卵管造影、不孕不育诊治，为备孕女性提供专业指导与治疗方案。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">4.&nbsp;乳腺疾病专项</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">诊治乳腺增生、急性乳腺炎、乳腺良性肿瘤，提供乳腺超声、触诊、中药调理等一体化服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 微创为主：以腹腔镜、宫腔镜等微创技术为核心，减少创伤、缩短住院时间，兼顾美观与疗效。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 妇幼专科定位：依托妇幼医院背景，联动产科、产后康复科，实现“孕前-孕期-产后”全周期健康管理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 中西医结合：在手术治疗基础上，结合中药调理、穴位贴敷等，改善术后恢复、慢性炎症等问题。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全程关怀：从门诊筛查、治疗到术后随访，提供一对一诊疗服务，注重患者隐私与心理关怀。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-05-09 12:46:05');
INSERT INTO `t_department` VALUES (311, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '儿科', 2, '0014', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院儿内科创建于1990年</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">共</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">床位30张，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">医护人员1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">5</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">主要开展开展中药贴敷、中药洗浴、小儿推拿、艾灸、耳穴压豆等，治疗各种小儿呼吸系统疾病（如：肺炎、急性支气管炎、急性喉炎、急慢性扁桃体炎、鼻窦炎等） 消化系统疾病：（如口炎‘溃疡性口炎、疱疹性口炎、鹅口疮等’，病毒性肠炎、细菌性肠炎、急慢性肠系膜淋巴结炎、不完全性肠梗阻等）</span><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:仿宋;\nmso-bidi-font-family:仿宋;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">配备有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">中频治疗仪、心电监护仪、红外线治疗仪、深度机械排痰仪、低负压吸引器等多种中西医诊疗设备，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 1, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:35:47');
INSERT INTO `t_department` VALUES (312, '699a08e5-b603-4af2-b39c-25aeedab9d78', '产科', 2, '0015', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">开封市祥符区妇幼保健院产科</span><span style=\"font-family: 仿宋; font-size: 16pt;\">是</span><span style=\"font-family: 仿宋; font-size: 16pt;\">一个</span><span style=\"font-family: 仿宋; font-size: 16pt;\">集医疗、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">预防、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">保健于一体的</span><span style=\"font-family: 仿宋; font-size: 16pt;\">专业技术全面</span><span style=\"font-family: 仿宋; font-size: 16pt;\">科室，专注于孕产妇全周期健康管理与高危妊娠规范化诊疗，技术力量雄厚、服务体系完善，为母婴安全提供全方位保障。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室拥有一支经验丰富、技术精湛的专业医护团队，擅长正常妊娠管理、高危妊娠（妊娠期高血压、妊娠期糖尿病、前置胎盘、胎盘早剥、多胎妊娠等）诊治、难产处理、剖宫产手术、无痛分娩、导乐陪伴分娩、产后康复指导等。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室设有普通产科门诊、高危妊娠门诊、孕期保健门诊、产后康复门诊</span><span style=\"font-family: 仿宋; font-size: 16pt;\">、营养门诊、早孕门诊、产前筛查门诊等，</span><span style=\"font-family: 仿宋; font-size: 16pt;\">配备胎心监护室、待产室、分娩室、母婴同室病房、新生儿抚触室等完善诊疗区域，推行“孕前—孕期—分娩—产后”一体化服务，注重人文关怀，保障分娩安全与舒适体验。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">始终坚持“母婴安全至上、优质服务为本”的理念，以规范诊疗、精准管理、温馨服务为核心，为每一位孕产妇提供专业、安全、贴心的产科医疗服务。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p>', 0, 1, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:35:51');
INSERT INTO `t_department` VALUES (313, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '妇科', 2, '0030', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院妇科是医院核心重点科室，集医疗、保健、教学于一体，以“女性全生命周期健康管理”为理念，专注妇科疾病诊治与妇幼健康服务，设备先进、团队专业，为区域女性提供安全、高效、贴心的诊疗体验。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开放床位20张，团队经验丰富，擅长妇科常见病、多发病及急危重症救治。常年引入省妇幼保健院、市妇产医院专家坐诊、手术，让本地患者不出祥符区即可享受省级优质医疗资源。门诊位于门诊二楼，设规范诊室、治疗室；配备腹腔镜、宫腔镜、阴道镜、超声设备等先进诊疗仪器，保障精准诊断与手术治疗。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">核心诊疗范围</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">1.&nbsp;妇科常见病诊治</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">涵盖阴道炎、宫颈炎、盆腔炎等炎症，月经不调、痛经、多囊卵巢综合征等内分泌疾病，子宫肌瘤、卵巢囊肿等良性肿瘤，以及更年期综合征调理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">2.&nbsp;微创手术与高端手术- 腹腔镜手术：子宫全切、肌瘤剔除、卵巢囊肿剔除、宫外孕等，微创创伤小、恢复快。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫腔镜手术：宫腔粘连分离、子宫纵隔切除、内膜息肉切除等，精准处理宫腔病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 阴式手术：阴式子宫全切等，无腹部疤痕、术后疼痛轻。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫颈疾病：LEEP刀手术、宫颈锥形切除，高效治疗宫颈病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">3.&nbsp;计划生育与不孕不育</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开展超导可视无痛人流、输卵管造影、不孕不育诊治，为备孕女性提供专业指导与治疗方案。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">4.&nbsp;乳腺疾病专项</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">诊治乳腺增生、急性乳腺炎、乳腺良性肿瘤，提供乳腺超声、触诊、中药调理等一体化服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 微创为主：以腹腔镜、宫腔镜等微创技术为核心，减少创伤、缩短住院时间，兼顾美观与疗效。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 妇幼专科定位：依托妇幼医院背景，联动产科、产后康复科，实现“孕前-孕期-产后”全周期健康管理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 中西医结合：在手术治疗基础上，结合中药调理、穴位贴敷等，改善术后恢复、慢性炎症等问题。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全程关怀：从门诊筛查、治疗到术后随访，提供一对一诊疗服务，注重患者隐私与心理关怀。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 1, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:35:54');
INSERT INTO `t_department` VALUES (314, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '儿童康复科', 0, '0045', '', '', '', '<p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;text-align:center;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">祥符区妇幼保健院儿童康复科简介</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:15.0000pt;mso-char-indent-count:1.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">祥符区妇幼保健院儿童康复科是医院重点发展科室，同时为祥符区残联定点康复机构、祥符区儿童康复质量控制中心。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">科室现有专业技术人员15人，设有感觉统合训练室、多感官教室、情景训练室、言语治疗室、沙盘游戏治疗室、评估室等多个功能教室。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">科室主要诊疗范围包括：言语和语言发育障碍、儿童孤独症、精神发育迟滞、智力障碍、生长发育迟缓、多动症、构音障碍、脑瘫后遗症等。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p><p style=\"text-align:justify;text-justify:inter-ideograph;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:18.0000pt;\nmso-font-kerning:0.0000pt;\"></span></p></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-weight:normal;\nfont-size:15.0000pt;mso-font-kerning:0.0000pt;\"><font>配备经颅磁治疗仪、听觉统合训练仪、脑电生物反馈治疗仪、蜡疗仪等先进设备，开展物理治疗、作业治疗、言语治疗、认知训练、感觉统合训练、引导式教育、多感官训练、情景教学、运动治疗等综合康复服务</font></span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-weight:normal;\nfont-size:15.0000pt;mso-font-kerning:0.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-05-09 12:42:00');
INSERT INTO `t_department` VALUES (315, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '产二科', 0, '0038', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">开封市祥符区妇幼保健院产科</span><span style=\"font-family: 仿宋; font-size: 16pt;\">是</span><span style=\"font-family: 仿宋; font-size: 16pt;\">一个</span><span style=\"font-family: 仿宋; font-size: 16pt;\">集医疗、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">预防、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">保健于一体的</span><span style=\"font-family: 仿宋; font-size: 16pt;\">专业技术全面</span><span style=\"font-family: 仿宋; font-size: 16pt;\">科室，专注于孕产妇全周期健康管理与高危妊娠规范化诊疗，技术力量雄厚、服务体系完善，为母婴安全提供全方位保障。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室拥有一支经验丰富、技术精湛的专业医护团队，擅长正常妊娠管理、高危妊娠（妊娠期高血压、妊娠期糖尿病、前置胎盘、胎盘早剥、多胎妊娠等）诊治、难产处理、剖宫产手术、无痛分娩、导乐陪伴分娩、产后康复指导等。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室设有普通产科门诊、高危妊娠门诊、孕期保健门诊、产后康复门诊</span><span style=\"font-family: 仿宋; font-size: 16pt;\">、营养门诊、早孕门诊、产前筛查门诊等，</span><span style=\"font-family: 仿宋; font-size: 16pt;\">配备胎心监护室、待产室、分娩室、母婴同室病房、新生儿抚触室等完善诊疗区域，推行“孕前—孕期—分娩—产后”一体化服务，注重人文关怀，保障分娩安全与舒适体验。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">始终坚持“母婴安全至上、优质服务为本”的理念，以规范诊疗、精准管理、温馨服务为核心，为每一位孕产妇提供专业、安全、贴心的产科医疗服务。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-05-09 12:39:20');
INSERT INTO `t_department` VALUES (316, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '手术室', 0, '0010', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (317, '031ba775-f155-4a96-a05c-6ec45116235d', '新生儿科病区', 2, '0700001', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院新生儿科是专注于新生儿疾病诊疗与重症监护的专业科室，科室技术力量雄厚，人才梯队配置合理，现有副高级职称医师1名、主治医师2名、住院医师2名，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">护理人员</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">7</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人，其中主管护师</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人，护师</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">6</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">,</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">组建了一支专业素养过硬、临床经验丰富的医</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">护</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">团队。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室配备无创呼吸机</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">T组合</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">新生儿多功能</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">暖箱、血气分析仪、</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:15.0000pt;\nmso-font-kerning:1.0000pt;\">超净台</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">等先进诊疗设备，可全面开展新生儿常见疾病、多发病诊治，以及早产儿、低体重儿、新生儿窒息等急危重症的早期救治与监护工作。团队始终秉持以患儿为中心的理念，凭借规范的诊疗流程、精细化的护理服务，全力守护新生儿生命健康，为辖区内新生儿提供安全、专业、优质的医疗保障。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:23:53');
INSERT INTO `t_department` VALUES (318, 'f87c609a-a470-4086-9b8b-58b26c654b92', '妇二科病区', 2, '0700002', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院妇科是医院核心重点科室，集医疗、保健、教学于一体，以“女性全生命周期健康管理”为理念，专注妇科疾病诊治与妇幼健康服务，设备先进、团队专业，为区域女性提供安全、高效、贴心的诊疗体验。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开放床位20张，团队经验丰富，擅长妇科常见病、多发病及急危重症救治。常年引入省妇幼保健院、市妇产医院专家坐诊、手术，让本地患者不出祥符区即可享受省级优质医疗资源。门诊位于门诊二楼，设规范诊室、治疗室；配备腹腔镜、宫腔镜、阴道镜、超声设备等先进诊疗仪器，保障精准诊断与手术治疗。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">核心诊疗范围</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">1.&nbsp;妇科常见病诊治</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">涵盖阴道炎、宫颈炎、盆腔炎等炎症，月经不调、痛经、多囊卵巢综合征等内分泌疾病，子宫肌瘤、卵巢囊肿等良性肿瘤，以及更年期综合征调理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">2.&nbsp;微创手术与高端手术- 腹腔镜手术：子宫全切、肌瘤剔除、卵巢囊肿剔除、宫外孕等，微创创伤小、恢复快。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫腔镜手术：宫腔粘连分离、子宫纵隔切除、内膜息肉切除等，精准处理宫腔病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 阴式手术：阴式子宫全切等，无腹部疤痕、术后疼痛轻。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫颈疾病：LEEP刀手术、宫颈锥形切除，高效治疗宫颈病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">3.&nbsp;计划生育与不孕不育</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开展超导可视无痛人流、输卵管造影、不孕不育诊治，为备孕女性提供专业指导与治疗方案。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">4.&nbsp;乳腺疾病专项</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">诊治乳腺增生、急性乳腺炎、乳腺良性肿瘤，提供乳腺超声、触诊、中药调理等一体化服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 微创为主：以腹腔镜、宫腔镜等微创技术为核心，减少创伤、缩短住院时间，兼顾美观与疗效。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 妇幼专科定位：依托妇幼医院背景，联动产科、产后康复科，实现“孕前-孕期-产后”全周期健康管理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 中西医结合：在手术治疗基础上，结合中药调理、穴位贴敷等，改善术后恢复、慢性炎症等问题。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全程关怀：从门诊筛查、治疗到术后随访，提供一对一诊疗服务，注重患者隐私与心理关怀。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:23:57');
INSERT INTO `t_department` VALUES (319, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '儿科病区', 2, '0700003', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院儿内科创建于1990年</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">共</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">床位30张，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">医护人员1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">5</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">主要开展开展中药贴敷、中药洗浴、小儿推拿、艾灸、耳穴压豆等，治疗各种小儿呼吸系统疾病（如：肺炎、急性支气管炎、急性喉炎、急慢性扁桃体炎、鼻窦炎等） 消化系统疾病：（如口炎‘溃疡性口炎、疱疹性口炎、鹅口疮等’，病毒性肠炎、细菌性肠炎、急慢性肠系膜淋巴结炎、不完全性肠梗阻等）</span><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:仿宋;\nmso-bidi-font-family:仿宋;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">配备有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">中频治疗仪、心电监护仪、红外线治疗仪、深度机械排痰仪、低负压吸引器等多种中西医诊疗设备，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:24:00');
INSERT INTO `t_department` VALUES (320, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '产科病区', 2, '0700004', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">开封市祥符区妇幼保健院产科</span><span style=\"font-family: 仿宋; font-size: 16pt;\">是</span><span style=\"font-family: 仿宋; font-size: 16pt;\">一个</span><span style=\"font-family: 仿宋; font-size: 16pt;\">集医疗、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">预防、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">保健于一体的</span><span style=\"font-family: 仿宋; font-size: 16pt;\">专业技术全面</span><span style=\"font-family: 仿宋; font-size: 16pt;\">科室，专注于孕产妇全周期健康管理与高危妊娠规范化诊疗，技术力量雄厚、服务体系完善，为母婴安全提供全方位保障。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室拥有一支经验丰富、技术精湛的专业医护团队，擅长正常妊娠管理、高危妊娠（妊娠期高血压、妊娠期糖尿病、前置胎盘、胎盘早剥、多胎妊娠等）诊治、难产处理、剖宫产手术、无痛分娩、导乐陪伴分娩、产后康复指导等。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室设有普通产科门诊、高危妊娠门诊、孕期保健门诊、产后康复门诊</span><span style=\"font-family: 仿宋; font-size: 16pt;\">、营养门诊、早孕门诊、产前筛查门诊等，</span><span style=\"font-family: 仿宋; font-size: 16pt;\">配备胎心监护室、待产室、分娩室、母婴同室病房、新生儿抚触室等完善诊疗区域，推行“孕前—孕期—分娩—产后”一体化服务，注重人文关怀，保障分娩安全与舒适体验。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">始终坚持“母婴安全至上、优质服务为本”的理念，以规范诊疗、精准管理、温馨服务为核心，为每一位孕产妇提供专业、安全、贴心的产科医疗服务。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:24:05');
INSERT INTO `t_department` VALUES (321, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '妇科病区', 2, '0700005', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院妇科是医院核心重点科室，集医疗、保健、教学于一体，以“女性全生命周期健康管理”为理念，专注妇科疾病诊治与妇幼健康服务，设备先进、团队专业，为区域女性提供安全、高效、贴心的诊疗体验。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开放床位20张，团队经验丰富，擅长妇科常见病、多发病及急危重症救治。常年引入省妇幼保健院、市妇产医院专家坐诊、手术，让本地患者不出祥符区即可享受省级优质医疗资源。门诊位于门诊二楼，设规范诊室、治疗室；配备腹腔镜、宫腔镜、阴道镜、超声设备等先进诊疗仪器，保障精准诊断与手术治疗。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">核心诊疗范围</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">1.&nbsp;妇科常见病诊治</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">涵盖阴道炎、宫颈炎、盆腔炎等炎症，月经不调、痛经、多囊卵巢综合征等内分泌疾病，子宫肌瘤、卵巢囊肿等良性肿瘤，以及更年期综合征调理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">2.&nbsp;微创手术与高端手术- 腹腔镜手术：子宫全切、肌瘤剔除、卵巢囊肿剔除、宫外孕等，微创创伤小、恢复快。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫腔镜手术：宫腔粘连分离、子宫纵隔切除、内膜息肉切除等，精准处理宫腔病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 阴式手术：阴式子宫全切等，无腹部疤痕、术后疼痛轻。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 宫颈疾病：LEEP刀手术、宫颈锥形切除，高效治疗宫颈病变。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">3.&nbsp;计划生育与不孕不育</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">开展超导可视无痛人流、输卵管造影、不孕不育诊治，为备孕女性提供专业指导与治疗方案。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">4.&nbsp;乳腺疾病专项</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">诊治乳腺增生、急性乳腺炎、乳腺良性肿瘤，提供乳腺超声、触诊、中药调理等一体化服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 微创为主：以腹腔镜、宫腔镜等微创技术为核心，减少创伤、缩短住院时间，兼顾美观与疗效。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 妇幼专科定位：依托妇幼医院背景，联动产科、产后康复科，实现“孕前-孕期-产后”全周期健康管理。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 中西医结合：在手术治疗基础上，结合中药调理、穴位贴敷等，改善术后恢复、慢性炎症等问题。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全程关怀：从门诊筛查、治疗到术后随访，提供一对一诊疗服务，注重患者隐私与心理关怀。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">&nbsp;</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:24:09');
INSERT INTO `t_department` VALUES (322, '85e84724-baea-40ab-8ea1-a15a228cd079', '儿童康复病区', 2, '0700006', '', '', '', '<p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;text-align:center;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">祥符区妇幼保健院儿童康复科简介</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:15.0000pt;mso-char-indent-count:1.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">祥符区妇幼保健院儿童康复科是医院重点发展科室，同时为祥符区残联定点康复机构、祥符区儿童康复质量控制中心。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">科室现有专业技术人员15人，设有感觉统合训练室、多感官教室、情景训练室、言语治疗室、沙盘游戏治疗室、评估室等多个功能教室。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 15pt;\">科室主要诊疗范围包括：言语和语言发育障碍、儿童孤独症、精神发育迟滞、智力障碍、生长发育迟缓、多动症、构音障碍、脑瘫后遗症等。</span><span style=\"font-family: 仿宋; font-size: 15pt;\"></span></p><p style=\"text-align:justify;text-justify:inter-ideograph;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:18.0000pt;\nmso-font-kerning:0.0000pt;\"></span></p><p style=\"text-indent:30.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-weight:normal;\nfont-size:15.0000pt;mso-font-kerning:0.0000pt;\"><font>配备经颅磁治疗仪、听觉统合训练仪、脑电生物反馈治疗仪、蜡疗仪等先进设备，开展物理治疗、作业治疗、言语治疗、认知训练、感觉统合训练、引导式教育、多感官训练、情景教学、运动治疗等综合康复服务</font></span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-weight:normal;\nfont-size:15.0000pt;mso-font-kerning:0.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:24:13');
INSERT INTO `t_department` VALUES (323, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '产二科病区', 2, '0700007', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">开封市祥符区妇幼保健院产科</span><span style=\"font-family: 仿宋; font-size: 16pt;\">是</span><span style=\"font-family: 仿宋; font-size: 16pt;\">一个</span><span style=\"font-family: 仿宋; font-size: 16pt;\">集医疗、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">预防、</span><span style=\"font-family: 仿宋; font-size: 16pt;\">保健于一体的</span><span style=\"font-family: 仿宋; font-size: 16pt;\">专业技术全面</span><span style=\"font-family: 仿宋; font-size: 16pt;\">科室，专注于孕产妇全周期健康管理与高危妊娠规范化诊疗，技术力量雄厚、服务体系完善，为母婴安全提供全方位保障。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室拥有一支经验丰富、技术精湛的专业医护团队，擅长正常妊娠管理、高危妊娠（妊娠期高血压、妊娠期糖尿病、前置胎盘、胎盘早剥、多胎妊娠等）诊治、难产处理、剖宫产手术、无痛分娩、导乐陪伴分娩、产后康复指导等。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">科室设有普通产科门诊、高危妊娠门诊、孕期保健门诊、产后康复门诊</span><span style=\"font-family: 仿宋; font-size: 16pt;\">、营养门诊、早孕门诊、产前筛查门诊等，</span><span style=\"font-family: 仿宋; font-size: 16pt;\">配备胎心监护室、待产室、分娩室、母婴同室病房、新生儿抚触室等完善诊疗区域，推行“孕前—孕期—分娩—产后”一体化服务，注重人文关怀，保障分娩安全与舒适体验。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"font-family: 仿宋; font-size: 16pt;\">始终坚持“母婴安全至上、优质服务为本”的理念，以规范诊疗、精准管理、温馨服务为核心，为每一位孕产妇提供专业、安全、贴心的产科医疗服务。</span><span style=\"font-family: 仿宋; font-size: 16pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:24:17');
INSERT INTO `t_department` VALUES (324, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', '西院区水疗中心', 0, '0037', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院水疗中心是医院西院区（纬三路院区）重点打造的医疗级婴幼儿健康服务科室，以“专业、安全、科学”为理念，集婴幼儿游泳、水疗、抚触、药浴、护理于一体，专为0—6岁宝宝提供健康水育与早期发展服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">室内恒温 28—30℃，温馨舒适、分区明确，设婴儿泳池、幼儿泳池、水疗区、抚触区、洗浴区</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">由专业儿科/产科护士组成，均持护士执业证，熟练掌握新生儿护理、婴幼儿抚触、水疗规范，定期赴省级医院进修</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">严格医疗级感控——泳池循环过滤+臭氧杀菌、空气每日紫外线消毒、浴巾高温高压消毒、一孩一水一浴巾，杜绝交叉感染 </span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.1500pt;mso-char-indent-count:2.0000;\"><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 医疗级安全：区别于普通游泳馆，医护团队+医院消毒标准，安全更有保障</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 功能全面：普通水育+康复水疗+中医药浴三合一，兼顾娱乐与健康调理</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全年龄段覆盖：新生儿—6岁分池服务，精准适配不同月龄宝宝</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"><font>- 科学早教：水中运动促进大脑、感官、肢体协同发育</font></span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-05-09 12:55:50');
INSERT INTO `t_department` VALUES (325, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', '儿科药浴室', 0, '0018', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (326, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', '材料库', 4, '0400004', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:09');
INSERT INTO `t_department` VALUES (327, '93d84508-36db-436b-b274-18199c2ad87e', '西院区药房', 4, '00051', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:16');
INSERT INTO `t_department` VALUES (328, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '医保科', 4, '0100045', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:21');
INSERT INTO `t_department` VALUES (329, 'afa84b90-16de-43ac-8cca-bc535e519d86', '低值易耗材', 4, '0400005', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:25');
INSERT INTO `t_department` VALUES (330, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '儿科门诊护士站', 0, '0200048', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院儿内科创建于1990年</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">科室</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">共</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">床位30张，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">医护人员1</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">5</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">人</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">主要开展开展中药贴敷、中药洗浴、小儿推拿、艾灸、耳穴压豆等，治疗各种小儿呼吸系统疾病（如：肺炎、急性支气管炎、急性喉炎、急慢性扁桃体炎、鼻窦炎等） 消化系统疾病：（如口炎‘溃疡性口炎、疱疹性口炎、鹅口疮等’，病毒性肠炎、细菌性肠炎、急慢性肠系膜淋巴结炎、不完全性肠梗阻等）</span><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:仿宋;\nmso-bidi-font-family:仿宋;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">配备有</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">中频治疗仪、心电监护仪、红外线治疗仪、深度机械排痰仪、低负压吸引器等多种中西医诊疗设备，</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-weight:bold;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-05-09 12:43:43');
INSERT INTO `t_department` VALUES (331, '4165fa19-2ff9-43bc-a764-7d573ec70006', '洗澡室', 0, '0200050', '', '', '', '<p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">祥符区妇幼保健院水疗中心是医院西院区（纬三路院区）重点打造的医疗级婴幼儿健康服务科室，以“专业、安全、科学”为理念，集婴幼儿游泳、水疗、抚触、药浴、护理于一体，专为0—6岁宝宝提供健康水育与早期发展服务。</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">室内恒温 28—30℃，温馨舒适、分区明确，设婴儿泳池、幼儿泳池、水疗区、抚触区、洗浴区</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">由专业儿科/产科护士组成，均持护士执业证，熟练掌握新生儿护理、婴幼儿抚触、水疗规范，定期赴省级医院进修</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">严格医疗级感控——泳池循环过滤+臭氧杀菌、空气每日紫外线消毒、浴巾高温高压消毒、一孩一水一浴巾，杜绝交叉感染 </span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p style=\"text-indent:32.1500pt;mso-char-indent-count:2.0000;\"><b><span style=\"font-family: 仿宋; font-size: 16pt;\">科室特色优势</span></b><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 医疗级安全：区别于普通游泳馆，医护团队+医院消毒标准，安全更有保障</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 功能全面：普通水育+康复水疗+中医药浴三合一，兼顾娱乐与健康调理</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\">- 全年龄段覆盖：新生儿—6岁分池服务，精准适配不同月龄宝宝</span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p><p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p></p><p><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"><font>- 科学早教：水中运动促进大脑、感官、肢体协同发育</font></span><span style=\"mso-spacerun:\'yes\';font-family:仿宋;font-size:16.0000pt;\nmso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-05-09 12:53:37');
INSERT INTO `t_department` VALUES (332, 'f24cb7bb-2e35-4853-bad0-217056f09821', '婚检科', 0, '0200051', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (333, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', '公共卫生科', 0, '0100048', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (334, 'b2dfcf3f-4feb-47f8-8b0f-8167f9314866', '中药库', 4, '0400006', '', '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-03 16:22:32');
INSERT INTO `t_department` VALUES (335, 'de135bf6-0ea1-4f37-89cc-4a79c7a08c77', '义诊', 0, '0200052', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (336, '6f083129-1811-4e90-9c2b-886e1769f410', '麻醉科', 0, '0500036', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (337, '7f3f10df-d075-442e-807d-a2e82e46e315', '托育中心', 0, '0200049', '', '', '', '<p><p style=\"margin-top:0.0000pt;margin-right:0.0000pt;margin-bottom:0.0000pt;\nmso-para-margin-right:0.0000gd;text-indent:28.0000pt;mso-char-indent-count:2.0000;\npadding:0pt 0pt 0pt 0pt ;mso-pagination:widow-orphan;text-align:justify;\ntext-justify:inter-ideograph;line-height:16.8000pt;\"><span style=\"mso-spacerun:\'yes\';font-family:宋体;font-size:14.0000pt;\nmso-font-kerning:0.0000pt;\"></span></p><p style=\"text-indent:28.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:宋体;\nmso-bidi-font-family:\'Times New Roman\';font-size:14.0000pt;mso-font-kerning:1.0000pt;\"></span></p><p><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:宋体;\nmso-bidi-font-family:\'Times New Roman\';font-size:10.5000pt;mso-font-kerning:1.0000pt;\"></span></p></p><p style=\"text-indent:28.0000pt;mso-char-indent-count:2.0000;\"><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:14.0000pt;\nmso-font-kerning:1.0000pt;\"><font>祥符区妇幼保健院托育中心是目前祥符区唯一一家公办的托育中心。依托妇幼保健院专业的医疗资源和丰富的婴幼儿照护经验，为</font><font>0--3</font><font>岁婴、幼儿实施科学的照护和专业的早期教育。遵循“教养融合，以养为主”的教养原则，</font></span><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:宋体;\nmso-bidi-font-family:\'Times New Roman\';font-size:14.0000pt;mso-font-kerning:1.0000pt;\"><font>医疗＋照护＋教育</font><font>”</font><font>三位一体，</font></span><span style=\"mso-spacerun:\'yes\';font-family:宋体;mso-ascii-font-family:Calibri;\nmso-hansi-font-family:Calibri;mso-bidi-font-family:\'Times New Roman\';font-size:14.0000pt;\nmso-font-kerning:1.0000pt;\"><font>从营养与喂养、睡眠、生活卫生习惯、动作、语言、认知、情感与社会性等方面，促进婴幼儿身心健康和谐发展，为婴幼儿提供安全、健康、快乐的成长环境。</font><font>2024</font><font>年被全国总工会和国家卫生健康委评为“全国爱心用人托育单位”。</font></span><span style=\"mso-spacerun:\'yes\';font-family:Calibri;mso-fareast-font-family:宋体;\nmso-bidi-font-family:\'Times New Roman\';font-size:14.0000pt;mso-font-kerning:1.0000pt;\"></span></p>', 0, 0, 0, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-05-09 12:44:38');
INSERT INTO `t_department` VALUES (338, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', '急诊护士站', 0, '0500037', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (339, '2e99c3e8-8710-4232-b0e7-57af1ea526a9', 'ICU', 0, '0100046', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (340, '8998b368-a105-4f20-bc0b-a2b35e3d7158', '中药房', 0, '0400007', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, NULL);
INSERT INTO `t_department` VALUES (341, 'c894ff69-de75-434f-93e0-b88741e7bd54', '中医外治门诊', 1, '0200053', '', '', '', '', 1, 0, NULL, 0, NULL, '2026-03-19 10:54:21', NULL, '2026-06-10 14:47:20');
INSERT INTO `t_department` VALUES (342, 'd9f1121f-4ddb-4fc0-9b69-d3b5c0013dbc', '口腔材料库', 0, '0400008', NULL, '', '', '', 0, 0, NULL, 0, NULL, '2026-06-10 14:47:56', NULL, NULL);

-- ----------------------------
-- Table structure for t_department_doctor
-- ----------------------------
DROP TABLE IF EXISTS `t_department_doctor`;
CREATE TABLE `t_department_doctor`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `his_dept_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `his_doctor_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `his_dept_id`(`his_dept_id` ASC, `his_doctor_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10612 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_department_doctor
-- ----------------------------
INSERT INTO `t_department_doctor` VALUES (9598, '02098d64-97b0-41ef-84f5-d2b35ee3785a', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10576, '02098d64-97b0-41ef-84f5-d2b35ee3785a', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9728, '02098d64-97b0-41ef-84f5-d2b35ee3785a', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10440, '02098d64-97b0-41ef-84f5-d2b35ee3785a', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10263, '02098d64-97b0-41ef-84f5-d2b35ee3785a', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10052, '02098d64-97b0-41ef-84f5-d2b35ee3785a', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9681, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10067, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10514, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9607, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9547, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9536, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'f858070d-5bea-4f59-81a8-605cb733985e');
INSERT INTO `t_department_doctor` VALUES (10378, '031ba775-f155-4a96-a05c-6ec45116235d', '2b07be60-9bf6-43de-a233-3b23ed307386');
INSERT INTO `t_department_doctor` VALUES (9623, '031ba775-f155-4a96-a05c-6ec45116235d', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10064, '031ba775-f155-4a96-a05c-6ec45116235d', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10090, '031ba775-f155-4a96-a05c-6ec45116235d', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9597, '031ba775-f155-4a96-a05c-6ec45116235d', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10078, '031ba775-f155-4a96-a05c-6ec45116235d', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9724, '031ba775-f155-4a96-a05c-6ec45116235d', '6be9bb25-18b0-4c25-a3bc-c53ee8f65958');
INSERT INTO `t_department_doctor` VALUES (10472, '031ba775-f155-4a96-a05c-6ec45116235d', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9572, '031ba775-f155-4a96-a05c-6ec45116235d', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9540, '031ba775-f155-4a96-a05c-6ec45116235d', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10303, '031ba775-f155-4a96-a05c-6ec45116235d', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10339, '031ba775-f155-4a96-a05c-6ec45116235d', 'ab398541-4c37-47e0-898c-c6e26a74c393');
INSERT INTO `t_department_doctor` VALUES (10264, '031ba775-f155-4a96-a05c-6ec45116235d', 'b9655161-ea6a-42d7-987b-1a8139cfe5b0');
INSERT INTO `t_department_doctor` VALUES (10408, '031ba775-f155-4a96-a05c-6ec45116235d', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10289, '031ba775-f155-4a96-a05c-6ec45116235d', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10535, '031ba775-f155-4a96-a05c-6ec45116235d', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10051, '031ba775-f155-4a96-a05c-6ec45116235d', 'daa20b44-2bf4-492b-92ac-bbebf449f26f');
INSERT INTO `t_department_doctor` VALUES (10010, '031ba775-f155-4a96-a05c-6ec45116235d', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9888, '031ba775-f155-4a96-a05c-6ec45116235d', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10307, '031ba775-f155-4a96-a05c-6ec45116235d', 'f4671733-6106-48cd-9156-c0ba95376c97');
INSERT INTO `t_department_doctor` VALUES (9825, '031ba775-f155-4a96-a05c-6ec45116235d', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10343, '031ba775-f155-4a96-a05c-6ec45116235d', 'fae6459a-1a73-4d19-9a7d-545d37928aa0');
INSERT INTO `t_department_doctor` VALUES (10508, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10145, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10015, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9904, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9505, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9798, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9538, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9672, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10480, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10266, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10516, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10465, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9551, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10111, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10193, '07db0dc0-e04a-4eb9-88a3-57258a8c6863', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9691, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10609, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10578, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10300, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10593, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10092, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10369, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9696, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9574, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9526, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10120, '0fbb3416-0cb5-4005-8bd9-7357c1c11c6f', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10219, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9910, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9799, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9499, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10083, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9983, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10447, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10499, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9562, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9759, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10164, '1261b3fe-9346-45c0-a050-dfc0dbe4181e', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10492, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9751, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9975, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9802, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10295, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10115, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10605, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10095, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9937, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9553, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10462, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', 'f2131c9d-9335-46c0-8b40-4fc4e9b691a1');
INSERT INTO `t_department_doctor` VALUES (10529, '1c9b87ed-c81f-424f-a9d6-b6c3e7679e44', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10198, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '0232dd44-acf8-4e15-b2f7-d5b6e20552ff');
INSERT INTO `t_department_doctor` VALUES (9778, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (9869, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9980, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9741, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9970, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9565, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '4f1da2a7-158b-4346-8dae-bc4bfe736bca');
INSERT INTO `t_department_doctor` VALUES (10028, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10279, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (10324, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10231, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9561, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10060, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10521, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'bc032289-e5b8-4460-9071-02ebeaec4ab1');
INSERT INTO `t_department_doctor` VALUES (10341, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'be5d5d0c-8264-4d66-b9a4-348a3227ba1a');
INSERT INTO `t_department_doctor` VALUES (9554, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10102, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10174, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'c932cd7a-bce2-4ccd-9f5a-fe8536f8a2d2');
INSERT INTO `t_department_doctor` VALUES (9541, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9868, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'e723acd9-4e28-4463-b8f0-8ad05490e2b7');
INSERT INTO `t_department_doctor` VALUES (9692, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10066, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10129, '24a05f39-b37a-4ce5-8c9b-583e3cb3882d', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10438, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '1905d230-4b7e-4046-8ed3-f6d4680edef5');
INSERT INTO `t_department_doctor` VALUES (9843, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '22ec1755-1f27-4ad8-affc-1ae6d7ab8a5a');
INSERT INTO `t_department_doctor` VALUES (10403, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '2c55faa1-87a9-41af-9846-d7764c1c5524');
INSERT INTO `t_department_doctor` VALUES (10354, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10367, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '2ce0dd55-7ae0-4968-900e-badcc2ac2cb2');
INSERT INTO `t_department_doctor` VALUES (10416, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10562, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10460, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9737, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10326, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '61f8868e-5387-443e-8122-decb97ed3dfa');
INSERT INTO `t_department_doctor` VALUES (10147, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9641, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10471, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '77db5a49-b76d-4684-b47a-6aeb889ce8e7');
INSERT INTO `t_department_doctor` VALUES (9872, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10352, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '8e7527fe-9aa3-4260-b727-7a8414cbe432');
INSERT INTO `t_department_doctor` VALUES (9871, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9887, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', '9fde3c38-5afc-4b93-8b9b-6e814d3e05b2');
INSERT INTO `t_department_doctor` VALUES (10131, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'a074efc9-ffa2-48a5-a88e-2de140a5fa5a');
INSERT INTO `t_department_doctor` VALUES (9832, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'a61b59b3-f1d3-44d0-910a-7b62ed485345');
INSERT INTO `t_department_doctor` VALUES (10398, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'b8fe86f8-27c4-465b-8996-0315e44f5758');
INSERT INTO `t_department_doctor` VALUES (9760, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9543, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9685, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'ca26f045-4bbe-4028-a720-e37d97bd22ee');
INSERT INTO `t_department_doctor` VALUES (10485, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10496, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9627, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9955, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9713, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'fa5318ef-8e64-409d-a619-c87264d0d82e');
INSERT INTO `t_department_doctor` VALUES (10063, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '1905d230-4b7e-4046-8ed3-f6d4680edef5');
INSERT INTO `t_department_doctor` VALUES (10030, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10414, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10555, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10503, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10586, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10603, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9544, '299a0686-5b3f-4019-b83f-735c8f6e42f3', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10119, '299a0686-5b3f-4019-b83f-735c8f6e42f3', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9749, '299a0686-5b3f-4019-b83f-735c8f6e42f3', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10260, '299a0686-5b3f-4019-b83f-735c8f6e42f3', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9839, '299a0686-5b3f-4019-b83f-735c8f6e42f3', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10149, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9715, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10387, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10568, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10044, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', 'b48a5ba6-12bd-43d6-a880-5f81dce3543b');
INSERT INTO `t_department_doctor` VALUES (10553, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10016, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9907, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9943, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '0e287212-8b51-4424-ac29-23db6ed61b7b');
INSERT INTO `t_department_doctor` VALUES (9708, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10224, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9680, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9613, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10273, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10375, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9848, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10314, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10100, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9892, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10470, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10117, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9998, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '137ad991-4bbf-4336-ab36-feed5bafc967');
INSERT INTO `t_department_doctor` VALUES (9634, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '25f44f07-bb13-472b-83be-41912825cb89');
INSERT INTO `t_department_doctor` VALUES (10075, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '2c10f48c-66d8-46d8-ab0b-e51328a88309');
INSERT INTO `t_department_doctor` VALUES (10487, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9638, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10606, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '3a02291f-ebb3-4792-82a0-d5d36fa50823');
INSERT INTO `t_department_doctor` VALUES (10033, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '3e0bca78-f8bd-496b-81ea-d63441f6867e');
INSERT INTO `t_department_doctor` VALUES (10320, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9699, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '403ad280-5765-4208-9483-2260dde34b68');
INSERT INTO `t_department_doctor` VALUES (9915, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10190, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10258, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10544, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10302, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '893eae34-69b7-4efc-97a9-218f55817fc0');
INSERT INTO `t_department_doctor` VALUES (9740, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10509, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '8e4d170b-eaa3-4930-926e-6383051f21b9');
INSERT INTO `t_department_doctor` VALUES (9629, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '98192cf1-8ab5-4dc7-836f-1fab80666dc6');
INSERT INTO `t_department_doctor` VALUES (9950, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6');
INSERT INTO `t_department_doctor` VALUES (10180, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10418, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'a82d1763-e97f-45ea-bb68-81b1c164bd10');
INSERT INTO `t_department_doctor` VALUES (9780, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9616, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10513, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10125, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10522, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9675, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'f2131c9d-9335-46c0-8b40-4fc4e9b691a1');
INSERT INTO `t_department_doctor` VALUES (9790, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'f47f003e-c51f-40b4-ab88-51b951d5e20c');
INSERT INTO `t_department_doctor` VALUES (9542, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9585, '2e99c3e8-8710-4232-b0e7-57af1ea526a9', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9736, '2e99c3e8-8710-4232-b0e7-57af1ea526a9', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9999, '2e99c3e8-8710-4232-b0e7-57af1ea526a9', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9757, '2e99c3e8-8710-4232-b0e7-57af1ea526a9', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10019, '2e99c3e8-8710-4232-b0e7-57af1ea526a9', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10184, '2e99c3e8-8710-4232-b0e7-57af1ea526a9', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10420, '2ee60a3b-590e-4c03-a210-d3d019670862', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9494, '2ee60a3b-590e-4c03-a210-d3d019670862', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9775, '2ee60a3b-590e-4c03-a210-d3d019670862', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9860, '2ee60a3b-590e-4c03-a210-d3d019670862', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10385, '2ee60a3b-590e-4c03-a210-d3d019670862', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9726, '2ee60a3b-590e-4c03-a210-d3d019670862', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10004, '2ee60a3b-590e-4c03-a210-d3d019670862', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9816, '2ee60a3b-590e-4c03-a210-d3d019670862', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10588, '2ee60a3b-590e-4c03-a210-d3d019670862', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10327, '2ee60a3b-590e-4c03-a210-d3d019670862', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10061, '2ee60a3b-590e-4c03-a210-d3d019670862', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10065, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10282, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10386, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10425, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10123, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '5c2d08e7-8f6c-418b-a987-17aec3e998a8');
INSERT INTO `t_department_doctor` VALUES (9714, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9706, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9882, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9763, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10532, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9731, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10439, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10456, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '01a21b01-8ee9-47a3-a3fb-98a4ac6cab9e');
INSERT INTO `t_department_doctor` VALUES (10000, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '1a063326-365f-4bdf-872d-149cdf298f47');
INSERT INTO `t_department_doctor` VALUES (10500, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10006, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9841, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10374, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10579, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10142, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '529ebd20-c019-49cb-b26f-a4bcf31a23a9');
INSERT INTO `t_department_doctor` VALUES (10427, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10554, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10518, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '72d6b8e4-fde1-4636-af11-ff0b81303d40');
INSERT INTO `t_department_doctor` VALUES (10124, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10381, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9700, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'a151d7ad-fade-4ffe-a8d0-b33847186ed6');
INSERT INTO `t_department_doctor` VALUES (10101, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'a2c98402-b3c8-4a95-8559-843b62fa352e');
INSERT INTO `t_department_doctor` VALUES (10598, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'bc032289-e5b8-4460-9071-02ebeaec4ab1');
INSERT INTO `t_department_doctor` VALUES (9669, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9918, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9939, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'c431de4d-594d-4f66-a003-3f77a9d5d54b');
INSERT INTO `t_department_doctor` VALUES (10389, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9750, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'd30ae064-27d2-4a72-a667-484fd241f41b');
INSERT INTO `t_department_doctor` VALUES (10384, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'd49cbdd4-8dd8-4ab8-8c41-6fb056051baa');
INSERT INTO `t_department_doctor` VALUES (9897, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'e4bd0c5c-16f0-42d0-83e0-0c2749aee5bc');
INSERT INTO `t_department_doctor` VALUES (10454, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10537, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'ea56ba4e-1a82-42c8-a51f-7303859eb59d');
INSERT INTO `t_department_doctor` VALUES (10323, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9912, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9971, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '22b0d9f0-6192-44c1-94d5-8beff96442dc');
INSERT INTO `t_department_doctor` VALUES (10490, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9615, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10517, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '3abbde52-a7c5-4d10-b1ad-48a501da38e9');
INSERT INTO `t_department_doctor` VALUES (10533, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10551, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9774, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10291, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10151, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10251, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '7f820a97-b13a-45e4-a26f-ca2f03f09bc5');
INSERT INTO `t_department_doctor` VALUES (10191, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9558, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '8defa4ee-7962-4dd8-b3f2-00e7c487cb2e');
INSERT INTO `t_department_doctor` VALUES (10177, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9885, '3ed2ea48-5ddb-494f-82c6-60f37542f681', '9f6658a1-9204-4d0c-94a7-6d95318e00d5');
INSERT INTO `t_department_doctor` VALUES (10216, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'a7d843d0-e9e4-44a0-90e0-467bb6d855f0');
INSERT INTO `t_department_doctor` VALUES (10105, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'b03b6f80-44e0-49cd-b904-72499f526030');
INSERT INTO `t_department_doctor` VALUES (10109, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10175, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9902, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10013, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9914, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9846, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'f4db4910-a0a5-4404-9e6c-9c88b3f9a4d0');
INSERT INTO `t_department_doctor` VALUES (10094, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9608, '3ed2ea48-5ddb-494f-82c6-60f37542f681', 'f6f5dd9e-ee2f-41e4-bd2a-eaaa3237b850');
INSERT INTO `t_department_doctor` VALUES (9523, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '0145b927-908d-45d3-8dca-48cbf0125447');
INSERT INTO `t_department_doctor` VALUES (9829, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (10393, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '177b2c35-74ae-481d-b6d4-ccf1a0ad647e');
INSERT INTO `t_department_doctor` VALUES (9941, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '2b6e527c-8d9b-42dd-bbf5-5bcedf898f5b');
INSERT INTO `t_department_doctor` VALUES (10248, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9712, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9645, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9507, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10186, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9584, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (9601, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9630, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10540, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '776ce9a3-8441-4426-9994-5327917b734a');
INSERT INTO `t_department_doctor` VALUES (10371, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '7ad97728-83ef-44ca-b9a7-d2f9b0556e50');
INSERT INTO `t_department_doctor` VALUES (9577, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10328, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '90eb7e20-365d-497a-a718-a7991248be9d');
INSERT INTO `t_department_doctor` VALUES (9676, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '980d2e5f-0be5-4e8d-8d2f-82ec7cb13fd4');
INSERT INTO `t_department_doctor` VALUES (10160, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10426, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9850, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10256, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10113, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'dc7d4808-b3fe-4d93-be68-a40bea3e316f');
INSERT INTO `t_department_doctor` VALUES (9495, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10220, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10546, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10156, '4165fa19-2ff9-43bc-a764-7d573ec70006', '192243b0-3dc5-439e-91f6-bd3344ec1e1e');
INSERT INTO `t_department_doctor` VALUES (10531, '4165fa19-2ff9-43bc-a764-7d573ec70006', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9946, '4165fa19-2ff9-43bc-a764-7d573ec70006', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10098, '4165fa19-2ff9-43bc-a764-7d573ec70006', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9953, '4165fa19-2ff9-43bc-a764-7d573ec70006', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9963, '4165fa19-2ff9-43bc-a764-7d573ec70006', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10287, '4165fa19-2ff9-43bc-a764-7d573ec70006', 'c5172f6a-3081-4f39-aab4-4b088d9fbe94');
INSERT INTO `t_department_doctor` VALUES (10021, '4165fa19-2ff9-43bc-a764-7d573ec70006', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9491, '4165fa19-2ff9-43bc-a764-7d573ec70006', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10351, '4165fa19-2ff9-43bc-a764-7d573ec70006', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9833, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '0c7608e6-6acb-4b8b-96c4-f98d39f99603');
INSERT INTO `t_department_doctor` VALUES (10185, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10501, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9996, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '3639979a-2435-4be6-a477-4e825118fc17');
INSERT INTO `t_department_doctor` VALUES (9813, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '3c4faebf-08bc-40be-a453-1f7ca6349621');
INSERT INTO `t_department_doctor` VALUES (10383, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10116, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '47da7936-c5e1-494a-94a5-4ff48d45da12');
INSERT INTO `t_department_doctor` VALUES (9960, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '4acb1fc5-05fe-4d2c-ad7c-e52aca9267c9');
INSERT INTO `t_department_doctor` VALUES (10376, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9640, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9809, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10026, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9899, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9671, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9818, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9770, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9879, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', 'cac856f4-0a96-432a-a76a-c8c2e399e2ef');
INSERT INTO `t_department_doctor` VALUES (9990, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9603, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10032, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9861, '4abcb206-e2cc-4ec4-bd1b-fbf7ae9f5afa', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10435, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '22ec1755-1f27-4ad8-affc-1ae6d7ab8a5a');
INSERT INTO `t_department_doctor` VALUES (9520, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9994, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9534, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10108, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9656, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10388, '5062ccd3-2c0e-4914-837d-8aed961f5cae', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10428, '5062ccd3-2c0e-4914-837d-8aed961f5cae', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9756, '5062ccd3-2c0e-4914-837d-8aed961f5cae', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10382, '5062ccd3-2c0e-4914-837d-8aed961f5cae', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10591, '5062ccd3-2c0e-4914-837d-8aed961f5cae', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10208, '5062ccd3-2c0e-4914-837d-8aed961f5cae', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9626, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9642, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10143, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9576, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9874, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '6991ad54-a209-4eb3-895d-e2c51e1b8164');
INSERT INTO `t_department_doctor` VALUES (10152, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10585, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10311, '521a9cb1-0727-4528-b817-c7c8a68e61c4', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9683, '521a9cb1-0727-4528-b817-c7c8a68e61c4', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9925, '521a9cb1-0727-4528-b817-c7c8a68e61c4', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10597, '521a9cb1-0727-4528-b817-c7c8a68e61c4', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10372, '521a9cb1-0727-4528-b817-c7c8a68e61c4', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9492, '5ad515ed-ee73-4925-b955-941065e47345', '07475e9b-2d33-4e3b-b524-09cfbd79c61d');
INSERT INTO `t_department_doctor` VALUES (10361, '5ad515ed-ee73-4925-b955-941065e47345', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (9690, '5ad515ed-ee73-4925-b955-941065e47345', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10126, '5ad515ed-ee73-4925-b955-941065e47345', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10473, '5ad515ed-ee73-4925-b955-941065e47345', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9768, '5ad515ed-ee73-4925-b955-941065e47345', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10580, '5ad515ed-ee73-4925-b955-941065e47345', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10157, '5ad515ed-ee73-4925-b955-941065e47345', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10172, '5ad515ed-ee73-4925-b955-941065e47345', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9900, '5ad515ed-ee73-4925-b955-941065e47345', '776ce9a3-8441-4426-9994-5327917b734a');
INSERT INTO `t_department_doctor` VALUES (9917, '5ad515ed-ee73-4925-b955-941065e47345', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10259, '5ad515ed-ee73-4925-b955-941065e47345', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9773, '5ad515ed-ee73-4925-b955-941065e47345', 'bc032289-e5b8-4460-9071-02ebeaec4ab1');
INSERT INTO `t_department_doctor` VALUES (9519, '5ad515ed-ee73-4925-b955-941065e47345', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10255, '5ad515ed-ee73-4925-b955-941065e47345', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10097, '5ad515ed-ee73-4925-b955-941065e47345', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9661, '5ad515ed-ee73-4925-b955-941065e47345', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10318, '5ad515ed-ee73-4925-b955-941065e47345', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10584, '5ad515ed-ee73-4925-b955-941065e47345', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10528, '60134edd-5960-4d9a-a948-ca3d4f114301', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10357, '60134edd-5960-4d9a-a948-ca3d4f114301', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10534, '60134edd-5960-4d9a-a948-ca3d4f114301', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9979, '60134edd-5960-4d9a-a948-ca3d4f114301', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9674, '60134edd-5960-4d9a-a948-ca3d4f114301', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9566, '60134edd-5960-4d9a-a948-ca3d4f114301', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10600, '60134edd-5960-4d9a-a948-ca3d4f114301', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9867, '60134edd-5960-4d9a-a948-ca3d4f114301', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9961, '60134edd-5960-4d9a-a948-ca3d4f114301', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9929, '60134edd-5960-4d9a-a948-ca3d4f114301', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9883, '60134edd-5960-4d9a-a948-ca3d4f114301', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9595, '60134edd-5960-4d9a-a948-ca3d4f114301', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9549, '60134edd-5960-4d9a-a948-ca3d4f114301', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10310, '60134edd-5960-4d9a-a948-ca3d4f114301', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10286, '6478a094-4922-45c2-ab6f-8385debb6b56', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10211, '6478a094-4922-45c2-ab6f-8385debb6b56', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9500, '6478a094-4922-45c2-ab6f-8385debb6b56', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10017, '6478a094-4922-45c2-ab6f-8385debb6b56', '4d5136d1-b64b-44b4-800f-4547f92cb428');
INSERT INTO `t_department_doctor` VALUES (9730, '6478a094-4922-45c2-ab6f-8385debb6b56', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9587, '6478a094-4922-45c2-ab6f-8385debb6b56', '568578ef-0ced-4596-96f9-472a19775c09');
INSERT INTO `t_department_doctor` VALUES (9717, '6478a094-4922-45c2-ab6f-8385debb6b56', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10338, '6478a094-4922-45c2-ab6f-8385debb6b56', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9512, '6478a094-4922-45c2-ab6f-8385debb6b56', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9662, '6478a094-4922-45c2-ab6f-8385debb6b56', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9792, '6478a094-4922-45c2-ab6f-8385debb6b56', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10091, '6478a094-4922-45c2-ab6f-8385debb6b56', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10069, '6478a094-4922-45c2-ab6f-8385debb6b56', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9820, '699a08e5-b603-4af2-b39c-25aeedab9d78', '0c7608e6-6acb-4b8b-96c4-f98d39f99603');
INSERT INTO `t_department_doctor` VALUES (9934, '699a08e5-b603-4af2-b39c-25aeedab9d78', '1905d230-4b7e-4046-8ed3-f6d4680edef5');
INSERT INTO `t_department_doctor` VALUES (10195, '699a08e5-b603-4af2-b39c-25aeedab9d78', '22b0d9f0-6192-44c1-94d5-8beff96442dc');
INSERT INTO `t_department_doctor` VALUES (10275, '699a08e5-b603-4af2-b39c-25aeedab9d78', '22ec1755-1f27-4ad8-affc-1ae6d7ab8a5a');
INSERT INTO `t_department_doctor` VALUES (9570, '699a08e5-b603-4af2-b39c-25aeedab9d78', '25f44f07-bb13-472b-83be-41912825cb89');
INSERT INTO `t_department_doctor` VALUES (10218, '699a08e5-b603-4af2-b39c-25aeedab9d78', '2c55faa1-87a9-41af-9846-d7764c1c5524');
INSERT INTO `t_department_doctor` VALUES (9729, '699a08e5-b603-4af2-b39c-25aeedab9d78', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9806, '699a08e5-b603-4af2-b39c-25aeedab9d78', '2ce0dd55-7ae0-4968-900e-badcc2ac2cb2');
INSERT INTO `t_department_doctor` VALUES (9951, '699a08e5-b603-4af2-b39c-25aeedab9d78', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10329, '699a08e5-b603-4af2-b39c-25aeedab9d78', '3639979a-2435-4be6-a477-4e825118fc17');
INSERT INTO `t_department_doctor` VALUES (9876, '699a08e5-b603-4af2-b39c-25aeedab9d78', '3c4faebf-08bc-40be-a453-1f7ca6349621');
INSERT INTO `t_department_doctor` VALUES (9710, '699a08e5-b603-4af2-b39c-25aeedab9d78', '3e0bca78-f8bd-496b-81ea-d63441f6867e');
INSERT INTO `t_department_doctor` VALUES (10205, '699a08e5-b603-4af2-b39c-25aeedab9d78', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10479, '699a08e5-b603-4af2-b39c-25aeedab9d78', '4acb1fc5-05fe-4d2c-ad7c-e52aca9267c9');
INSERT INTO `t_department_doctor` VALUES (9498, '699a08e5-b603-4af2-b39c-25aeedab9d78', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9851, '699a08e5-b603-4af2-b39c-25aeedab9d78', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10189, '699a08e5-b603-4af2-b39c-25aeedab9d78', '5c3e0e6e-c1de-450f-93e7-f447162e822c');
INSERT INTO `t_department_doctor` VALUES (10594, '699a08e5-b603-4af2-b39c-25aeedab9d78', '61f8868e-5387-443e-8122-decb97ed3dfa');
INSERT INTO `t_department_doctor` VALUES (10136, '699a08e5-b603-4af2-b39c-25aeedab9d78', '69eec2e0-c51f-4a57-a19e-d7f090eb7e6d');
INSERT INTO `t_department_doctor` VALUES (10272, '699a08e5-b603-4af2-b39c-25aeedab9d78', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9722, '699a08e5-b603-4af2-b39c-25aeedab9d78', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10340, '699a08e5-b603-4af2-b39c-25aeedab9d78', '77db5a49-b76d-4684-b47a-6aeb889ce8e7');
INSERT INTO `t_department_doctor` VALUES (9567, '699a08e5-b603-4af2-b39c-25aeedab9d78', '87c0d0c7-42a6-4851-9a77-d44ee12ffce1');
INSERT INTO `t_department_doctor` VALUES (9614, '699a08e5-b603-4af2-b39c-25aeedab9d78', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10437, '699a08e5-b603-4af2-b39c-25aeedab9d78', '8e7527fe-9aa3-4260-b727-7a8414cbe432');
INSERT INTO `t_department_doctor` VALUES (10474, '699a08e5-b603-4af2-b39c-25aeedab9d78', '98192cf1-8ab5-4dc7-836f-1fab80666dc6');
INSERT INTO `t_department_doctor` VALUES (9592, '699a08e5-b603-4af2-b39c-25aeedab9d78', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6');
INSERT INTO `t_department_doctor` VALUES (10475, '699a08e5-b603-4af2-b39c-25aeedab9d78', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10162, '699a08e5-b603-4af2-b39c-25aeedab9d78', '9fde3c38-5afc-4b93-8b9b-6e814d3e05b2');
INSERT INTO `t_department_doctor` VALUES (10140, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'a074efc9-ffa2-48a5-a88e-2de140a5fa5a');
INSERT INTO `t_department_doctor` VALUES (10486, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'a61b59b3-f1d3-44d0-910a-7b62ed485345');
INSERT INTO `t_department_doctor` VALUES (10253, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'a82d1763-e97f-45ea-bb68-81b1c164bd10');
INSERT INTO `t_department_doctor` VALUES (10235, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'b8fe86f8-27c4-465b-8996-0315e44f5758');
INSERT INTO `t_department_doctor` VALUES (9752, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9906, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10031, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'ca26f045-4bbe-4028-a720-e37d97bd22ee');
INSERT INTO `t_department_doctor` VALUES (10144, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'cac856f4-0a96-432a-a76a-c8c2e399e2ef');
INSERT INTO `t_department_doctor` VALUES (9804, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9497, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10096, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10608, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'f47f003e-c51f-40b4-ab88-51b951d5e20c');
INSERT INTO `t_department_doctor` VALUES (9633, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9827, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'fa5318ef-8e64-409d-a619-c87264d0d82e');
INSERT INTO `t_department_doctor` VALUES (10395, '6aecf925-b705-4b0b-ad48-c758ceeefec8', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9670, '6aecf925-b705-4b0b-ad48-c758ceeefec8', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9508, '6aecf925-b705-4b0b-ad48-c758ceeefec8', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9933, '6aecf925-b705-4b0b-ad48-c758ceeefec8', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10432, '6aecf925-b705-4b0b-ad48-c758ceeefec8', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10377, '6aecf925-b705-4b0b-ad48-c758ceeefec8', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10176, '6aecf925-b705-4b0b-ad48-c758ceeefec8', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10455, '6aecf925-b705-4b0b-ad48-c758ceeefec8', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9559, '6aecf925-b705-4b0b-ad48-c758ceeefec8', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10121, '6aecf925-b705-4b0b-ad48-c758ceeefec8', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10596, '6aecf925-b705-4b0b-ad48-c758ceeefec8', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9649, '6f083129-1811-4e90-9c2b-886e1769f410', '25f44f07-bb13-472b-83be-41912825cb89');
INSERT INTO `t_department_doctor` VALUES (9493, '6f083129-1811-4e90-9c2b-886e1769f410', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9531, '6f083129-1811-4e90-9c2b-886e1769f410', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10086, '6f083129-1811-4e90-9c2b-886e1769f410', '3158ebf5-9ef3-43fb-8990-2058a3274f49');
INSERT INTO `t_department_doctor` VALUES (9858, '6f083129-1811-4e90-9c2b-886e1769f410', '37cba698-9442-4cd4-95e6-d234d613e825');
INSERT INTO `t_department_doctor` VALUES (9901, '6f083129-1811-4e90-9c2b-886e1769f410', '3e0bca78-f8bd-496b-81ea-d63441f6867e');
INSERT INTO `t_department_doctor` VALUES (9905, '6f083129-1811-4e90-9c2b-886e1769f410', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9880, '6f083129-1811-4e90-9c2b-886e1769f410', '4f2174a1-584c-4927-b009-062f2952b95b');
INSERT INTO `t_department_doctor` VALUES (9521, '6f083129-1811-4e90-9c2b-886e1769f410', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10507, '6f083129-1811-4e90-9c2b-886e1769f410', '5c3e0e6e-c1de-450f-93e7-f447162e822c');
INSERT INTO `t_department_doctor` VALUES (10234, '6f083129-1811-4e90-9c2b-886e1769f410', '69eec2e0-c51f-4a57-a19e-d7f090eb7e6d');
INSERT INTO `t_department_doctor` VALUES (10292, '6f083129-1811-4e90-9c2b-886e1769f410', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10138, '6f083129-1811-4e90-9c2b-886e1769f410', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10611, '6f083129-1811-4e90-9c2b-886e1769f410', '87c0d0c7-42a6-4851-9a77-d44ee12ffce1');
INSERT INTO `t_department_doctor` VALUES (10257, '6f083129-1811-4e90-9c2b-886e1769f410', '98192cf1-8ab5-4dc7-836f-1fab80666dc6');
INSERT INTO `t_department_doctor` VALUES (9575, '6f083129-1811-4e90-9c2b-886e1769f410', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6');
INSERT INTO `t_department_doctor` VALUES (9817, '6f083129-1811-4e90-9c2b-886e1769f410', 'a82d1763-e97f-45ea-bb68-81b1c164bd10');
INSERT INTO `t_department_doctor` VALUES (10504, '6f083129-1811-4e90-9c2b-886e1769f410', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10498, '6f083129-1811-4e90-9c2b-886e1769f410', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10271, '6f083129-1811-4e90-9c2b-886e1769f410', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10520, '6f083129-1811-4e90-9c2b-886e1769f410', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9754, '6f083129-1811-4e90-9c2b-886e1769f410', 'f47f003e-c51f-40b4-ab88-51b951d5e20c');
INSERT INTO `t_department_doctor` VALUES (10285, '6f083129-1811-4e90-9c2b-886e1769f410', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10014, '72283e05-f6e0-4e75-86b4-cb08952d200f', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (10168, '72283e05-f6e0-4e75-86b4-cb08952d200f', '22b0d9f0-6192-44c1-94d5-8beff96442dc');
INSERT INTO `t_department_doctor` VALUES (9578, '72283e05-f6e0-4e75-86b4-cb08952d200f', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9625, '72283e05-f6e0-4e75-86b4-cb08952d200f', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10312, '72283e05-f6e0-4e75-86b4-cb08952d200f', '37cba698-9442-4cd4-95e6-d234d613e825');
INSERT INTO `t_department_doctor` VALUES (9517, '72283e05-f6e0-4e75-86b4-cb08952d200f', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10118, '72283e05-f6e0-4e75-86b4-cb08952d200f', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10036, '72283e05-f6e0-4e75-86b4-cb08952d200f', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (10309, '72283e05-f6e0-4e75-86b4-cb08952d200f', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9834, '72283e05-f6e0-4e75-86b4-cb08952d200f', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9610, '72283e05-f6e0-4e75-86b4-cb08952d200f', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10232, '72283e05-f6e0-4e75-86b4-cb08952d200f', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9611, '72283e05-f6e0-4e75-86b4-cb08952d200f', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10452, '72283e05-f6e0-4e75-86b4-cb08952d200f', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10497, '72283e05-f6e0-4e75-86b4-cb08952d200f', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9658, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '18424f60-6fa6-42a9-8b57-c6a97a64324a');
INSERT INTO `t_department_doctor` VALUES (10545, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9938, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10043, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10001, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '4ecc1874-3c76-4fe3-a997-8096d18a5510');
INSERT INTO `t_department_doctor` VALUES (9666, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10222, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9573, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10449, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '7960ccec-d625-4c9f-8e03-cc595dc86a1e');
INSERT INTO `t_department_doctor` VALUES (9594, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10505, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10057, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9870, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', 'efc1914e-96bc-493f-928f-d66b65886a0e');
INSERT INTO `t_department_doctor` VALUES (10146, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9767, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9930, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9855, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9986, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9738, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9976, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10484, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '8891545d-761c-47d7-94f7-129a65eb56d6');
INSERT INTO `t_department_doctor` VALUES (10316, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9660, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10073, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10188, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10039, '7459780b-4bf8-4012-9117-194183bd9068', '2932fd45-1260-47af-afcc-9d8145624ddb');
INSERT INTO `t_department_doctor` VALUES (9940, '7459780b-4bf8-4012-9117-194183bd9068', '29d41303-af3a-4f01-b8d3-c80e7a5e81f8');
INSERT INTO `t_department_doctor` VALUES (9529, '7459780b-4bf8-4012-9117-194183bd9068', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9596, '7459780b-4bf8-4012-9117-194183bd9068', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10409, '7459780b-4bf8-4012-9117-194183bd9068', '37382d6d-094f-4c72-beb8-12f915cd0a89');
INSERT INTO `t_department_doctor` VALUES (10201, '7459780b-4bf8-4012-9117-194183bd9068', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9659, '7459780b-4bf8-4012-9117-194183bd9068', '4dbb68e7-44c3-4a22-8fe1-b5493185e538');
INSERT INTO `t_department_doctor` VALUES (10370, '7459780b-4bf8-4012-9117-194183bd9068', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9797, '7459780b-4bf8-4012-9117-194183bd9068', '5a25613d-b31f-4563-ad3e-10de0fe4b83e');
INSERT INTO `t_department_doctor` VALUES (9648, '7459780b-4bf8-4012-9117-194183bd9068', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10270, '7459780b-4bf8-4012-9117-194183bd9068', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10419, '7459780b-4bf8-4012-9117-194183bd9068', '86c1134f-cfe6-459f-96c4-631ab74f90ba');
INSERT INTO `t_department_doctor` VALUES (10054, '7459780b-4bf8-4012-9117-194183bd9068', '88596011-20e2-4654-8441-19b92bd9199c');
INSERT INTO `t_department_doctor` VALUES (10210, '7459780b-4bf8-4012-9117-194183bd9068', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9605, '7459780b-4bf8-4012-9117-194183bd9068', 'c863c944-ace9-4794-bcc4-cf963d96f818');
INSERT INTO `t_department_doctor` VALUES (9890, '7459780b-4bf8-4012-9117-194183bd9068', 'cfea7783-251f-48cf-8526-3949e6ec6d9f');
INSERT INTO `t_department_doctor` VALUES (9761, '7459780b-4bf8-4012-9117-194183bd9068', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10332, '7459780b-4bf8-4012-9117-194183bd9068', 'dd2515ca-4a76-4c5c-af81-2de75964ed53');
INSERT INTO `t_department_doctor` VALUES (10413, '7459780b-4bf8-4012-9117-194183bd9068', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9935, '7459780b-4bf8-4012-9117-194183bd9068', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10080, '7459780b-4bf8-4012-9117-194183bd9068', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10059, '7459780b-4bf8-4012-9117-194183bd9068', 'fd8ac175-7d86-46ee-b28c-d1ca2d5d728c');
INSERT INTO `t_department_doctor` VALUES (10197, '78c0ef58-f108-4456-87a0-f954872e3710', '07475e9b-2d33-4e3b-b524-09cfbd79c61d');
INSERT INTO `t_department_doctor` VALUES (9956, '78c0ef58-f108-4456-87a0-f954872e3710', '18424f60-6fa6-42a9-8b57-c6a97a64324a');
INSERT INTO `t_department_doctor` VALUES (10364, '78c0ef58-f108-4456-87a0-f954872e3710', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10280, '78c0ef58-f108-4456-87a0-f954872e3710', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10411, '78c0ef58-f108-4456-87a0-f954872e3710', '397eadff-7e82-4c0c-a76e-36c79e225bf6');
INSERT INTO `t_department_doctor` VALUES (9988, '78c0ef58-f108-4456-87a0-f954872e3710', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10493, '78c0ef58-f108-4456-87a0-f954872e3710', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9744, '78c0ef58-f108-4456-87a0-f954872e3710', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10212, '78c0ef58-f108-4456-87a0-f954872e3710', '568578ef-0ced-4596-96f9-472a19775c09');
INSERT INTO `t_department_doctor` VALUES (9812, '78c0ef58-f108-4456-87a0-f954872e3710', '5c141a44-a657-40bd-a012-fad774ba80be');
INSERT INTO `t_department_doctor` VALUES (10042, '78c0ef58-f108-4456-87a0-f954872e3710', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9735, '78c0ef58-f108-4456-87a0-f954872e3710', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9528, '78c0ef58-f108-4456-87a0-f954872e3710', '776ce9a3-8441-4426-9994-5327917b734a');
INSERT INTO `t_department_doctor` VALUES (9590, '78c0ef58-f108-4456-87a0-f954872e3710', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10565, '78c0ef58-f108-4456-87a0-f954872e3710', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9794, '78c0ef58-f108-4456-87a0-f954872e3710', '9c8b0894-7710-4341-83a3-dc1b09bd3df7');
INSERT INTO `t_department_doctor` VALUES (9823, '78c0ef58-f108-4456-87a0-f954872e3710', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9579, '78c0ef58-f108-4456-87a0-f954872e3710', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10166, '78c0ef58-f108-4456-87a0-f954872e3710', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9916, '78c0ef58-f108-4456-87a0-f954872e3710', 'dc7d4808-b3fe-4d93-be68-a40bea3e316f');
INSERT INTO `t_department_doctor` VALUES (9591, '78c0ef58-f108-4456-87a0-f954872e3710', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10281, '78c0ef58-f108-4456-87a0-f954872e3710', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9987, '78c0ef58-f108-4456-87a0-f954872e3710', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9948, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (9643, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '22b0d9f0-6192-44c1-94d5-8beff96442dc');
INSERT INTO `t_department_doctor` VALUES (9831, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10254, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9682, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9786, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9684, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9894, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (10564, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10077, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9810, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10167, '7b63e252-47af-40dc-8641-66ed52bcfbe4', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10178, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9913, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9847, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10103, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9765, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10331, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'f6f5dd9e-ee2f-41e4-bd2a-eaaa3237b850');
INSERT INTO `t_department_doctor` VALUES (10348, '7f3f10df-d075-442e-807d-a2e82e46e315', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9539, '7f3f10df-d075-442e-807d-a2e82e46e315', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10206, '7f3f10df-d075-442e-807d-a2e82e46e315', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9739, '7f3f10df-d075-442e-807d-a2e82e46e315', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9811, '7f3f10df-d075-442e-807d-a2e82e46e315', 'ba98aaa7-19ff-4eda-b39c-7441cf2d604b');
INSERT INTO `t_department_doctor` VALUES (9705, '7f3f10df-d075-442e-807d-a2e82e46e315', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10244, '7f3f10df-d075-442e-807d-a2e82e46e315', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9771, '7f3f10df-d075-442e-807d-a2e82e46e315', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9836, '7fbac706-297f-4051-9fed-ee1b030c1a84', '057b0ec0-59bf-4551-a709-3f67919f119a');
INSERT INTO `t_department_doctor` VALUES (10407, '7fbac706-297f-4051-9fed-ee1b030c1a84', '06e068f1-2265-468f-85ac-96e46473dcb3');
INSERT INTO `t_department_doctor` VALUES (9995, '7fbac706-297f-4051-9fed-ee1b030c1a84', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10020, '7fbac706-297f-4051-9fed-ee1b030c1a84', '2e2336e6-19ba-43d9-a979-dbee69d8b59f');
INSERT INTO `t_department_doctor` VALUES (10539, '7fbac706-297f-4051-9fed-ee1b030c1a84', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9694, '7fbac706-297f-4051-9fed-ee1b030c1a84', '368631a0-b533-4d1d-b60e-daef0222a399');
INSERT INTO `t_department_doctor` VALUES (10415, '7fbac706-297f-4051-9fed-ee1b030c1a84', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9569, '7fbac706-297f-4051-9fed-ee1b030c1a84', '4ecc1874-3c76-4fe3-a997-8096d18a5510');
INSERT INTO `t_department_doctor` VALUES (9856, '7fbac706-297f-4051-9fed-ee1b030c1a84', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9803, '7fbac706-297f-4051-9fed-ee1b030c1a84', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10380, '7fbac706-297f-4051-9fed-ee1b030c1a84', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10040, '7fbac706-297f-4051-9fed-ee1b030c1a84', '73fe42a5-8f82-4532-aed5-5f96b5e94b58');
INSERT INTO `t_department_doctor` VALUES (10524, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'a760946d-0f16-4a53-8968-549e64934db4');
INSERT INTO `t_department_doctor` VALUES (9545, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'b5ba68ff-0f37-4401-898d-6668b5dfe9d5');
INSERT INTO `t_department_doctor` VALUES (10225, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10128, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'c863c944-ace9-4794-bcc4-cf963d96f818');
INSERT INTO `t_department_doctor` VALUES (10495, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'c8f94da2-33e9-4ee0-bb8c-2f993fa172b1');
INSERT INTO `t_department_doctor` VALUES (10276, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9552, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10207, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10476, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10022, '85e84724-baea-40ab-8ea1-a15a228cd079', '0145b927-908d-45d3-8dca-48cbf0125447');
INSERT INTO `t_department_doctor` VALUES (10468, '85e84724-baea-40ab-8ea1-a15a228cd079', '177b2c35-74ae-481d-b6d4-ccf1a0ad647e');
INSERT INTO `t_department_doctor` VALUES (10089, '85e84724-baea-40ab-8ea1-a15a228cd079', '2b6e527c-8d9b-42dd-bbf5-5bcedf898f5b');
INSERT INTO `t_department_doctor` VALUES (9582, '85e84724-baea-40ab-8ea1-a15a228cd079', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9723, '85e84724-baea-40ab-8ea1-a15a228cd079', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10009, '85e84724-baea-40ab-8ea1-a15a228cd079', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10148, '85e84724-baea-40ab-8ea1-a15a228cd079', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10523, '85e84724-baea-40ab-8ea1-a15a228cd079', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9733, '85e84724-baea-40ab-8ea1-a15a228cd079', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10137, '85e84724-baea-40ab-8ea1-a15a228cd079', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10171, '85e84724-baea-40ab-8ea1-a15a228cd079', '7ad97728-83ef-44ca-b9a7-d2f9b0556e50');
INSERT INTO `t_department_doctor` VALUES (10035, '85e84724-baea-40ab-8ea1-a15a228cd079', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10018, '85e84724-baea-40ab-8ea1-a15a228cd079', '90eb7e20-365d-497a-a718-a7991248be9d');
INSERT INTO `t_department_doctor` VALUES (10368, '85e84724-baea-40ab-8ea1-a15a228cd079', '980d2e5f-0be5-4e8d-8d2f-82ec7cb13fd4');
INSERT INTO `t_department_doctor` VALUES (10335, '85e84724-baea-40ab-8ea1-a15a228cd079', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9725, '85e84724-baea-40ab-8ea1-a15a228cd079', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10213, '85e84724-baea-40ab-8ea1-a15a228cd079', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9972, '85e84724-baea-40ab-8ea1-a15a228cd079', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9621, '85e84724-baea-40ab-8ea1-a15a228cd079', 'dc7d4808-b3fe-4d93-be68-a40bea3e316f');
INSERT INTO `t_department_doctor` VALUES (10417, '85e84724-baea-40ab-8ea1-a15a228cd079', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10199, '85e84724-baea-40ab-8ea1-a15a228cd079', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10592, '85e84724-baea-40ab-8ea1-a15a228cd079', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10404, '8998b368-a105-4f20-bc0b-a2b35e3d7158', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9822, '8998b368-a105-4f20-bc0b-a2b35e3d7158', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10315, '8998b368-a105-4f20-bc0b-a2b35e3d7158', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (9962, '8998b368-a105-4f20-bc0b-a2b35e3d7158', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10041, '8998b368-a105-4f20-bc0b-a2b35e3d7158', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9779, '8998b368-a105-4f20-bc0b-a2b35e3d7158', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9515, '8998b368-a105-4f20-bc0b-a2b35e3d7158', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9777, '89c93959-1473-46a2-ae74-135dc968d24c', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9924, '89c93959-1473-46a2-ae74-135dc968d24c', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10223, '89c93959-1473-46a2-ae74-135dc968d24c', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9991, '89c93959-1473-46a2-ae74-135dc968d24c', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10363, '89c93959-1473-46a2-ae74-135dc968d24c', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10441, '89c93959-1473-46a2-ae74-135dc968d24c', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10242, '89c93959-1473-46a2-ae74-135dc968d24c', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10467, '89c93959-1473-46a2-ae74-135dc968d24c', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10099, '89c93959-1473-46a2-ae74-135dc968d24c', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9525, '89c93959-1473-46a2-ae74-135dc968d24c', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9583, '89c93959-1473-46a2-ae74-135dc968d24c', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9927, '89c93959-1473-46a2-ae74-135dc968d24c', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9984, '89c93959-1473-46a2-ae74-135dc968d24c', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9707, '89c93959-1473-46a2-ae74-135dc968d24c', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10306, '89c93959-1473-46a2-ae74-135dc968d24c', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9878, '93d84508-36db-436b-b274-18199c2ad87e', '061d303b-9983-4091-8104-923617f257f1');
INSERT INTO `t_department_doctor` VALUES (10011, '93d84508-36db-436b-b274-18199c2ad87e', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9989, '93d84508-36db-436b-b274-18199c2ad87e', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9637, '93d84508-36db-436b-b274-18199c2ad87e', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10250, '93d84508-36db-436b-b274-18199c2ad87e', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10135, '93d84508-36db-436b-b274-18199c2ad87e', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10582, '93d84508-36db-436b-b274-18199c2ad87e', '57ab5551-fe9b-4436-b235-84c7a5033d42');
INSERT INTO `t_department_doctor` VALUES (9795, '93d84508-36db-436b-b274-18199c2ad87e', '6708472e-8d85-4463-823d-a608e3fdb09c');
INSERT INTO `t_department_doctor` VALUES (10543, '93d84508-36db-436b-b274-18199c2ad87e', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10400, '93d84508-36db-436b-b274-18199c2ad87e', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10478, '93d84508-36db-436b-b274-18199c2ad87e', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9952, '93d84508-36db-436b-b274-18199c2ad87e', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10053, '93d84508-36db-436b-b274-18199c2ad87e', 'ba9a509e-cf1c-410d-bc8c-fb6586a2d224');
INSERT INTO `t_department_doctor` VALUES (9789, '93d84508-36db-436b-b274-18199c2ad87e', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9875, '93d84508-36db-436b-b274-18199c2ad87e', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9857, '93d84508-36db-436b-b274-18199c2ad87e', 'd0c3f020-b71c-4608-a6ff-7449fc4142ca');
INSERT INTO `t_department_doctor` VALUES (9881, '93d84508-36db-436b-b274-18199c2ad87e', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10084, '93d84508-36db-436b-b274-18199c2ad87e', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9606, '93d84508-36db-436b-b274-18199c2ad87e', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9721, '93d84508-36db-436b-b274-18199c2ad87e', 'faa7dce4-4adc-421e-a097-043d7eac3332');
INSERT INTO `t_department_doctor` VALUES (9947, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '22b0d9f0-6192-44c1-94d5-8beff96442dc');
INSERT INTO `t_department_doctor` VALUES (10552, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '25f44f07-bb13-472b-83be-41912825cb89');
INSERT INTO `t_department_doctor` VALUES (10574, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '2c7b0176-4401-4e0d-81c1-4614df87267f');
INSERT INTO `t_department_doctor` VALUES (10274, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10577, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9711, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '3abbde52-a7c5-4d10-b1ad-48a501da38e9');
INSERT INTO `t_department_doctor` VALUES (10589, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '3e0bca78-f8bd-496b-81ea-d63441f6867e');
INSERT INTO `t_department_doctor` VALUES (10397, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10483, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9981, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10459, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '5c3e0e6e-c1de-450f-93e7-f447162e822c');
INSERT INTO `t_department_doctor` VALUES (10238, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '69eec2e0-c51f-4a57-a19e-d7f090eb7e6d');
INSERT INTO `t_department_doctor` VALUES (10203, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10334, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10163, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '7f820a97-b13a-45e4-a26f-ca2f03f09bc5');
INSERT INTO `t_department_doctor` VALUES (10429, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '87c0d0c7-42a6-4851-9a77-d44ee12ffce1');
INSERT INTO `t_department_doctor` VALUES (10515, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9501, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '8defa4ee-7962-4dd8-b3f2-00e7c487cb2e');
INSERT INTO `t_department_doctor` VALUES (10050, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '98192cf1-8ab5-4dc7-836f-1fab80666dc6');
INSERT INTO `t_department_doctor` VALUES (9898, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6');
INSERT INTO `t_department_doctor` VALUES (9959, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9687, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '9f6658a1-9204-4d0c-94a7-6d95318e00d5');
INSERT INTO `t_department_doctor` VALUES (9788, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'a7d843d0-e9e4-44a0-90e0-467bb6d855f0');
INSERT INTO `t_department_doctor` VALUES (9589, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'a82d1763-e97f-45ea-bb68-81b1c164bd10');
INSERT INTO `t_department_doctor` VALUES (9854, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'a87a5da1-b466-4128-997b-fc79ac820069');
INSERT INTO `t_department_doctor` VALUES (9791, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'b03b6f80-44e0-49cd-b904-72499f526030');
INSERT INTO `t_department_doctor` VALUES (9628, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9701, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10464, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10477, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9556, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10482, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'f47f003e-c51f-40b4-ab88-51b951d5e20c');
INSERT INTO `t_department_doctor` VALUES (10082, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'f4db4910-a0a5-4404-9e6c-9c88b3f9a4d0');
INSERT INTO `t_department_doctor` VALUES (10344, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10112, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'f6f5dd9e-ee2f-41e4-bd2a-eaaa3237b850');
INSERT INTO `t_department_doctor` VALUES (10226, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9837, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10488, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10595, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9800, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10304, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9677, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10599, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9793, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'd9c0c528-2c52-446f-9d72-5c7b1e9bc001');
INSERT INTO `t_department_doctor` VALUES (9945, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'e45fd9e4-896c-4889-9635-9b75cedc4f99');
INSERT INTO `t_department_doctor` VALUES (10410, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10173, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10132, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10445, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'fe96ec9b-f5e8-41da-9fad-9950fe2b55a3');
INSERT INTO `t_department_doctor` VALUES (10446, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', '33121fa6-1cb3-439b-8b20-760140d9428f');
INSERT INTO `t_department_doctor` VALUES (9993, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10466, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10027, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10569, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9693, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10141, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10402, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9908, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '0145b927-908d-45d3-8dca-48cbf0125447');
INSERT INTO `t_department_doctor` VALUES (9964, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (10074, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '177b2c35-74ae-481d-b6d4-ccf1a0ad647e');
INSERT INTO `t_department_doctor` VALUES (10262, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '2b6e527c-8d9b-42dd-bbf5-5bcedf898f5b');
INSERT INTO `t_department_doctor` VALUES (10237, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10365, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10481, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9617, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '411b9f08-91b1-4061-9b75-0137e1ff12ab');
INSERT INTO `t_department_doctor` VALUES (10277, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10575, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10396, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (10604, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10433, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9783, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '776ce9a3-8441-4426-9994-5327917b734a');
INSERT INTO `t_department_doctor` VALUES (10268, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '7ad97728-83ef-44ca-b9a7-d2f9b0556e50');
INSERT INTO `t_department_doctor` VALUES (10511, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9805, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '90eb7e20-365d-497a-a718-a7991248be9d');
INSERT INTO `t_department_doctor` VALUES (10106, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '980d2e5f-0be5-4e8d-8d2f-82ec7cb13fd4');
INSERT INTO `t_department_doctor` VALUES (10536, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10349, 'a5dc327b-8815-4dd5-a003-d88e835abf27', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9807, 'a5dc327b-8815-4dd5-a003-d88e835abf27', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9612, 'a5dc327b-8815-4dd5-a003-d88e835abf27', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10087, 'a5dc327b-8815-4dd5-a003-d88e835abf27', 'dc7d4808-b3fe-4d93-be68-a40bea3e316f');
INSERT INTO `t_department_doctor` VALUES (10530, 'a5dc327b-8815-4dd5-a003-d88e835abf27', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9849, 'a5dc327b-8815-4dd5-a003-d88e835abf27', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10547, 'a5dc327b-8815-4dd5-a003-d88e835abf27', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10068, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9909, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10165, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10350, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9931, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9784, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10451, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10443, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10301, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10512, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10214, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9957, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9967, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10550, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10337, 'aa59230d-2f8c-4fe3-b693-68e097b627b1', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10049, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2c55faa1-87a9-41af-9846-d7764c1c5524');
INSERT INTO `t_department_doctor` VALUES (9973, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9510, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2ce0dd55-7ae0-4968-900e-badcc2ac2cb2');
INSERT INTO `t_department_doctor` VALUES (10358, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10558, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10391, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9537, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9968, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9864, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10284, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9824, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10581, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10434, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9865, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10390, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9689, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10072, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10071, 'afa84b90-16de-43ac-8cca-bc535e519d86', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9653, 'afa84b90-16de-43ac-8cca-bc535e519d86', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9992, 'afa84b90-16de-43ac-8cca-bc535e519d86', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10573, 'afa84b90-16de-43ac-8cca-bc535e519d86', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10442, 'afa84b90-16de-43ac-8cca-bc535e519d86', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10366, 'afa84b90-16de-43ac-8cca-bc535e519d86', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9639, 'afa84b90-16de-43ac-8cca-bc535e519d86', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9504, 'afa84b90-16de-43ac-8cca-bc535e519d86', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9588, 'afa84b90-16de-43ac-8cca-bc535e519d86', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10297, 'b2dfcf3f-4feb-47f8-8b0f-8167f9314866', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9787, 'b2dfcf3f-4feb-47f8-8b0f-8167f9314866', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9663, 'b2dfcf3f-4feb-47f8-8b0f-8167f9314866', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9599, 'b2dfcf3f-4feb-47f8-8b0f-8167f9314866', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10353, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9969, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10005, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9893, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10461, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10181, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9753, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10153, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '9845bca8-940f-4ffb-a81d-57e75dfd8d79');
INSERT INTO `t_department_doctor` VALUES (10347, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10243, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10362, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9667, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10196, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9785, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '0232dd44-acf8-4e15-b2f7-d5b6e20552ff');
INSERT INTO `t_department_doctor` VALUES (10008, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (10233, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10336, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9755, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9632, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10346, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '4f1da2a7-158b-4346-8dae-bc4bfe736bca');
INSERT INTO `t_department_doctor` VALUES (10489, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10062, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (10056, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9828, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10070, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10155, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10519, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'bc032289-e5b8-4460-9071-02ebeaec4ab1');
INSERT INTO `t_department_doctor` VALUES (10236, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'be5d5d0c-8264-4d66-b9a4-348a3227ba1a');
INSERT INTO `t_department_doctor` VALUES (9697, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9808, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9796, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'c932cd7a-bce2-4ccd-9f5a-fe8536f8a2d2');
INSERT INTO `t_department_doctor` VALUES (10249, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10247, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'e723acd9-4e28-4463-b8f0-8ad05490e2b7');
INSERT INTO `t_department_doctor` VALUES (10227, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9709, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10230, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10288, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10549, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9527, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10570, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9509, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10045, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9769, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9555, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10200, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9958, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9593, 'b7f46bd9-b167-4ec2-9a97-d1e5ca2b8871', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10204, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '1fe23075-4cd1-41ce-b6b4-649ab1685f1c');
INSERT INTO `t_department_doctor` VALUES (10012, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9747, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9548, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '34484986-a06f-41d0-a3d2-76e37b6b8e67');
INSERT INTO `t_department_doctor` VALUES (10463, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10159, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9920, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9859, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10088, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '7943df39-cf51-414f-aa9d-0fb4d736f723');
INSERT INTO `t_department_doctor` VALUES (9830, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '94119450-73e0-44ea-983e-54be9641f0eb');
INSERT INTO `t_department_doctor` VALUES (9932, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9635, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9530, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9921, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'ebb74179-bc4f-434a-9a07-ea0459e05764');
INSERT INTO `t_department_doctor` VALUES (9840, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9842, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9702, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '0c7608e6-6acb-4b8b-96c4-f98d39f99603');
INSERT INTO `t_department_doctor` VALUES (10265, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10283, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9581, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '3639979a-2435-4be6-a477-4e825118fc17');
INSERT INTO `t_department_doctor` VALUES (10602, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '3c4faebf-08bc-40be-a453-1f7ca6349621');
INSERT INTO `t_department_doctor` VALUES (10130, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9866, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '4acb1fc5-05fe-4d2c-ad7c-e52aca9267c9');
INSERT INTO `t_department_doctor` VALUES (9743, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9891, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10047, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9835, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10431, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9764, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10457, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10494, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9524, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'cac856f4-0a96-432a-a76a-c8c2e399e2ef');
INSERT INTO `t_department_doctor` VALUES (9718, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10296, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10453, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9652, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9923, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '25f44f07-bb13-472b-83be-41912825cb89');
INSERT INTO `t_department_doctor` VALUES (10394, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9650, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10355, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '3e0bca78-f8bd-496b-81ea-d63441f6867e');
INSERT INTO `t_department_doctor` VALUES (10029, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10542, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9532, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9884, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '5c3e0e6e-c1de-450f-93e7-f447162e822c');
INSERT INTO `t_department_doctor` VALUES (10430, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '69eec2e0-c51f-4a57-a19e-d7f090eb7e6d');
INSERT INTO `t_department_doctor` VALUES (10502, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10076, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10241, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '87c0d0c7-42a6-4851-9a77-d44ee12ffce1');
INSERT INTO `t_department_doctor` VALUES (9506, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10245, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '98192cf1-8ab5-4dc7-836f-1fab80666dc6');
INSERT INTO `t_department_doctor` VALUES (10194, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6');
INSERT INTO `t_department_doctor` VALUES (10373, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9503, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '9d8560d4-caca-4aaf-b272-5793ae6d96cb');
INSERT INTO `t_department_doctor` VALUES (10561, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'a82d1763-e97f-45ea-bb68-81b1c164bd10');
INSERT INTO `t_department_doctor` VALUES (10319, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10037, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (10239, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9665, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10322, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10510, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'f47f003e-c51f-40b4-ab88-51b951d5e20c');
INSERT INTO `t_department_doctor` VALUES (10313, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10246, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10448, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9631, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10107, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10421, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9814, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9954, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10127, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9647, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10183, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10154, 'c7a8ae03-59cd-44fc-a9a1-7d4cc2736172', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9762, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10114, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10079, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9727, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10458, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9644, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9678, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10133, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10566, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9985, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10110, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9821, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10007, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10290, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9679, 'c82736a6-eaec-4118-af5a-e3689b5fdf81', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9815, 'c894ff69-de75-434f-93e0-b88741e7bd54', '1568ed20-b238-44d3-85f7-9d2bdd9656f9');
INSERT INTO `t_department_doctor` VALUES (9862, 'c894ff69-de75-434f-93e0-b88741e7bd54', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10278, 'c894ff69-de75-434f-93e0-b88741e7bd54', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (10104, 'c894ff69-de75-434f-93e0-b88741e7bd54', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9619, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '01a21b01-8ee9-47a3-a3fb-98a4ac6cab9e');
INSERT INTO `t_department_doctor` VALUES (10548, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10298, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10093, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '529ebd20-c019-49cb-b26f-a4bcf31a23a9');
INSERT INTO `t_department_doctor` VALUES (10003, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9873, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9781, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', '72d6b8e4-fde1-4636-af11-ff0b81303d40');
INSERT INTO `t_department_doctor` VALUES (9568, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'a151d7ad-fade-4ffe-a8d0-b33847186ed6');
INSERT INTO `t_department_doctor` VALUES (9516, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'a2c98402-b3c8-4a95-8559-843b62fa352e');
INSERT INTO `t_department_doctor` VALUES (10379, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10424, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'c431de4d-594d-4f66-a003-3f77a9d5d54b');
INSERT INTO `t_department_doctor` VALUES (9896, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10217, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'd30ae064-27d2-4a72-a667-484fd241f41b');
INSERT INTO `t_department_doctor` VALUES (10034, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'd49cbdd4-8dd8-4ab8-8c41-6fb056051baa');
INSERT INTO `t_department_doctor` VALUES (10444, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'e4bd0c5c-16f0-42d0-83e0-0c2749aee5bc');
INSERT INTO `t_department_doctor` VALUES (9602, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9949, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'ea56ba4e-1a82-42c8-a51f-7303859eb59d');
INSERT INTO `t_department_doctor` VALUES (10221, 'cb8a874d-eb9c-4ee1-9a36-573d67dc0c90', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10563, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10412, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9942, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10240, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10590, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10556, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9838, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10170, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10406, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9651, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10607, 'd08f53b0-281a-4a5a-bb63-57ef6102bb71', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9772, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9604, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10359, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10610, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10046, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10491, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10228, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9922, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9826, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9673, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9919, 'd44b3e1b-4e9c-40f4-b179-441bb6617a46', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9716, 'd9f1121f-4ddb-4fc0-9b69-d3b5c0013dbc', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10048, 'd9f1121f-4ddb-4fc0-9b69-d3b5c0013dbc', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10538, 'd9f1121f-4ddb-4fc0-9b69-d3b5c0013dbc', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9618, 'de135bf6-0ea1-4f37-89cc-4a79c7a08c77', '2607970b-f02e-4c43-aa0c-d47c9f3cf68f');
INSERT INTO `t_department_doctor` VALUES (10025, 'de135bf6-0ea1-4f37-89cc-4a79c7a08c77', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9978, 'de135bf6-0ea1-4f37-89cc-4a79c7a08c77', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f');
INSERT INTO `t_department_doctor` VALUES (10423, 'de135bf6-0ea1-4f37-89cc-4a79c7a08c77', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9889, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '1905d230-4b7e-4046-8ed3-f6d4680edef5');
INSERT INTO `t_department_doctor` VALUES (9580, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '25f44f07-bb13-472b-83be-41912825cb89');
INSERT INTO `t_department_doctor` VALUES (9748, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '2c55faa1-87a9-41af-9846-d7764c1c5524');
INSERT INTO `t_department_doctor` VALUES (10179, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10360, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '2ce0dd55-7ae0-4968-900e-badcc2ac2cb2');
INSERT INTO `t_department_doctor` VALUES (10392, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9911, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '3d9134c4-bce0-4e3b-8612-8ef94b11dfce');
INSERT INTO `t_department_doctor` VALUES (10541, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '3e0bca78-f8bd-496b-81ea-d63441f6867e');
INSERT INTO `t_department_doctor` VALUES (10269, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9944, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10571, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '4c9dd56a-7f24-4241-bb60-60b98be1efa0');
INSERT INTO `t_department_doctor` VALUES (10525, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '4cb45a22-46b0-4a2f-98c3-078c503e2b9b');
INSERT INTO `t_department_doctor` VALUES (9698, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '50c7528b-feb4-43f9-b6b5-d4df65e9954c');
INSERT INTO `t_department_doctor` VALUES (10557, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9624, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '5b90330d-dd7e-40fc-8dc2-756755dcf892');
INSERT INTO `t_department_doctor` VALUES (10317, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '6eae45bf-bf30-4881-b020-a9f9c4c7afd9');
INSERT INTO `t_department_doctor` VALUES (9982, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10526, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9863, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '7d7f3d14-b8b6-4867-b1e8-70fe75fe26b1');
INSERT INTO `t_department_doctor` VALUES (10215, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (9571, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '98192cf1-8ab5-4dc7-836f-1fab80666dc6');
INSERT INTO `t_department_doctor` VALUES (10267, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '990e63a9-8c26-4168-be58-73552ee21776');
INSERT INTO `t_department_doctor` VALUES (9746, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6');
INSERT INTO `t_department_doctor` VALUES (9655, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (10209, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'a82d1763-e97f-45ea-bb68-81b1c164bd10');
INSERT INTO `t_department_doctor` VALUES (10161, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'ac910219-7fe0-4007-a1ae-10ec0805f83a');
INSERT INTO `t_department_doctor` VALUES (10587, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'af991b09-ec1d-421a-b982-2f2da2492700');
INSERT INTO `t_department_doctor` VALUES (10055, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'b8fe86f8-27c4-465b-8996-0315e44f5758');
INSERT INTO `t_department_doctor` VALUES (10356, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'bb9ed88c-a362-4952-99f6-0b15eb7bd6f7');
INSERT INTO `t_department_doctor` VALUES (9564, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'bec825a0-a590-4fa0-86ae-cdc598276b95');
INSERT INTO `t_department_doctor` VALUES (9819, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10122, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9886, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'c5172f6a-3081-4f39-aab4-4b088d9fbe94');
INSERT INTO `t_department_doctor` VALUES (10085, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'cb381d85-e322-4a1e-b726-de8053dc71ac');
INSERT INTO `t_department_doctor` VALUES (9557, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9974, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'dc520436-2050-40b4-a0a4-ae75391b4cbc');
INSERT INTO `t_department_doctor` VALUES (9928, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9646, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10527, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'f47f003e-c51f-40b4-ab88-51b951d5e20c');
INSERT INTO `t_department_doctor` VALUES (10192, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'f527ba6e-187d-4bef-ae94-2c680f2a92cc');
INSERT INTO `t_department_doctor` VALUES (9801, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9695, 'e9e81599-2f82-421f-b702-96bd9a215493', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (10345, 'e9e81599-2f82-421f-b702-96bd9a215493', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9668, 'e9e81599-2f82-421f-b702-96bd9a215493', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10081, 'e9e81599-2f82-421f-b702-96bd9a215493', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9511, 'e9e81599-2f82-421f-b702-96bd9a215493', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10325, 'e9e81599-2f82-421f-b702-96bd9a215493', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9502, 'e9e81599-2f82-421f-b702-96bd9a215493', '99e08ad1-d040-4892-ba99-09fc6cdaece3');
INSERT INTO `t_department_doctor` VALUES (9513, 'e9e81599-2f82-421f-b702-96bd9a215493', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9936, 'e9e81599-2f82-421f-b702-96bd9a215493', 'cafa6800-6765-49c5-8e14-3861f1c10b7c');
INSERT INTO `t_department_doctor` VALUES (9686, 'e9e81599-2f82-421f-b702-96bd9a215493', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9563, 'e9e81599-2f82-421f-b702-96bd9a215493', 'd7c898ab-8447-4243-8980-b581424f3581');
INSERT INTO `t_department_doctor` VALUES (10321, 'e9e81599-2f82-421f-b702-96bd9a215493', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10469, 'e9e81599-2f82-421f-b702-96bd9a215493', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9997, 'e9e81599-2f82-421f-b702-96bd9a215493', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10559, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9758, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10169, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9546, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9734, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9688, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10450, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10139, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10342, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10601, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10229, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (10567, 'eb173145-a95a-434c-98ce-a75ad5e5dcda', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9620, 'edf99637-a046-48d5-85fa-730308656cd2', '061d303b-9983-4091-8104-923617f257f1');
INSERT INTO `t_department_doctor` VALUES (10405, 'edf99637-a046-48d5-85fa-730308656cd2', '0a33f1db-795c-430d-ad72-c5ca56a085f0');
INSERT INTO `t_department_doctor` VALUES (9903, 'edf99637-a046-48d5-85fa-730308656cd2', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9654, 'edf99637-a046-48d5-85fa-730308656cd2', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10583, 'edf99637-a046-48d5-85fa-730308656cd2', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10150, 'edf99637-a046-48d5-85fa-730308656cd2', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9719, 'edf99637-a046-48d5-85fa-730308656cd2', '57ab5551-fe9b-4436-b235-84c7a5033d42');
INSERT INTO `t_department_doctor` VALUES (10436, 'edf99637-a046-48d5-85fa-730308656cd2', '6708472e-8d85-4463-823d-a608e3fdb09c');
INSERT INTO `t_department_doctor` VALUES (9522, 'edf99637-a046-48d5-85fa-730308656cd2', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9664, 'edf99637-a046-48d5-85fa-730308656cd2', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10038, 'edf99637-a046-48d5-85fa-730308656cd2', 'aae297ba-6182-4f72-b6b6-1d704fa06194');
INSERT INTO `t_department_doctor` VALUES (10422, 'edf99637-a046-48d5-85fa-730308656cd2', 'ba9a509e-cf1c-410d-bc8c-fb6586a2d224');
INSERT INTO `t_department_doctor` VALUES (9742, 'edf99637-a046-48d5-85fa-730308656cd2', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9877, 'edf99637-a046-48d5-85fa-730308656cd2', 'd0c3f020-b71c-4608-a6ff-7449fc4142ca');
INSERT INTO `t_department_doctor` VALUES (9965, 'edf99637-a046-48d5-85fa-730308656cd2', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9533, 'edf99637-a046-48d5-85fa-730308656cd2', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9926, 'edf99637-a046-48d5-85fa-730308656cd2', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9852, 'edf99637-a046-48d5-85fa-730308656cd2', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9514, 'edf99637-a046-48d5-85fa-730308656cd2', 'faa7dce4-4adc-421e-a097-043d7eac3332');
INSERT INTO `t_department_doctor` VALUES (10305, 'f24cb7bb-2e35-4853-bad0-217056f09821', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9732, 'f24cb7bb-2e35-4853-bad0-217056f09821', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9845, 'f24cb7bb-2e35-4853-bad0-217056f09821', '55b6f2ae-02b7-4750-b45d-42958a89c4fc');
INSERT INTO `t_department_doctor` VALUES (10182, 'f24cb7bb-2e35-4853-bad0-217056f09821', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10399, 'f24cb7bb-2e35-4853-bad0-217056f09821', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9609, 'f24cb7bb-2e35-4853-bad0-217056f09821', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10560, 'f24cb7bb-2e35-4853-bad0-217056f09821', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10158, 'f24cb7bb-2e35-4853-bad0-217056f09821', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (10134, 'f87c609a-a470-4086-9b8b-58b26c654b92', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9776, 'f87c609a-a470-4086-9b8b-58b26c654b92', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9703, 'f87c609a-a470-4086-9b8b-58b26c654b92', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (10252, 'f87c609a-a470-4086-9b8b-58b26c654b92', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10330, 'f87c609a-a470-4086-9b8b-58b26c654b92', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10002, 'f87c609a-a470-4086-9b8b-58b26c654b92', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10401, 'f87c609a-a470-4086-9b8b-58b26c654b92', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10294, 'f87c609a-a470-4086-9b8b-58b26c654b92', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71');
INSERT INTO `t_department_doctor` VALUES (10202, 'f87c609a-a470-4086-9b8b-58b26c654b92', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7');
INSERT INTO `t_department_doctor` VALUES (9636, 'f87c609a-a470-4086-9b8b-58b26c654b92', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10187, 'f87c609a-a470-4086-9b8b-58b26c654b92', 'c36526d1-bce1-4213-8b37-36b869b90c39');
INSERT INTO `t_department_doctor` VALUES (9560, 'f87c609a-a470-4086-9b8b-58b26c654b92', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9586, 'f87c609a-a470-4086-9b8b-58b26c654b92', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10308, 'f87c609a-a470-4086-9b8b-58b26c654b92', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9844, 'f87c609a-a470-4086-9b8b-58b26c654b92', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9550, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9518, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (10506, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (10333, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (9704, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (9720, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (10572, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'a305a251-746b-47b9-bc3f-9b9370481f0b');
INSERT INTO `t_department_doctor` VALUES (10023, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (10261, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (9657, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (10293, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9600, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');
INSERT INTO `t_department_doctor` VALUES (9853, 'feef91e3-e8f8-4620-9239-d64aab22514c', '2c98f787-805d-433a-ac78-948269e5f045');
INSERT INTO `t_department_doctor` VALUES (9535, 'feef91e3-e8f8-4620-9239-d64aab22514c', '2d771f0f-3bc2-4312-898c-db3e368b0e90');
INSERT INTO `t_department_doctor` VALUES (9766, 'feef91e3-e8f8-4620-9239-d64aab22514c', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee');
INSERT INTO `t_department_doctor` VALUES (9496, 'feef91e3-e8f8-4620-9239-d64aab22514c', '3f5be73f-45f1-4b9f-892f-36fcc5777580');
INSERT INTO `t_department_doctor` VALUES (9745, 'feef91e3-e8f8-4620-9239-d64aab22514c', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360');
INSERT INTO `t_department_doctor` VALUES (9622, 'feef91e3-e8f8-4620-9239-d64aab22514c', '524a2762-a685-4faf-bea7-3b78c397e68a');
INSERT INTO `t_department_doctor` VALUES (10058, 'feef91e3-e8f8-4620-9239-d64aab22514c', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f');
INSERT INTO `t_department_doctor` VALUES (10299, 'feef91e3-e8f8-4620-9239-d64aab22514c', '70d2f7af-f6e1-439c-949c-e41995589256');
INSERT INTO `t_department_doctor` VALUES (9782, 'feef91e3-e8f8-4620-9239-d64aab22514c', 'beda0c5f-82f7-4179-be9b-d6248f14dd66');
INSERT INTO `t_department_doctor` VALUES (9966, 'feef91e3-e8f8-4620-9239-d64aab22514c', 'd2034bf0-b19a-488d-908a-404f3db2a1fc');
INSERT INTO `t_department_doctor` VALUES (10024, 'feef91e3-e8f8-4620-9239-d64aab22514c', 'e7c57aff-d805-416c-b91b-9f9bc308bc72');
INSERT INTO `t_department_doctor` VALUES (9895, 'feef91e3-e8f8-4620-9239-d64aab22514c', 'f087387c-abef-4ef1-9a95-8521c60e77cf');
INSERT INTO `t_department_doctor` VALUES (9977, 'feef91e3-e8f8-4620-9239-d64aab22514c', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce');

-- ----------------------------
-- Table structure for t_doctor
-- ----------------------------
DROP TABLE IF EXISTS `t_doctor`;
CREATE TABLE `t_doctor`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `his_dept_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `his_doctor_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `doctor_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '医生编号',
  `doctor_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '医生姓名',
  `sex` int NOT NULL DEFAULT 0 COMMENT '性别 1:女 0:男',
  `birthday` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `professional_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '职称',
  `work_date` date NULL DEFAULT NULL COMMENT '从业时间',
  `speciality` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '特长',
  `image_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '照片',
  `school` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '毕业学校',
  `introduction` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '医生介绍',
  `status` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '0: 可用 1：禁用',
  `special` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '是否专家: 0: 否 1:是',
  `select_display` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '选择医生是否显示：0否 1是',
  `iseq` int UNSIGNED NULL DEFAULT NULL COMMENT '排序号 越大越前',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `his_doctor_id`(`his_doctor_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1199 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医生表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_doctor
-- ----------------------------
INSERT INTO `t_doctor` VALUES (1035, '85e84724-baea-40ab-8ea1-a15a228cd079', '0145b927-908d-45d3-8dca-48cbf0125447', '000310', '马静悦', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1036, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '01a21b01-8ee9-47a3-a3fb-98a4ac6cab9e', '000149', '耿天天', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1037, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '0232dd44-acf8-4e15-b2f7-d5b6e20552ff', '000062', '田美丽', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:37:53');
INSERT INTO `t_doctor` VALUES (1038, '7fbac706-297f-4051-9fed-ee1b030c1a84', '057b0ec0-59bf-4551-a709-3f67919f119a', '000045', '张宁', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1039, '7fbac706-297f-4051-9fed-ee1b030c1a84', '06e068f1-2265-468f-85ac-96e46473dcb3', '000301', '杨娟红', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1040, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '07475e9b-2d33-4e3b-b524-09cfbd79c61d', '000060', '周艳丽', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1041, 'edf99637-a046-48d5-85fa-730308656cd2', '0a33f1db-795c-430d-ad72-c5ca56a085f0', '000133', '杨青青', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1042, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '137ad991-4bbf-4336-ab36-feed5bafc967', '000104', '刘文西', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1043, '72283e05-f6e0-4e75-86b4-cb08952d200f', '1568ed20-b238-44d3-85f7-9d2bdd9656f9', '000182', '纪再生', 0, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1044, '85e84724-baea-40ab-8ea1-a15a228cd079', '177b2c35-74ae-481d-b6d4-ccf1a0ad647e', '000066', '董树梅', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1045, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '18424f60-6fa6-42a9-8b57-c6a97a64324a', '000260', '张瑞杰', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1046, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '1905d230-4b7e-4046-8ed3-f6d4680edef5', '000198', '李志华', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1047, '4165fa19-2ff9-43bc-a764-7d573ec70006', '192243b0-3dc5-439e-91f6-bd3344ec1e1e', '000200', '杨秋红', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1048, '72283e05-f6e0-4e75-86b4-cb08952d200f', '22b0d9f0-6192-44c1-94d5-8beff96442dc', '000211', '冯静', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1049, '699a08e5-b603-4af2-b39c-25aeedab9d78', '22ec1755-1f27-4ad8-affc-1ae6d7ab8a5a', '000164', '许红利', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:17');
INSERT INTO `t_doctor` VALUES (1050, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '25f44f07-bb13-472b-83be-41912825cb89', '000154', '赵胜楠', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1051, 'de135bf6-0ea1-4f37-89cc-4a79c7a08c77', '2607970b-f02e-4c43-aa0c-d47c9f3cf68f', '000666', '胡家琪', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1052, '7459780b-4bf8-4012-9117-194183bd9068', '2932fd45-1260-47af-afcc-9d8145624ddb', '000057', '张丽丽', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1053, '7459780b-4bf8-4012-9117-194183bd9068', '29d41303-af3a-4f01-b8d3-c80e7a5e81f8', '000189', '司冰洁', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1054, '031ba775-f155-4a96-a05c-6ec45116235d', '2b07be60-9bf6-43de-a233-3b23ed307386', '000127', '张慧敏', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1055, '85e84724-baea-40ab-8ea1-a15a228cd079', '2b6e527c-8d9b-42dd-bbf5-5bcedf898f5b', '000311', '王鑫', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1056, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '2c10f48c-66d8-46d8-ab0b-e51328a88309', '000140', '张齐', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1057, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2c55faa1-87a9-41af-9846-d7764c1c5524', '000023', '杨芳', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:46');
INSERT INTO `t_doctor` VALUES (1058, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '2c7b0176-4401-4e0d-81c1-4614df87267f', '000022', '孙志会', 0, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1059, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '2c98f787-805d-433a-ac78-948269e5f045', '000052', '朱晓丹', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1060, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2ce0dd55-7ae0-4968-900e-badcc2ac2cb2', '000118', '张治华', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:23');
INSERT INTO `t_doctor` VALUES (1061, '7fbac706-297f-4051-9fed-ee1b030c1a84', '2e2336e6-19ba-43d9-a979-dbee69d8b59f', '000183', '王利斯', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1062, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee', '8082', '张晓鹏', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1063, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', '33121fa6-1cb3-439b-8b20-760140d9428f', '000199', '贾若霞', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1064, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '3639979a-2435-4be6-a477-4e825118fc17', '000125', '魏培元', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:31');
INSERT INTO `t_doctor` VALUES (1065, '7fbac706-297f-4051-9fed-ee1b030c1a84', '368631a0-b533-4d1d-b60e-daef0222a399', '000049', '杨娟红', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1066, '7459780b-4bf8-4012-9117-194183bd9068', '37382d6d-094f-4c72-beb8-12f915cd0a89', '000223', '高柯', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1067, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '37cba698-9442-4cd4-95e6-d234d613e825', '000042', '杨林医杰', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1068, '78c0ef58-f108-4456-87a0-f954872e3710', '397eadff-7e82-4c0c-a76e-36c79e225bf6', '000233', '王娟', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1069, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '3a02291f-ebb3-4792-82a0-d5d36fa50823', '000144', '王冉冉', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1070, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '3abbde52-a7c5-4d10-b1ad-48a501da38e9', '000077', '范淑芬', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:09:58');
INSERT INTO `t_doctor` VALUES (1071, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '3c4faebf-08bc-40be-a453-1f7ca6349621', '000135', '何元元', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:37');
INSERT INTO `t_doctor` VALUES (1072, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '3d9134c4-bce0-4e3b-8612-8ef94b11dfce', '000213', '张营营', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1073, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '3e0bca78-f8bd-496b-81ea-d63441f6867e', '000095', '吴惠娟', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1074, '89c93959-1473-46a2-ae74-135dc968d24c', '3f5be73f-45f1-4b9f-892f-36fcc5777580', '000092', '曹蓓蓓', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1075, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '403ad280-5765-4208-9483-2260dde34b68', '000160', '黄迪', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1076, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '4acb1fc5-05fe-4d2c-ad7c-e52aca9267c9', '000059', '朱凤', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:27');
INSERT INTO `t_doctor` VALUES (1077, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360', '777777', '朱峰', 0, NULL, '士级', NULL, '', '', '', '', 1, 0, 0, 0, NULL, '2026-03-19 10:54:28', NULL, '2026-05-29 15:43:56');
INSERT INTO `t_doctor` VALUES (1078, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '4c9dd56a-7f24-4241-bb60-60b98be1efa0', '000100', '杨梦迪', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1079, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '4cb45a22-46b0-4a2f-98c3-078c503e2b9b', '000146', '李纪段', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1080, '6478a094-4922-45c2-ab6f-8385debb6b56', '4d5136d1-b64b-44b4-800f-4547f92cb428', '000300', '赵晨晨', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1081, '7459780b-4bf8-4012-9117-194183bd9068', '4dbb68e7-44c3-4a22-8fe1-b5493185e538', '000191', '李娅', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1082, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '4ecc1874-3c76-4fe3-a997-8096d18a5510', '000000', '田婷', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1083, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '4f1da2a7-158b-4346-8dae-bc4bfe736bca', '000171', '潘卫杰', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-02 11:49:56');
INSERT INTO `t_doctor` VALUES (1084, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '50c7528b-feb4-43f9-b6b5-d4df65e9954c', '000089', '苏霞', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1085, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '524a2762-a685-4faf-bea7-3b78c397e68a', '555555', '左世锦', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:19:31');
INSERT INTO `t_doctor` VALUES (1086, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '529ebd20-c019-49cb-b26f-a4bcf31a23a9', '000109', '陈宁岩', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1087, 'f24cb7bb-2e35-4853-bad0-217056f09821', '55b6f2ae-02b7-4750-b45d-42958a89c4fc', '000202', '杨荣涛', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1088, '78c0ef58-f108-4456-87a0-f954872e3710', '568578ef-0ced-4596-96f9-472a19775c09', '000000005', '杨长红', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1089, 'edf99637-a046-48d5-85fa-730308656cd2', '57ab5551-fe9b-4436-b235-84c7a5033d42', '000111', '王春红', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1090, '7459780b-4bf8-4012-9117-194183bd9068', '5a25613d-b31f-4563-ad3e-10de0fe4b83e', '000054', '冯小纯', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1091, '78c0ef58-f108-4456-87a0-f954872e3710', '5c141a44-a657-40bd-a012-fad774ba80be', '000151', '周桂霞', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1092, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '5c2d08e7-8f6c-418b-a987-17aec3e998a8', '000271', '吴慧', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1093, '6f083129-1811-4e90-9c2b-886e1769f410', '5c3e0e6e-c1de-450f-93e7-f447162e822c', '000043', '樊佳囡', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1094, '699a08e5-b603-4af2-b39c-25aeedab9d78', '61f8868e-5387-443e-8122-decb97ed3dfa', '000009', '石动菊', 1, NULL, '副高', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1095, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '6991ad54-a209-4eb3-895d-e2c51e1b8164', '000197', '王小文', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1096, '6f083129-1811-4e90-9c2b-886e1769f410', '69eec2e0-c51f-4a57-a19e-d7f090eb7e6d', '000219', '闫会霞', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1097, '031ba775-f155-4a96-a05c-6ec45116235d', '6be9bb25-18b0-4c25-a3bc-c53ee8f65958', '000067', '袁宁焕', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1098, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '6eae45bf-bf30-4881-b020-a9f9c4c7afd9', '000101', '徐娟', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1099, '72283e05-f6e0-4e75-86b4-cb08952d200f', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f', '000212', '姚飞宇', 0, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 17:50:49');
INSERT INTO `t_doctor` VALUES (1100, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f', '8080', '刘彤', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1101, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '70d2f7af-f6e1-439c-949c-e41995589256', '8086', '陈好义', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1102, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '72d6b8e4-fde1-4636-af11-ff0b81303d40', '000070', '毛兴丽', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1103, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '776ce9a3-8441-4426-9994-5327917b734a', '000010', '鲁智慧', 0, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1104, '699a08e5-b603-4af2-b39c-25aeedab9d78', '77db5a49-b76d-4684-b47a-6aeb889ce8e7', '000081', '马重霞', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:03');
INSERT INTO `t_doctor` VALUES (1105, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '7960ccec-d625-4c9f-8e03-cc595dc86a1e', '000246', '周飞龙', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1106, '85e84724-baea-40ab-8ea1-a15a228cd079', '7ad97728-83ef-44ca-b9a7-d2f9b0556e50', '000312', '张紫慧', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1107, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '7d7f3d14-b8b6-4867-b1e8-70fe75fe26b1', '000086', '朱瑞', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1108, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '7f820a97-b13a-45e4-a26f-ca2f03f09bc5', '000116', '付丽曼', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:10:04');
INSERT INTO `t_doctor` VALUES (1109, '7459780b-4bf8-4012-9117-194183bd9068', '86c1134f-cfe6-459f-96c4-631ab74f90ba', '000186', '桑星辰', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1110, '6f083129-1811-4e90-9c2b-886e1769f410', '87c0d0c7-42a6-4851-9a77-d44ee12ffce1', '000153', '唐玉倩', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1111, '7459780b-4bf8-4012-9117-194183bd9068', '88596011-20e2-4654-8441-19b92bd9199c', '000055', '和翠', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1112, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '8891545d-761c-47d7-94f7-129a65eb56d6', '00999', '王守杰', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1113, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '893eae34-69b7-4efc-97a9-218f55817fc0', '000181', '于文月', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1114, '89c93959-1473-46a2-ae74-135dc968d24c', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71', '000170', '魏春瑾', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1115, '699a08e5-b603-4af2-b39c-25aeedab9d78', '8defa4ee-7962-4dd8-b3f2-00e7c487cb2e', '000018', '陈鑫', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1116, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '8e4d170b-eaa3-4930-926e-6383051f21b9', '000161', '陶晨晖', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1117, '699a08e5-b603-4af2-b39c-25aeedab9d78', '8e7527fe-9aa3-4260-b727-7a8414cbe432', '000134', '仝美玲', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1118, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '94119450-73e0-44ea-983e-54be9641f0eb', '8088', '自助机', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1119, '85e84724-baea-40ab-8ea1-a15a228cd079', '980d2e5f-0be5-4e8d-8d2f-82ec7cb13fd4', '000313', '王文芳', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1120, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '98192cf1-8ab5-4dc7-836f-1fab80666dc6', '000090', '李越', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1121, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '990e63a9-8c26-4168-be58-73552ee21776', '000143', '吕明雪', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1122, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6', '000126', '瞿艳芳', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1123, '89c93959-1473-46a2-ae74-135dc968d24c', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7', '000053', '马玉华', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1124, '78c0ef58-f108-4456-87a0-f954872e3710', '9c8b0894-7710-4341-83a3-dc1b09bd3df7', '000314', '李媛媛', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1125, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '9d8560d4-caca-4aaf-b272-5793ae6d96cb', '000196', '闫会霞', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1126, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '9f6658a1-9204-4d0c-94a7-6d95318e00d5', '000005', '李淑敏', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:12:03');
INSERT INTO `t_doctor` VALUES (1127, '699a08e5-b603-4af2-b39c-25aeedab9d78', '9fde3c38-5afc-4b93-8b9b-6e814d3e05b2', '000156', '李影影', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1128, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'a074efc9-ffa2-48a5-a88e-2de140a5fa5a', '000093', '王芳芳', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1129, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'a151d7ad-fade-4ffe-a8d0-b33847186ed6', '000192', '翟晨阳', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1130, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'a2c98402-b3c8-4a95-8559-843b62fa352e', '000112', '李俊杰', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1131, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'a305a251-746b-47b9-bc3f-9b9370481f0b', '000290', '王京', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1132, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'a61b59b3-f1d3-44d0-910a-7b62ed485345', '000131', '杨红英', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1133, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'a760946d-0f16-4a53-8968-549e64934db4', '000302', '翟玉华', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1134, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'a7d843d0-e9e4-44a0-90e0-467bb6d855f0', '000122', '刘俊凤', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:10:39');
INSERT INTO `t_doctor` VALUES (1135, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'a82d1763-e97f-45ea-bb68-81b1c164bd10', '000159', '李瑞芳', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1136, 'edf99637-a046-48d5-85fa-730308656cd2', 'aae297ba-6182-4f72-b6b6-1d704fa06194', '000000008', '公众号', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1137, '031ba775-f155-4a96-a05c-6ec45116235d', 'ab398541-4c37-47e0-898c-c6e26a74c393', '000194', '王红瑞', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1138, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'ac910219-7fe0-4007-a1ae-10ec0805f83a', '000091', '高艳杰', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1139, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'af991b09-ec1d-421a-b982-2f2da2492700', '000142', '左冰婷', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1140, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', 'b48a5ba6-12bd-43d6-a880-5f81dce3543b', '000203', '刘娜', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1141, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'b5ba68ff-0f37-4401-898d-6668b5dfe9d5', '000184', '徐冰洁', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1142, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'b8fe86f8-27c4-465b-8996-0315e44f5758', '000216', '李瑛', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1143, '031ba775-f155-4a96-a05c-6ec45116235d', 'b9655161-ea6a-42d7-987b-1a8139cfe5b0', '000137', '李明瑞', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1144, '7f3f10df-d075-442e-807d-a2e82e46e315', 'ba98aaa7-19ff-4eda-b39c-7441cf2d604b', '000201', '陈俊研', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1145, 'edf99637-a046-48d5-85fa-730308656cd2', 'ba9a509e-cf1c-410d-bc8c-fb6586a2d224', '000173', '韩艺璇', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1146, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'bb9ed88c-a362-4952-99f6-0b15eb7bd6f7', '000084', '孟鲲', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1147, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'bc032289-e5b8-4460-9071-02ebeaec4ab1', '000217', '袁文婷', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:08:38');
INSERT INTO `t_doctor` VALUES (1148, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'be5d5d0c-8264-4d66-b9a4-348a3227ba1a', '000069', '丁瑞丽', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:08:04');
INSERT INTO `t_doctor` VALUES (1149, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'bec825a0-a590-4fa0-86ae-cdc598276b95', '000139', '郭珊珊', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1150, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'beda0c5f-82f7-4179-be9b-d6248f14dd66', '000008', '丁占利', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1151, '89c93959-1473-46a2-ae74-135dc968d24c', 'c36526d1-bce1-4213-8b37-36b869b90c39', '000050', '刘倩倩', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1152, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'c431de4d-594d-4f66-a003-3f77a9d5d54b', '000108', '梁娜', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1153, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'c5172f6a-3081-4f39-aab4-4b088d9fbe94', '000096', '常改霞', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 15:07:51');
INSERT INTO `t_doctor` VALUES (1154, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'c863c944-ace9-4794-bcc4-cf963d96f818', '000047', '杨萌萌', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1155, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'c8f94da2-33e9-4ee0-bb8c-2f993fa172b1', '000046', '赵钥', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1156, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'c932cd7a-bce2-4ccd-9f5a-fe8536f8a2d2', '000061', '赵敬红', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:20:38');
INSERT INTO `t_doctor` VALUES (1157, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'ca26f045-4bbe-4028-a720-e37d97bd22ee', '000129', '马慧琴', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1158, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'cac856f4-0a96-432a-a76a-c8c2e399e2ef', '000152', '陈雪美', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:56');
INSERT INTO `t_doctor` VALUES (1159, 'e9e81599-2f82-421f-b702-96bd9a215493', 'cafa6800-6765-49c5-8e14-3861f1c10b7c', '666666', '李瑞', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1160, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'cb381d85-e322-4a1e-b726-de8053dc71ac', '000099', '耿利华', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1161, '7459780b-4bf8-4012-9117-194183bd9068', 'cfea7783-251f-48cf-8526-3949e6ec6d9f', '000185', '魏盼盼', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1162, 'edf99637-a046-48d5-85fa-730308656cd2', 'd0c3f020-b71c-4608-a6ff-7449fc4142ca', '000163', '郭佳', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1163, '7459780b-4bf8-4012-9117-194183bd9068', 'd2034bf0-b19a-488d-908a-404f3db2a1fc', '000187', '朱迎迎', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:27:19');
INSERT INTO `t_doctor` VALUES (1164, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'd30ae064-27d2-4a72-a667-484fd241f41b', '000064', '耿艳阳', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1165, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'd49cbdd4-8dd8-4ab8-8c41-6fb056051baa', '000071', '杜珊珊', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1166, 'e9e81599-2f82-421f-b702-96bd9a215493', 'd7c898ab-8447-4243-8980-b581424f3581', '999999', '娄云龙', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1167, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'd9c0c528-2c52-446f-9d72-5c7b1e9bc001', '000073', '杨振叶', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1168, '031ba775-f155-4a96-a05c-6ec45116235d', 'daa20b44-2bf4-492b-92ac-bbebf449f26f', '000195', '张盈雪', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1169, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'dc520436-2050-40b4-a0a4-ae75391b4cbc', '000215', '高新月', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1170, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'dc7d4808-b3fe-4d93-be68-a40bea3e316f', '000218', '王晓静', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1171, '7459780b-4bf8-4012-9117-194183bd9068', 'dd2515ca-4a76-4c5c-af81-2de75964ed53', '000188', '毛娜娜', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1172, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'e45fd9e4-896c-4889-9635-9b75cedc4f99', '000270', '李亚茹', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1173, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'e4bd0c5c-16f0-42d0-83e0-0c2749aee5bc', '000193', '秦雅文', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1174, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'e723acd9-4e28-4463-b8f0-8ad05490e2b7', '000007', '张淑云', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:10:31');
INSERT INTO `t_doctor` VALUES (1175, 'afa84b90-16de-43ac-8cca-bc535e519d86', 'e7c57aff-d805-416c-b91b-9f9bc308bc72', '333333', '张坤', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1176, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'ea56ba4e-1a82-42c8-a51f-7303859eb59d', '000068', '王利苹', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1177, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'ebb74179-bc4f-434a-9a07-ea0459e05764', '000', '自助机', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1178, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'f087387c-abef-4ef1-9a95-8521c60e77cf', '8081', '杨枫', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1179, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'f2131c9d-9335-46c0-8b40-4fc4e9b691a1', '000097', '叶岩岩', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1180, '031ba775-f155-4a96-a05c-6ec45116235d', 'f4671733-6106-48cd-9156-c0ba95376c97', '000128', '李玲玲', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1181, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'f47f003e-c51f-40b4-ab88-51b951d5e20c', '000168', '吴文洁', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1182, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'f4db4910-a0a5-4404-9e6c-9c88b3f9a4d0', '000078', '马春雨', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:10:26');
INSERT INTO `t_doctor` VALUES (1183, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'f527ba6e-187d-4bef-ae94-2c680f2a92cc', '000166', '高明镜', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1184, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce', '000155', '高朝阳', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1185, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'f6f5dd9e-ee2f-41e4-bd2a-eaaa3237b850', '000130', '常爱娜', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:28:58');
INSERT INTO `t_doctor` VALUES (1186, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'f858070d-5bea-4f59-81a8-605cb733985e', '000999', '杨建江', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1187, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'fa5318ef-8e64-409d-a619-c87264d0d82e', '000076', '高慧霞', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1188, 'edf99637-a046-48d5-85fa-730308656cd2', 'faa7dce4-4adc-421e-a097-043d7eac3332', '000176', '朱一锦', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1189, '031ba775-f155-4a96-a05c-6ec45116235d', 'fae6459a-1a73-4d19-9a7d-545d37928aa0', '000136', '张婷婷', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1190, '7459780b-4bf8-4012-9117-194183bd9068', 'fd8ac175-7d86-46ee-b28c-d1ca2d5d728c', '000190', '马雪宁', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1191, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'fe96ec9b-f5e8-41da-9fad-9950fe2b55a3', '000037', '郇翠翠', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1192, 'edf99637-a046-48d5-85fa-730308656cd2', '061d303b-9983-4091-8104-923617f257f1', '000309', '黄莜青', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1193, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '0c7608e6-6acb-4b8b-96c4-f98d39f99603', '000305', '郭笑盈', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, '2026-06-12 10:28:50');
INSERT INTO `t_doctor` VALUES (1194, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '5b90330d-dd7e-40fc-8dc2-756755dcf892', '000121', '石晶', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1195, '85e84724-baea-40ab-8ea1-a15a228cd079', '90eb7e20-365d-497a-a718-a7991248be9d', '000306', '王芳', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1196, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '9845bca8-940f-4ffb-a81d-57e75dfd8d79', '000315', '董彩芳', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, '2026-06-03 16:47:40');
INSERT INTO `t_doctor` VALUES (1197, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'b03b6f80-44e0-49cd-b904-72499f526030', '000303', '杨园园', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1198, 'edf99637-a046-48d5-85fa-730308656cd2', '6708472e-8d85-4463-823d-a608e3fdb09c', '000362', '田若羽', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-06-12 15:08:04', NULL, NULL);

-- ----------------------------
-- Table structure for t_follow
-- ----------------------------
DROP TABLE IF EXISTS `t_follow`;
CREATE TABLE `t_follow`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL COMMENT '用户ID',
  `dept_id` int UNSIGNED NOT NULL COMMENT '科室ID',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `doctor_id` int UNSIGNED NOT NULL COMMENT '医生ID',
  `doctor_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `follow_time` datetime NOT NULL COMMENT '关注时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户关注的医生' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_follow
-- ----------------------------

-- ----------------------------
-- Table structure for t_health_appt
-- ----------------------------
DROP TABLE IF EXISTS `t_health_appt`;
CREATE TABLE `t_health_appt`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '健康体检预约' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_health_appt
-- ----------------------------

-- ----------------------------
-- Table structure for t_hospital
-- ----------------------------
DROP TABLE IF EXISTS `t_hospital`;
CREATE TABLE `t_hospital`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '医院名称',
  `short_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '医院短名称',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '医院编码',
  `level` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '医院等级: 1: 一级 2:二级 3:三级',
  `logo` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '医院logo',
  `images` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '医院图片介绍',
  `province` int UNSIGNED NULL DEFAULT NULL COMMENT '医院所在省',
  `city` int UNSIGNED NULL DEFAULT NULL,
  `region` int UNSIGNED NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '详细地址',
  `longitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '经度',
  `latitude` decimal(10, 7) NULL DEFAULT NULL COMMENT '纬度',
  `telephone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `introduction` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '医院简介',
  `parent_id` int UNSIGNED NOT NULL DEFAULT 0 COMMENT '父级ID',
  `status` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '状态(0-有效；1-无效；)',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医院表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_hospital
-- ----------------------------
INSERT INTO `t_hospital` VALUES (2, '互联网医院', '互联网医院', 'rcxxk', 2, '/image/pics/d99c0df9-6efe-4e0a-998b-804f18cbc48b.png', '', NULL, NULL, NULL, '河南省开封市祥符区', 114.4588420, 34.7464410, '26661132', '没有介绍', 0, 0, 'admin', '2021-06-21 17:21:57', NULL, '2026-03-19 11:07:40');

-- ----------------------------
-- Table structure for t_hospital_notice
-- ----------------------------
DROP TABLE IF EXISTS `t_hospital_notice`;
CREATE TABLE `t_hospital_notice`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告内容',
  `publish_status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '发布状态: 0:未发布 1:已发布',
  `publish_time` datetime NOT NULL COMMENT '发布时间',
  `expire_time` datetime NOT NULL COMMENT '截止/到期时间',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态: 0:有效 1:无效',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医院公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_hospital_notice
-- ----------------------------

-- ----------------------------
-- Table structure for t_information
-- ----------------------------
DROP TABLE IF EXISTS `t_information`;
CREATE TABLE `t_information`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '咨询标题',
  `type` tinyint UNSIGNED NOT NULL COMMENT '1-最新文章；2-医院新闻；3-医疗保险；4-健康科普；5-就医指南',
  `image_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '封面图片',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态： 0：有效 1：禁用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医院资讯信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_information
-- ----------------------------

-- ----------------------------
-- Table structure for t_inpatient_info
-- ----------------------------
DROP TABLE IF EXISTS `t_inpatient_info`;
CREATE TABLE `t_inpatient_info`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `patient_id` int UNSIGNED NOT NULL COMMENT '就诊人ID',
  `zy_register_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'his 住院id',
  `admissio_num` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ward_group` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '住院病区',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '住院科室',
  `zy_state` tinyint UNSIGNED NOT NULL,
  `in_date` datetime NULL DEFAULT NULL,
  `bed_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `balance` decimal(10, 2) UNSIGNED NULL DEFAULT NULL,
  `total_fee` decimal(10, 2) UNSIGNED NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '住院账号' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_inpatient_info
-- ----------------------------

-- ----------------------------
-- Table structure for t_inpatient_record
-- ----------------------------
DROP TABLE IF EXISTS `t_inpatient_record`;
CREATE TABLE `t_inpatient_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int NULL DEFAULT NULL,
  `patient_id` int NULL DEFAULT NULL,
  `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号',
  `zy_register_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '住院登记号',
  `admissio_num` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '住院号',
  `out_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '订单号',
  `pay_model` tinyint UNSIGNED NOT NULL COMMENT '支付方式',
  `pay_amount` decimal(10, 2) UNSIGNED NOT NULL COMMENT '预交金额',
  `pay_time` datetime NULL DEFAULT NULL,
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态: 0:未支付 1:已支付',
  `sync_status` tinyint UNSIGNED NULL DEFAULT NULL COMMENT 'HIS数据同步状态(1-待同步；2-同步成功；3-同步失败)',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_id`(`order_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '住院缴费记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_inpatient_record
-- ----------------------------

-- ----------------------------
-- Table structure for t_message
-- ----------------------------
DROP TABLE IF EXISTS `t_message`;
CREATE TABLE `t_message`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED ZEROFILL NOT NULL COMMENT '用户id',
  `type` tinyint UNSIGNED NOT NULL COMMENT '消息类型: 1:系统消息；2:交易消息；3:智能提醒',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `time` datetime NOT NULL COMMENT '消息时间',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '消息状态: 0:未读  1:已读',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3694 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '消息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_message
-- ----------------------------
INSERT INTO `t_message` VALUES (3687, 0000175895, 2, '预约挂号成功通知', '就诊人:王泽聿已成功预约挂号儿科的张淑云医生，就诊时间为2026-06-03。请患者按时就诊。', '2026-06-03 15:12:58', 0, 'system', '2026-06-03 15:12:58', '', NULL);
INSERT INTO `t_message` VALUES (3688, 0000175895, 2, '预约挂号成功通知', '就诊人:王泽聿已成功预约挂号儿科的张淑云医生，就诊时间为2026-06-03。请患者按时就诊。', '2026-06-03 15:16:44', 0, 'system', '2026-06-03 15:16:44', '', NULL);
INSERT INTO `t_message` VALUES (3689, 0000175895, 2, '预约挂号成功通知', '就诊人:王泽聿已成功预约挂号儿科的赵敬红医生，就诊时间为2026-06-03。请患者按时就诊。', '2026-06-03 15:21:16', 0, 'system', '2026-06-03 15:21:16', '', NULL);
INSERT INTO `t_message` VALUES (3690, 0000175895, 2, '预约挂号成功通知', '就诊人:王泽聿已成功预约挂号儿科的赵敬红医生，就诊时间为2026-06-04。请患者按时就诊。', '2026-06-03 15:25:29', 0, 'system', '2026-06-03 15:25:29', '', NULL);
INSERT INTO `t_message` VALUES (3691, 0000175895, 2, '预约挂号成功通知', '就诊人:王泽聿已成功预约挂号产后康复科的常爱娜医生，就诊时间为2026-06-04。请患者按时就诊。', '2026-06-03 15:30:00', 0, 'system', '2026-06-03 15:30:00', '', NULL);
INSERT INTO `t_message` VALUES (3692, 0000175895, 2, '预约挂号成功通知', '就诊人:微信测试已成功预约挂号产后康复科的常爱娜医生，就诊时间为2026-06-04。请患者按时就诊。', '2026-06-03 15:34:02', 0, 'system', '2026-06-03 15:34:02', '', NULL);
INSERT INTO `t_message` VALUES (3693, 0000175895, 2, '预约挂号成功通知', '就诊人:微信测试已成功预约挂号儿科的赵敬红医生，就诊时间为2026-06-04。请患者按时就诊。', '2026-06-03 16:25:52', 0, 'system', '2026-06-03 16:25:52', '', NULL);

-- ----------------------------
-- Table structure for t_outpatient_record
-- ----------------------------
DROP TABLE IF EXISTS `t_outpatient_record`;
CREATE TABLE `t_outpatient_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号',
  `user_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `his_register_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'his 挂号id',
  `his_patient_mz_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HIS病人门诊号',
  `out_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `doctor_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `fee_fill_date` datetime NULL DEFAULT NULL,
  `fee_bill_ids` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '费用单据id 多个逗号分隔',
  `fee_bill_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `pay_model` tinyint UNSIGNED NULL DEFAULT NULL,
  `pay_amount` decimal(10, 2) NULL DEFAULT NULL,
  `pay_time` datetime NULL DEFAULT NULL,
  `status` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '状态: 0:未支付 1:已支付',
  `sync_status` tinyint UNSIGNED NULL DEFAULT NULL COMMENT 'HIS数据同步状态(1-待同步；2-同步成功；3-同步失败)',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `fdi_idx`(`fee_bill_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 544 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '门诊缴费记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_outpatient_record
-- ----------------------------

-- ----------------------------
-- Table structure for t_patient
-- ----------------------------
DROP TABLE IF EXISTS `t_patient`;
CREATE TABLE `t_patient`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `user_id` int UNSIGNED NOT NULL COMMENT '用户Id',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '姓名',
  `card_type` tinyint UNSIGNED NOT NULL COMMENT '证件类型：1:身份证  2：港澳居民身份证 3：护照 4：军官证 5：台湾通行证 6：港澳通行证 7：出生医学证明',
  `card_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '证件号码',
  `mobile` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '手机号码',
  `marital_status` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '婚姻状况： 0未知 1：未婚 2：已婚',
  `relationship` tinyint NOT NULL DEFAULT 1 COMMENT '就诊人关系：1本人，2：子女，3：父母，4：其他',
  `sex` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '性别: 0-男；1-女',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '电子邮件',
  `address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '地址',
  `is_default` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否默认：0：否 1： 是',
  `is_delete` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '是否删除： 0： 否 1：是',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 263675 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '就诊人表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_patient
-- ----------------------------
INSERT INTO `t_patient` VALUES (263623, NULL, 175838, '牛盼利', 1, '410224198909293626', '15137802980', 1, 4, 1, '', '', 1, 0, '华ᩚღ威ᩚ', '2026-03-21 09:59:37', '华ᩚღ威ᩚ', '2026-03-21 09:59:37');
INSERT INTO `t_patient` VALUES (263624, NULL, 175839, '李冬萍', 1, '410224198608223945', '17630132423', 1, 4, 1, '', '', 1, 0, 'z.', '2026-03-23 10:17:10', 'z.', '2026-03-23 10:17:10');
INSERT INTO `t_patient` VALUES (263625, NULL, 175840, '朱家裕', 1, '410224201902250113', '15937889122', 0, 2, 0, '', '', 1, 0, '玟玟', '2026-03-23 10:20:15', '玟玟', '2026-03-23 10:20:15');
INSERT INTO `t_patient` VALUES (263626, NULL, 175840, '朱永富', 1, '410224199002233617', '15937870777', 1, 4, 0, '', '', 0, 0, '玟玟', '2026-03-23 10:21:38', '玟玟', '2026-03-23 10:21:38');
INSERT INTO `t_patient` VALUES (263627, NULL, 175839, '李玉香', 1, '410224196210201026', '17630132423', 1, 4, 1, '', '', 0, 0, 'z.', '2026-03-23 10:32:40', 'z.', '2026-03-23 10:32:40');
INSERT INTO `t_patient` VALUES (263628, NULL, 175841, '胡利华', 1, '410224197910201646', '15736865235', 1, 2, 1, '3159539674@qq.com', '河南省开封市祥符区', 1, 0, 'Aa luo', '2026-03-24 19:26:55', 'Aa luo', '2026-03-24 19:26:55');
INSERT INTO `t_patient` VALUES (263629, NULL, 175842, '欧曼璐', 1, '41022420040718322X', '13460658825', 0, 4, 1, '', '', 1, 0, '⁰ᯅ⁰', '2026-03-25 08:33:26', '⁰ᯅ⁰', '2026-03-25 08:33:26');
INSERT INTO `t_patient` VALUES (263630, NULL, 175843, '许璐瑶', 1, '410224200211250306', '19888971707', 0, 4, 1, '', '', 1, 0, '小王同志', '2026-03-28 21:02:00', '小王同志', '2026-03-28 21:02:00');
INSERT INTO `t_patient` VALUES (263631, NULL, 175845, '胡欣怡', 1, '410224200401269882', '17657659287', 0, 1, 1, '719578617@qq.com', '清水湾', 1, 0, '雪碧妈', '2026-03-28 21:54:03', '雪碧妈', '2026-03-28 21:54:03');
INSERT INTO `t_patient` VALUES (263632, NULL, 175848, '李娜', 1, '410224199608191060', '13663788780', 1, 1, 1, '', '东方国际', 1, 0, '💫 李娜娜', '2026-04-01 19:40:34', '💫 李娜娜', '2026-04-01 19:40:34');
INSERT INTO `t_patient` VALUES (263633, NULL, 175836, '朱峰', 1, '410224199304130058', '18739993900', 0, 1, 0, '', '', 1, 0, '用心。', '2026-04-07 09:12:47', '用心。', '2026-04-07 09:12:47');
INSERT INTO `t_patient` VALUES (263634, NULL, 175852, '魏攀丽', 1, '410224200106015329', '16637832644', 0, 1, 1, '', '河南省开封市祥符区大李庄乡四合庄', 1, 0, '.', '2026-04-07 13:14:21', '.', '2026-04-07 13:14:21');
INSERT INTO `t_patient` VALUES (263635, NULL, 175854, '王朴', 1, '410221199302250823', '13781128995', 1, 1, 1, '', '', 1, 0, '犯困嫌疑人', '2026-04-09 11:39:32', '犯困嫌疑人', '2026-04-09 11:39:32');
INSERT INTO `t_patient` VALUES (263636, NULL, 175855, '付新华', 1, '410224198806163285', '18837862921', 1, 1, 1, '2665948303@qq.com', '河南省开封市祥符区杜良', 1, 0, '汇光餐饮～（全国加盟）', '2026-04-13 09:31:06', '汇光餐饮～（全国加盟）', '2026-04-13 09:31:06');
INSERT INTO `t_patient` VALUES (263637, NULL, 175856, '陈诗韵', 1, '410224202506280040', '15617660180', 0, 3, 1, '1219457716@qq.com', '', 1, 0, '冰凝', '2026-04-13 12:56:30', '冰凝', '2026-04-13 12:56:30');
INSERT INTO `t_patient` VALUES (263638, NULL, 175864, '吴丹', 1, '410224199803210327', '15036028306', 0, 1, 1, '', '', 1, 0, '偏爱 ', '2026-04-16 11:17:52', '偏爱 ', '2026-04-16 11:17:52');
INSERT INTO `t_patient` VALUES (263639, NULL, 175867, '宋菁菁', 1, '410224199706061622', '17537868180', 1, 4, 1, '', '', 1, 0, '喜歡😘', '2026-04-20 09:16:42', '喜歡😘', '2026-04-20 09:16:42');
INSERT INTO `t_patient` VALUES (263640, NULL, 175868, '赵梦梅', 1, '410224198912053223', '13653842441', 0, 1, 1, '', '', 1, 0, 'ᥫᩣ．', '2026-04-20 16:12:43', 'ᥫᩣ．', '2026-04-20 16:12:43');
INSERT INTO `t_patient` VALUES (263641, NULL, 175869, '张沐辰', 1, '410224202411040175', '19137833837', 0, 2, 0, '', '', 1, 0, '诚.', '2026-04-21 19:31:42', '诚.', '2026-04-21 19:31:42');
INSERT INTO `t_patient` VALUES (263642, NULL, 175874, '刘亚娜', 1, '411421199007015240', '13674920467', 1, 1, 1, '', '', 1, 0, '婞冨の这缎情', '2026-04-26 15:14:37', '婞冨の这缎情', '2026-04-26 15:14:37');
INSERT INTO `t_patient` VALUES (263643, NULL, 175875, '赵梦梅', 2, '410224198912053223', '13683785042', 1, 1, 1, '', '', 1, 0, 'ouo', '2026-04-27 02:49:54', 'ouo', '2026-04-27 02:49:54');
INSERT INTO `t_patient` VALUES (263644, NULL, 175877, '梁营营', 1, '410224199403082020', '13937813049', 1, 1, 1, '', '', 1, 0, '🍬', '2026-04-28 12:41:15', '🍬', '2026-04-28 12:41:15');
INSERT INTO `t_patient` VALUES (263645, NULL, 175880, '丁康达', 1, '410202201807170049', '13949405958', 0, 2, 1, '', '', 1, 0, '康康&丁康锦', '2026-04-30 10:42:53', '康康&丁康锦', '2026-04-30 10:42:53');
INSERT INTO `t_patient` VALUES (263646, NULL, 175883, '张坡', 1, '410224199609090712', '13837894307', 1, 1, 0, '', '', 1, 0, 'A向着太阳迎着光', '2026-05-04 11:44:38', 'A向着太阳迎着光', '2026-05-04 11:44:38');
INSERT INTO `t_patient` VALUES (263647, NULL, 175884, '闫鑫蕊', 1, '410211200803040069', '19939598612', 0, 1, 1, '', '', 1, 0, '.', '2026-05-04 12:57:11', '.', '2026-05-04 12:57:11');
INSERT INTO `t_patient` VALUES (263648, NULL, 175850, '娄云龙', 1, '410222198502014552', '13213971999', 1, 1, 0, '', '', 1, 0, '云龙', '2026-05-09 11:14:08', '云龙', '2026-05-09 11:14:08');
INSERT INTO `t_patient` VALUES (263649, NULL, 175889, '翟喜文', 1, '410224200111091318', '18574237975', 1, 1, 0, '', '', 1, 0, '.', '2026-05-12 08:05:36', '.', '2026-05-12 08:05:36');
INSERT INTO `t_patient` VALUES (263650, NULL, 175890, '王彦霞', 1, '410224197106075706', '13069308911', 0, 1, 1, '', '', 1, 0, '健康温泉洗浴中心', '2026-05-15 11:39:44', '健康温泉洗浴中心', '2026-05-15 11:39:44');
INSERT INTO `t_patient` VALUES (263651, NULL, 175891, '郭紫旭', 1, '41020320080704004X', '13569526087', 0, 1, 1, '', '', 1, 0, '心狠手辣', '2026-05-15 21:21:19', '心狠手辣', '2026-05-15 21:21:19');
INSERT INTO `t_patient` VALUES (263652, NULL, 175892, '赵慧丽', 1, '410224199711210725', '15938552046', 1, 1, 1, '', '', 1, 0, '🍒', '2026-05-16 09:39:40', '🍒', '2026-05-16 09:39:40');
INSERT INTO `t_patient` VALUES (263653, NULL, 175895, '王泽聿', 1, '410201202507290019', '13849161931', 0, 2, 0, '', '', 0, 0, '.', '2026-05-21 15:32:16', '.', '2026-05-21 15:32:16');
INSERT INTO `t_patient` VALUES (263654, NULL, 175901, '王文琦', 1, '410224200103100325', '13393823839', 1, 1, 1, '', '', 1, 0, '。', '2026-05-27 08:34:56', '。', '2026-05-27 08:34:56');
INSERT INTO `t_patient` VALUES (263655, NULL, 175903, '陈悦', 1, '410224200007080029', '15137893628', 1, 1, 1, '', '', 1, 0, '・Y ・', '2026-05-28 22:56:42', '・Y ・', '2026-05-28 22:56:42');
INSERT INTO `t_patient` VALUES (263656, NULL, 175904, '李欣迪', 1, '410224200001225928', '18623709652', 1, 1, 1, '', '', 1, 0, '李小迪📸', '2026-05-29 16:17:36', '李小迪📸', '2026-05-29 16:17:36');
INSERT INTO `t_patient` VALUES (263657, NULL, 175905, '阮紫怡', 1, '410224200409123669', '16627837213', 1, 1, 1, '', '', 1, 0, 'Ruan·', '2026-05-30 10:13:43', 'Ruan·', '2026-05-30 10:13:43');
INSERT INTO `t_patient` VALUES (263658, NULL, 175907, '闵玉洁', 1, '410224199604033620', '15738677533', 1, 1, 1, '', '', 1, 0, '一季芳菲', '2026-05-30 19:32:44', '一季芳菲', '2026-05-30 19:32:44');
INSERT INTO `t_patient` VALUES (263659, NULL, 175911, '王唤唤', 1, '41022419981012462X', '17624404360', 0, 1, 1, '2259432308@qq.com', '仇楼镇仇楼村', 1, 0, '锦程', '2026-06-02 10:28:50', '锦程', '2026-06-02 10:28:50');
INSERT INTO `t_patient` VALUES (263660, NULL, 175912, '黄万云', 1, '410224199405083625', '18344293784', 0, 1, 1, '', '', 1, 0, '䒕废废', '2026-06-03 01:59:10', '䒕废废', '2026-06-03 01:59:10');
INSERT INTO `t_patient` VALUES (263661, NULL, 175895, '微信测试', 1, '410224198508011662', '13849161931', 0, 1, 0, '', '', 1, 0, '.', '2026-06-03 15:33:22', '.', '2026-06-03 15:33:27');
INSERT INTO `t_patient` VALUES (263662, NULL, 175915, '蒋云飞', 1, '410224199604243628', '15226052098', 0, 1, 1, '', '', 1, 0, 'Jianᴗg·🎀', '2026-06-04 06:49:09', 'Jianᴗg·🎀', '2026-06-04 06:49:09');
INSERT INTO `t_patient` VALUES (263663, NULL, 175917, '王唤唤', 1, '41022419981012462X', '17624404360', 0, 1, 1, '', '', 1, 0, 'ㅤㅤㅤ', '2026-06-04 13:10:46', 'ㅤㅤㅤ', '2026-06-04 13:10:46');
INSERT INTO `t_patient` VALUES (263664, NULL, 175919, '朱龙慧', 1, '410224200010199880', '17737578891', 1, 1, 1, '', '', 1, 0, 'HUI', '2026-06-05 07:31:38', 'HUI', '2026-06-05 07:31:38');
INSERT INTO `t_patient` VALUES (263665, NULL, 175920, '刘瑞红', 1, '41022419840611074X', '18937864596', 1, 1, 1, '', '', 1, 0, '永不～止步', '2026-06-06 14:16:51', '永不～止步', '2026-06-06 14:16:51');
INSERT INTO `t_patient` VALUES (263666, NULL, 175921, '刘慧娟', 1, '410221200009119864', '13151295985', 1, 1, 1, '', '', 1, 0, '后来', '2026-06-07 12:21:45', '后来', '2026-06-07 12:21:45');
INSERT INTO `t_patient` VALUES (263667, NULL, 175925, '张恬', 1, '642225199805022240', '13195041284', 0, 1, 1, '', '', 1, 0, 'Serendipity-Y', '2026-06-12 15:43:44', 'Serendipity-Y', '2026-06-12 15:43:44');
INSERT INTO `t_patient` VALUES (263668, NULL, 175926, '孙世杰', 1, '410224199612232910', '13216261102', 1, 1, 0, '', '', 1, 0, '丰收', '2026-06-14 10:16:59', '丰收', '2026-06-14 10:16:59');
INSERT INTO `t_patient` VALUES (263669, NULL, 175929, '黎家钰', 1, '21138219980228102X', '15037505506', 1, 1, 1, '', '', 1, 0, '长安🍓', '2026-06-16 15:12:15', '长安🍓', '2026-06-16 15:12:15');
INSERT INTO `t_patient` VALUES (263670, NULL, 175933, '郝静静', 1, '410185200306089848', '15937194789', 1, 1, 1, '', '', 1, 0, '奔波儿灞', '2026-06-19 13:45:32', '奔波儿灞', '2026-06-19 13:45:32');
INSERT INTO `t_patient` VALUES (263671, NULL, 175932, '曹轲', 1, '410704199908110025', '19528988642', 1, 1, 1, '', '', 1, 0, '等等小狗的监护人', '2026-06-20 12:41:12', '等等小狗的监护人', '2026-06-20 12:41:12');
INSERT INTO `t_patient` VALUES (263672, NULL, 175937, '周雪岩', 1, '410224200005111020', '15225492874', 1, 1, 1, '', '', 1, 0, 'X', '2026-06-22 10:44:14', 'X', '2026-06-22 10:44:14');
INSERT INTO `t_patient` VALUES (263673, NULL, 175940, '李嘉慧', 1, '410224200209162928', '18237822165', 1, 1, 1, '', '', 1, 0, ' 奇点', '2026-06-25 08:13:07', ' 奇点', '2026-06-25 08:13:07');
INSERT INTO `t_patient` VALUES (263674, NULL, 175942, '任广萍', 1, '410221199710248423', '18236556127', 1, 1, 1, '', '', 1, 0, 'Re.', '2026-06-27 09:25:07', 'Re.', '2026-06-27 09:25:07');

-- ----------------------------
-- Table structure for t_pay_record
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_record`;
CREATE TABLE `t_pay_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int UNSIGNED NOT NULL COMMENT '用户ID',
  `patient_id` int UNSIGNED NOT NULL COMMENT '就诊人ID',
  `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号',
  `out_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '交易订单号',
  `pay_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付标题',
  `pay_amount` decimal(10, 2) UNSIGNED NOT NULL COMMENT '支付金额',
  `pay_time` datetime NOT NULL COMMENT '支付时间',
  `pay_state` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '支付状态:0-支付中；1-已完成；2-支付失败；3-已超时 4：已退款',
  `pay_type` tinyint UNSIGNED NOT NULL COMMENT '费用类型: 1:门诊缴费 2：住院预缴费 3：挂号缴费  4：体检缴费',
  `pay_model` tinyint UNSIGNED NOT NULL COMMENT '支付方式: 0-微信，1-支付宝 2-现金 3-医保卡',
  `agt_ord_num` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付机构实际流水号',
  `time_end` datetime NULL DEFAULT NULL COMMENT '交易完成时间',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `sync_status` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '同步状态: 1-待同步；2-同步成功；3-同步失败)',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `deposit` decimal(10, 2) NULL DEFAULT NULL,
  `fee_sumamt` decimal(10, 2) NULL DEFAULT NULL,
  `psn_acct_pay` decimal(10, 2) NULL DEFAULT NULL,
  `fund_pay` decimal(10, 2) NULL DEFAULT NULL,
  `comm_medical_amt` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '医保部分数据',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `out_trade_no`(`out_trade_no` ASC) USING BTREE,
  UNIQUE INDEX `order_id`(`order_id` ASC) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 286332 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付交易信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_pay_record
-- ----------------------------
INSERT INTO `t_pay_record` VALUES (286324, 175895, 263653, 'a34372e96e8d4ea1b245f2e3981695a4', '949751cb4db44d5c8ce7cfd929c8529f', '王泽聿挂号费', 0.00, '2026-06-03 15:12:58', 1, 3, 0, NULL, NULL, NULL, 2, '', '2026-06-03 15:12:58', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_pay_record` VALUES (286325, 175895, 263653, '113cff313c6a474f995d170d0cfacec9', 'a72d30a6de3a492f91267f749511e1e2', '王泽聿挂号费', 0.00, '2026-06-03 15:16:44', 1, 3, 0, NULL, NULL, NULL, 2, '', '2026-06-03 15:16:44', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_pay_record` VALUES (286326, 175895, 263653, 'f9c8a800de4b405da3b96b7309554792', '44f4f737306c43999158be0257f85326', '王泽聿挂号费', 0.00, '2026-06-03 15:21:16', 1, 3, 0, NULL, NULL, NULL, 2, '', '2026-06-03 15:21:16', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_pay_record` VALUES (286327, 175895, 263653, 'ea7bc8e5bddb4f21aad986752ffed148', '76c9cd5d5d7b4812947959ab56a98027', '王泽聿挂号费', 0.00, '2026-06-03 15:25:29', 1, 3, 0, NULL, NULL, NULL, 2, '', '2026-06-03 15:25:29', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_pay_record` VALUES (286328, 175895, 263653, '4337450243cd4e1caa7f482d9098a8bb', '78dd3dbadaae40ee9284736bae2dc5b4', '王泽聿挂号费', 0.00, '2026-06-03 15:30:00', 1, 3, 0, NULL, NULL, NULL, 2, '', '2026-06-03 15:30:00', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_pay_record` VALUES (286329, 175895, 263661, '22117ee866714952880033a98f4f66fc', 'ecf647d3719145a1974abf7a24926361', '微信测试挂号费', 0.00, '2026-06-03 15:34:02', 1, 3, 0, NULL, NULL, NULL, 2, '', '2026-06-03 15:34:02', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_pay_record` VALUES (286330, 175895, 263661, '21a6d8e688194824b044f447986ab054', '3602549cda2e41808ae46afb90e9dff1', '微信测试挂号费', 0.00, '2026-06-03 16:25:52', 1, 3, 0, NULL, NULL, NULL, 2, '', '2026-06-03 16:25:52', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `t_pay_record` VALUES (286331, 175895, 263661, '4a84f486b4fa4883a37456e0cdd2935e', 'b8d06592b56a432eb620d9f21958fbb6', '挂号费', 8.00, '2026-06-04 15:47:23', 3, 3, 0, '', NULL, NULL, 1, '', '2026-06-04 15:47:23', '', '2026-06-04 15:47:23', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for t_pay_record_backup
-- ----------------------------
DROP TABLE IF EXISTS `t_pay_record_backup`;
CREATE TABLE `t_pay_record_backup`  (
  `backup_id` bigint NOT NULL AUTO_INCREMENT COMMENT '备份记录ID',
  `source_pay_record_id` int NOT NULL COMMENT '原支付记录ID',
  `backup_date` date NOT NULL COMMENT '备份业务日期',
  `backup_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '备份写入时间',
  `user_id` int NULL DEFAULT NULL COMMENT '用户ID',
  `patient_id` int NULL DEFAULT NULL COMMENT '患者ID',
  `order_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '订单号',
  `out_trade_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '外部交易号',
  `pay_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付标题',
  `pay_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '支付总金额',
  `fee_sumamt` decimal(10, 2) NULL DEFAULT NULL COMMENT '费用总额',
  `psn_acct_pay` decimal(10, 2) NULL DEFAULT NULL COMMENT '个人账户支付金额',
  `fund_pay` decimal(10, 2) NULL DEFAULT NULL COMMENT '基金支付金额',
  `deposit` decimal(10, 2) NULL DEFAULT NULL COMMENT '预存金额',
  `comm_medical_amt` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HIS/医疗业务金额字段',
  `pay_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `pay_state` tinyint NULL DEFAULT NULL COMMENT '支付状态',
  `pay_type` tinyint NULL DEFAULT NULL COMMENT '支付类型',
  `pay_model` tinyint NULL DEFAULT NULL COMMENT '支付模式',
  `agt_ord_num` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '代理订单号',
  `time_end` datetime NULL DEFAULT NULL COMMENT '支付完成时间',
  `sync_status` tinyint NULL DEFAULT NULL COMMENT '同步状态',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '创建人',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '更新人',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`backup_id`) USING BTREE,
  UNIQUE INDEX `uk_pay_record_backup_date_source`(`backup_date` ASC, `source_pay_record_id` ASC) USING BTREE,
  INDEX `idx_pay_record_backup_date`(`backup_date` ASC) USING BTREE,
  INDEX `idx_pay_record_backup_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付记录每日备份表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_pay_record_backup
-- ----------------------------

-- ----------------------------
-- Table structure for t_questionnaire
-- ----------------------------
DROP TABLE IF EXISTS `t_questionnaire`;
CREATE TABLE `t_questionnaire`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问卷标题',
  `begin_date` date NOT NULL,
  `end_date` date NOT NULL COMMENT '截止日期',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '问卷状态: 0:启用 1:禁用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '问卷表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_questionnaire
-- ----------------------------

-- ----------------------------
-- Table structure for t_questionnaire_answer
-- ----------------------------
DROP TABLE IF EXISTS `t_questionnaire_answer`;
CREATE TABLE `t_questionnaire_answer`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `patient_id` int NOT NULL,
  `questionnaire_id` int UNSIGNED NOT NULL COMMENT '问卷ID',
  `item_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问卷项id',
  `item_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题目',
  `item_answer` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '回答内容',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '问卷回答' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_questionnaire_answer
-- ----------------------------

-- ----------------------------
-- Table structure for t_questionnaire_item
-- ----------------------------
DROP TABLE IF EXISTS `t_questionnaire_item`;
CREATE TABLE `t_questionnaire_item`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `questionnaire_id` int UNSIGNED NOT NULL COMMENT '问卷ID',
  `item_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '截止日期',
  `item_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '问卷项类型: input  ',
  `item_options` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'item 可选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '问卷表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_questionnaire_item
-- ----------------------------

-- ----------------------------
-- Table structure for t_refund_record
-- ----------------------------
DROP TABLE IF EXISTS `t_refund_record`;
CREATE TABLE `t_refund_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `pay_record_id` int UNSIGNED NOT NULL COMMENT '支付记录id',
  `out_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '交易流水号',
  `refund_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退款流水号',
  `refund_amount` decimal(10, 2) NOT NULL,
  `refund_fee` decimal(10, 2) NOT NULL COMMENT '退款手续费',
  `refund_time` datetime NULL DEFAULT NULL,
  `refund_status` tinyint UNSIGNED NOT NULL COMMENT '退款状态： 0：未退款 1：已退款 2：退款失败',
  `sync_status` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT '同步状态: 1-待同步；2-同步成功；3-同步失败)',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `refund_trade_no`(`refund_trade_no` ASC) USING BTREE,
  INDEX `out_trade_no`(`out_trade_no` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4674 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '退款记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_refund_record
-- ----------------------------
INSERT INTO `t_refund_record` VALUES (4667, 286324, '949751cb4db44d5c8ce7cfd929c8529f', 'T949751cb4db44d5c8ce7cfd929c8529f', 0.00, 0.00, '2026-06-03 15:16:35', 1, 2, '', '2026-06-03 15:16:35', 'system', '2026-06-05 15:05:00');
INSERT INTO `t_refund_record` VALUES (4668, 286325, 'a72d30a6de3a492f91267f749511e1e2', 'Ta72d30a6de3a492f91267f749511e1e2', 0.00, 0.00, '2026-06-03 15:21:40', 1, 2, '', '2026-06-03 15:21:40', 'system', '2026-06-05 15:05:00');
INSERT INTO `t_refund_record` VALUES (4669, 286326, '44f4f737306c43999158be0257f85326', 'T44f4f737306c43999158be0257f85326', 0.00, 0.00, '2026-06-03 15:24:55', 1, 2, '', '2026-06-03 15:24:55', 'system', '2026-06-05 15:05:00');
INSERT INTO `t_refund_record` VALUES (4670, 286327, '76c9cd5d5d7b4812947959ab56a98027', 'T76c9cd5d5d7b4812947959ab56a98027', 0.00, 0.00, '2026-06-03 15:26:32', 1, 2, '', '2026-06-03 15:26:32', 'system', '2026-06-05 15:05:00');
INSERT INTO `t_refund_record` VALUES (4671, 286328, '78dd3dbadaae40ee9284736bae2dc5b4', 'T78dd3dbadaae40ee9284736bae2dc5b4', 0.00, 0.00, '2026-06-03 15:32:50', 1, 2, '', '2026-06-03 15:32:50', 'system', '2026-06-05 15:05:00');
INSERT INTO `t_refund_record` VALUES (4672, 286330, '3602549cda2e41808ae46afb90e9dff1', 'T3602549cda2e41808ae46afb90e9dff1', 0.00, 0.00, '2026-06-03 16:27:34', 1, 2, '', '2026-06-03 16:27:34', 'system', '2026-06-05 15:05:00');
INSERT INTO `t_refund_record` VALUES (4673, 286329, 'ecf647d3719145a1974abf7a24926361', 'Tecf647d3719145a1974abf7a24926361', 0.00, 0.00, '2026-06-03 16:27:37', 1, 2, '', '2026-06-03 16:27:37', 'system', '2026-06-05 15:05:00');

-- ----------------------------
-- Table structure for t_register_record
-- ----------------------------
DROP TABLE IF EXISTS `t_register_record`;
CREATE TABLE `t_register_record`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号',
  `user_id` int NOT NULL,
  `patient_id` int UNSIGNED NOT NULL COMMENT '就诊人ID',
  `patient_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '就诊人',
  `patient_card_type` tinyint NOT NULL DEFAULT 1 COMMENT '就诊人证件类型',
  `patient_card_no` varchar(59) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '就诊人证号',
  `dept_id` int NOT NULL,
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `doctor_id` int NOT NULL,
  `doctor_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `schedule_id` int UNSIGNED NOT NULL COMMENT '排版id',
  `schedule_detail_id` int UNSIGNED NOT NULL COMMENT '排班详情id',
  `out_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付订单号',
  `reg_type` tinyint UNSIGNED NULL DEFAULT 0 COMMENT '挂号类型: 0:免费号 1:自费号',
  `reg_type_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `reg_type_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `reg_fee` decimal(10, 2) UNSIGNED NOT NULL COMMENT '挂号费',
  `check_fee` decimal(10, 2) UNSIGNED NOT NULL COMMENT '诊查费',
  `reg_date` datetime NOT NULL COMMENT '挂号日期',
  `visit_date` date NOT NULL COMMENT '就诊日期',
  `begin_time` time NOT NULL,
  `end_time` time NULL DEFAULT NULL,
  `source` tinyint NULL DEFAULT NULL COMMENT '1-窗口 2-公众号 3-app 4-小程序 5-支付宝小程序 9-其他',
  `booking_type` tinyint NULL DEFAULT NULL COMMENT '预约类型 1-预约 2-挂号',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态： 0：未支付 1：已支付 2：已就诊 3：已取消 4：已过期',
  `sync_status` tinyint UNSIGNED NOT NULL DEFAULT 1 COMMENT 'HIS数据同步状态(1-待同步；2-同步成功；3-同步失败)',
  `his_register_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'his 挂号id',
  `his_patient_mz_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'HIS病人门诊号',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 91571 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '挂号记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_register_record
-- ----------------------------
INSERT INTO `t_register_record` VALUES (91563, 'a34372e96e8d4ea1b245f2e3981695a4', 175895, 263653, '王泽聿', 1, '410201202507290019', 311, '儿科', 1174, '张淑云', 267522, 1303400, 'a34372e96e8d4ea1b245f2e3981695a4', 0, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0.00, 0.00, '2026-06-03 15:12:58', '2026-06-03', '18:30:00', '19:00:00', 4, 2, 3, 2, 'd0d928dc-4d36-4d14-a556-6985cb3181fe', '2606030064', '', '2026-06-03 15:12:58', 'system', '2026-06-03 15:12:57');
INSERT INTO `t_register_record` VALUES (91564, '113cff313c6a474f995d170d0cfacec9', 175895, 263653, '王泽聿', 1, '410201202507290019', 311, '儿科', 1174, '张淑云', 267523, 1303403, '113cff313c6a474f995d170d0cfacec9', 0, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0.00, 0.00, '2026-06-03 15:16:44', '2026-06-03', '16:00:00', '18:00:00', 4, 2, 3, 2, '66bcce14-7af9-4ee0-b7f1-bec43e7f9d5c', '2606030064', '', '2026-06-03 15:16:44', 'system', '2026-06-03 15:16:44');
INSERT INTO `t_register_record` VALUES (91565, 'f9c8a800de4b405da3b96b7309554792', 175895, 263653, '王泽聿', 1, '410201202507290019', 311, '儿科', 1156, '赵敬红', 267524, 1303404, 'f9c8a800de4b405da3b96b7309554792', 0, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0.00, 0.00, '2026-06-03 15:21:16', '2026-06-03', '16:30:00', '18:30:00', 4, 2, 3, 2, '07634904-689f-40f6-9bcb-c2aef0c71495', '2606030064', '', '2026-06-03 15:21:16', 'system', '2026-06-03 15:21:15');
INSERT INTO `t_register_record` VALUES (91566, 'ea7bc8e5bddb4f21aad986752ffed148', 175895, 263653, '王泽聿', 1, '410201202507290019', 311, '儿科', 1156, '赵敬红', 267525, 1303405, 'ea7bc8e5bddb4f21aad986752ffed148', 0, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0.00, 0.00, '2026-06-03 15:25:29', '2026-06-04', '09:30:00', '10:00:00', 4, 2, 3, 2, '249fd11e-ff86-4765-990c-46b4515f75cb', '2606030064', '', '2026-06-03 15:25:29', 'system', '2026-06-03 15:25:29');
INSERT INTO `t_register_record` VALUES (91567, '4337450243cd4e1caa7f482d9098a8bb', 175895, 263653, '王泽聿', 1, '410201202507290019', 282, '产后康复科', 1185, '常爱娜', 267526, 1303407, '4337450243cd4e1caa7f482d9098a8bb', 0, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0.00, 0.00, '2026-06-03 15:30:00', '2026-06-04', '09:00:00', '09:30:00', 4, 2, 3, 2, 'c085152a-9b9a-46a5-b687-db0dd0f551cb', '2606030064', '', '2026-06-03 15:30:00', 'system', '2026-06-03 15:30:00');
INSERT INTO `t_register_record` VALUES (91568, '22117ee866714952880033a98f4f66fc', 175895, 263661, '微信测试', 1, '410224199701261615', 282, '产后康复科', 1185, '常爱娜', 267526, 1303407, '22117ee866714952880033a98f4f66fc', 0, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0.00, 0.00, '2026-06-03 15:34:02', '2026-06-04', '09:00:00', '09:30:00', 4, 2, 3, 2, '1096ff3d-629f-40a4-b4cf-f6f295420e0e', '2606030070', '', '2026-06-03 15:34:02', 'system', '2026-06-03 15:34:01');
INSERT INTO `t_register_record` VALUES (91569, '21a6d8e688194824b044f447986ab054', 175895, 263661, '微信测试', 1, '410224199701261615', 311, '儿科', 1156, '赵敬红', 267527, 1303410, '21a6d8e688194824b044f447986ab054', 0, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0.00, 0.00, '2026-06-03 16:25:52', '2026-06-04', '08:30:00', '09:00:00', 4, 2, 3, 2, '4907ad52-17e0-49ef-b36b-5658ad737163', '2606030070', '', '2026-06-03 16:25:52', 'system', '2026-06-03 16:25:52');
INSERT INTO `t_register_record` VALUES (91570, '4a84f486b4fa4883a37456e0cdd2935e', 175895, 263661, '微信测试', 1, '410224199701261615', 285, '中医科', 1099, '姚飞宇', 267528, 1303414, 'b8d06592b56a432eb620d9f21958fbb6', 0, '2cc833a9-f5b6-48a7-b6ea-14eeba8baad3', '诊查费', 8.00, 0.00, '2026-06-04 15:47:23', '2026-06-05', '10:00:00', '10:30:00', 4, 2, 3, 1, NULL, NULL, '', '2026-06-04 15:47:23', '', '2026-06-04 15:47:23');

-- ----------------------------
-- Table structure for t_register_type
-- ----------------------------
DROP TABLE IF EXISTS `t_register_type`;
CREATE TABLE `t_register_type`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `his_reg_type_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '外部关联Id',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '类别名称',
  `reg_type` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '挂号类型: 0:免费 1:自费',
  `type_code` varchar(14) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '类别编码',
  `register_fee` decimal(5, 2) NULL DEFAULT NULL COMMENT '挂号费',
  `check_fee` decimal(8, 2) NULL DEFAULT NULL COMMENT '诊察费',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态(0-有效；1-无效；)',
  `create_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '挂号类型表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_register_type
-- ----------------------------
INSERT INTO `t_register_type` VALUES (13, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', 0, '000000022', 0.00, 0.00, 0, NULL, '2026-03-19 11:07:44', NULL, NULL);
INSERT INTO `t_register_type` VALUES (14, '2cc833a9-f5b6-48a7-b6ea-14eeba8baad3', '诊查费', 1, '000000023', 8.00, 0.00, 0, NULL, '2026-03-19 11:07:44', NULL, NULL);

-- ----------------------------
-- Table structure for t_schedule_config
-- ----------------------------
DROP TABLE IF EXISTS `t_schedule_config`;
CREATE TABLE `t_schedule_config`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `visit_type` tinyint UNSIGNED NOT NULL COMMENT '类型： 1上午 2：下午 3：晚上',
  `begin_time` time NOT NULL,
  `end_time` time NOT NULL,
  `total_num` int UNSIGNED NOT NULL COMMENT '总号源',
  `interval_min` int UNSIGNED NOT NULL COMMENT '间隔分钟',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态： 0 可用 1：禁用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '排班设置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_schedule_config
-- ----------------------------
INSERT INTO `t_schedule_config` VALUES (5, 1, '08:00:00', '12:00:00', 100, 30, 0, NULL, '2026-06-10 14:50:41', NULL, NULL);
INSERT INTO `t_schedule_config` VALUES (6, 2, '14:30:00', '17:30:00', 100, 30, 0, NULL, '2026-06-10 14:50:57', NULL, NULL);

-- ----------------------------
-- Table structure for t_schedule_detail
-- ----------------------------
DROP TABLE IF EXISTS `t_schedule_detail`;
CREATE TABLE `t_schedule_detail`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `schedule_id` int NOT NULL COMMENT '班次id',
  `visit_type` tinyint NULL DEFAULT NULL,
  `begin_time` time NOT NULL,
  `end_time` time NOT NULL,
  `total_num` int UNSIGNED NOT NULL COMMENT '总号源数量',
  `remain_num` int UNSIGNED NOT NULL COMMENT '剩余号数',
  `lock_num` int UNSIGNED NOT NULL COMMENT '锁定号源数: 未支付的',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '号源状态: 0:有号 1:无号',
  `uniqueidentifier` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1305515 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医生排班详情号源表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_schedule_detail
-- ----------------------------
INSERT INTO `t_schedule_detail` VALUES (1303400, 267522, 3, '18:30:00', '19:00:00', 1, 1, 1, 0, NULL, NULL, '2026-06-03 15:12:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303401, 267522, 3, '19:00:00', '19:30:00', 0, 0, 0, 0, NULL, NULL, '2026-06-03 15:12:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303402, 267522, 3, '19:30:00', '20:00:00', 0, 0, 0, 0, NULL, NULL, '2026-06-03 15:12:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303403, 267523, 2, '16:00:00', '18:00:00', 1, 1, 1, 0, NULL, NULL, '2026-06-03 15:16:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303415, 267529, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303416, 267529, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303417, 267529, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303418, 267529, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303419, 267529, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303420, 267529, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303421, 267529, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303422, 267529, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303423, 267530, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303424, 267530, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303425, 267530, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303426, 267530, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303427, 267530, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:51:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303428, 267530, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:51:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303429, 267531, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303430, 267531, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303431, 267531, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303432, 267531, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303433, 267531, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303434, 267531, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303435, 267531, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303436, 267531, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303437, 267532, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303438, 267532, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303439, 267532, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303440, 267532, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:51:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303441, 267532, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:51:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303442, 267532, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:51:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303443, 267533, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303444, 267533, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303445, 267533, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303446, 267533, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303447, 267533, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303448, 267533, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303449, 267533, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303450, 267533, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303451, 267534, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303452, 267534, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303453, 267534, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303454, 267534, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303455, 267534, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303456, 267534, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303457, 267535, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303458, 267535, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303459, 267535, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303460, 267535, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303461, 267535, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303462, 267535, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303463, 267535, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303464, 267535, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303465, 267536, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303466, 267536, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303467, 267536, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303468, 267536, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303469, 267536, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303470, 267536, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303471, 267537, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303472, 267537, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303473, 267537, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303474, 267537, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303475, 267537, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303476, 267537, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303477, 267537, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303478, 267537, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303479, 267538, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303480, 267538, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303481, 267538, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303482, 267538, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303483, 267538, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303484, 267538, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303485, 267539, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303486, 267539, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303487, 267539, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303488, 267539, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303489, 267539, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303490, 267539, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303491, 267539, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303492, 267539, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303493, 267540, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303494, 267540, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303495, 267540, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303496, 267540, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303497, 267540, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303498, 267540, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303499, 267541, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303500, 267541, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303501, 267541, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303502, 267541, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303503, 267541, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303504, 267541, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303505, 267541, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303506, 267541, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303507, 267542, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303508, 267542, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303509, 267542, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303510, 267542, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303511, 267542, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303512, 267542, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303513, 267543, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303514, 267543, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303515, 267543, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303516, 267543, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303517, 267543, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303518, 267543, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303519, 267543, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303520, 267543, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303521, 267544, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303522, 267544, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303523, 267544, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303524, 267544, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303525, 267544, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303526, 267544, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303527, 267545, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303528, 267545, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303529, 267545, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303530, 267545, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303531, 267545, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303532, 267545, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303533, 267545, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303534, 267545, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303535, 267546, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303536, 267546, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303537, 267546, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303538, 267546, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303539, 267546, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303540, 267546, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303541, 267547, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303542, 267547, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303543, 267547, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303544, 267547, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303545, 267547, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303546, 267547, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303547, 267547, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303548, 267547, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303549, 267548, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303550, 267548, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303551, 267548, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303552, 267548, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303553, 267548, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303554, 267548, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303555, 267549, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303556, 267549, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303557, 267549, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303558, 267549, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303559, 267549, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303560, 267549, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303561, 267549, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303562, 267549, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303563, 267550, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303564, 267550, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303565, 267550, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303566, 267550, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:52:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303567, 267550, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303568, 267550, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:52:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303569, 267551, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303570, 267551, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303571, 267551, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303572, 267551, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303573, 267551, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303574, 267551, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303575, 267551, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303576, 267551, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303577, 267552, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303578, 267552, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303579, 267552, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303580, 267552, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303581, 267552, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303582, 267552, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303583, 267553, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303584, 267553, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303585, 267553, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303586, 267553, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303587, 267553, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303588, 267553, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303589, 267553, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303590, 267553, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303591, 267554, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303592, 267554, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303593, 267554, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303594, 267554, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303595, 267554, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303596, 267554, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303597, 267555, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303598, 267555, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303599, 267555, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303600, 267555, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303601, 267555, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303602, 267555, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303603, 267555, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303604, 267555, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303605, 267556, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303606, 267556, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303607, 267556, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303608, 267556, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303609, 267556, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303610, 267556, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303611, 267557, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303612, 267557, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303613, 267557, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303614, 267557, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303615, 267557, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303616, 267557, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303617, 267557, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303618, 267557, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303619, 267558, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303620, 267558, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303621, 267558, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303622, 267558, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303623, 267558, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303624, 267558, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303625, 267559, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303626, 267559, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303627, 267559, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303628, 267559, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303629, 267559, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303630, 267559, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303631, 267559, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303632, 267559, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303633, 267560, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303634, 267560, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303635, 267560, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303636, 267560, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303637, 267560, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303638, 267560, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303639, 267561, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303640, 267561, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303641, 267561, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303642, 267561, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303643, 267561, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303644, 267561, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303645, 267561, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303646, 267561, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303647, 267562, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303648, 267562, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303649, 267562, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303650, 267562, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303651, 267562, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303652, 267562, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303653, 267563, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303654, 267563, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303655, 267563, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303656, 267563, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303657, 267563, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303658, 267563, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303659, 267563, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303660, 267563, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303661, 267564, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303662, 267564, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303663, 267564, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303664, 267564, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-10 14:53:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303665, 267564, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303666, 267564, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-10 14:53:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303667, 267565, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303668, 267565, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303669, 267565, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303670, 267565, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303671, 267565, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303672, 267565, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303673, 267565, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303674, 267565, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303675, 267566, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303676, 267566, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303677, 267566, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303678, 267566, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303679, 267566, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303680, 267566, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303681, 267567, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303682, 267567, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303683, 267567, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303684, 267567, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303685, 267567, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303686, 267567, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303687, 267567, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303688, 267567, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303689, 267568, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303690, 267568, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303691, 267568, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303692, 267568, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303693, 267568, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303694, 267568, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303695, 267569, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303696, 267569, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303697, 267569, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303698, 267569, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303699, 267569, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303700, 267569, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303701, 267569, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303702, 267569, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303703, 267570, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303704, 267570, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303705, 267570, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303706, 267570, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303707, 267570, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303708, 267570, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303709, 267571, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303710, 267571, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303711, 267571, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303712, 267571, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303713, 267571, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303714, 267571, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303715, 267571, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303716, 267571, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303717, 267572, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303718, 267572, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303719, 267572, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303720, 267572, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303721, 267572, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303722, 267572, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303723, 267573, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303724, 267573, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303725, 267573, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303726, 267573, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303727, 267573, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303728, 267573, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303729, 267573, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303730, 267573, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303731, 267574, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303732, 267574, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303733, 267574, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303734, 267574, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:40:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303735, 267574, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303736, 267574, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:40:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303765, 267579, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303766, 267579, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303767, 267579, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303768, 267579, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303769, 267579, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303770, 267579, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303771, 267579, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303772, 267579, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303773, 267580, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303774, 267580, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303775, 267580, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303776, 267580, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303777, 267580, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303778, 267580, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303779, 267581, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303780, 267581, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303781, 267581, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303782, 267581, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303783, 267581, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303784, 267581, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303785, 267581, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303786, 267581, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303787, 267582, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303788, 267582, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303789, 267582, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303790, 267582, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303791, 267582, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303792, 267582, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303793, 267583, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303794, 267583, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303795, 267583, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303796, 267583, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303797, 267583, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303798, 267583, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303799, 267583, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303800, 267583, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303801, 267584, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303802, 267584, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303803, 267584, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303804, 267584, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303805, 267584, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303806, 267584, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303807, 267585, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303808, 267585, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303809, 267585, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303810, 267585, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303811, 267585, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303812, 267585, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303813, 267585, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303814, 267585, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303815, 267586, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303816, 267586, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303817, 267586, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303818, 267586, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:41:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303819, 267586, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303820, 267586, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:41:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303835, 267589, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303836, 267589, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303837, 267589, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303838, 267589, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303839, 267589, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303840, 267589, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303841, 267589, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303842, 267589, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303843, 267590, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303844, 267590, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303845, 267590, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303846, 267590, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303847, 267590, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303848, 267590, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303849, 267591, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303850, 267591, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303851, 267591, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303852, 267591, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303853, 267591, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303854, 267591, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303855, 267591, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303856, 267591, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303857, 267592, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303858, 267592, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303859, 267592, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303860, 267592, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303861, 267592, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303862, 267592, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303905, 267599, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303906, 267599, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303907, 267599, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303908, 267599, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303909, 267599, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303910, 267599, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303911, 267599, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303912, 267599, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303913, 267600, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303914, 267600, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303915, 267600, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303916, 267600, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303917, 267600, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303918, 267600, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303919, 267600, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303920, 267600, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303921, 267601, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303922, 267601, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303923, 267601, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303924, 267601, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303925, 267601, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303926, 267601, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303927, 267601, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303928, 267601, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303929, 267602, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303930, 267602, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303931, 267602, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303932, 267602, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303933, 267602, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303934, 267602, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303935, 267603, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303936, 267603, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303937, 267603, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303938, 267603, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303939, 267603, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303940, 267603, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303941, 267604, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303942, 267604, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303943, 267604, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303944, 267604, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:42:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303945, 267604, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303946, 267604, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:42:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303947, 267605, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303948, 267605, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303949, 267605, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303950, 267605, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303951, 267605, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303952, 267605, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303953, 267605, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303954, 267605, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303963, 267607, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303964, 267607, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303965, 267607, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303966, 267607, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303967, 267607, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303968, 267607, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303969, 267607, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303970, 267607, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303979, 267609, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303980, 267609, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303981, 267609, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303982, 267609, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303983, 267609, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303984, 267609, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303985, 267609, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303986, 267609, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303987, 267610, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303988, 267610, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303989, 267610, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303990, 267610, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303991, 267610, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:43:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303992, 267610, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:43:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1303999, 267612, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304000, 267612, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304001, 267612, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304002, 267612, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304003, 267612, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:43:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304004, 267612, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:43:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304011, 267614, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304012, 267614, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304013, 267614, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304014, 267614, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:43:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304015, 267614, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:43:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304016, 267614, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:43:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304017, 267615, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304018, 267615, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304019, 267615, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304020, 267615, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304021, 267615, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304022, 267615, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304023, 267615, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304024, 267615, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304025, 267616, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:44:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304026, 267616, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:44:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304027, 267616, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:44:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304028, 267616, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:44:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304029, 267616, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:44:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304030, 267616, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:44:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304031, 267617, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304032, 267617, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304033, 267617, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304034, 267617, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304035, 267617, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304036, 267617, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304037, 267617, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304038, 267617, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304039, 267618, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:45:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304040, 267618, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:45:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304041, 267618, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:45:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304042, 267618, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:45:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304043, 267618, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:45:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304044, 267618, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:45:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304045, 267619, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304046, 267619, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304047, 267619, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304048, 267619, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304049, 267619, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304050, 267619, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304051, 267619, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304052, 267619, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304053, 267620, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304054, 267620, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304055, 267620, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304056, 267620, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304057, 267620, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304058, 267620, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304059, 267621, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304060, 267621, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304061, 267621, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304062, 267621, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304063, 267621, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304064, 267621, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304065, 267621, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304066, 267621, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304067, 267622, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304068, 267622, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304069, 267622, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304070, 267622, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304071, 267622, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304072, 267622, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304073, 267623, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304074, 267623, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304075, 267623, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304076, 267623, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304077, 267623, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304078, 267623, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304079, 267623, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304080, 267623, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304081, 267624, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304082, 267624, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304083, 267624, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304084, 267624, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304085, 267624, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304086, 267624, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304087, 267625, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304088, 267625, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304089, 267625, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304090, 267625, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304091, 267625, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304092, 267625, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304093, 267625, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304094, 267625, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304095, 267626, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304096, 267626, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304097, 267626, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304098, 267626, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:46:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304099, 267626, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304100, 267626, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:46:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304101, 267627, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304102, 267627, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304103, 267627, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304104, 267627, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304105, 267627, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304106, 267627, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304107, 267627, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304108, 267627, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304109, 267628, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304110, 267628, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304111, 267628, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304112, 267628, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304113, 267628, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:47:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304114, 267628, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:47:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304115, 267629, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304116, 267629, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304117, 267629, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304118, 267629, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304119, 267629, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304120, 267629, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304121, 267629, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304122, 267629, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304123, 267630, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304124, 267630, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304125, 267630, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304126, 267630, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:47:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304127, 267630, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:47:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304128, 267630, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:47:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304129, 267631, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304130, 267631, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304131, 267631, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304132, 267631, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304133, 267631, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304134, 267631, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304135, 267631, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304136, 267631, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304137, 267632, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304138, 267632, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304139, 267632, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304140, 267632, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304141, 267632, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:48:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304142, 267632, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:48:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304143, 267633, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304144, 267633, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304145, 267633, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304146, 267633, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304147, 267633, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304148, 267633, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304149, 267633, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304150, 267633, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304151, 267634, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304152, 267634, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304153, 267634, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304154, 267634, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304155, 267634, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304156, 267634, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304157, 267634, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304158, 267634, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304159, 267635, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304160, 267635, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304161, 267635, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304162, 267635, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304163, 267635, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304164, 267635, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304165, 267635, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304166, 267635, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304167, 267636, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304168, 267636, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304169, 267636, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304170, 267636, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304171, 267636, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304172, 267636, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304173, 267636, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304174, 267636, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304175, 267637, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304176, 267637, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304177, 267637, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304178, 267637, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304179, 267637, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304180, 267637, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304181, 267637, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304182, 267637, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304183, 267638, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304184, 267638, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304185, 267638, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304186, 267638, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:48:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304187, 267638, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:48:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304188, 267638, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:48:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304189, 267639, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304190, 267639, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304191, 267639, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304192, 267639, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304193, 267639, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304194, 267639, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304195, 267640, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304196, 267640, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304197, 267640, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304198, 267640, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304199, 267640, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304200, 267640, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304201, 267641, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304202, 267641, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304203, 267641, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304204, 267641, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304205, 267641, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304206, 267641, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304207, 267642, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304208, 267642, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304209, 267642, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304210, 267642, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304211, 267642, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304212, 267642, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304213, 267643, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304214, 267643, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304215, 267643, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304216, 267643, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304217, 267643, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304218, 267643, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304219, 267643, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304220, 267643, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304221, 267644, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304222, 267644, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304223, 267644, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304224, 267644, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304225, 267644, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304226, 267644, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304227, 267644, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304228, 267644, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304229, 267645, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304230, 267645, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304231, 267645, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304232, 267645, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304233, 267645, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304234, 267645, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304235, 267645, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304236, 267645, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304237, 267646, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304238, 267646, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304239, 267646, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304240, 267646, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304241, 267646, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304242, 267646, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304243, 267646, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304244, 267646, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304245, 267647, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304246, 267647, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304247, 267647, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304248, 267647, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304249, 267647, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304250, 267647, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304251, 267648, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304252, 267648, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304253, 267648, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304254, 267648, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304255, 267648, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304256, 267648, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304257, 267649, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304258, 267649, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304259, 267649, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304260, 267649, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304261, 267649, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304262, 267649, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304263, 267650, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304264, 267650, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304265, 267650, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304266, 267650, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304267, 267650, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304268, 267650, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304269, 267651, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304270, 267651, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304271, 267651, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304272, 267651, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304273, 267651, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304274, 267651, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304275, 267652, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304276, 267652, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304277, 267652, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304278, 267652, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304279, 267652, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304280, 267652, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304281, 267653, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304282, 267653, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304283, 267653, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304284, 267653, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:49:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304285, 267653, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304286, 267653, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:49:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304287, 267654, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304288, 267654, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304289, 267654, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304290, 267654, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304291, 267654, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304292, 267654, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304293, 267655, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304294, 267655, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304295, 267655, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304296, 267655, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304297, 267655, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304298, 267655, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304299, 267656, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304300, 267656, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304301, 267656, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304302, 267656, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304303, 267656, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304304, 267656, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304305, 267656, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304306, 267656, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304307, 267657, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304308, 267657, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304309, 267657, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304310, 267657, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304311, 267657, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304312, 267657, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304313, 267657, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304314, 267657, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304315, 267658, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304316, 267658, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304317, 267658, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304318, 267658, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304319, 267658, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304320, 267658, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304321, 267658, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304322, 267658, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304323, 267659, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304324, 267659, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304325, 267659, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304326, 267659, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304327, 267659, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304328, 267659, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304329, 267659, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304330, 267659, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304331, 267660, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304332, 267660, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304333, 267660, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304334, 267660, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304335, 267660, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304336, 267660, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304337, 267660, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304338, 267660, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304339, 267661, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304340, 267661, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304341, 267661, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304342, 267661, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304343, 267661, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304344, 267661, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304345, 267661, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304346, 267661, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304347, 267662, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304348, 267662, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304349, 267662, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304350, 267662, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304351, 267662, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304352, 267662, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304353, 267662, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304354, 267662, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304355, 267663, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304356, 267663, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304357, 267663, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304358, 267663, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304359, 267663, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304360, 267663, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304361, 267663, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304362, 267663, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304363, 267664, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304364, 267664, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304365, 267664, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304366, 267664, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304367, 267664, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304368, 267664, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304369, 267664, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304370, 267664, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304371, 267665, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304372, 267665, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304373, 267665, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304374, 267665, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304375, 267665, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304376, 267665, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304377, 267666, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304378, 267666, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304379, 267666, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304380, 267666, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304381, 267666, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304382, 267666, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:54', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304383, 267667, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304384, 267667, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304385, 267667, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304386, 267667, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304387, 267667, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304388, 267667, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304389, 267668, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304390, 267668, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304391, 267668, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304392, 267668, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:50:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304393, 267668, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304394, 267668, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:50:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304395, 267669, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304396, 267669, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304397, 267669, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304398, 267669, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304399, 267669, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304400, 267669, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304401, 267669, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304402, 267669, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304403, 267670, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304404, 267670, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304405, 267670, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304406, 267670, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304407, 267670, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304408, 267670, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304409, 267670, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304410, 267670, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304411, 267671, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304412, 267671, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304413, 267671, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304414, 267671, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304415, 267671, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304416, 267671, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304417, 267671, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304418, 267671, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304419, 267672, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304420, 267672, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304421, 267672, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304422, 267672, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304423, 267672, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304424, 267672, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304425, 267672, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304426, 267672, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304427, 267673, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304428, 267673, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304429, 267673, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304430, 267673, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304431, 267673, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304432, 267673, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304433, 267674, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:21', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304434, 267674, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:21', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304435, 267674, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:21', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304436, 267674, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:21', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304437, 267674, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:21', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304438, 267674, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:21', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304439, 267675, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304440, 267675, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304441, 267675, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304442, 267675, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304443, 267675, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304444, 267675, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304445, 267676, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304446, 267676, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304447, 267676, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304448, 267676, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304449, 267676, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304450, 267676, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304451, 267677, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304452, 267677, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304453, 267677, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304454, 267677, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304455, 267677, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304456, 267677, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304457, 267677, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304458, 267677, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304459, 267678, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304460, 267678, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304461, 267678, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304462, 267678, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304463, 267678, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304464, 267678, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304465, 267678, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304466, 267678, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304467, 267679, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304468, 267679, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304469, 267679, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304470, 267679, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304471, 267679, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304472, 267679, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304473, 267679, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304474, 267679, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304475, 267680, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304476, 267680, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304477, 267680, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304478, 267680, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304479, 267680, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304480, 267680, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304481, 267680, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304482, 267680, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304483, 267681, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304484, 267681, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304485, 267681, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304486, 267681, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304487, 267681, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304488, 267681, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304489, 267682, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304490, 267682, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304491, 267682, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304492, 267682, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304493, 267682, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304494, 267682, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304495, 267683, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304496, 267683, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304497, 267683, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304498, 267683, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304499, 267683, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304500, 267683, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304501, 267684, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304502, 267684, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304503, 267684, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304504, 267684, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:51:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304505, 267684, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304506, 267684, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:51:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304507, 267685, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304508, 267685, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304509, 267685, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304510, 267685, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304511, 267685, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304512, 267685, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304513, 267685, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304514, 267685, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304515, 267686, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304516, 267686, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304517, 267686, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304518, 267686, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304519, 267686, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304520, 267686, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304521, 267686, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304522, 267686, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304523, 267687, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304524, 267687, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304525, 267687, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304526, 267687, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304527, 267687, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304528, 267687, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304529, 267687, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304530, 267687, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304531, 267688, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304532, 267688, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304533, 267688, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304534, 267688, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304535, 267688, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:52:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304536, 267688, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:52:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304537, 267689, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304538, 267689, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304539, 267689, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304540, 267689, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304541, 267689, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:52:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304542, 267689, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:52:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304543, 267690, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304544, 267690, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304545, 267690, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304546, 267690, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:52:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304547, 267690, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:52:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304548, 267690, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:52:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304549, 267691, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304550, 267691, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304551, 267691, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304552, 267691, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304553, 267691, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304554, 267691, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304555, 267691, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304556, 267691, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304557, 267692, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:53:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304558, 267692, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:53:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304559, 267692, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:53:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304560, 267692, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:53:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304561, 267692, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:53:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304562, 267692, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:53:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304563, 267693, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304564, 267693, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304565, 267693, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304566, 267693, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304567, 267693, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304568, 267693, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304569, 267693, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304570, 267693, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304571, 267694, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304572, 267694, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304573, 267694, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304574, 267694, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304575, 267694, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304576, 267694, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304577, 267695, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304578, 267695, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304579, 267695, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304580, 267695, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304581, 267695, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304582, 267695, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304583, 267695, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304584, 267695, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304585, 267696, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304586, 267696, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304587, 267696, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304588, 267696, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304589, 267696, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304590, 267696, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:17', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304591, 267697, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304592, 267697, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304593, 267697, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304594, 267697, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304595, 267697, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304596, 267697, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304597, 267697, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304598, 267697, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304599, 267698, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304600, 267698, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304601, 267698, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304602, 267698, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304603, 267698, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304604, 267698, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304605, 267699, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304606, 267699, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304607, 267699, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304608, 267699, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304609, 267699, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304610, 267699, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304611, 267699, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304612, 267699, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304613, 267700, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304614, 267700, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304615, 267700, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304616, 267700, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304617, 267700, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304618, 267700, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304619, 267701, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304620, 267701, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304621, 267701, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304622, 267701, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304623, 267701, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304624, 267701, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304625, 267701, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304626, 267701, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304627, 267702, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304628, 267702, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304629, 267702, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304630, 267702, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304631, 267702, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304632, 267702, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304633, 267703, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304634, 267703, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304635, 267703, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304636, 267703, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304637, 267703, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304638, 267703, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304639, 267703, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304640, 267703, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304641, 267704, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304642, 267704, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304643, 267704, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304644, 267704, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:54:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304645, 267704, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304646, 267704, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:54:58', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304647, 267705, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304648, 267705, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304649, 267705, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304650, 267705, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304651, 267705, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304652, 267705, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304653, 267705, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304654, 267705, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304655, 267706, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304656, 267706, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304657, 267706, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304658, 267706, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304659, 267706, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304660, 267706, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:08', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304661, 267707, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304662, 267707, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304663, 267707, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304664, 267707, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304665, 267707, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304666, 267707, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304667, 267707, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304668, 267707, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304669, 267708, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304670, 267708, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304671, 267708, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304672, 267708, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304673, 267708, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304674, 267708, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304675, 267709, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304676, 267709, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304677, 267709, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304678, 267709, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304679, 267709, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304680, 267709, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304681, 267709, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304682, 267709, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304683, 267710, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304684, 267710, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304685, 267710, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304686, 267710, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304687, 267710, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304688, 267710, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304689, 267711, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304690, 267711, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304691, 267711, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304692, 267711, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304693, 267711, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304694, 267711, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304695, 267711, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304696, 267711, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304697, 267712, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304698, 267712, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304699, 267712, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304700, 267712, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304701, 267712, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304702, 267712, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304703, 267713, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304704, 267713, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304705, 267713, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304706, 267713, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304707, 267713, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304708, 267713, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304709, 267713, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304710, 267713, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304711, 267714, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304712, 267714, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304713, 267714, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304714, 267714, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:55:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304715, 267714, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304716, 267714, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:55:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304717, 267715, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304718, 267715, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304719, 267715, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304720, 267715, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304721, 267715, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304722, 267715, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304723, 267715, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304724, 267715, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304725, 267716, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304726, 267716, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304727, 267716, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304728, 267716, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304729, 267716, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:56:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304730, 267716, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:56:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304731, 267717, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304732, 267717, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304733, 267717, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304734, 267717, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304735, 267717, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304736, 267717, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304737, 267717, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304738, 267717, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304739, 267718, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304740, 267718, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304741, 267718, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304742, 267718, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:56:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304743, 267718, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:56:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304744, 267718, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:56:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304745, 267719, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304746, 267719, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304747, 267719, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304748, 267719, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304749, 267719, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304750, 267719, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304751, 267719, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304752, 267719, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304753, 267720, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304754, 267720, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304755, 267720, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304756, 267720, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304757, 267720, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304758, 267720, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304759, 267721, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304760, 267721, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304761, 267721, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304762, 267721, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304763, 267721, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304764, 267721, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304765, 267721, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304766, 267721, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304767, 267722, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304768, 267722, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304769, 267722, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304770, 267722, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304771, 267722, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304772, 267722, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304773, 267723, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304774, 267723, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304775, 267723, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304776, 267723, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304777, 267723, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304778, 267723, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304779, 267723, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304780, 267723, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304781, 267724, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304782, 267724, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304783, 267724, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304784, 267724, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304785, 267724, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304786, 267724, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304787, 267725, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304788, 267725, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304789, 267725, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304790, 267725, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304791, 267725, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304792, 267725, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304793, 267725, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304794, 267725, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304795, 267726, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304796, 267726, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304797, 267726, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304798, 267726, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304799, 267726, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304800, 267726, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304801, 267727, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304802, 267727, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304803, 267727, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304804, 267727, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304805, 267727, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304806, 267727, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304807, 267727, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304808, 267727, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304809, 267728, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304810, 267728, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304811, 267728, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304812, 267728, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:57:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304813, 267728, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304814, 267728, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:57:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304815, 267729, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304816, 267729, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304817, 267729, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304818, 267729, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304819, 267729, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304820, 267729, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304821, 267729, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304822, 267729, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304823, 267730, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304824, 267730, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304825, 267730, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304826, 267730, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304827, 267730, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304828, 267730, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304829, 267731, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304830, 267731, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304831, 267731, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304832, 267731, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304833, 267731, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304834, 267731, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304835, 267731, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304836, 267731, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304837, 267732, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304838, 267732, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304839, 267732, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304840, 267732, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304841, 267732, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304842, 267732, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304843, 267733, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304844, 267733, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304845, 267733, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304846, 267733, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304847, 267733, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304848, 267733, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304849, 267733, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304850, 267733, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304851, 267734, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304852, 267734, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304853, 267734, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304854, 267734, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304855, 267734, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304856, 267734, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:53', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304857, 267735, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304858, 267735, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304859, 267735, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304860, 267735, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304861, 267735, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304862, 267735, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304863, 267735, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304864, 267735, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304865, 267736, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304866, 267736, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304867, 267736, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304868, 267736, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:58:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304869, 267736, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304870, 267736, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:58:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304871, 267737, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304872, 267737, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304873, 267737, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304874, 267737, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304875, 267737, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304876, 267737, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304877, 267737, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304878, 267737, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304879, 267738, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304880, 267738, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304881, 267738, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304882, 267738, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304883, 267738, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304884, 267738, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304885, 267739, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304886, 267739, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304887, 267739, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304888, 267739, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304889, 267739, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304890, 267739, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304891, 267739, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304892, 267739, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304893, 267740, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304894, 267740, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304895, 267740, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304896, 267740, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304897, 267740, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304898, 267740, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304899, 267741, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304900, 267741, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304901, 267741, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304902, 267741, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304903, 267741, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304904, 267741, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304905, 267741, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304906, 267741, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304907, 267742, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304908, 267742, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304909, 267742, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304910, 267742, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304911, 267742, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304912, 267742, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:29', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304913, 267743, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304914, 267743, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304915, 267743, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304916, 267743, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304917, 267743, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304918, 267743, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304919, 267743, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304920, 267743, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304921, 267744, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304922, 267744, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304923, 267744, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304924, 267744, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304925, 267744, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304926, 267744, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:38', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304927, 267745, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304928, 267745, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304929, 267745, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304930, 267745, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304931, 267745, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304932, 267745, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304933, 267745, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304934, 267745, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304935, 267746, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304936, 267746, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304937, 267746, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304938, 267746, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304939, 267746, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304940, 267746, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304941, 267747, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304942, 267747, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304943, 267747, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304944, 267747, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304945, 267747, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304946, 267747, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304947, 267747, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304948, 267747, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304949, 267748, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304950, 267748, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304951, 267748, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304952, 267748, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 14:59:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304953, 267748, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304954, 267748, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 14:59:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304955, 267749, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304956, 267749, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304957, 267749, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304958, 267749, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304959, 267749, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304960, 267749, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304961, 267749, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304962, 267749, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304963, 267750, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304964, 267750, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304965, 267750, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304966, 267750, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304967, 267750, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304968, 267750, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304969, 267750, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304970, 267750, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304971, 267751, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304972, 267751, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304973, 267751, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304974, 267751, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304975, 267751, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304976, 267751, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304977, 267752, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304978, 267752, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304979, 267752, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304980, 267752, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304981, 267752, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304982, 267752, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304983, 267753, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304984, 267753, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304985, 267753, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304986, 267753, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304987, 267753, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304988, 267753, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304989, 267753, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304990, 267753, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304991, 267754, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304992, 267754, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304993, 267754, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304994, 267754, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304995, 267754, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304996, 267754, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304997, 267755, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304998, 267755, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1304999, 267755, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305000, 267755, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305001, 267755, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305002, 267755, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305003, 267755, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305004, 267755, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305005, 267756, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305006, 267756, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305007, 267756, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305008, 267756, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305009, 267756, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305010, 267756, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:51', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305011, 267757, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305012, 267757, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305013, 267757, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305014, 267757, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305015, 267757, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305016, 267757, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305017, 267757, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305018, 267757, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305019, 267758, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305020, 267758, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305021, 267758, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305022, 267758, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:00:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305023, 267758, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305024, 267758, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:00:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305025, 267759, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305026, 267759, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305027, 267759, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305028, 267759, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305029, 267759, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305030, 267759, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305031, 267759, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305032, 267759, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305033, 267760, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305034, 267760, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305035, 267760, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305036, 267760, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305037, 267760, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305038, 267760, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305039, 267761, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305040, 267761, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305041, 267761, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305042, 267761, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305043, 267761, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305044, 267761, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305045, 267761, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305046, 267761, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305047, 267762, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305048, 267762, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305049, 267762, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305050, 267762, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305051, 267762, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305052, 267762, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305053, 267763, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305054, 267763, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305055, 267763, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305056, 267763, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305057, 267763, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305058, 267763, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305059, 267763, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305060, 267763, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305061, 267764, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305062, 267764, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305063, 267764, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305064, 267764, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305065, 267764, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305066, 267764, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:23', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305067, 267765, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305068, 267765, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305069, 267765, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305070, 267765, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305071, 267765, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305072, 267765, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305073, 267765, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305074, 267765, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305075, 267766, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305076, 267766, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305077, 267766, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305078, 267766, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305079, 267766, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305080, 267766, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305081, 267767, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305082, 267767, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305083, 267767, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305084, 267767, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305085, 267767, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305086, 267767, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305087, 267767, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305088, 267767, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305089, 267768, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305090, 267768, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305091, 267768, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305092, 267768, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305093, 267768, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305094, 267768, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305095, 267769, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305096, 267769, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305097, 267769, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305098, 267769, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305099, 267769, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305100, 267769, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305101, 267769, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305102, 267769, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305103, 267770, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305104, 267770, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305105, 267770, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305106, 267770, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305107, 267770, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305108, 267770, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305109, 267771, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305110, 267771, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305111, 267771, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305112, 267771, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305113, 267771, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305114, 267771, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305115, 267771, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305116, 267771, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305117, 267772, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305118, 267772, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305119, 267772, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305120, 267772, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:01:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305121, 267772, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305122, 267772, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:01:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305123, 267773, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305124, 267773, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305125, 267773, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305126, 267773, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305127, 267773, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305128, 267773, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305129, 267773, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305130, 267773, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305131, 267774, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305132, 267774, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305133, 267774, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305134, 267774, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305135, 267774, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305136, 267774, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305137, 267775, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305138, 267775, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305139, 267775, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305140, 267775, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305141, 267775, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305142, 267775, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305143, 267775, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305144, 267775, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305145, 267776, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305146, 267776, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305147, 267776, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305148, 267776, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305149, 267776, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305150, 267776, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305151, 267777, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305152, 267777, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305153, 267777, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305154, 267777, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305155, 267777, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305156, 267777, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305157, 267777, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305158, 267777, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305159, 267778, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305160, 267778, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305161, 267778, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305162, 267778, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305163, 267778, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305164, 267778, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305165, 267779, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305166, 267779, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305167, 267779, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305168, 267779, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305169, 267779, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305170, 267779, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305171, 267779, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305172, 267779, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305173, 267780, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305174, 267780, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305175, 267780, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305176, 267780, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305177, 267780, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305178, 267780, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:24', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305179, 267781, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305180, 267781, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305181, 267781, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305182, 267781, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305183, 267781, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305184, 267781, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305185, 267781, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305186, 267781, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305187, 267782, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305188, 267782, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305189, 267782, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305190, 267782, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305191, 267782, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305192, 267782, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305193, 267783, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305194, 267783, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305195, 267783, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305196, 267783, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305197, 267783, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305198, 267783, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305199, 267783, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305200, 267783, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305201, 267784, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305202, 267784, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305203, 267784, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305204, 267784, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305205, 267784, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305206, 267784, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305207, 267785, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305208, 267785, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305209, 267785, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305210, 267785, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305211, 267785, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305212, 267785, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305213, 267785, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305214, 267785, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305215, 267786, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305216, 267786, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305217, 267786, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305218, 267786, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305219, 267786, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305220, 267786, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305221, 267787, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305222, 267787, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305223, 267787, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305224, 267787, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305225, 267787, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305226, 267787, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305227, 267787, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305228, 267787, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305229, 267788, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305230, 267788, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305231, 267788, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305232, 267788, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:02:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305233, 267788, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305234, 267788, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:02:59', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305235, 267789, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305236, 267789, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305237, 267789, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305238, 267789, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305239, 267789, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305240, 267789, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305241, 267789, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305242, 267789, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305243, 267790, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305244, 267790, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305245, 267790, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305246, 267790, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305247, 267790, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305248, 267790, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:05', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305249, 267791, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305250, 267791, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305251, 267791, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305252, 267791, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305253, 267791, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305254, 267791, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305255, 267791, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305256, 267791, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305257, 267792, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305258, 267792, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305259, 267792, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305260, 267792, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305261, 267792, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305262, 267792, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305263, 267793, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305264, 267793, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305265, 267793, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305266, 267793, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305267, 267793, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305268, 267793, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305269, 267793, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305270, 267793, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305271, 267794, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305272, 267794, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305273, 267794, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305274, 267794, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305275, 267794, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305276, 267794, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305277, 267795, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305278, 267795, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305279, 267795, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305280, 267795, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305281, 267795, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305282, 267795, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305283, 267795, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305284, 267795, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305285, 267796, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305286, 267796, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305287, 267796, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305288, 267796, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:03:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305289, 267796, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305290, 267796, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:03:52', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305291, 267797, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305292, 267797, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305293, 267797, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305294, 267797, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305295, 267797, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305296, 267797, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305297, 267797, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305298, 267797, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305299, 267798, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305300, 267798, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305301, 267798, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305302, 267798, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305303, 267798, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305304, 267798, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:02', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305305, 267799, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305306, 267799, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305307, 267799, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305308, 267799, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305309, 267799, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305310, 267799, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305311, 267799, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305312, 267799, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305313, 267800, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305314, 267800, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305315, 267800, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305316, 267800, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305317, 267800, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305318, 267800, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305319, 267801, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305320, 267801, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305321, 267801, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305322, 267801, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305323, 267801, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305324, 267801, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305325, 267801, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305326, 267801, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305327, 267802, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305328, 267802, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305329, 267802, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305330, 267802, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305331, 267802, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305332, 267802, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:16', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305333, 267803, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305334, 267803, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305335, 267803, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305336, 267803, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305337, 267803, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305338, 267803, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305339, 267803, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305340, 267803, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305341, 267804, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305342, 267804, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305343, 267804, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305344, 267804, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305345, 267804, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305346, 267804, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305347, 267805, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305348, 267805, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305349, 267805, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305350, 267805, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305351, 267805, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305352, 267805, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305353, 267805, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305354, 267805, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305355, 267806, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305356, 267806, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305357, 267806, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305358, 267806, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305359, 267806, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305360, 267806, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:32', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305361, 267807, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305362, 267807, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305363, 267807, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305364, 267807, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305365, 267807, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305366, 267807, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305367, 267807, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305368, 267807, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305369, 267808, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305370, 267808, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305371, 267808, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305372, 267808, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305373, 267808, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305374, 267808, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:39', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305375, 267809, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305376, 267809, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305377, 267809, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305378, 267809, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305379, 267809, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305380, 267809, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305381, 267809, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305382, 267809, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305383, 267810, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305384, 267810, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305385, 267810, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305386, 267810, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305387, 267810, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305388, 267810, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:49', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305389, 267811, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305390, 267811, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305391, 267811, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305392, 267811, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305393, 267811, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305394, 267811, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305395, 267811, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305396, 267811, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305397, 267812, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305398, 267812, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305399, 267812, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305400, 267812, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:04:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305401, 267812, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305402, 267812, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:04:57', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305403, 267813, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305404, 267813, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305405, 267813, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305406, 267813, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305407, 267813, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305408, 267813, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305409, 267813, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305410, 267813, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305411, 267814, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305412, 267814, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305413, 267814, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305414, 267814, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305415, 267814, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305416, 267814, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305417, 267814, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305418, 267814, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305419, 267815, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305420, 267815, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305421, 267815, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305422, 267815, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305423, 267815, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305424, 267815, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305425, 267815, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305426, 267815, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305427, 267816, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305428, 267816, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305429, 267816, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305430, 267816, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305431, 267816, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305432, 267816, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:09', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305433, 267817, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305434, 267817, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305435, 267817, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305436, 267817, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305437, 267817, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305438, 267817, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:11', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305439, 267818, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305440, 267818, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305441, 267818, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305442, 267818, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305443, 267818, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305444, 267818, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:13', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305445, 267819, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305446, 267819, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305447, 267819, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305448, 267819, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305449, 267819, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305450, 267819, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305451, 267819, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305452, 267819, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305453, 267820, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305454, 267820, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305455, 267820, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305456, 267820, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305457, 267820, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305458, 267820, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305459, 267820, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305460, 267820, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305461, 267821, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305462, 267821, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305463, 267821, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305464, 267821, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305465, 267821, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305466, 267821, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:25', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305467, 267822, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305468, 267822, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305469, 267822, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305470, 267822, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305471, 267822, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305472, 267822, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:27', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305473, 267823, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305474, 267823, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305475, 267823, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305476, 267823, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305477, 267823, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305478, 267823, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305479, 267823, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305480, 267823, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305481, 267824, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305482, 267824, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305483, 267824, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305484, 267824, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305485, 267824, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305486, 267824, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:36', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305487, 267825, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305488, 267825, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305489, 267825, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305490, 267825, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305491, 267825, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305492, 267825, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305493, 267825, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305494, 267825, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305495, 267826, 1, '08:00:00', '08:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305496, 267826, 1, '08:30:00', '09:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305497, 267826, 1, '09:00:00', '09:30:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305498, 267826, 1, '09:30:00', '10:00:00', 13, 13, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305499, 267826, 1, '10:00:00', '10:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305500, 267826, 1, '10:30:00', '11:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305501, 267826, 1, '11:00:00', '11:30:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305502, 267826, 1, '11:30:00', '12:00:00', 12, 12, 0, 0, NULL, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305503, 267827, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305504, 267827, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305505, 267827, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305506, 267827, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305507, 267827, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305508, 267827, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:45', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305509, 267828, 2, '14:30:00', '15:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305510, 267828, 2, '15:00:00', '15:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305511, 267828, 2, '15:30:00', '16:00:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305512, 267828, 2, '16:00:00', '16:30:00', 17, 17, 0, 0, NULL, NULL, '2026-06-12 15:05:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305513, 267828, 2, '16:30:00', '17:00:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:47', NULL, NULL);
INSERT INTO `t_schedule_detail` VALUES (1305514, 267828, 2, '17:00:00', '17:30:00', 16, 16, 0, 0, NULL, NULL, '2026-06-12 15:05:47', NULL, NULL);

-- ----------------------------
-- Table structure for t_schedule_info
-- ----------------------------
DROP TABLE IF EXISTS `t_schedule_info`;
CREATE TABLE `t_schedule_info`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '科室名称',
  `dept_id` int NOT NULL,
  `doctor_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '医生名称',
  `doctor_id` int NOT NULL,
  `reg_type` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '挂号类型: 0:免费 1:自费',
  `reg_type_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'his 挂号id',
  `reg_type_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `visit_date` date NOT NULL COMMENT '出诊日期',
  `visit_type` tinyint UNSIGNED NOT NULL COMMENT '出诊类型:  1:上午 2:下午  3:晚上',
  `begin_time` time NOT NULL,
  `end_time` time NOT NULL,
  `special` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否为专家号 0:否 1:是',
  `reg_fee` decimal(10, 2) UNSIGNED NOT NULL COMMENT '挂号费',
  `check_fee` decimal(10, 2) UNSIGNED NOT NULL COMMENT '诊察费',
  `total_num` int NOT NULL COMMENT '总号源数量',
  `remain_num` int UNSIGNED NOT NULL COMMENT '剩余号数',
  `interval_min` int UNSIGNED NOT NULL DEFAULT 30 COMMENT '间隔分钟: 30 60 ',
  `source` tinyint UNSIGNED NULL DEFAULT NULL COMMENT '来源(1-录入；2-复制；3-替班)',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态(0-正常；1-停诊；2-替班)',
  `create_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `doctor_id`(`doctor_id` ASC, `visit_date` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 267829 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医生排班信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_schedule_info
-- ----------------------------
INSERT INTO `t_schedule_info` VALUES (267522, '儿科', 311, '张淑云', 1174, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-03', 3, '18:30:00', '20:00:00', 0, 0.00, 0.00, 1, 1, 30, 1, 0, NULL, '2026-06-03 15:12:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267523, '儿科', 311, '张淑云', 1174, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-03', 2, '16:00:00', '17:30:00', 0, 0.00, 0.00, 1, 1, 120, 1, 0, NULL, '2026-06-03 15:16:29', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267529, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-10', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:51:45', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267530, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-10', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:51:51', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267531, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-11', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:51:54', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267532, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-11', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:51:56', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267533, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:06', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267534, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:08', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267535, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:11', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267536, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:13', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267537, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:23', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267538, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:25', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267539, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:28', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267540, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:30', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267541, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:34', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267542, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:37', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267543, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:39', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267544, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:41', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267545, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:44', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267546, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267547, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:49', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267548, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:53', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267549, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:56', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267550, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:52:58', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267551, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:01', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267552, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:03', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267553, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:08', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267554, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:10', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267555, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:13', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267556, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:15', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267557, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:17', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267558, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:19', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267559, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:22', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267560, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:24', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267561, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:27', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267562, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:30', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267563, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:37', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267564, '产后康复科', 282, '常爱娜', 1185, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-10 14:53:39', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267565, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:12', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267566, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:23', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267567, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:28', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267568, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:30', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267569, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:33', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267570, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:34', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267571, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:37', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267572, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:40', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267573, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267574, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:40:45', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267579, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:26', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267580, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:28', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267581, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:31', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267582, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:34', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267583, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267584, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:38', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267585, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:51', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267586, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:41:53', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267589, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267590, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:03', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267591, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:05', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267592, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267599, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:34', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267600, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267601, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:39', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267602, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267603, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:44', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267604, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:42:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267605, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:43:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267607, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:43:06', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267609, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:43:10', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267610, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:43:18', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267612, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:43:24', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267614, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:43:30', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267615, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:44:41', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267616, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:44:43', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267617, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:45:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267618, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:45:05', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267619, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267620, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:02', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267621, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:06', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267622, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:08', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267623, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:35', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267624, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:37', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267625, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:50', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267626, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:46:52', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267627, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:47:03', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267628, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:47:05', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267629, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:47:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267630, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:47:55', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267631, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267632, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:02', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267633, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267634, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:45', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267635, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:47', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267636, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:49', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267637, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:51', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267638, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:48:58', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267639, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:02', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267640, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:04', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267641, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:06', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267642, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:08', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267643, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:23', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267644, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:26', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267645, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:28', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267646, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:31', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267647, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:33', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267648, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:35', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267649, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:37', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267650, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:40', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267651, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:54', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267652, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:57', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267653, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:49:59', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267654, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267655, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:02', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267656, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:04', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267657, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:06', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267658, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:08', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267659, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:11', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267660, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:13', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267661, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:43', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267662, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:45', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267663, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:47', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267664, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:49', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267665, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:51', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267666, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:54', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267667, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:57', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267668, '产科门诊', 292, '许红利', 1049, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:50:59', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267669, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:09', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267670, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:11', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267671, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:13', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267672, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:16', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267673, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:19', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267674, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:21', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267675, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:23', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267676, '产科门诊', 292, '杨芳', 1057, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:25', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267677, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:34', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267678, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267679, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:38', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267680, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:40', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267681, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267682, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:44', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267683, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267684, '产科门诊', 292, '张治华', 1060, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:48', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267685, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:51:59', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267686, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:52:01', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267687, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:52:03', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267688, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:52:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267689, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:52:10', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267690, '产科门诊', 292, '马重霞', 1104, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:52:12', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267691, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:53:55', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267692, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:53:57', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267693, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267694, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:10', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267695, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:15', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267696, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:17', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267697, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:25', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267698, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:27', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267699, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:35', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267700, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:37', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267701, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:47', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267702, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:49', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267703, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:56', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267704, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:54:58', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267705, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:06', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267706, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:08', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267707, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:14', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267708, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:16', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267709, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:23', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267710, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:25', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267711, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:33', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267712, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:35', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267713, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:43', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267714, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:55:47', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267715, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:56:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267716, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:56:39', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267717, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:56:48', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267718, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:56:50', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267719, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267720, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:03', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267721, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:10', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267722, '妇科门诊', 293, '付丽曼', 1108, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:12', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267723, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:18', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267724, '妇科门诊', 293, '范淑芬', 1070, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:20', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267725, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:27', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267726, '妇科门诊', 293, '刘俊凤', 1134, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:29', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267727, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267728, '妇科门诊', 293, '马春雨', 1182, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:57:45', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267729, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:32', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267730, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267731, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:43', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267732, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267733, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:50', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267734, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:53', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267735, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:56', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267736, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:58:59', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267737, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:04', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267738, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267739, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:19', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267740, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:22', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267741, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:27', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267742, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:29', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267743, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:35', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267744, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:38', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267745, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267746, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:45', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267747, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:52', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267748, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 14:59:55', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267749, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:01', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267750, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:04', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267751, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267752, '妇科门诊', 293, '李淑敏', 1126, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 1, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:11', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267753, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:41', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267754, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:43', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267755, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:49', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267756, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:51', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267757, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:57', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267758, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:00:59', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267759, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:05', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267760, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267761, '儿科门诊', 291, '丁瑞丽', 1148, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:12', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267762, '儿科门诊', 291, '丁瑞丽', 1148, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:14', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267763, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:20', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267764, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:23', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267765, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:28', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267766, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:31', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267767, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267768, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:39', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267769, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:44', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267770, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267771, '儿科门诊', 291, '丁瑞丽', 1148, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:50', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267772, '儿科门诊', 291, '丁瑞丽', 1148, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:52', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267773, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:01:59', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267774, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:02', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267775, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267776, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:09', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267777, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:14', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267778, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:16', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267779, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:22', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267780, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:24', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267781, '儿科门诊', 291, '丁瑞丽', 1148, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:31', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267782, '儿科门诊', 291, '丁瑞丽', 1148, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:34', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267783, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:40', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267784, '儿科门诊', 291, '袁文婷', 1147, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267785, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:47', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267786, '儿科门诊', 291, '姚飞宇', 1099, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:50', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267787, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:57', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267788, '儿科门诊', 291, '赵敬红', 1156, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:02:59', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267789, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:03', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267790, '儿科门诊', 291, '田美丽', 1037, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:05', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267791, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267792, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-12', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:39', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267793, '新生儿科门诊', 284, '郭笑盈', 1193, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:44', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267794, '新生儿科门诊', 284, '郭笑盈', 1193, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-13', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267795, '新生儿科门诊', 284, '陈雪美', 1158, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:50', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267796, '新生儿科门诊', 284, '陈雪美', 1158, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-14', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:03:52', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267797, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267798, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-15', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:02', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267799, '新生儿科门诊', 284, '何元元', 1071, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:07', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267800, '新生儿科门诊', 284, '何元元', 1071, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-16', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:09', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267801, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:14', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267802, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-17', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:16', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267803, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:20', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267804, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-18', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:22', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267805, '新生儿科门诊', 284, '魏培元', 1064, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:30', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267806, '新生儿科门诊', 284, '魏培元', 1064, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-19', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:32', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267807, '新生儿科门诊', 284, '何元元', 1071, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:37', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267808, '新生儿科门诊', 284, '何元元', 1071, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-20', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:39', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267809, '新生儿科门诊', 284, '郭笑盈', 1193, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:46', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267810, '新生儿科门诊', 284, '郭笑盈', 1193, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-21', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:49', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267811, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:55', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267812, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-22', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:04:57', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267813, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:00', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267814, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:03', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267815, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:06', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267816, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-23', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:09', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267817, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-24', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:11', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267818, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-25', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:13', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267819, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:20', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267820, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:22', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267821, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-27', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:25', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267822, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-26', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:27', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267823, '新生儿科门诊', 284, '何元元', 1071, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:34', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267824, '新生儿科门诊', 284, '何元元', 1071, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-28', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:36', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267825, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:40', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267826, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 1, '08:00:00', '12:00:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:42', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267827, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-30', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:45', NULL, NULL);
INSERT INTO `t_schedule_info` VALUES (267828, '新生儿科门诊', 284, '朱凤', 1076, NULL, '04268c65-d749-4e31-9ffe-b79c157b38f1', '普通', '2026-06-29', 2, '14:30:00', '17:30:00', 0, 0.00, 0.00, 100, 100, 30, 1, 0, NULL, '2026-06-12 15:05:47', NULL, NULL);

-- ----------------------------
-- Table structure for t_schedule_replace
-- ----------------------------
DROP TABLE IF EXISTS `t_schedule_replace`;
CREATE TABLE `t_schedule_replace`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `schedule_id` int UNSIGNED NOT NULL COMMENT '排班id',
  `doctor_id` int UNSIGNED NOT NULL COMMENT '替诊医生',
  `doctor_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '替诊医生',
  `reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '替诊原因',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医生替诊表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_schedule_replace
-- ----------------------------

-- ----------------------------
-- Table structure for t_schedule_stop
-- ----------------------------
DROP TABLE IF EXISTS `t_schedule_stop`;
CREATE TABLE `t_schedule_stop`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `schedule_id` int UNSIGNED NOT NULL COMMENT '排班id',
  `reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '停诊原因',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '医生停诊表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_schedule_stop
-- ----------------------------

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `openid` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像',
  `sex` tinyint UNSIGNED NULL DEFAULT 0 COMMENT ' 性别: 0-男；1-女',
  `source` tinyint UNSIGNED NOT NULL COMMENT '来源:1：公众号 2：微信小程序 3：支付小程序 4：Android  5：iOS',
  `register_time` datetime NOT NULL COMMENT '注册时间',
  `status` tinyint UNSIGNED NOT NULL DEFAULT 0 COMMENT '0: 可用 1：禁用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `uuid`(`uuid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 175945 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (175835, 'dac55ab9fa7aaa7f8edd9f4350d71656', 'o20VDwfsUrwXARDQT8cGaw3BVodY', 'Z', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTIicy7icDpyoJMBicibUeMwiaqYJ3D7iaqiabwSOmuzdb7LKjzuUcMKfia7ws6ibweNoZP2eZeM16smhG4Dj6A/132', 0, 1, '2026-03-20 10:50:24', 0, '', '2026-03-20 10:50:24', '', '2026-03-20 10:50:24');
INSERT INTO `t_user` VALUES (175836, 'ea4322fd69e5ce6021b50715ec971a8b', 'o20VDwTbJ0WCXb8C1atRh2zSsepM', '用心。', 'https://thirdwx.qlogo.cn/mmopen/vi_32/WLofJh4MdlK1Z9gb5Oiarib7vAddWIM3kIplOfo8awEPJt6tNWOQ27DW7kf9jJMj6g1HoH98yibSyvEhPTMhh2KrAqNX3GKmG4UqGYPWsib8xBg/132', 0, 1, '2026-03-20 10:55:43', 0, '', '2026-03-20 10:55:43', '', '2026-03-20 10:55:43');
INSERT INTO `t_user` VALUES (175837, 'c8e3256613d71090501274e49fd8b58d', 'o20VDweFJP75P1rJSAbmhFMmK_eM', 'A.桂宾宾', 'https://thirdwx.qlogo.cn/mmopen/vi_32/gWeicRXQzz11rqcU55Oa55yZVhhicDuR9k0xicqmjL8U6M4nOQQ8riaYvX7nJBs9vP2rb5rUibwGNo5qTRSuZJynKeA/132', 0, 1, '2026-03-20 11:02:34', 0, '', '2026-03-20 11:02:34', '', '2026-03-20 11:02:34');
INSERT INTO `t_user` VALUES (175838, '8be7752dc1415e2c66c4b335e9716768', 'o20VDwZGevAQRteLQXjaL7xexwek', '华ᩚღ威ᩚ', 'https://thirdwx.qlogo.cn/mmopen/vi_32/fzDEniaatdhFhBM0R2xMUEnHzcrLC7KI5UowueEQv7swwuluMjvrWDSP22M9Bdx6ILPUicvqRiavGd7o2icfFjkHDl8AZjd44Q0CiaQPA8SsXmQI/132', 0, 1, '2026-03-21 09:59:02', 0, '', '2026-03-21 09:59:02', '', '2026-03-21 09:59:02');
INSERT INTO `t_user` VALUES (175839, '104a69a772e460824f0dcb395f8b601c', 'o20VDwQN7-NgyOyYSoXKQ2OZm25Q', '🇨🇳', 'https://thirdwx.qlogo.cn/mmopen/vi_32/IffFx96tT0yuialt4y37RWMm7mwAjUFr3GmDFVh5YYe30CePjGxJXYDDRYPrdLJuR827olVhoSplCdftB3Eoo3OZ1ULJpDtDibLr1qvPg4gJg/132', 0, 1, '2026-03-23 09:38:32', 0, '', '2026-03-23 09:38:32', '', '2026-03-23 09:38:32');
INSERT INTO `t_user` VALUES (175840, 'fbb100057912899d7fe6be9e00cbb47e', 'o20VDwVJw9gs49Bq_OzdPkADDLc8', '玟玟', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTLvlwicFIhWEc51qc6382Tee1OgJPBicm2yCMwldMjZPL8ISEtxiczzvMgb7rnfT7d0mkWYZxxWo0OxA/132', 0, 1, '2026-03-23 10:19:04', 0, '', '2026-03-23 10:19:04', '', '2026-03-23 10:19:04');
INSERT INTO `t_user` VALUES (175841, '20256ebe5d4880ea57512aa8fd7e3ec3', 'o20VDwQZUXEAojcoOtolspYFBJ-w', 'Aa luo', 'https://thirdwx.qlogo.cn/mmopen/vi_32/2oeAEI6EPAgbkZCEqwVrN3WJtfdXtW6A3SU1qzPvH7DRicfGA3RNn6yNQa147aws0U0GGuWqGloxLzpFssE5PcqEcY4ricPMtNTwcSYRBk5BI/132', 0, 1, '2026-03-24 19:25:40', 0, '', '2026-03-24 19:25:40', '', '2026-03-24 19:25:40');
INSERT INTO `t_user` VALUES (175842, 'fa9a235fd335c9b8e874ce81ead09fbc', 'o20VDwXLOY8Lh8AYXRJLvUvdpCQ0', '⁰ᯅ⁰', 'https://thirdwx.qlogo.cn/mmopen/vi_32/hQoOP719jao4ichicuFYib2laXH7z2e7cbF744uibSz06c87RrQOOYQg6JWBqEry0mT5L8ZPJqIrIeaSObl2QhibGb4GYBeFFjGB2VT5TdHrSpRY/132', 0, 1, '2026-03-25 08:32:48', 0, '', '2026-03-25 08:32:48', '', '2026-03-25 08:32:48');
INSERT INTO `t_user` VALUES (175843, '10b75c81c6f6e57b14d42c9a0c17c018', 'o20VDwXVQWVxigQ-ZpFTlXEsVJCI', '小王同志', 'https://thirdwx.qlogo.cn/mmopen/vi_32/S81GsQHH2s9F6ZfQK5JcylvGrevpGyDRMbs97T6pEfqEt6yiasbkicuj2Te6EnZ9kpJNwcHFbZMkcfBOK2s7kuaLs8MHUwS3rCnYmJMjK9ha4/132', 0, 1, '2026-03-28 21:01:30', 0, '', '2026-03-28 21:01:30', '', '2026-03-28 21:01:30');
INSERT INTO `t_user` VALUES (175844, 'fd4031fc39aadbfe687ed2957ab921b5', 'o20VDwR7BfpJJMaqGqMSQOY7TkO0', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLBERd4bjDYv7T3yFvXHxibNfib1VBpWP2Elys01CxmByyqonkE1Fm57DsiaWMCffIRTWHqeMibgDYR1TQ/132', 0, 1, '2026-03-28 21:52:58', 0, '', '2026-03-28 21:52:58', '', '2026-03-28 21:52:58');
INSERT INTO `t_user` VALUES (175845, '780bd87d0de432db764815caf1f0b12a', 'o20VDwZgpPN-DR69GjSxVyYoiNNY', '雪碧妈', 'https://thirdwx.qlogo.cn/mmopen/vi_32/H08kKE0b2BxaPqgQRqb9SSljBcN5lyEEet6NicP25J1rjEobcLGahgAm1gznQlIAfiaWk5VyeDqyGVcxRb2mICsJHGsmo0icdQQ8neeicyiaPSUg/132', 0, 1, '2026-03-28 21:53:09', 0, '', '2026-03-28 21:53:09', '', '2026-03-28 21:53:09');
INSERT INTO `t_user` VALUES (175846, '9af7f55173a73aca9ba21ca6f119ecbc', 'o20VDwXvsDDKb9Qe59bMEY70wuEA', '果丹皮狠甜耶🍓', 'https://thirdwx.qlogo.cn/mmopen/vi_32/WTocuibah8Ngva9wufGp1RvLjr4hlxibehCiccAJibG5DwVxIASuGSSMmytDLrtpo7hysicEyGmzLWHZ6S3HOsDnU1GQ5gTAsoLb5HZZcMRohXpA/132', 0, 1, '2026-03-30 14:47:08', 0, '', '2026-03-30 14:47:08', '', '2026-03-30 14:47:08');
INSERT INTO `t_user` VALUES (175847, 'e1cea998eaf357c18eb30cd8499f5139', 'o20VDwbuXJfj--nk_0yOy5wxmXRs', '💞ℒᎭℯ⃝曼💕࿐', 'https://thirdwx.qlogo.cn/mmopen/vi_32/W2ibaT9TLqJOTy8mt2mcT5hvhVITfNy8WUbnVeSTe9EA1ZTgX03IoRYnNTVeT9qXcqAvUu6GIreia6nEvBSw736Z8HmtJzlaPic83YEfh34558/132', 0, 1, '2026-04-01 16:32:14', 0, '', '2026-04-01 16:32:14', '', '2026-04-01 16:32:14');
INSERT INTO `t_user` VALUES (175848, '02d780ebb99491e44b37f68afbacb071', 'o20VDweCTI7z7-aqmkem0b3GjB1k', '💫 李娜娜', 'https://thirdwx.qlogo.cn/mmopen/vi_32/PiajxSqBRaELZd8SrZMob7cbzZl4xgboXrtJKzqAPyticJyzIJ4KrQWMkup4rwIlmQHNVT5voBkexib693SpdLhwWk5OXxGBNjBGBa6EAsdZUrjSNbDibKpJhg/132', 0, 1, '2026-04-01 19:39:58', 0, '', '2026-04-01 19:39:58', '', '2026-04-01 19:39:58');
INSERT INTO `t_user` VALUES (175849, 'fb0b0bbeecf5010443019005bb3e21b6', 'o20VDwT_R5hcax2W5xMg7z2dhQ4Q', 'G.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/33s6TR5ngOq6iaHkJiaN5ptmpeARsvia3b4nQJ9DxVxdzPg6iatz8PpuKt77DBDgzcYQa4NR7iczjaWdhSPnhH8srlKFQDKBHCIqGchE3soUt1zI/132', 0, 1, '2026-04-05 00:22:39', 0, '', '2026-04-05 00:22:39', '', '2026-04-05 00:22:39');
INSERT INTO `t_user` VALUES (175850, '33dd55be4c2db932f5ecc858225fcc3e', 'o20VDwc_CimHGC5iOl5FCQ-X5ZEY', '云龙', 'https://thirdwx.qlogo.cn/mmopen/vi_32/DYAIOgq83erH6sh6EFnIh9DQ0pBVibkT6korVduQPo0MSQRkXabxJZxP72Lx1ccegshiaiacoJeXTH34zZvqtvhnQ/132', 0, 1, '2026-04-07 09:11:03', 0, '', '2026-04-07 09:11:03', '', '2026-04-07 09:11:03');
INSERT INTO `t_user` VALUES (175851, '9174bc4bbf9ef50c29fe25ca7c4049c1', 'o20VDwYQYyOF3zdgHO3iG6BaKhkY', '🙉🙉🐢📿羙伢丶', 'https://thirdwx.qlogo.cn/mmopen/vi_32/GpWDwBPjdjGgicupOVLIDKAkiaq5MAKMT5icj0wSnPB4IicfERP1cz8nobnIm7iaHCS8Cic4XSqY2fZ49QXLyIxDMcHKrbzxCuHyWiaJicacxKIozBU/132', 0, 1, '2026-04-07 09:18:49', 0, '', '2026-04-07 09:18:49', '', '2026-04-07 09:18:49');
INSERT INTO `t_user` VALUES (175852, 'd09916e763087706130f3960810065eb', 'o20VDwal2QPHw0h5AY1gquRRYYiw', '.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/wx3b6rfTkvwjYyeG6VkscNSckJCUeDzhoP1icc3sZbOMaDHhsm3gGktxiaOsyRzURafBX1bibMicTRBWU5qvhDDuGR1SdeDnBhLYDmTPUbCJuuM/132', 0, 1, '2026-04-07 13:13:11', 0, '', '2026-04-07 13:13:11', '', '2026-04-07 13:13:11');
INSERT INTO `t_user` VALUES (175853, 'ea481ccd47437e0d82d1d2eb46198c6a', 'o20VDwQDIDi4pZhuJ5trSKWnKKTM', '道義', 'https://thirdwx.qlogo.cn/mmopen/vi_32/13pGgia9RQYS7OHaurcCiczxcLdXiaODTVuuyXFT4E7Uo1G2YDbQHV538YG1SiayzM24dDyYa2gAEoiaXghSAHShXdvbmYa3hmhtH0khpVkWSqJc/132', 0, 1, '2026-04-08 10:49:01', 0, '', '2026-04-08 10:49:01', '', '2026-04-08 10:49:01');
INSERT INTO `t_user` VALUES (175854, '9d1fae4564461a23d719bb177f8347ba', 'o20VDwW27tflcgO9RPsOkANKuLlU', '犯困嫌疑人', 'https://thirdwx.qlogo.cn/mmopen/vi_32/1AwhiaJxicoBgz2AxfGPW4bV3Wia8jCTIl7picCHJyVzsHcyAWSXhia7L9EkfdX5aHnDEZUMUISOCBpxeP0tYqMPQUIYOEGPlRczibZNLibaVsAiaME/132', 0, 1, '2026-04-08 11:32:35', 0, '', '2026-04-08 11:32:35', '', '2026-04-08 11:32:35');
INSERT INTO `t_user` VALUES (175855, '3be31e7a660b36bb9f6bcebd67321357', 'o20VDwW1WYGb1ZojuF336EYg2xrQ', '汇光餐饮～（全国加盟）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTIsd0xmWqlG8oIuq6Om3As9uIicJXpJ2eUcDKB8bDbQz7YEgmlkeBVDezyibicQ2jlpGiciaqoic15n2Q9A/132', 0, 1, '2026-04-13 09:30:08', 0, '', '2026-04-13 09:30:08', '', '2026-04-13 09:30:08');
INSERT INTO `t_user` VALUES (175856, '66d756675f486af30bb847b0fbd82021', 'o20VDwS9z78_CxWENX5NmDRHHkuI', '冰凝', 'https://thirdwx.qlogo.cn/mmopen/vi_32/vLcy2OH8iayfHp7rPHDecrI8YhtQmTSwzjK4UCpYobQyFQoWu0w6uh3Mic2Iiat7RgDwsSG8vHABBGFtj64F9Fv4q7YREQ1ry2UT1I1IzDu0Xg/132', 0, 1, '2026-04-13 12:55:39', 0, '', '2026-04-13 12:55:39', '', '2026-04-13 12:55:39');
INSERT INTO `t_user` VALUES (175857, 'e4a7c8df90207b71f4f0c960fc6bf67f', 'o20VDwfaB5LDM8Kw5yMO3UOPJXoE', '巷尾贩鲜鱼', 'https://thirdwx.qlogo.cn/mmopen/vi_32/PiajxSqBRaEKtAcwYrd23jaCGDnP9ElDf2eLYZRUTyLsVSpfBEzWndAWmeESfiaUaZzvUF1RN5TmKQfCAclp64ibaET6a3DlzvHjy1Rx7wGZiaEPfQaObPmKrA/132', 0, 1, '2026-04-13 16:49:17', 0, '', '2026-04-13 16:49:17', '', '2026-04-13 16:49:17');
INSERT INTO `t_user` VALUES (175858, '35d831aed2f266b26c37a89162a5e138', 'o20VDwbBrwf01JuTrKyqqP_3jAmE', '固本培元', 'https://thirdwx.qlogo.cn/mmopen/vi_32/gpXqLSKFfSBZ67ALrdojDqpxDP7n7XYfNU6Nc20Qia2EnF9b7uF5CTkp5mEVojhw4WbEkhl4aovzicwQqwnXDpX9PunUBAMQmJ7yb99FytH1Q/132', 0, 1, '2026-04-14 12:57:39', 0, '', '2026-04-14 12:57:39', '', '2026-04-14 12:57:39');
INSERT INTO `t_user` VALUES (175859, 'b1bec284a4247403ee60035c1993303e', 'o20VDwXFtL38r6AKVdh6w9MIx9pE', '好大一头鱼', 'https://thirdwx.qlogo.cn/mmopen/vi_32/MMNzHaiaRNKtSnciakFyGCC5X8GUOoRQkp8gaP53RicmEiafze2y4fdnPyicr38DxuDHyODlnibw9WDwobnQnwYyjyDR63CFjPQB82kcAn2gcfZ6c/132', 0, 1, '2026-04-14 14:33:28', 0, '', '2026-04-14 14:33:28', '', '2026-04-14 14:33:28');
INSERT INTO `t_user` VALUES (175860, '8e840b1a10114951be16578b0db3e868', 'o20VDwTIGzXHS2u7qMD67OPFLlWk', 'Coisini', 'https://thirdwx.qlogo.cn/mmopen/vi_32/AAy1hhDj1ZZfqYG0nQw2awWWTya8NykI8IwUHicBhRTVZ0KRebYXCHZt9pv9iau25EZobZoMuorSMiczUsD8yH303gacjS8BGsHsndI5WBJFR4/132', 0, 1, '2026-04-14 15:30:47', 0, '', '2026-04-14 15:30:47', '', '2026-04-14 15:30:47');
INSERT INTO `t_user` VALUES (175861, 'd773a6e70c6d661f93cb3ad6fca0b062', 'o20VDwS4rb5_AtVD5cyOIXBlHaXY', '安安🌻', 'https://thirdwx.qlogo.cn/mmopen/vi_32/xnw4F890DGr9ddBoqsAvAA0j0scibBgDhicKGKdKu67PAiawqGJoicickbVwSiaaGsSpz3lXnEibArp89NKQORROsTGI7D81ia8Mx6g2KwKxGGC4yh4/132', 0, 1, '2026-04-15 16:29:37', 0, '', '2026-04-15 16:29:37', '', '2026-04-15 16:29:37');
INSERT INTO `t_user` VALUES (175862, 'fc20d4aa79d1f7cf9d8a64ba7bb72ad4', 'o20VDwUGDWbfeHbfO79ZO9mG2VeI', '鱼头星星', 'https://thirdwx.qlogo.cn/mmopen/vi_32/UFAqiaEiafHKX4rzxuBuibnPXA7WF6Iaqib48Iw7B3t3UsUortjThFeHwamZYAicjCqdrvibqKF2sIugVhArWfWviabn8PONhgOcY1uYaibhicWoJBpA/132', 0, 1, '2026-04-16 09:37:16', 0, '', '2026-04-16 09:37:16', '', '2026-04-16 09:37:16');
INSERT INTO `t_user` VALUES (175863, '2865e82c3719cd270ed1316ce8c88328', 'o20VDwT6JIUQkXlYscbSw7g1u-2w', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLDicbomuAEjxrx2uY8Ygwia3mcxib54yTrVfzzhFjSPjB5z1oPRdP1qT3OIRy4f9Fv6YhRXluKTWyJ6w/132', 0, 1, '2026-04-16 11:17:03', 0, '', '2026-04-16 11:17:03', '', '2026-04-16 11:17:03');
INSERT INTO `t_user` VALUES (175864, 'b5e1a04c8b4e1132ef6bcfd4c75ec9d2', 'o20VDwdAg-q1H1wCGtzk-fJqTYYc', '偏爱 ', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLA8uwGx95cHcyIlkUEnbdaFUwA3JI0o9uibcfGJ8wy3EsVKevthl88icXJd15tKsLz7kEG6rzMWhdCw/132', 0, 1, '2026-04-16 11:17:14', 0, '', '2026-04-16 11:17:14', '', '2026-04-16 11:17:14');
INSERT INTO `t_user` VALUES (175865, 'c199645891ed9b08b0f43037d973c924', 'o20VDwWbQbOXScEGM-qAYqaiIHCI', '🌸', 'https://thirdwx.qlogo.cn/mmopen/vi_32/g7l7gOUVX8aKyaCPhN3jkvkhDhgRMeZ9Wqiaibrya5BRFlStnv5mTm8LSu5Pnkc1wmfZ8LCbCkjQ2EQ9we1s6LuRI0PUo9ibdIkYwJK0RbV170/132', 0, 1, '2026-04-19 14:52:59', 0, '', '2026-04-19 14:52:59', '', '2026-04-19 14:52:59');
INSERT INTO `t_user` VALUES (175866, 'cffe66ebc2187a7a64cbf83bfc3cfda1', 'o20VDwQ8jDVQ1QLBx0fXSzn5wTXA', 'Lu', 'https://thirdwx.qlogo.cn/mmopen/vi_32/l3PkpeABtg7wqQsaVB7GqglkQ36VzY8G1xDlNC93knj0pCHHrKDC2P89cGENfLxAx4EoNx0ibvUyUBibpY7N5eBxArOysCvdYOaSWNh7twtSo/132', 0, 1, '2026-04-19 21:59:13', 0, '', '2026-04-19 21:59:13', '', '2026-04-19 21:59:13');
INSERT INTO `t_user` VALUES (175867, '013bf5335aae0cf5a49d2b57e57c98ed', 'o20VDwUNE4nFXoFg1QJ1MWnsZiZk', '喜歡😘', 'https://thirdwx.qlogo.cn/mmopen/vi_32/xnCXLvFQxhrMQgyhgPXFib08vfhvrYtRp8eEAlFHNpxz5UN6xREiakfadicuI4DKCV2hxVibIpDqicHeJUAiaIHkQO5fibWHg5tekXqWNJ3ibQO9Hic8/132', 0, 1, '2026-04-20 09:16:10', 0, '', '2026-04-20 09:16:10', '', '2026-04-20 09:16:10');
INSERT INTO `t_user` VALUES (175868, 'a34f05821766b8d4b4d02ce8d1370e2e', 'o20VDwaDaROIaaRVheTtgg7-Wf-c', 'ᥫᩣ．', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Px9LUADUDTFibFYOiaNQZzu3ZejviaKrlSDaiaacibrh1nySluWRvK8DQb2oia8qpaN72XhgS1Ieo1xx13nwQibDEmxY4deQqd28dDeAXJRJlxxtTw/132', 0, 1, '2026-04-20 16:11:49', 0, '', '2026-04-20 16:11:49', '', '2026-04-20 16:11:49');
INSERT INTO `t_user` VALUES (175869, 'ec644e32ef07369711280d79da579d9e', 'o20VDwRQxrzVRVYtHX3oJQSde6tc', '诚.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/TTE6C3iaicGhf9ficFRdYOd0SiaRJ1JbRIjyiaiaZDILTyBQgZ1JQriaPzhfSFHUmk3VCz35fkBkgaq3Jqo6RvEm8diafg/132', 0, 1, '2026-04-21 19:31:11', 0, '', '2026-04-21 19:31:11', '', '2026-04-21 19:31:11');
INSERT INTO `t_user` VALUES (175870, '302518118ca5874854866a351f422ca6', 'o20VDwbQzB1Lk4zil6lFG__m5z5Y', '心有阳光', 'https://thirdwx.qlogo.cn/mmopen/vi_32/zNeic2EKwapMm49wyzf7PYCjY7yKnjFziagCIqAic8LoU88jiazVFEkmhZ7vImiaKS35vQZGr2ohTFAiaIeAGibGtcDVQ/132', 0, 1, '2026-04-22 10:36:06', 0, '', '2026-04-22 10:36:06', '', '2026-04-22 10:36:06');
INSERT INTO `t_user` VALUES (175871, '8b83e031b09f1b7f528a67077baafd5e', 'o20VDwc5HhoACVyDpEDL0AV8nVHA', 'S.🦋', 'https://thirdwx.qlogo.cn/mmopen/vi_32/GXib6lR8hsAaQ0D6lzX1FEu7a1KsQQtjd4r63JxScT82anaU8bbU6g9zv6D9iclDJwJ53WNqRa6VS6FGKCp8wLcp52icDU6G9gYb7ia49ib31LZs/132', 0, 1, '2026-04-22 23:09:00', 0, '', '2026-04-22 23:09:00', '', '2026-04-22 23:09:00');
INSERT INTO `t_user` VALUES (175872, '5d39741a5cfb00b14096e5e3df4ba4e0', 'o20VDwdIZTk81ASmVPtAdQgBg3Es', 'kk', 'https://thirdwx.qlogo.cn/mmopen/vi_32/CpXia9BJODwZ5v6IIZgPLAVG4Biba9VGThPNMGIibdbqY2eCp44fic6ogLicBLKG7QOibvficSWRg7Y5A7aPeQ8UyUHNTeUicaANshuQakRY4oEBnJY/132', 0, 1, '2026-04-23 23:14:07', 0, '', '2026-04-23 23:14:07', '', '2026-04-23 23:14:07');
INSERT INTO `t_user` VALUES (175873, '70ff98109fd94567740d7dd19d3eb742', 'o20VDwWHAp3lKv0zuYfJ4OyTIr9E', '简单', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ro9hsROD5D3q7K0m8sPxacGvMMWIGicQMWJWF7OL9l9lohXP9iaEZvyzDs7CMV7ZmJ3tic2NL0XJ0IY1Y3NOOoGsTicPjetLkmfwYSH3qDicLu3Q/132', 0, 1, '2026-04-25 15:04:59', 0, '', '2026-04-25 15:04:59', '', '2026-04-25 15:04:59');
INSERT INTO `t_user` VALUES (175874, 'f364ce8cc4da975865bc5ca37443e118', 'o20VDwUInR_ioeJCDdHxv1LJCbqU', '婞冨の这缎情', 'https://thirdwx.qlogo.cn/mmopen/vi_32/PiajxSqBRaEJoryAqXpVmoRgJ5nMKdricia9HFqmOichgaljUDVYmDKfME4cbCnJYBbIRF55ia8lg9ECgCiaQTUs2ybdZOBtdS2gphaxicicVQ3XC7c569jN13Z4jg/132', 0, 1, '2026-04-26 15:13:46', 0, '', '2026-04-26 15:13:46', '', '2026-04-26 15:13:46');
INSERT INTO `t_user` VALUES (175875, '781624901b87fddf79bd0b357bcdd66f', 'o20VDwem3zJkQaW_tgUoUlI-QCho', 'ouo', 'https://thirdwx.qlogo.cn/mmopen/vi_32/sPKlUGmy9ic5jLrpyBrSVp5mR4HAPQgglvib03WHaKhNDYmGib5EGbG1aN0xJ3QOGrhsIH6fmXKrfYfO535DnvvOdJdUwYbSV3dz2UFBLISicE4/132', 0, 1, '2026-04-27 02:48:53', 0, '', '2026-04-27 02:48:53', '', '2026-04-27 02:48:53');
INSERT INTO `t_user` VALUES (175876, 'eac859e9ee286e737253ef1e2c7f3e8a', 'o20VDwddPO4miKDP9WHtk92Ub0XQ', 'YOYO曺（全屋石材定制）', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTKJzZ2mgIibI3p5FIj9ddsJxuJo1SB9IUzcfVX4HQFNibh16LxZibvjqeicibjXIweDa4GxddK5nMUibfAg/132', 0, 1, '2026-04-28 09:37:18', 0, '', '2026-04-28 09:37:18', '', '2026-04-28 09:37:18');
INSERT INTO `t_user` VALUES (175877, '2fddad38fb02cb7d938ef746323839eb', 'o20VDwbm_fu7dKStVrz8iMnS5HdM', '🍬', 'https://thirdwx.qlogo.cn/mmopen/vi_32/EUk4XjlRndUgRoEHibKjrjK73miaibcvYHGdlqNLXsDworww8vzTep1EKibND4k1MKpeX5NRQlib0TtY7S491dNWTiaQ/132', 0, 1, '2026-04-28 12:40:24', 0, '', '2026-04-28 12:40:24', '', '2026-04-28 12:40:24');
INSERT INTO `t_user` VALUES (175878, '9c7bc2b90ff8cb66de7128347168c1a8', 'o20VDwafUemlReWj4ZK1BeF_WpFQ', '石坤', 'https://thirdwx.qlogo.cn/mmopen/vi_32/SPs38cwRr8cZOw03Lw32hLSvDyCALHmXlfhSHWAmzrzgeUVAW2OLwVAe4UwUxtQ8iasJ1r42QwF7sNe34vFLwWZicvgHT33bJbeEql9icmxYbM/132', 0, 1, '2026-04-29 11:18:03', 0, '', '2026-04-29 11:18:03', '', '2026-04-29 11:18:03');
INSERT INTO `t_user` VALUES (175879, '4685fefc7139be0fadcb4ad9be1cf2d1', 'o20VDwTn-s7g-1Ospfzh77XOw5Ug', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLCqS76oqop9Uicib1htuCux6Uty3oBXgQdxdanJdyKd6tNhRz1UMe5Lr2gciaEfYnI4SCqYvZU7M4J8w/132', 0, 1, '2026-04-30 09:06:52', 0, '', '2026-04-30 09:06:52', '', '2026-04-30 09:06:52');
INSERT INTO `t_user` VALUES (175880, 'dfa340f92061a2b5060283b7438049d5', 'o20VDwfCLOJ7dhRSt03cZqB1ob-g', '康康&丁康锦', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTKj0aQyUFpMKjdibAHWVKZjFpTrw9ntdatmsLZFuGicDPhibyUcj5yK6uUYKib9Tus5pYMd1osUATjoHw/132', 0, 1, '2026-04-30 10:41:38', 0, '', '2026-04-30 10:41:38', '', '2026-04-30 10:41:38');
INSERT INTO `t_user` VALUES (175881, '98cbebd07d7c9de16aac852a47d2c87c', 'o20VDwaCFjBifndUVToKOTkVrKmA', '李瑞', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTIKcZJkGjocTvbvCvm0tcjj3gFYwKGzMlC5baZAIicALNKdnvUibsV9nM9lMFfjlolCom3rM5erHktA/132', 0, 1, '2026-05-02 11:59:14', 0, '', '2026-05-02 11:59:14', '', '2026-05-02 11:59:14');
INSERT INTO `t_user` VALUES (175882, 'c2422d861b3bd969bfa43268824def23', 'o20VDwf5JlOUyIwxhzi8FwdwaiTc', 'A波', 'https://thirdwx.qlogo.cn/mmopen/vi_32/5CiaoDhIopQk9TjEdUKkZLcAEoxxlCrMPPSFOTUW6HoHJlsGsKOWgB0emncMs7Yx5dZ2wW9QFtNtca3WYdFed0whfjiaiaoK1jUhd7UxWACAfE/132', 0, 1, '2026-05-04 11:43:23', 0, '', '2026-05-04 11:43:23', '', '2026-05-04 11:43:23');
INSERT INTO `t_user` VALUES (175883, '7433596c5270d7a0ee24cffb7d1ab5ea', 'o20VDwZPnkoAn56i_0OpMhKgJdfw', 'A向着太阳迎着光', 'https://thirdwx.qlogo.cn/mmopen/vi_32/1R7kkC2oiafaLGDw16fQCib4lgZYQnlq7W7AGdJClncuRZNqZ8O1fhWpr162tj7ibE29BzG6O06j8YdPVqicSoCKPSWLjXwfEbLYTpGBpibykYXE/132', 0, 1, '2026-05-04 11:43:59', 0, '', '2026-05-04 11:43:59', '', '2026-05-04 11:43:59');
INSERT INTO `t_user` VALUES (175884, 'd2c2a806cddd2372d352908d9457a4f3', 'o20VDwZgKBKokOOnGdfyDhr0q0-c', '.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/tqSN8Bycq7LZmpTfSoEV3gchosHQqP94qwWRf5UHZyicU8clnMP4QCcDxNnwNhicQptrHmQ1ia8KpcUb7gJ99icjvpZ9DOH2Rzbdl970d1qWStY/132', 0, 1, '2026-05-04 12:56:35', 0, '', '2026-05-04 12:56:35', '', '2026-05-04 12:56:35');
INSERT INTO `t_user` VALUES (175885, 'a507885ff62e26d05dea7e89b3fc5f1a', 'o20VDwQ88E4xQuaZ8u_NhCaM4jLc', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLDyNeoBTzFibArSBtiaZL6fD1YdWzTQGju084ju5dyEPJYoOCvgNokEazKnFk0WWh2sWaOzue4jsFvA/132', 0, 1, '2026-05-06 23:19:40', 0, '', '2026-05-06 23:19:40', '', '2026-05-06 23:19:40');
INSERT INTO `t_user` VALUES (175886, '99c89836fdd2ced1963e5edc679dd471', 'o20VDwdE_EU7Aj00is_fn7BtT0ps', '👑陆艺👑', 'https://thirdwx.qlogo.cn/mmopen/vi_32/5eKW05RtZovFukicCIkicWjP6Jx4o81X3EKibXia4FK4A76cfNsHdsia8jYibSGMJia4obKOe5QnZ4C5BTMytBg3fDLN59OJBdu4I8bQPRPzXVOIE8/132', 0, 1, '2026-05-09 13:47:29', 0, '', '2026-05-09 13:47:29', '', '2026-05-09 13:47:29');
INSERT INTO `t_user` VALUES (175887, 'c29cf9f7611967279584819a7cba7e3b', 'o20VDwSHYOGwj1S-ZruxmrsvYjxY', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLBoMlaDcGOXuLEs2eLkSYPNoI1zCd7e4BwyfKgpRd5TDbm36JLNPsd16jOxUnCwtjtIf1KYweR2Jg/132', 0, 1, '2026-05-11 11:32:32', 0, '', '2026-05-11 11:32:32', '', '2026-05-11 11:32:32');
INSERT INTO `t_user` VALUES (175888, '66a322ec1769a66ec71c2233767f66d3', 'o20VDwVdTZ0BKIjrh8TQwAmx5ydk', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLD2csx9J5D6EXa0icy1tOuXNfhQmpEsDxib8QibHGpbV3hNlx73zMabcTsLLuwaBpMT96jSibTKZgdl2w/132', 0, 1, '2026-05-12 08:04:59', 0, '', '2026-05-12 08:04:59', '', '2026-05-12 08:04:59');
INSERT INTO `t_user` VALUES (175889, '1443ad58320747e5c33f1162198274b2', 'o20VDwcmQreUhaGUPtXE9wI5vp84', '.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ibgU0ZnzFOLicTBRob8OQ1icYsX9D43UhXWhguVQhFGb0L973UzLrKRrSmTL3ibAIxUIGCpuZA7nte6HVnsfZE3R7g/132', 0, 1, '2026-05-12 08:05:06', 0, '', '2026-05-12 08:05:06', '', '2026-05-12 08:05:06');
INSERT INTO `t_user` VALUES (175890, 'eaeb193898b9981e22f46a1ca89b0db0', 'o20VDwSwKBAbidZNHhUQZq8t1zDE', '健康温泉洗浴中心', 'https://thirdwx.qlogo.cn/mmopen/vi_32/P2rXleBYAVFjTt8icKYd3zwuOu0QueZVcg3WJhTDHk6icgKXCic4ofp6VbWvKh5CKia81VFiaot8513pkkjcNaRdCJA80xZZ9VaRY4NbfQKjjiaicE/132', 0, 1, '2026-05-15 11:39:04', 0, '', '2026-05-15 11:39:04', '', '2026-05-15 11:39:04');
INSERT INTO `t_user` VALUES (175891, 'e1bd351fc6d25a4a74e2ed53a2928261', 'o20VDwYQJfr0mVeiwXJET5k2ZCpA', '心狠手辣', 'https://thirdwx.qlogo.cn/mmopen/vi_32/qQMH0SbwhmkkiahiarkvF6J3KLurcXWW7upnwzh3M4SbGKPDc0F1SKaAFk4AkicP9vfvqoDgLflFibiad1adycgTlRz7OYWvTkhymtpyvwSsXhQY/132', 0, 1, '2026-05-15 21:20:20', 0, '', '2026-05-15 21:20:20', '', '2026-05-15 21:20:20');
INSERT INTO `t_user` VALUES (175892, 'ebfddce3dc042d6d6d7bc8100f82cff3', 'o20VDwSGK7ZLhCjEQFf10Lo2jvJo', '🍒', 'https://thirdwx.qlogo.cn/mmopen/vi_32/tZ5IpHORm4dlmUkR1579HG1lTOFbtooibEnM8QAD2BuxcHsibxoGJI8GqmL4TKq9icRbuediabakJbZMrFibFTQcOLjf8FRkMdSI6gjRLYSoYba8/132', 0, 1, '2026-05-16 07:04:51', 0, '', '2026-05-16 07:04:51', '', '2026-05-16 07:04:51');
INSERT INTO `t_user` VALUES (175893, '9abb47975f4efc91e56ac7d13c6c7eca', 'o20VDwe69ygro9-P-WtETIRac5hQ', '凹凸英语许老师', 'https://thirdwx.qlogo.cn/mmopen/vi_32/qpRNrCzawGHBXJRbohIXylyjticQtSmT30ohabQR9oGteE5QQG7UlibpWI4KFdxkvNZuR3AW5zXpcp57A5S0lmrc4AlvtRK5zcwIcT7ZbIBKQ/132', 0, 1, '2026-05-16 20:19:46', 0, '', '2026-05-16 20:19:46', '', '2026-05-16 20:19:46');
INSERT INTO `t_user` VALUES (175894, '320e28cd07799641c1040b1c790262c6', 'o20VDwVZETnSREHN63ZIkqQWOWDE', 'F', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Sib1cv1Bu51fqoNQ2sQMxHlMFmRvAXs5F6oLZPibkdJV9SOrKlxGsCMoQNniavWicDqhcKNNutTNErQm4icemiargPx31KK9Z0AT7aPHho3UZwF00/132', 0, 1, '2026-05-17 09:09:34', 0, '', '2026-05-17 09:09:34', '', '2026-05-17 09:09:34');
INSERT INTO `t_user` VALUES (175895, 'aff922fb1e0a3a4778bf8a59fd2c6ce4', 'o20VDwehuvm_rij8BQz-dDXHe9x8', '.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTIH5PXbqvpiaYoT5DZQBYSPhM60V3cFYtLSianXEXLSAjZbDnzcIsomzRJHEUMNhcpAWSZdnYgdfEOw/132', 0, 1, '2026-05-20 08:05:34', 0, '', '2026-05-20 08:05:34', '', '2026-05-20 08:05:34');
INSERT INTO `t_user` VALUES (175896, 'b6bbc78ef0b3ce421e119f8ea35f548a', 'o20VDwSNeNa6YG6MrTzd07j7p1uA', '毛蛋蛋', 'https://thirdwx.qlogo.cn/mmopen/vi_32/2pjg57ic8bz0g1hsZbzaDT3NYfU2wKicGe3De9hkTE2iaputVb0O58rAachtribUQKytkPZmmtWTUgKI6nPKd9e9a6mWRnYZrrdVJJ3QS4F7xPY/132', 0, 1, '2026-05-22 10:12:21', 0, '', '2026-05-22 10:12:21', '', '2026-05-22 10:12:21');
INSERT INTO `t_user` VALUES (175897, '7fe35300cde43ef9cf08ea1b09e5b7e0', 'o20VDwSa7W4bwg_JRZgEv0HnNrd0', '悲伤小饼干', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ENQ9jUCuNe8iclibQZIyZHWykOOTcdAhMYy4GSusoxbn3cH2TZBDgeKM5ue720IRe6aHTTsSmYh4uOdUmsND4s2MnzCfoJ4JHKY62H0uO8PZM/132', 0, 1, '2026-05-22 11:40:12', 0, '', '2026-05-22 11:40:12', '', '2026-05-22 11:40:12');
INSERT INTO `t_user` VALUES (175898, 'd5046d035c4c012f4e2e776331a97f73', 'o20VDwUIXPAdAyc39xt_AVcR4R-U', 'Elegant', 'https://thirdwx.qlogo.cn/mmopen/vi_32/R1pq7CSicY5vjhs5P1TQMlDLh1xMj4V3uFzxPEwRoJyoy2cOwrxjicCnzc1nIzeNV3HDgy3HfmAGEtSzpSxw0qfLg957JS4jAQic4051KLV1Fg/132', 0, 1, '2026-05-23 08:23:19', 0, '', '2026-05-23 08:23:19', '', '2026-05-23 08:23:19');
INSERT INTO `t_user` VALUES (175899, '9780741401769717c3a2f98bd4555480', 'o20VDwZ31a2vuryfbctSYuzOfXtU', '想把烦恼通通踢走🌻', 'https://thirdwx.qlogo.cn/mmopen/vi_32/PxcCgkFIA8HwmAB0hRrCnic2fsMIQNxpXzOxLgsZgNtOgTbKj9g0EKXFOfVZlLzysSMVf0kIc2ibqB7qm8d5sAZfXuFooibUyC4TJiaOcTSPEjw/132', 0, 1, '2026-05-23 16:40:46', 0, '', '2026-05-23 16:40:46', '', '2026-05-23 16:40:46');
INSERT INTO `t_user` VALUES (175900, '4572d0e4b11d7b764a3308fe0e746f57', 'o20VDwTnKj_7Lf_rSAWxwNpjITQ0', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLCCORowX2RsOpYARQibFPcO9pkgRnaJCdm3c1icyF0uT1TmxVDnnmZNG2xct4lW6PsrBv25vp5Ll5ibg/132', 0, 1, '2026-05-27 08:34:09', 0, '', '2026-05-27 08:34:09', '', '2026-05-27 08:34:09');
INSERT INTO `t_user` VALUES (175901, 'bcec5cf57e2e152a19b928f408bf3ff9', 'o20VDwe2eI8PtGqeATzITcHVvuT8', '。', 'https://thirdwx.qlogo.cn/mmopen/vi_32/a5Rua0IgsHicDbdicbyAEOxFpk27GKab1nNk05CNPUOicGdVDNu6axKm3Dy5RHVUtNeSPS7mTvYBD3dgs6KnL7DNSr6aRuu2GicX138xzxUBt7c/132', 0, 1, '2026-05-27 08:34:13', 0, '', '2026-05-27 08:34:13', '', '2026-05-27 08:34:13');
INSERT INTO `t_user` VALUES (175902, '5402e3e073bc30a6351fe276eae71892', 'o20VDwSmgg6eEBKt6z2YVIoR2OIA', '静子', 'https://thirdwx.qlogo.cn/mmopen/vi_32/SNYPN8WPl9cfNmmMwObHebicRYAqTyJupicI99AudYuZ7HOfNf6gWasiaLNHYJX9SZJqYmIwuwflCaju3nHuyXXm00kdDeyM2wXRJkzfLqiatt0/132', 0, 1, '2026-05-28 14:13:39', 0, '', '2026-05-28 14:13:39', '', '2026-05-28 14:13:39');
INSERT INTO `t_user` VALUES (175903, 'c7cccb763c3baaa62e688d2e26f30b43', 'o20VDwWoU3QVcosjIfyjpJQujAMM', '・Y ・', 'https://thirdwx.qlogo.cn/mmopen/vi_32/bmcNeH4nAFC8bicDeRmNfdUicM8V83N9naLJXgWKYGiatsKiciaP2OdqlgpmWHvzZhagenbou58ibnZ4c83fSFWedj3ssfJvSO2LEduZcmlBbAg28/132', 0, 1, '2026-05-28 22:55:53', 0, '', '2026-05-28 22:55:53', '', '2026-05-28 22:55:53');
INSERT INTO `t_user` VALUES (175904, '1f4da6cfca8e119a530e5b0980f96ef9', 'o20VDwW6-fwiTLKlubXGmcUfe318', '李小迪📸', 'https://thirdwx.qlogo.cn/mmopen/vi_32/iaSVpG00LNw8vO02hNJ50pia2bzXkVGefV62c1picibDgPDXMRoickdgibvBceMm832SkEoBOcOXQ1OGnz09PRby1w5vHJ9lJhwAgXtIict5AhmpKA/132', 0, 1, '2026-05-29 16:17:01', 0, '', '2026-05-29 16:17:01', '', '2026-05-29 16:17:01');
INSERT INTO `t_user` VALUES (175905, 'ccf4b1c17f7d31d17a3ccd9fe065fa80', 'o20VDwV7YwZvyiHuFJbunGjdgts4', 'Ruan·', 'https://thirdwx.qlogo.cn/mmopen/vi_32/6bsUYJHpm4ndPsSUfVm2QHntRQxxEk19nMicb6weBrhe7c7Ar42YjPSrKw8ECQL13feJGQAUgCNHa3eJNPk1qsDqkcnRfoNCDF60dQeItdkY/132', 0, 1, '2026-05-30 10:13:18', 0, '', '2026-05-30 10:13:18', '', '2026-05-30 10:13:18');
INSERT INTO `t_user` VALUES (175906, '6b1e92bfd64a75f33becf1d2059c29a2', 'o20VDwUIxDxjvZI21V1GaS95hkIU', '🌻', 'https://thirdwx.qlogo.cn/mmopen/vi_32/EcQlnZWCpbY7DDoTLbTFC2PzgU7TVDEtlsGVO7gB1MtcvmAyU6Rl2j5ctiaGD4hwDSIjibw6SNiaofhD7Ps00Jww21PiaKRZZ54uL7oiaXoc3ichc/132', 0, 1, '2026-05-30 17:13:13', 0, '', '2026-05-30 17:13:13', '', '2026-05-30 17:13:13');
INSERT INTO `t_user` VALUES (175907, '799487485834f42d6766629231b9286e', 'o20VDwVrIGsVFjueXk5yd-nZ7Ysg', '一季芳菲', 'https://thirdwx.qlogo.cn/mmopen/vi_32/h9YpuwGibvfC8OhWiagWQicic3VKkBJBeI1QUSFZzDdQKsg1ynzIpbqFCZibficxicLkDfHGkj0Zic8IrAs7mFuBiazz3kw/132', 0, 1, '2026-05-30 19:32:14', 0, '', '2026-05-30 19:32:14', '', '2026-05-30 19:32:14');
INSERT INTO `t_user` VALUES (175908, 'f6a1235c5d5afd684de46b17671e9ec0', 'o20VDwczHLktTJrYmhp1ILTP4Umg', '小水滴💦', 'https://thirdwx.qlogo.cn/mmopen/vi_32/EaRhA6Z2th7stNe1cKJs0dQPHnwl8UFQstHy3QlFB4YdicUwVibg1SOMUX57W8NZzrj0jKNZbOTomKqpibZ37PCln83BZwGZp0sCJl3MZxDGIY/132', 0, 1, '2026-05-30 21:19:47', 0, '', '2026-05-30 21:19:47', '', '2026-05-30 21:19:47');
INSERT INTO `t_user` VALUES (175909, '9c107033f86144c8a5f3925d63257f94', 'o20VDwaOz_1nTpFWAnUekcvridSQ', '心语星愿', 'https://thirdwx.qlogo.cn/mmopen/vi_32/O85oHWfSZEdXUjY8FGdxGkfBJkbaS499WrehxZcianrwh2b9L7ebQmfsHcuribAMMLiaD68sUhuzyqQgC0odv3F1pNUeF9MSjw1S7ZMxutHHQg/132', 0, 1, '2026-05-31 07:34:11', 0, '', '2026-05-31 07:34:11', '', '2026-05-31 07:34:11');
INSERT INTO `t_user` VALUES (175910, 'ca0f38a6f08ec360182093831c54aa74', 'o20VDwe1Q2zFIoVY22iir6bRf8XQ', 'ꪶꪮꪰꪤꫀ多喜乐💫', 'https://thirdwx.qlogo.cn/mmopen/vi_32/AzBl17RfP6wkkKiccVSL3wkIXYdpGicia3TyZB9GruoqEg3Xca9cZafPIgdSdk0WKw6QDIfrurlpgjtWlogjYxaaObtI4gN6RzeGIN9eKRDwFE/132', 0, 1, '2026-06-02 09:22:24', 0, '', '2026-06-02 09:22:24', '', '2026-06-02 09:22:24');
INSERT INTO `t_user` VALUES (175911, 'a95086387676808f965a5c355a3d33e7', 'o20VDwR5OCm4C_9_2BobAKvhgMok', '锦程', 'https://thirdwx.qlogo.cn/mmopen/vi_32/mPGG0YMOZzPs7ps08M3Qicn0qoxdIymic9oCQBXp7Iwe2ojxht8PKicDV0KqqDlK8ic6ib7kb3Fm8AP2GYkiazmibUib8dBFawVa9MOkeHqGsnTia8gQ/132', 0, 1, '2026-06-02 10:26:57', 0, '', '2026-06-02 10:26:57', '', '2026-06-02 10:26:57');
INSERT INTO `t_user` VALUES (175912, '9e164804649228964b2bb25406ed757d', 'o20VDwXJC15K0AnVlYeFUQJsye_A', '䒕废废', 'https://thirdwx.qlogo.cn/mmopen/vi_32/XCOqicez7cTf847B5UibQ479kZJzfFEibzqMamXTECB9pZ88cjo18oQbYkiciagatBQm3ZzUadsjY3zFYqOichg3icJbdvam9p8QVKu1ibt8qI9c15E/132', 0, 1, '2026-06-03 01:58:36', 0, '', '2026-06-03 01:58:36', '', '2026-06-03 01:58:36');
INSERT INTO `t_user` VALUES (175913, 'c689f5a4aa52462ac319862508ff8606', 'o20VDwZ8D3piJTefGXVk3WyePxSA', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLAMNZ6x3DuzvTbuMp5YvicKcgMp32rk5j6rjhic9lD9OEzzwOibusLev3icU544h0P0uib2pmRQ6EuOCXg/132', 0, 1, '2026-06-03 14:00:40', 0, '', '2026-06-03 14:00:40', '', '2026-06-03 14:00:40');
INSERT INTO `t_user` VALUES (175914, '00824ec011b07f7cb8805fb06d9b6e9c', 'o20VDweCQG4g0TTark_rA6p5ZoEE', '芳', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ibYS9KqibtbSI92Nwg8Tic6ic7xTiaT2p8GracFbhdSED62bhKbOkJ6U9dliaXwuDpMtictpDd8770Hv6kpUUqicP2QcAw/132', 0, 1, '2026-06-03 14:00:52', 0, '', '2026-06-03 14:00:52', '', '2026-06-03 14:00:52');
INSERT INTO `t_user` VALUES (175915, '48dcde0d796c8a6bd5e6afe7861bae3b', 'o20VDwUOzoMbCHBzchDTtj-lw2FI', 'Jianᴗg·🎀', 'https://thirdwx.qlogo.cn/mmopen/vi_32/hO09nIzpCuGK8yhwupuI69YMFibKyddsQY9F2p0ibRqqnQPOker7xKjMIGasL2Oibj4TzpapiblS6PxUCN6lkuRt3Uk2yiaJkibFLKBYhp0KTHsibg/132', 0, 1, '2026-06-04 06:48:18', 0, '', '2026-06-04 06:48:18', '', '2026-06-04 06:48:18');
INSERT INTO `t_user` VALUES (175916, '7da6fbdf0ecd176de7d30e73d7c22ad3', 'o20VDwdtmBpnhi174jMZ99yho0iA', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLD0vDKdtusibVdg3e1uAD3pZCssbrF7oI4hctoFeJlKjQQATrrUgicv1rMGG5ZdxvNFqO2Nm806GkjQ/132', 0, 1, '2026-06-04 13:09:55', 0, '', '2026-06-04 13:09:55', '', '2026-06-04 13:09:55');
INSERT INTO `t_user` VALUES (175917, '4e2f94c15a9670170c85fcdcdadf6711', 'o20VDwedRVl142j24hBRn3eLk3SM', 'ㅤㅤㅤ', 'https://thirdwx.qlogo.cn/mmopen/vi_32/S25b8djuuBsP3zYKy49xTwXzBtqibhkxmzkLCeSvKtea7qCia5GNvAXITwaH5CG3m382HVzafM2CJpc7Myabs0DS75MqauibYB1qWZDn5yKJ2s/132', 0, 1, '2026-06-04 13:10:02', 0, '', '2026-06-04 13:10:02', '', '2026-06-04 13:10:02');
INSERT INTO `t_user` VALUES (175918, '5faca630a17c8effc5fb958c8bba80de', 'o20VDwZBY8ozibz5WnyDUr-cyVEk', '.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/50vq5mENiaQXIShdmlS1kfmU1xJotNic8WshMwYnNu0smle7VzOuTCQ6vvblrFcuSjFwYkLNb4LlTwIoicGcyoHMxDpARiaC3PeEIN4NEHl2H7k/132', 0, 1, '2026-06-05 06:43:28', 0, '', '2026-06-05 06:43:28', '', '2026-06-05 06:43:28');
INSERT INTO `t_user` VALUES (175919, 'fee29729ef1422eb5e78b6d9d5cfcdac', 'o20VDwffewxhB_JqrOD-NmdehdkA', 'HUI', 'https://thirdwx.qlogo.cn/mmopen/vi_32/EaRhA6Z2th7stNe1cKJs0Z445icUh1lch5yYHJwefxYLjGoiasJDthveeR72YjFeXjDuia53CfJogOwILwarTE14tZLJvWj2oCunac3roldql4/132', 0, 1, '2026-06-05 07:30:49', 0, '', '2026-06-05 07:30:49', '', '2026-06-05 07:30:49');
INSERT INTO `t_user` VALUES (175920, '807f8c1d8ab772afc2252496a1bad6c3', 'o20VDwdAWHsm_T8NtxbvWhNTrIhI', '永不～止步', 'https://thirdwx.qlogo.cn/mmopen/vi_32/DYAIOgq83er10PIGJLOxgVMQdpv7tQeCib1p40tWyvyF2S0vm2npS3vdDucTAwdOcUU9uxLzrSZzScBlxuibCB3w/132', 0, 1, '2026-06-06 14:16:10', 0, '', '2026-06-06 14:16:10', '', '2026-06-06 14:16:10');
INSERT INTO `t_user` VALUES (175921, '4f2482bf9a23e876cd67972686c63f71', 'o20VDwT62JbGNh9jyz2C_pfOqZBc', '后来', 'https://thirdwx.qlogo.cn/mmopen/vi_32/pRJKsyT6JnGDftWyyInk3gNExEBzLhovuA9foq0nVMcTGmj1j3qibwTJpem5Ov7BPDJ27xqaNTbE4vrZkpQOmwA/132', 0, 1, '2026-06-07 12:21:05', 0, '', '2026-06-07 12:21:05', '', '2026-06-07 12:21:05');
INSERT INTO `t_user` VALUES (175922, '1627df57ebf4156237bd7ef2b3067b32', 'o20VDwT5wHUYwW_iSx9uo_ZrZS3E', '薏米', 'https://thirdwx.qlogo.cn/mmopen/vi_32/EHOycVicZCoYxOCjshq6iaHa9uBzDmADQ4TAd9ZByDFECk8C0icyXz9N7FCWDBtP01a457sPAhs4yPqcKH52OnV649hlhfw4HSlONlAusqgScE/132', 0, 1, '2026-06-08 12:01:57', 0, '', '2026-06-08 12:01:57', '', '2026-06-08 12:01:57');
INSERT INTO `t_user` VALUES (175923, 'b0916288691332bd43f649554fe5e656', 'o20VDwXs-T3uhP1oby7jCDz8SOAM', '金满屋', 'https://thirdwx.qlogo.cn/mmopen/vi_32/SzHmHRt2CSPXRp48nwvDpYDj8Y1zp3Hero6QmeJU3cv2oialkWgAHyhTvsnKr3TDYs1SddVrQiaZZ2oJuZQZKffNcU8Htw9p7bqaKP6H43hmQ/132', 0, 1, '2026-06-09 12:52:16', 0, '', '2026-06-09 12:52:16', '', '2026-06-09 12:52:16');
INSERT INTO `t_user` VALUES (175924, 'de46bc52758e49b4e11c781e76b35915', 'o20VDwYmfVmQ0YEG6cKJ0BYNrLAc', '绵绵', 'https://thirdwx.qlogo.cn/mmopen/vi_32/MCkeCCvI4u9CsSChIAy6ffjLcGA0jC1icM49rN3uof1Vic7NuDxKJ9Tkgs479Os1Ch2t1YS9GJ0ktlJEnSdh2H3qlXfwG2yrXVcvpjm7mA7uM/132', 0, 1, '2026-06-10 21:33:02', 0, '', '2026-06-10 21:33:02', '', '2026-06-10 21:33:02');
INSERT INTO `t_user` VALUES (175925, '46061caf3ac3252d2655c66d6663816c', 'o20VDwWfaLhkELMZfbGBY5_dMHnY', 'Serendipity-Y', 'https://thirdwx.qlogo.cn/mmopen/vi_32/TzCcMqEXVw3dfvKWiah5yhTKkdSYAk2ibzKrgLaLm3ZjTwXOSKZDfVgIibm1M2oianeo9XUNw6topKvRjOswng757ibI7umSzl7x8nQgJUrSS3wc/132', 0, 1, '2026-06-12 11:58:59', 0, '', '2026-06-12 11:58:59', '', '2026-06-12 11:58:59');
INSERT INTO `t_user` VALUES (175926, 'bd201e8542781b18be4a6e1fe1ee64aa', 'o20VDwSVVeyY9dcVYWkcuTcDrhqM', '丰收', 'https://thirdwx.qlogo.cn/mmopen/vi_32/S639aUGm4eiczlEnrNwnOelE34Br6ovVJzCVw83P3OpPc7aV1C448KxiayIRyK117XJEJvfcCHwaVTGPhnRuYJCzKZKNT7ymibH30sQR4IEUfk/132', 0, 1, '2026-06-14 10:16:31', 0, '', '2026-06-14 10:16:31', '', '2026-06-14 10:16:31');
INSERT INTO `t_user` VALUES (175927, 'f82e3d2eea2dad029fea2ad4d6a07bed', 'o20VDwagICJFJP0xtL19aePSv5FM', '@珂', 'https://thirdwx.qlogo.cn/mmopen/vi_32/2KMbJq7nTZU5T9KBm2B0BtFiaUweWicYYMeXdYfic2JL8wLUHzoFPQv9ico2j7hccosibrweWuonq8D7RcIUWfdHaC5cdwcicTuoWOHRZZJWbrgFY/132', 0, 1, '2026-06-15 23:44:12', 0, '', '2026-06-15 23:44:12', '', '2026-06-15 23:44:12');
INSERT INTO `t_user` VALUES (175928, 'd7638762058a2c99bb45d1b6c5fc9eff', 'o20VDwWwiK-5QKjZLkSWAQw0c5K8', '明钰妈妈', 'https://thirdwx.qlogo.cn/mmopen/vi_32/oa1P4s8pvUArJuic9KfBiaFP5cJ7bRqkTVe4U3xDdE51mdfry9EkX5WLjrJRSDydrVKLsu1OyjejuicdtDiaRQrLwRibCWD4LkssTTBlx5bnQyFo/132', 0, 1, '2026-06-16 11:48:30', 0, '', '2026-06-16 11:48:30', '', '2026-06-16 11:48:30');
INSERT INTO `t_user` VALUES (175929, '7d0c94f02662a95ba3b84234f26e12b8', 'o20VDweY5UVNax1JIDr4MxT4__vg', '长安🍓', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Bc50UeWnEtpw20ZbgWwt9CV26DAZEDRbcrH57j1VrTQYhbf1jSsqMgIbk9UKXZcbg9aDgjYBXhKy8ibF2FiaNFEQ/132', 0, 1, '2026-06-16 15:11:34', 0, '', '2026-06-16 15:11:34', '', '2026-06-16 15:11:34');
INSERT INTO `t_user` VALUES (175930, '3978433de7641a94754d1dfe872039e0', 'o20VDwYULi8J9_FFrRAsUVzTHJeg', 'O', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ORLqHFfkdksEaKe8UXGyTyxokRyETgpPp86LEeNvKefIibtRDSnMt31XuQoS6NcJV55R2X9rh6icLZ4TAKn7ibEAGDyAqwwOWO5uhaX4WIEibgw/132', 0, 1, '2026-06-17 15:06:41', 0, '', '2026-06-17 15:06:41', '', '2026-06-17 15:06:41');
INSERT INTO `t_user` VALUES (175931, 'ddc2111411d35eb62c008b52a733037b', 'o20VDwd21SfU5znvF8kAPFxl1PX4', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLDRnw4mcauKTJaDqhky0kJRIA8PB0cNfAoN04ricia1OiaUn4N1Uw0Obf2FtHo85Wia0WVYgttkwvBONg/132', 0, 1, '2026-06-19 06:59:43', 0, '', '2026-06-19 06:59:43', '', '2026-06-19 06:59:43');
INSERT INTO `t_user` VALUES (175932, 'fae929700533724047d828e4fb815843', 'o20VDwbTwDS_LkzN7ms4a7e2Rdrg', '等等小狗的监护人', 'https://thirdwx.qlogo.cn/mmopen/vi_32/kOLqUUMDHazzibudBcQfRwBXo5aFlAWQibKLMUXq3TbGdqhKn0vgTnia0snpgu2bSFEia4JiaIP3qicsdHsISUJ6En3ECzDBeYH2FBRL83iaSsjicxE/132', 0, 1, '2026-06-19 06:59:52', 0, '', '2026-06-19 06:59:52', '', '2026-06-19 06:59:52');
INSERT INTO `t_user` VALUES (175933, '5ee3529666c9528a424dc3cc25ddd81a', 'o20VDwZcMLDwwXl8polp_LuMhbQ0', '奔波儿灞', 'https://thirdwx.qlogo.cn/mmopen/vi_32/UkSXicY0wd2JRnewQwhIC6QibmiaEy4aQjt7AJ8rDCAcEITQxHAqD0T1xib4qbG1wmCv9OH1SLI7GA5T73eiag3mj47cFFs6UbThTjiaEDzXo652Q/132', 0, 1, '2026-06-19 13:45:07', 0, '', '2026-06-19 13:45:07', '', '2026-06-19 13:45:07');
INSERT INTO `t_user` VALUES (175934, 'f23fa3fbb2f9392e1cc22a1713dd6be0', 'o20VDwXtMSi7s8CV8cn-aHLd5k1M', '玲玲', 'https://thirdwx.qlogo.cn/mmopen/vi_32/NYLvH4BuCibrbIiaQnwH4y1XaSQB5XJr0Zm31FiaJgaQ8pCiaXWbhzMRWSCRfPGUibVcaPVzVGHTicqxD5NvueIDofBeG5rdDicvYPorNFDAbnZR0U/132', 0, 1, '2026-06-19 21:10:54', 0, '', '2026-06-19 21:10:54', '', '2026-06-19 21:10:54');
INSERT INTO `t_user` VALUES (175935, '2f75f222219d21ad8ed84d3bf894a55e', 'o20VDwQ1lmI70tBxlrbZty0vC-h0', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLBlRcObv2vF334ia48PEgcnszocybMwPWMx18bIv24eJRgWCZwSL9LCOvzFxHyBcJ5GagjhVP7FB7g/132', 0, 1, '2026-06-20 07:47:03', 0, '', '2026-06-20 07:47:03', '', '2026-06-20 07:47:03');
INSERT INTO `t_user` VALUES (175936, '76177986b07ffb62fad31b3b8d50fa72', 'o20VDwTs9oakupIq1OxcbdlFJEQg', '鸣蜩', 'https://thirdwx.qlogo.cn/mmopen/vi_32/NCeNwyiaEM8zkfSOfFX6kqposWOYjm7eHG6Fg6KQTMMxOvp41tIZuh4dAdbVfOxFykf4HntKr74YatxWw80I0jw/132', 0, 1, '2026-06-20 07:47:12', 0, '', '2026-06-20 07:47:12', '', '2026-06-20 07:47:12');
INSERT INTO `t_user` VALUES (175937, 'f836bef23f29c7597253c46ed14f6e7e', 'o20VDwRPXYoa3T0ffjoFJpsvqrM8', 'X', 'https://thirdwx.qlogo.cn/mmopen/vi_32/uj6vABBFYhkkibibibcwk6ic5ceYU5Y4075fUE6qPlvkdv5VYb95U94AeCSzFg4z6j3ApiciaeJZl8Eepk359L0VZnPqg1eFZyB9nj3OCGiaWe817A/132', 0, 1, '2026-06-22 10:43:51', 0, '', '2026-06-22 10:43:51', '', '2026-06-22 10:43:51');
INSERT INTO `t_user` VALUES (175938, 'bb5964b2863ce977552f8bfc30f0c445', 'o20VDwS2lNQfS9M_-CyjqLWZxwQw', '🗑｜一筐快乐', 'https://thirdwx.qlogo.cn/mmopen/vi_32/rgxzKYu2Wk5U1GTGjcdPhBe2OxzePYTMt1UpEWjndymm0tiag62WiaT5kdm0z5LMSmbBSXwEB79uvFR92FDMemuTZDcPwTZjIaBZo2zHccia9Y/132', 0, 1, '2026-06-22 20:51:54', 0, '', '2026-06-22 20:51:54', '', '2026-06-22 20:51:54');
INSERT INTO `t_user` VALUES (175939, 'cec3356e641bc0ed0c23c48793470ed2', 'o20VDwYlja4Kg-6WzD3DpEGdkU90', '星星落兜里', 'https://thirdwx.qlogo.cn/mmopen/vi_32/DYAIOgq83epc37UVnE9rTM1FKiaoA7GINBZLNaV888tiac4Zsj8tIVy1OMYwN2XvWEHrTSuwYUm2SGKrJ8065BaA/132', 0, 1, '2026-06-24 16:18:54', 0, '', '2026-06-24 16:18:54', '', '2026-06-24 16:18:54');
INSERT INTO `t_user` VALUES (175940, '9c59373484f2deaf0a31415283ddc9c2', 'o20VDwR6JVkeHWcj4Z0J_wMhY9IY', ' 奇点', 'https://thirdwx.qlogo.cn/mmopen/vi_32/IfxuhHmHa6LLLvNXrkKfyGJEJs9Srvc2amNVE4Huv5HCyMXAZvbN8AXOlBucYficXZ4icyPns1xE2h7bhhaGsjtvlXwd0IWSd4hgmoAplfKqQ/132', 0, 1, '2026-06-25 08:12:34', 0, '', '2026-06-25 08:12:34', '', '2026-06-25 08:12:34');
INSERT INTO `t_user` VALUES (175941, '84332bd7028553a4b9b63ec591e08ca8', 'o20VDwd-Z5QMbzaWixUVCSj9khUs', '微信用户', 'https://thirdwx.qlogo.cn/mmopen/vi_32/ajNVdqHZLLAKEbgTtrWQImOkNqUqhVicqrliahyUF0Hicvjz8TiccGibsvAaIJiceGHwjzqc9ZOSYvPZzvxra52s5PIg/132', 0, 1, '2026-06-27 09:24:30', 0, '', '2026-06-27 09:24:30', '', '2026-06-27 09:24:30');
INSERT INTO `t_user` VALUES (175942, 'b2bd98d0b4db42e0cdcd3059f96fc4b6', 'o20VDwSSUdgxGOCAOc77WQW-ZqVU', 'Re.', 'https://thirdwx.qlogo.cn/mmopen/vi_32/98joGqlaMIIiaLUFyTn1dbEg5IseFtTUlwcDwmibG1icYPEYZsaPL3kyIiaZPicoTCjeDfd953NPoM3JPyUibfbnyW4yC1csOVGiccMMshxo3DGNBI/132', 0, 1, '2026-06-27 09:24:36', 0, '', '2026-06-27 09:24:36', '', '2026-06-27 09:24:36');
INSERT INTO `t_user` VALUES (175943, '4a1fbc088f16b57e3a34b16e64e3a213', 'o20VDwUaLCpjkzQNWFccxanYkM_w', '🌙', 'https://thirdwx.qlogo.cn/mmopen/vi_32/5ABtmEfVvIWialdJ8WIOu9vcbqdvqv6t7nomdsMojxa4P6oBkjpr5rMn3UylAhbYMTdvJq7jx446voYLlfIHF0JmSlYu1HHFv1hiaicn4RqInQ/132', 0, 1, '2026-06-27 20:49:16', 0, '', '2026-06-27 20:49:16', '', '2026-06-27 20:49:16');
INSERT INTO `t_user` VALUES (175944, 'b8cd172cc2d283c366b7edbc25c14f1e', 'o20VDwUL5pUA_fFdmhKkyQHXw8bk', '阿莫', 'https://thirdwx.qlogo.cn/mmopen/vi_32/3eLEXowzDITs791mCVz3qYnHTbZibIpCrvlH8BEeIic17ltNZkUuHdLiayzLeiajrgwSh0AiclNJUqTGfpFopGCribWXQk52aWBBZv38ClLfQ0lQs/132', 0, 1, '2026-06-28 16:41:09', 0, '', '2026-06-28 16:41:09', '', '2026-06-28 16:41:09');

SET FOREIGN_KEY_CHECKS = 1;
