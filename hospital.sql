-- Hospital database dump
-- Source: localhost
-- Generated: sanitized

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
INSERT INTO `sys_dept` VALUES (100, 0, '0', '互联网医院', 0, '管理员', 'placeholder', 'placeholder', '0', '0', 'admin', '2021-05-29 17:21:51', 'admin', '2022-03-03 11:05:30');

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
INSERT INTO `sys_user` VALUES (1, 100, 'admin', '管理员', '00', 'placeholder@example.com', 'placeholder', '1', '', '$2a$10$A/uH6didvi7UUsa8ga2B.uK23YJJLzWGdd6icBuaTbgJj7cbc7d2m', '0', '0', '127.0.0.1', '2026-06-29 08:48:12', 'admin', '2021-05-29 17:21:51', 'admin', '2026-06-29 08:48:12', '管理员');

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
INSERT INTO `t_doctor` VALUES (1035, '85e84724-baea-40ab-8ea1-a15a228cd079', '0145b927-908d-45d3-8dca-48cbf0125447', '000310', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1036, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '01a21b01-8ee9-47a3-a3fb-98a4ac6cab9e', '000149', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1037, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '0232dd44-acf8-4e15-b2f7-d5b6e20552ff', '000062', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:37:53');
INSERT INTO `t_doctor` VALUES (1038, '7fbac706-297f-4051-9fed-ee1b030c1a84', '057b0ec0-59bf-4551-a709-3f67919f119a', '000045', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1039, '7fbac706-297f-4051-9fed-ee1b030c1a84', '06e068f1-2265-468f-85ac-96e46473dcb3', '000301', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1040, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '07475e9b-2d33-4e3b-b524-09cfbd79c61d', '000060', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1041, 'edf99637-a046-48d5-85fa-730308656cd2', '0a33f1db-795c-430d-ad72-c5ca56a085f0', '000133', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1042, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '137ad991-4bbf-4336-ab36-feed5bafc967', '000104', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1043, '72283e05-f6e0-4e75-86b4-cb08952d200f', '1568ed20-b238-44d3-85f7-9d2bdd9656f9', '000182', 'DOCTOR_68', 0, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1044, '85e84724-baea-40ab-8ea1-a15a228cd079', '177b2c35-74ae-481d-b6d4-ccf1a0ad647e', '000066', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1045, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '18424f60-6fa6-42a9-8b57-c6a97a64324a', '000260', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1046, '299a0686-5b3f-4019-b83f-735c8f6e42f3', '1905d230-4b7e-4046-8ed3-f6d4680edef5', '000198', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1047, '4165fa19-2ff9-43bc-a764-7d573ec70006', '192243b0-3dc5-439e-91f6-bd3344ec1e1e', '000200', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1048, '72283e05-f6e0-4e75-86b4-cb08952d200f', '22b0d9f0-6192-44c1-94d5-8beff96442dc', '000211', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1049, '699a08e5-b603-4af2-b39c-25aeedab9d78', '22ec1755-1f27-4ad8-affc-1ae6d7ab8a5a', '000164', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:17');
INSERT INTO `t_doctor` VALUES (1050, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '25f44f07-bb13-472b-83be-41912825cb89', '000154', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1051, 'de135bf6-0ea1-4f37-89cc-4a79c7a08c77', '2607970b-f02e-4c43-aa0c-d47c9f3cf68f', '000666', 'DOCTOR_68', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1052, '7459780b-4bf8-4012-9117-194183bd9068', '2932fd45-1260-47af-afcc-9d8145624ddb', '000057', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1053, '7459780b-4bf8-4012-9117-194183bd9068', '29d41303-af3a-4f01-b8d3-c80e7a5e81f8', '000189', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1054, '031ba775-f155-4a96-a05c-6ec45116235d', '2b07be60-9bf6-43de-a233-3b23ed307386', '000127', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1055, '85e84724-baea-40ab-8ea1-a15a228cd079', '2b6e527c-8d9b-42dd-bbf5-5bcedf898f5b', '000311', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1056, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '2c10f48c-66d8-46d8-ab0b-e51328a88309', '000140', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1057, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2c55faa1-87a9-41af-9846-d7764c1c5524', '000023', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:46');
INSERT INTO `t_doctor` VALUES (1058, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '2c7b0176-4401-4e0d-81c1-4614df87267f', '000022', 'DOCTOR_68', 0, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1059, '2b7e462e-c12e-4223-a543-04c0aa00e66e', '2c98f787-805d-433a-ac78-948269e5f045', '000052', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1060, 'ae80a13d-2c56-4b15-a9a6-64e2339e8617', '2ce0dd55-7ae0-4968-900e-badcc2ac2cb2', '000118', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:23');
INSERT INTO `t_doctor` VALUES (1061, '7fbac706-297f-4051-9fed-ee1b030c1a84', '2e2336e6-19ba-43d9-a979-dbee69d8b59f', '000183', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1062, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '2ec4d33a-52c4-48f2-b43d-a49d6b5348ee', '8082', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1063, 'a43d59bb-12f6-4b51-8a81-102a466a9e6d', '33121fa6-1cb3-439b-8b20-760140d9428f', '000199', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1064, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '3639979a-2435-4be6-a477-4e825118fc17', '000125', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:31');
INSERT INTO `t_doctor` VALUES (1065, '7fbac706-297f-4051-9fed-ee1b030c1a84', '368631a0-b533-4d1d-b60e-daef0222a399', '000049', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1066, '7459780b-4bf8-4012-9117-194183bd9068', '37382d6d-094f-4c72-beb8-12f915cd0a89', '000223', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1067, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '37cba698-9442-4cd4-95e6-d234d613e825', '000042', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1068, '78c0ef58-f108-4456-87a0-f954872e3710', '397eadff-7e82-4c0c-a76e-36c79e225bf6', '000233', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1069, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '3a02291f-ebb3-4792-82a0-d5d36fa50823', '000144', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1070, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '3abbde52-a7c5-4d10-b1ad-48a501da38e9', '000077', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:09:58');
INSERT INTO `t_doctor` VALUES (1071, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '3c4faebf-08bc-40be-a453-1f7ca6349621', '000135', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:37');
INSERT INTO `t_doctor` VALUES (1072, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '3d9134c4-bce0-4e3b-8612-8ef94b11dfce', '000213', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1073, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '3e0bca78-f8bd-496b-81ea-d63441f6867e', '000095', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1074, '89c93959-1473-46a2-ae74-135dc968d24c', '3f5be73f-45f1-4b9f-892f-36fcc5777580', '000092', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1075, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '403ad280-5765-4208-9483-2260dde34b68', '000160', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1076, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '4acb1fc5-05fe-4d2c-ad7c-e52aca9267c9', '000059', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:27');
INSERT INTO `t_doctor` VALUES (1077, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '4bbdb4d3-f7d2-4fd9-b322-9e3c2ee42360', '777777', 'DOCTOR_68', 0, NULL, '士级', NULL, '', '', '', '', 1, 0, 0, 0, NULL, '2026-03-19 10:54:28', NULL, '2026-05-29 15:43:56');
INSERT INTO `t_doctor` VALUES (1078, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '4c9dd56a-7f24-4241-bb60-60b98be1efa0', '000100', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1079, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '4cb45a22-46b0-4a2f-98c3-078c503e2b9b', '000146', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1080, '6478a094-4922-45c2-ab6f-8385debb6b56', '4d5136d1-b64b-44b4-800f-4547f92cb428', '000300', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1081, '7459780b-4bf8-4012-9117-194183bd9068', '4dbb68e7-44c3-4a22-8fe1-b5493185e538', '000191', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1082, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '4ecc1874-3c76-4fe3-a997-8096d18a5510', '000000', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1083, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', '4f1da2a7-158b-4346-8dae-bc4bfe736bca', '000171', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-02 11:49:56');
INSERT INTO `t_doctor` VALUES (1084, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '50c7528b-feb4-43f9-b6b5-d4df65e9954c', '000089', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1085, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '524a2762-a685-4faf-bea7-3b78c397e68a', '555555', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:19:31');
INSERT INTO `t_doctor` VALUES (1086, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '529ebd20-c019-49cb-b26f-a4bcf31a23a9', '000109', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1087, 'f24cb7bb-2e35-4853-bad0-217056f09821', '55b6f2ae-02b7-4750-b45d-42958a89c4fc', '000202', 'DOCTOR_68', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1088, '78c0ef58-f108-4456-87a0-f954872e3710', '568578ef-0ced-4596-96f9-472a19775c09', '000000005', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1089, 'edf99637-a046-48d5-85fa-730308656cd2', '57ab5551-fe9b-4436-b235-84c7a5033d42', '000111', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1090, '7459780b-4bf8-4012-9117-194183bd9068', '5a25613d-b31f-4563-ad3e-10de0fe4b83e', '000054', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1091, '78c0ef58-f108-4456-87a0-f954872e3710', '5c141a44-a657-40bd-a012-fad774ba80be', '000151', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1092, '344e9bb7-e22c-41d7-8f1b-7c75281636e7', '5c2d08e7-8f6c-418b-a987-17aec3e998a8', '000271', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1093, '6f083129-1811-4e90-9c2b-886e1769f410', '5c3e0e6e-c1de-450f-93e7-f447162e822c', '000043', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1094, '699a08e5-b603-4af2-b39c-25aeedab9d78', '61f8868e-5387-443e-8122-decb97ed3dfa', '000009', 'DOCTOR_68', 1, NULL, '副高', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1095, '521a9cb1-0727-4528-b817-c7c8a68e61c4', '6991ad54-a209-4eb3-895d-e2c51e1b8164', '000197', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1096, '6f083129-1811-4e90-9c2b-886e1769f410', '69eec2e0-c51f-4a57-a19e-d7f090eb7e6d', '000219', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1097, '031ba775-f155-4a96-a05c-6ec45116235d', '6be9bb25-18b0-4c25-a3bc-c53ee8f65958', '000067', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1098, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '6eae45bf-bf30-4881-b020-a9f9c4c7afd9', '000101', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1099, '72283e05-f6e0-4e75-86b4-cb08952d200f', '6eb33ad8-f59c-4d2a-90e0-be7b3806831f', '000212', 'DOCTOR_68', 0, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 17:50:49');
INSERT INTO `t_doctor` VALUES (1100, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '6f4d57e6-572b-4b72-84e4-1e3b26c0b51f', '8080', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1101, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '70d2f7af-f6e1-439c-949c-e41995589256', '8086', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1102, '3d3360dc-25d4-48a7-816f-659d5a6ba801', '72d6b8e4-fde1-4636-af11-ff0b81303d40', '000070', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1103, 'a5dc327b-8815-4dd5-a003-d88e835abf27', '776ce9a3-8441-4426-9994-5327917b734a', '000010', 'DOCTOR_68', 0, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1104, '699a08e5-b603-4af2-b39c-25aeedab9d78', '77db5a49-b76d-4684-b47a-6aeb889ce8e7', '000081', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:11:03');
INSERT INTO `t_doctor` VALUES (1105, '7251dfce-fd3e-4cc3-aa23-9b5443d9fb53', '7960ccec-d625-4c9f-8e03-cc595dc86a1e', '000246', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1106, '85e84724-baea-40ab-8ea1-a15a228cd079', '7ad97728-83ef-44ca-b9a7-d2f9b0556e50', '000312', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1107, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '7d7f3d14-b8b6-4867-b1e8-70fe75fe26b1', '000086', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1108, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '7f820a97-b13a-45e4-a26f-ca2f03f09bc5', '000116', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:10:04');
INSERT INTO `t_doctor` VALUES (1109, '7459780b-4bf8-4012-9117-194183bd9068', '86c1134f-cfe6-459f-96c4-631ab74f90ba', '000186', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1110, '6f083129-1811-4e90-9c2b-886e1769f410', '87c0d0c7-42a6-4851-9a77-d44ee12ffce1', '000153', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1111, '7459780b-4bf8-4012-9117-194183bd9068', '88596011-20e2-4654-8441-19b92bd9199c', '000055', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1112, '73f105ac-5d6f-4545-9a3d-9e707c5ed090', '8891545d-761c-47d7-94f7-129a65eb56d6', '00999', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1113, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '893eae34-69b7-4efc-97a9-218f55817fc0', '000181', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1114, '89c93959-1473-46a2-ae74-135dc968d24c', '8a5dae15-c37c-4eae-9b57-a8e7f278ce71', '000170', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1115, '699a08e5-b603-4af2-b39c-25aeedab9d78', '8defa4ee-7962-4dd8-b3f2-00e7c487cb2e', '000018', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1116, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', '8e4d170b-eaa3-4930-926e-6383051f21b9', '000161', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1117, '699a08e5-b603-4af2-b39c-25aeedab9d78', '8e7527fe-9aa3-4260-b727-7a8414cbe432', '000134', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1118, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', '94119450-73e0-44ea-983e-54be9641f0eb', '8088', 'DOCTOR_68', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1119, '85e84724-baea-40ab-8ea1-a15a228cd079', '980d2e5f-0be5-4e8d-8d2f-82ec7cb13fd4', '000313', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1120, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '98192cf1-8ab5-4dc7-836f-1fab80666dc6', '000090', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1121, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '990e63a9-8c26-4168-be58-73552ee21776', '000143', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1122, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '99d5cddf-4e33-4c3d-acfe-b2a8fe8d71f6', '000126', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1123, '89c93959-1473-46a2-ae74-135dc968d24c', '9c0cfd53-0857-41c8-aab5-eaa32675c1b7', '000053', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1124, '78c0ef58-f108-4456-87a0-f954872e3710', '9c8b0894-7710-4341-83a3-dc1b09bd3df7', '000314', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1125, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', '9d8560d4-caca-4aaf-b272-5793ae6d96cb', '000196', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1126, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', '9f6658a1-9204-4d0c-94a7-6d95318e00d5', '000005', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:12:03');
INSERT INTO `t_doctor` VALUES (1127, '699a08e5-b603-4af2-b39c-25aeedab9d78', '9fde3c38-5afc-4b93-8b9b-6e814d3e05b2', '000156', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1128, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'a074efc9-ffa2-48a5-a88e-2de140a5fa5a', '000093', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1129, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'a151d7ad-fade-4ffe-a8d0-b33847186ed6', '000192', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1130, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'a2c98402-b3c8-4a95-8559-843b62fa352e', '000112', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1131, 'fb116449-ae62-4ee9-ada7-2bbaaa4e0438', 'a305a251-746b-47b9-bc3f-9b9370481f0b', '000290', 'DOCTOR_68', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1132, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'a61b59b3-f1d3-44d0-910a-7b62ed485345', '000131', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1133, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'a760946d-0f16-4a53-8968-549e64934db4', '000302', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1134, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'a7d843d0-e9e4-44a0-90e0-467bb6d855f0', '000122', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:10:39');
INSERT INTO `t_doctor` VALUES (1135, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'a82d1763-e97f-45ea-bb68-81b1c164bd10', '000159', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1136, 'edf99637-a046-48d5-85fa-730308656cd2', 'aae297ba-6182-4f72-b6b6-1d704fa06194', '000000008', 'DOCTOR_68', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1137, '031ba775-f155-4a96-a05c-6ec45116235d', 'ab398541-4c37-47e0-898c-c6e26a74c393', '000194', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1138, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'ac910219-7fe0-4007-a1ae-10ec0805f83a', '000091', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1139, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'af991b09-ec1d-421a-b982-2f2da2492700', '000142', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1140, '2b0dfa6f-6a9d-4701-a7fd-932b78386ffc', 'b48a5ba6-12bd-43d6-a880-5f81dce3543b', '000203', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1141, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'b5ba68ff-0f37-4401-898d-6668b5dfe9d5', '000184', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1142, '28b93bfa-c04c-4b60-a01c-ffb00afcf5b4', 'b8fe86f8-27c4-465b-8996-0315e44f5758', '000216', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1143, '031ba775-f155-4a96-a05c-6ec45116235d', 'b9655161-ea6a-42d7-987b-1a8139cfe5b0', '000137', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1144, '7f3f10df-d075-442e-807d-a2e82e46e315', 'ba98aaa7-19ff-4eda-b39c-7441cf2d604b', '000201', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1145, 'edf99637-a046-48d5-85fa-730308656cd2', 'ba9a509e-cf1c-410d-bc8c-fb6586a2d224', '000173', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1146, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'bb9ed88c-a362-4952-99f6-0b15eb7bd6f7', '000084', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1147, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'bc032289-e5b8-4460-9071-02ebeaec4ab1', '000217', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:08:38');
INSERT INTO `t_doctor` VALUES (1148, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'be5d5d0c-8264-4d66-b9a4-348a3227ba1a', '000069', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:08:04');
INSERT INTO `t_doctor` VALUES (1149, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'bec825a0-a590-4fa0-86ae-cdc598276b95', '000139', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1150, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'beda0c5f-82f7-4179-be9b-d6248f14dd66', '000008', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1151, '89c93959-1473-46a2-ae74-135dc968d24c', 'c36526d1-bce1-4213-8b37-36b869b90c39', '000050', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1152, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'c431de4d-594d-4f66-a003-3f77a9d5d54b', '000108', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1153, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'c5172f6a-3081-4f39-aab4-4b088d9fbe94', '000096', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 15:07:51');
INSERT INTO `t_doctor` VALUES (1154, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'c863c944-ace9-4794-bcc4-cf963d96f818', '000047', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1155, '7fbac706-297f-4051-9fed-ee1b030c1a84', 'c8f94da2-33e9-4ee0-bb8c-2f993fa172b1', '000046', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1156, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'c932cd7a-bce2-4ccd-9f5a-fe8536f8a2d2', '000061', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:20:38');
INSERT INTO `t_doctor` VALUES (1157, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'ca26f045-4bbe-4028-a720-e37d97bd22ee', '000129', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1158, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', 'cac856f4-0a96-432a-a76a-c8c2e399e2ef', '000152', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 10:28:56');
INSERT INTO `t_doctor` VALUES (1159, 'e9e81599-2f82-421f-b702-96bd9a215493', 'cafa6800-6765-49c5-8e14-3861f1c10b7c', '666666', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1160, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'cb381d85-e322-4a1e-b726-de8053dc71ac', '000099', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1161, '7459780b-4bf8-4012-9117-194183bd9068', 'cfea7783-251f-48cf-8526-3949e6ec6d9f', '000185', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1162, 'edf99637-a046-48d5-85fa-730308656cd2', 'd0c3f020-b71c-4608-a6ff-7449fc4142ca', '000163', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1163, '7459780b-4bf8-4012-9117-194183bd9068', 'd2034bf0-b19a-488d-908a-404f3db2a1fc', '000187', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:27:19');
INSERT INTO `t_doctor` VALUES (1164, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'd30ae064-27d2-4a72-a667-484fd241f41b', '000064', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1165, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'd49cbdd4-8dd8-4ab8-8c41-6fb056051baa', '000071', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1166, 'e9e81599-2f82-421f-b702-96bd9a215493', 'd7c898ab-8447-4243-8980-b581424f3581', '999999', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1167, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'd9c0c528-2c52-446f-9d72-5c7b1e9bc001', '000073', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1168, '031ba775-f155-4a96-a05c-6ec45116235d', 'daa20b44-2bf4-492b-92ac-bbebf449f26f', '000195', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1169, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'dc520436-2050-40b4-a0a4-ae75391b4cbc', '000215', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1170, '3f11ad27-91c7-4d67-bedc-3568d8e3d096', 'dc7d4808-b3fe-4d93-be68-a40bea3e316f', '000218', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1171, '7459780b-4bf8-4012-9117-194183bd9068', 'dd2515ca-4a76-4c5c-af81-2de75964ed53', '000188', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1172, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'e45fd9e4-896c-4889-9635-9b75cedc4f99', '000270', 'DOCTOR_68', 1, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1173, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'e4bd0c5c-16f0-42d0-83e0-0c2749aee5bc', '000193', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1174, 'b432104c-5031-4ee1-bcea-9d65f4413bc5', 'e723acd9-4e28-4463-b8f0-8ad05490e2b7', '000007', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:10:31');
INSERT INTO `t_doctor` VALUES (1175, 'afa84b90-16de-43ac-8cca-bc535e519d86', 'e7c57aff-d805-416c-b91b-9f9bc308bc72', '333333', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1176, '3d3360dc-25d4-48a7-816f-659d5a6ba801', 'ea56ba4e-1a82-42c8-a51f-7303859eb59d', '000068', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1177, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'ebb74179-bc4f-434a-9a07-ea0459e05764', '000', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1178, 'bd811fef-9b75-46cc-9e82-44653ce7be4e', 'f087387c-abef-4ef1-9a95-8521c60e77cf', '8081', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1179, '2ce75017-b665-4f30-a35d-e9f4bb9e0f5e', 'f2131c9d-9335-46c0-8b40-4fc4e9b691a1', '000097', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1180, '031ba775-f155-4a96-a05c-6ec45116235d', 'f4671733-6106-48cd-9156-c0ba95376c97', '000128', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1181, 'c6bb4415-20ac-43c4-87ef-0607f7e8a57a', 'f47f003e-c51f-40b4-ab88-51b951d5e20c', '000168', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1182, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'f4db4910-a0a5-4404-9e6c-9c88b3f9a4d0', '000078', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-12 11:10:26');
INSERT INTO `t_doctor` VALUES (1183, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', 'f527ba6e-187d-4bef-ae94-2c680f2a92cc', '000166', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1184, '2b7e462e-c12e-4223-a543-04c0aa00e66e', 'f6c3576f-f257-4bf5-bf94-ffd0d237f2ce', '000155', 'DOCTOR_68', 0, NULL, '不限', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1185, '7b63e252-47af-40dc-8641-66ed52bcfbe4', 'f6f5dd9e-ee2f-41e4-bd2a-eaaa3237b850', '000130', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, '2026-06-03 15:28:58');
INSERT INTO `t_doctor` VALUES (1186, '02098d64-97b0-41ef-84f5-d2b35ee3785a', 'f858070d-5bea-4f59-81a8-605cb733985e', '000999', 'DOCTOR_68', 0, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1187, '699a08e5-b603-4af2-b39c-25aeedab9d78', 'fa5318ef-8e64-409d-a619-c87264d0d82e', '000076', 'DOCTOR_68', 1, NULL, '中级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1188, 'edf99637-a046-48d5-85fa-730308656cd2', 'faa7dce4-4adc-421e-a097-043d7eac3332', '000176', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1189, '031ba775-f155-4a96-a05c-6ec45116235d', 'fae6459a-1a73-4d19-9a7d-545d37928aa0', '000136', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1190, '7459780b-4bf8-4012-9117-194183bd9068', 'fd8ac175-7d86-46ee-b28c-d1ca2d5d728c', '000190', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1191, 'a18526ae-df79-4ce5-a5b5-f007c837e4c8', 'fe96ec9b-f5e8-41da-9fad-9950fe2b55a3', '000037', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-03-19 10:54:28', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1192, 'edf99637-a046-48d5-85fa-730308656cd2', '061d303b-9983-4091-8104-923617f257f1', '000309', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1193, 'c5302602-4687-4a2e-8cb7-241c0bedcd7f', '0c7608e6-6acb-4b8b-96c4-f98d39f99603', '000305', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 0, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, '2026-06-12 10:28:50');
INSERT INTO `t_doctor` VALUES (1194, 'de1b258c-298c-4a39-ba8f-25e08396e6a6', '5b90330d-dd7e-40fc-8dc2-756755dcf892', '000121', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1195, '85e84724-baea-40ab-8ea1-a15a228cd079', '90eb7e20-365d-497a-a718-a7991248be9d', '000306', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1196, 'b39cf43b-ba4d-4dcb-86dc-3a9e81cedaa9', '9845bca8-940f-4ffb-a81d-57e75dfd8d79', '000315', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, '2026-06-03 16:47:40');
INSERT INTO `t_doctor` VALUES (1197, '991e8087-4f8f-4d0d-af94-0f27e49ac40f', 'b03b6f80-44e0-49cd-b904-72499f526030', '000303', 'DOCTOR_68', 1, NULL, '师级助理', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-05-21 15:59:30', NULL, NULL);
INSERT INTO `t_doctor` VALUES (1198, 'edf99637-a046-48d5-85fa-730308656cd2', '6708472e-8d85-4463-823d-a608e3fdb09c', '000362', 'DOCTOR_68', 1, NULL, '士级', NULL, '', NULL, NULL, NULL, 1, 0, 0, NULL, NULL, '2026-06-12 15:08:04', NULL, NULL);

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
INSERT INTO `t_hospital` VALUES (2, '示例医院', '示例医院', 'rcxxk', 2, '/image/pics/logo.png', '', NULL, NULL, NULL, '示例地址', 0.0000000, 0.0000000, '00000000', '示例介绍', 0, 0, 'admin', '2021-06-21 17:21:57', NULL, '2026-03-19 11:07:40');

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
