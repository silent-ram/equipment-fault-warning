/*
 Navicat Premium Dump SQL

 Source Server         : cy
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : fault_warning_alert

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 03/06/2026 12:22:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_alert
-- ----------------------------
DROP TABLE IF EXISTS `t_alert`;
CREATE TABLE `t_alert`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `device_id` bigint NOT NULL COMMENT '设备ID',
  `device_name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '设备名称',
  `fault_probability` decimal(5, 4) NULL DEFAULT NULL COMMENT '故障概率',
  `alert_level` enum('INFO','WARNING','LOW','MEDIUM','HIGH','CRITICAL') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '告警类型',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '告警消息',
  `resolved` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否已解决',
  `resolved_at` datetime NULL DEFAULT NULL COMMENT '解决时间',
  `resolved_by` bigint NULL DEFAULT NULL COMMENT '解决人ID',
  `resolve_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理备注',
  `previous_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `upgraded_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_device_id`(`device_id` ASC) USING BTREE,
  INDEX `idx_resolved`(`resolved` ASC) USING BTREE,
  INDEX `idx_alert_level`(`alert_level` ASC) USING BTREE,
  INDEX `idx_created_at`(`created_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1167 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '告警表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_alert
-- ----------------------------
INSERT INTO `t_alert` VALUES (1100, 34, '工业机器人A1', 0.8500, 'HIGH', '故障概率预警', '当前故障概率: 0.8500', 1, '2026-03-15 11:00:00', 1, '已完成维修', NULL, NULL, '2026-04-03 03:26:43', '2026-04-03 03:26:43');
INSERT INTO `t_alert` VALUES (1101, 35, '数控机床B2', 0.7200, 'MEDIUM', '故障概率预警', '当前故障概率: 0.7200', 1, '2026-03-20 15:00:00', 1, '已检查无需维修', NULL, NULL, '2026-04-03 03:26:43', '2026-04-03 03:26:43');
INSERT INTO `t_alert` VALUES (1102, 36, '输送带C3', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:44:48', NULL, '', 'WARNING', '2026-04-06 19:35:00', '2026-04-03 03:26:43', '2026-04-06 19:44:48');
INSERT INTO `t_alert` VALUES (1103, 39, '包装机F6', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:44:51', NULL, '', 'WARNING', '2026-04-06 19:35:00', '2026-04-03 03:26:43', '2026-04-06 19:44:51');
INSERT INTO `t_alert` VALUES (1107, 34, '工业机器人A1', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:44:53', NULL, '', 'WARNING', '2026-04-06 19:35:00', '2026-04-03 03:26:47', '2026-04-06 19:44:53');
INSERT INTO `t_alert` VALUES (1108, 35, '数控机床B2', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:44:55', NULL, '', 'WARNING', '2026-04-06 19:35:00', '2026-04-03 03:26:47', '2026-04-06 19:44:55');
INSERT INTO `t_alert` VALUES (1109, 38, '压力机E5', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:44:58', NULL, '', 'WARNING', '2026-04-06 19:35:00', '2026-04-03 03:26:48', '2026-04-06 19:44:58');
INSERT INTO `t_alert` VALUES (1110, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:45:00', NULL, '', NULL, NULL, '2026-04-06 17:28:42', '2026-04-06 19:45:00');
INSERT INTO `t_alert` VALUES (1111, 35, '数控机床B2', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:45:02', NULL, '', NULL, NULL, '2026-04-06 17:28:42', '2026-04-06 19:45:02');
INSERT INTO `t_alert` VALUES (1112, 36, '输送带C3', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:45:04', NULL, '', NULL, NULL, '2026-04-06 17:28:42', '2026-04-06 19:45:04');
INSERT INTO `t_alert` VALUES (1113, 38, '压力机E5', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:45:06', NULL, '', NULL, NULL, '2026-04-06 17:28:42', '2026-04-06 19:45:06');
INSERT INTO `t_alert` VALUES (1114, 39, '包装机F6', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 19:45:08', NULL, '', NULL, NULL, '2026-04-06 17:28:42', '2026-04-06 19:45:08');
INSERT INTO `t_alert` VALUES (1115, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 20:10:29', NULL, '', NULL, NULL, '2026-04-06 20:05:57', '2026-04-06 20:10:29');
INSERT INTO `t_alert` VALUES (1116, 36, '输送带C3', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 20:10:31', NULL, '', NULL, NULL, '2026-04-06 20:06:01', '2026-04-06 20:10:31');
INSERT INTO `t_alert` VALUES (1117, 35, '数控机床B2', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 20:10:33', NULL, '', NULL, NULL, '2026-04-06 20:06:07', '2026-04-06 20:10:33');
INSERT INTO `t_alert` VALUES (1118, 38, '压力机E5', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 20:10:34', NULL, '', NULL, NULL, '2026-04-06 20:08:57', '2026-04-06 20:10:34');
INSERT INTO `t_alert` VALUES (1119, 39, '包装机F6', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 21:04:05', NULL, '', NULL, NULL, '2026-04-06 20:14:06', '2026-04-06 21:04:05');
INSERT INTO `t_alert` VALUES (1120, 41, '水泵G7', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 21:04:09', NULL, '', NULL, NULL, '2026-04-06 20:14:36', '2026-04-06 21:04:09');
INSERT INTO `t_alert` VALUES (1121, 42, 'Test Device', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 21:10:45', NULL, 'test resolution', NULL, NULL, '2026-04-06 21:09:46', '2026-04-06 21:10:45');
INSERT INTO `t_alert` VALUES (1122, 42, 'Test Device', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 22:01:09', NULL, '已维修', NULL, NULL, '2026-04-06 21:11:46', '2026-04-06 22:01:09');
INSERT INTO `t_alert` VALUES (1123, 42, 'Test Device', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 22:45:35', NULL, '', NULL, NULL, '2026-04-06 21:41:50', '2026-04-06 22:45:35');
INSERT INTO `t_alert` VALUES (1124, 42, 'Test Device', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 22:54:38', NULL, '666', NULL, NULL, '2026-04-06 22:12:45', '2026-04-06 22:54:38');
INSERT INTO `t_alert` VALUES (1125, 42, 'Test Device', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 22:55:27', NULL, '6666', NULL, NULL, '2026-04-06 22:43:21', '2026-04-06 22:55:27');
INSERT INTO `t_alert` VALUES (1126, 42, 'Test Device', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 23:08:14', NULL, '', NULL, NULL, '2026-04-06 22:55:36', '2026-04-06 23:08:14');
INSERT INTO `t_alert` VALUES (1127, 42, 'Test Device', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-06 23:17:35', NULL, '999', NULL, NULL, '2026-04-06 23:11:11', '2026-04-06 23:17:35');
INSERT INTO `t_alert` VALUES (1128, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:06:58', NULL, '', NULL, NULL, '2026-04-07 20:27:21', '2026-04-08 00:06:58');
INSERT INTO `t_alert` VALUES (1129, 43, 'test1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:02', NULL, '', NULL, NULL, '2026-04-07 20:44:38', '2026-04-08 00:07:02');
INSERT INTO `t_alert` VALUES (1130, 34, '工业机器人A1', 0.9936, 'HIGH', '故障概率预警', '当前故障概率: 0.99', 1, '2026-04-08 00:07:05', NULL, '', NULL, NULL, '2026-04-07 20:57:23', '2026-04-08 00:07:05');
INSERT INTO `t_alert` VALUES (1131, 43, 'test1', 0.9989, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:09', NULL, '', NULL, NULL, '2026-04-07 21:15:53', '2026-04-08 00:07:09');
INSERT INTO `t_alert` VALUES (1132, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:16', NULL, '', NULL, NULL, '2026-04-07 21:28:58', '2026-04-08 00:07:16');
INSERT INTO `t_alert` VALUES (1133, 43, 'test1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:19', NULL, '', NULL, NULL, '2026-04-07 21:46:18', '2026-04-08 00:07:19');
INSERT INTO `t_alert` VALUES (1134, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:27', NULL, '666', NULL, NULL, '2026-04-07 21:59:58', '2026-04-08 00:07:27');
INSERT INTO `t_alert` VALUES (1135, 43, 'test1', 0.9926, 'HIGH', '故障概率预警', '当前故障概率: 0.99', 1, '2026-04-08 00:07:41', NULL, '', NULL, NULL, '2026-04-07 22:16:23', '2026-04-08 00:07:41');
INSERT INTO `t_alert` VALUES (1136, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:44', NULL, '', NULL, NULL, '2026-04-07 22:32:08', '2026-04-08 00:07:44');
INSERT INTO `t_alert` VALUES (1137, 43, 'test1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:49', NULL, '', NULL, NULL, '2026-04-07 22:46:43', '2026-04-08 00:07:49');
INSERT INTO `t_alert` VALUES (1138, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:53', NULL, '', NULL, NULL, '2026-04-07 23:02:43', '2026-04-08 00:07:53');
INSERT INTO `t_alert` VALUES (1139, 43, 'test1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:07:56', NULL, '', NULL, NULL, '2026-04-07 23:16:53', '2026-04-08 00:07:56');
INSERT INTO `t_alert` VALUES (1140, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:08:01', NULL, '', NULL, NULL, '2026-04-07 23:33:28', '2026-04-08 00:08:01');
INSERT INTO `t_alert` VALUES (1141, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:08:05', NULL, '', NULL, NULL, '2026-04-08 00:04:18', '2026-04-08 00:08:05');
INSERT INTO `t_alert` VALUES (1142, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:11:13', NULL, '', NULL, NULL, '2026-04-08 00:10:58', '2026-04-08 00:11:13');
INSERT INTO `t_alert` VALUES (1143, 34, '工业机器人A1', 0.9917, 'HIGH', '故障概率预警', '当前故障概率: 0.99', 1, '2026-04-08 00:15:42', NULL, '', NULL, NULL, '2026-04-08 00:15:18', '2026-04-08 00:15:42');
INSERT INTO `t_alert` VALUES (1144, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:21:50', NULL, '', NULL, NULL, '2026-04-08 00:16:08', '2026-04-08 00:21:50');
INSERT INTO `t_alert` VALUES (1145, 34, '工业机器人A1', 0.9994, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:23:42', NULL, '', NULL, NULL, '2026-04-08 00:23:03', '2026-04-08 00:23:42');
INSERT INTO `t_alert` VALUES (1146, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-08 00:39:04', NULL, '', NULL, NULL, '2026-04-08 00:26:28', '2026-04-08 00:39:04');
INSERT INTO `t_alert` VALUES (1147, 34, '工业机器人A1', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-10 01:45:12', NULL, '', 'WARNING', '2026-04-09 19:06:00', '2026-04-08 19:04:33', '2026-04-10 01:45:12');
INSERT INTO `t_alert` VALUES (1148, 34, '工业机器人A1', 0.8733, 'MEDIUM', '故障概率预警', '当前故障概率: 0.87', 1, '2026-04-10 01:45:20', NULL, '', NULL, NULL, '2026-04-10 01:44:36', '2026-04-10 01:45:20');
INSERT INTO `t_alert` VALUES (1149, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-20 02:10:29', NULL, '', NULL, NULL, '2026-04-20 02:09:43', '2026-04-20 02:10:29');
INSERT INTO `t_alert` VALUES (1150, 43, 'test1', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-25 17:52:28', NULL, NULL, 'WARNING', '2026-04-25 00:50:00', '2026-04-20 02:13:38', '2026-04-25 17:52:28');
INSERT INTO `t_alert` VALUES (1151, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-25 17:55:49', NULL, '', NULL, NULL, '2026-04-25 00:59:26', '2026-04-25 17:55:49');
INSERT INTO `t_alert` VALUES (1152, 43, 'test1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-25 17:55:45', NULL, '', NULL, NULL, '2026-04-25 01:19:01', '2026-04-25 17:55:45');
INSERT INTO `t_alert` VALUES (1153, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-25 17:55:41', NULL, '', NULL, NULL, '2026-04-25 17:36:52', '2026-04-25 17:55:41');
INSERT INTO `t_alert` VALUES (1154, 34, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-25 17:56:13', NULL, '', NULL, NULL, '2026-04-25 17:55:57', '2026-04-25 17:56:13');
INSERT INTO `t_alert` VALUES (1155, 43, 'test1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-25 18:12:19', NULL, '', NULL, NULL, '2026-04-25 17:58:12', '2026-04-25 18:12:19');
INSERT INTO `t_alert` VALUES (1156, 43, 'test1', 0.9911, 'HIGH', '故障概率预警', '当前故障概率: 0.99', 1, '2026-04-25 20:02:36', NULL, '', NULL, NULL, '2026-04-25 18:14:42', '2026-04-25 20:02:36');
INSERT INTO `t_alert` VALUES (1157, 43, 'test1', 1.0000, 'CRITICAL', '故障概率预警', '当前故障概率: 1.00', 1, '2026-04-30 04:22:05', NULL, '', 'WARNING', '2026-04-26 20:07:00', '2026-04-25 20:05:06', '2026-04-30 04:22:05');
INSERT INTO `t_alert` VALUES (1158, 43, 'test1', 0.8902, 'LOW', '故障概率预警', '当前故障概率: 0.89', 1, '2026-04-30 06:45:43', NULL, '', NULL, NULL, '2026-04-30 06:44:53', '2026-04-30 06:45:43');
INSERT INTO `t_alert` VALUES (1159, 43, 'test1', 0.8942, 'MEDIUM', '故障概率预警', '当前故障概率: 0.89', 1, '2026-04-30 06:45:54', NULL, '', NULL, NULL, '2026-04-30 06:45:44', '2026-04-30 06:45:54');
INSERT INTO `t_alert` VALUES (1160, 34, '工业机器人A1', 0.9942, 'MEDIUM', '故障概率预警', '当前故障概率: 0.99', 1, '2026-04-30 20:46:44', NULL, '', NULL, NULL, '2026-04-30 20:46:18', '2026-04-30 20:46:44');
INSERT INTO `t_alert` VALUES (1161, 48, '压力机E5', 0.7696, 'LOW', '故障概率预警', '当前故障概率: 0.77', 1, '2026-05-05 15:56:42', NULL, '', NULL, NULL, '2026-05-05 15:00:12', '2026-05-05 15:56:42');
INSERT INTO `t_alert` VALUES (1162, 45, '数控机床B2', 0.9495, 'HIGH', '故障概率预警', '当前故障概率: 0.95', 1, '2026-05-05 15:56:37', NULL, '', NULL, NULL, '2026-05-05 15:01:10', '2026-05-05 15:56:37');
INSERT INTO `t_alert` VALUES (1163, 44, '工业机器人A1', 0.9998, 'LOW', '故障概率预警', '当前故障概率: 1.00', 1, '2026-05-05 18:05:36', NULL, '1111', NULL, NULL, '2026-05-05 18:00:49', '2026-05-05 18:05:36');
INSERT INTO `t_alert` VALUES (1164, 44, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-05-12 16:12:36', NULL, '', NULL, NULL, '2026-05-12 16:12:17', '2026-05-12 16:12:36');
INSERT INTO `t_alert` VALUES (1165, 44, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-05-12 16:12:45', NULL, '', NULL, NULL, '2026-05-12 16:12:37', '2026-05-12 16:12:45');
INSERT INTO `t_alert` VALUES (1166, 44, '工业机器人A1', 1.0000, 'HIGH', '故障概率预警', '当前故障概率: 1.00', 1, '2026-05-12 16:15:35', NULL, '停机', NULL, NULL, '2026-05-12 16:15:07', '2026-05-12 16:15:35');

-- ----------------------------
-- Table structure for t_config
-- ----------------------------
DROP TABLE IF EXISTS `t_config`;
CREATE TABLE `t_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `config_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置值',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '配置描述',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `key`(`config_key` ASC) USING BTREE,
  INDEX `idx_key`(`config_key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_config
-- ----------------------------
INSERT INTO `t_config` VALUES (7, 'fault_threshold', '0.7', NULL, '2026-04-03 03:26:43', '2026-04-03 03:26:43');
INSERT INTO `t_config` VALUES (8, 'check_interval', '10000', NULL, '2026-04-03 03:26:43', '2026-04-03 03:26:43');
INSERT INTO `t_config` VALUES (9, 'alert_retention_days', '30', NULL, '2026-04-03 03:26:43', '2026-04-03 03:26:43');

-- ----------------------------
-- Table structure for t_message
-- ----------------------------
DROP TABLE IF EXISTS `t_message`;
CREATE TABLE `t_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `related_id` bigint NULL DEFAULT NULL,
  `is_read` tinyint(1) NULL DEFAULT 0,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_is_read`(`is_read` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 45 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_message
-- ----------------------------
INSERT INTO `t_message` VALUES (1, 3, 'ALERT', '【HIGH级告警】Test Device', '当前故障概率: 1.00', 1123, 1, '2026-04-06 21:41:50');
INSERT INTO `t_message` VALUES (2, 3, 'ALERT', '【HIGH级告警】Test Device', '当前故障概率: 1.00', 1124, 1, '2026-04-06 22:12:45');
INSERT INTO `t_message` VALUES (3, 3, 'ALERT', '【HIGH级告警】Test Device', '当前故障概率: 1.00', 1125, 1, '2026-04-06 22:43:22');
INSERT INTO `t_message` VALUES (4, 3, 'ALERT', '【HIGH级告警】Test Device', '当前故障概率: 1.00', 1126, 1, '2026-04-06 22:55:37');
INSERT INTO `t_message` VALUES (5, 3, 'ALERT', '【HIGH级告警】Test Device', '当前故障概率: 1.00', 1127, 1, '2026-04-06 23:11:12');
INSERT INTO `t_message` VALUES (6, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1128, 1, '2026-04-07 20:27:22');
INSERT INTO `t_message` VALUES (7, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1129, 1, '2026-04-07 20:44:38');
INSERT INTO `t_message` VALUES (8, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1130, 1, '2026-04-07 20:57:23');
INSERT INTO `t_message` VALUES (9, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1131, 1, '2026-04-07 21:15:53');
INSERT INTO `t_message` VALUES (10, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1132, 1, '2026-04-07 21:28:58');
INSERT INTO `t_message` VALUES (11, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1133, 1, '2026-04-07 21:46:18');
INSERT INTO `t_message` VALUES (12, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1134, 1, '2026-04-07 21:59:58');
INSERT INTO `t_message` VALUES (13, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1135, 1, '2026-04-07 22:16:23');
INSERT INTO `t_message` VALUES (14, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1136, 1, '2026-04-07 22:32:08');
INSERT INTO `t_message` VALUES (15, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1137, 1, '2026-04-07 22:46:43');
INSERT INTO `t_message` VALUES (16, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1138, 1, '2026-04-07 23:02:44');
INSERT INTO `t_message` VALUES (17, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1139, 1, '2026-04-07 23:16:53');
INSERT INTO `t_message` VALUES (18, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1140, 1, '2026-04-07 23:33:28');
INSERT INTO `t_message` VALUES (19, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1141, 1, '2026-04-08 00:04:18');
INSERT INTO `t_message` VALUES (20, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1142, 1, '2026-04-08 00:10:58');
INSERT INTO `t_message` VALUES (21, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 0.99', 1143, 1, '2026-04-08 00:15:18');
INSERT INTO `t_message` VALUES (22, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1144, 1, '2026-04-08 00:16:08');
INSERT INTO `t_message` VALUES (23, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1145, 1, '2026-04-08 00:23:03');
INSERT INTO `t_message` VALUES (24, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1146, 1, '2026-04-08 00:26:29');
INSERT INTO `t_message` VALUES (25, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1147, 1, '2026-04-08 19:04:34');
INSERT INTO `t_message` VALUES (26, 3, 'ALERT', '【MEDIUM级告警】工业机器人A1', '当前故障概率: 0.87', 1148, 1, '2026-04-10 01:44:36');
INSERT INTO `t_message` VALUES (27, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1149, 1, '2026-04-20 02:09:44');
INSERT INTO `t_message` VALUES (28, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1150, 1, '2026-04-20 02:13:38');
INSERT INTO `t_message` VALUES (29, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1151, 1, '2026-04-25 00:59:26');
INSERT INTO `t_message` VALUES (30, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1152, 1, '2026-04-25 01:19:01');
INSERT INTO `t_message` VALUES (31, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1153, 1, '2026-04-25 17:36:52');
INSERT INTO `t_message` VALUES (32, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1154, 1, '2026-04-25 17:55:57');
INSERT INTO `t_message` VALUES (33, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1155, 1, '2026-04-25 17:58:12');
INSERT INTO `t_message` VALUES (34, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1156, 1, '2026-04-25 18:14:42');
INSERT INTO `t_message` VALUES (35, 3, 'ALERT', '【HIGH级告警】test1', '当前故障概率: 1.00', 1157, 1, '2026-04-25 20:05:07');
INSERT INTO `t_message` VALUES (36, 3, 'ALERT', '【LOW级告警】test1', '当前故障概率: 0.78', 1158, 1, '2026-04-30 06:44:53');
INSERT INTO `t_message` VALUES (37, 3, 'ALERT', '【MEDIUM级告警】test1', '当前故障概率: 0.89', 1159, 1, '2026-04-30 06:45:44');
INSERT INTO `t_message` VALUES (38, 3, 'ALERT', '【MEDIUM级告警】工业机器人A1', '当前故障概率: 0.88', 1160, 1, '2026-04-30 20:46:19');
INSERT INTO `t_message` VALUES (39, 3, 'ALERT', '【LOW级告警】压力机E5', '当前故障概率: 0.74', 1161, 1, '2026-05-05 15:00:14');
INSERT INTO `t_message` VALUES (40, 3, 'ALERT', '【HIGH级告警】数控机床B2', '当前故障概率: 0.95', 1162, 1, '2026-05-05 15:01:10');
INSERT INTO `t_message` VALUES (41, 3, 'ALERT', '【LOW级告警】工业机器人A1', '当前故障概率: 0.76', 1163, 1, '2026-05-05 18:00:49');
INSERT INTO `t_message` VALUES (42, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 0.90', 1164, 1, '2026-05-12 16:12:17');
INSERT INTO `t_message` VALUES (43, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1165, 1, '2026-05-12 16:12:37');
INSERT INTO `t_message` VALUES (44, 3, 'ALERT', '【HIGH级告警】工业机器人A1', '当前故障概率: 1.00', 1166, 1, '2026-05-12 16:15:07');

-- ----------------------------
-- Table structure for t_notification_config
-- ----------------------------
DROP TABLE IF EXISTS `t_notification_config`;
CREATE TABLE `t_notification_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `alert_level` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `enable_push` tinyint(1) NULL DEFAULT 1,
  `enable_message` tinyint(1) NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_level`(`user_id` ASC, `alert_level` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_notification_config
-- ----------------------------

-- ----------------------------
-- Table structure for t_sensor_config
-- ----------------------------
DROP TABLE IF EXISTS `t_sensor_config`;
CREATE TABLE `t_sensor_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `device_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sensor_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `enabled` tinyint(1) NULL DEFAULT 1,
  `alert_threshold` double NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_device_sensor`(`device_type` ASC, `sensor_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 29 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_sensor_config
-- ----------------------------
INSERT INTO `t_sensor_config` VALUES (1, '工业机器人', 'temperature', 1, 80, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (2, '工业机器人', 'vibration', 1, 0.6, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (3, '工业机器人', 'pressure', 1, 130, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (4, '工业机器人', 'current', 1, 7, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (5, '数控机床', 'temperature', 1, 80, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (6, '数控机床', 'vibration', 1, 0.6, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (7, '数控机床', 'current', 1, 7, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (8, '输送设备', 'temperature', 1, 60, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (9, '输送设备', 'vibration', 1, 0.5, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (10, '焊接设备', 'temperature', 1, 100, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (11, '焊接设备', 'current', 1, 8, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (12, '压力设备', 'temperature', 1, 90, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (13, '压力设备', 'pressure', 1, 150, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (14, '包装设备', 'temperature', 1, 50, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (15, '包装设备', 'current', 1, 5, '2026-04-06 19:26:45', '2026-04-06 19:26:45');
INSERT INTO `t_sensor_config` VALUES (16, '水泵设备', 'temperature', 1, 60, '2026-04-06 20:14:03', '2026-04-06 20:14:03');
INSERT INTO `t_sensor_config` VALUES (17, '水泵设备', 'vibration', 1, 0.5, '2026-04-06 20:14:03', '2026-04-06 20:14:03');
INSERT INTO `t_sensor_config` VALUES (18, '水泵设备', 'pressure', 1, 150, '2026-04-06 20:14:03', '2026-04-06 20:14:03');
INSERT INTO `t_sensor_config` VALUES (19, '水泵设备', 'current', 1, 5, '2026-04-06 20:14:03', '2026-04-06 20:14:03');
INSERT INTO `t_sensor_config` VALUES (20, '包装设备', 'vibration', 1, 0.5, '2026-04-06 20:14:03', '2026-04-06 20:14:03');
INSERT INTO `t_sensor_config` VALUES (21, '包装设备', 'pressure', 1, 150, '2026-04-06 20:14:03', '2026-04-06 20:14:03');
INSERT INTO `t_sensor_config` VALUES (23, 'Test Device', 'test_sensor', 1, 50, '2026-04-06 21:10:10', '2026-04-06 21:10:10');
INSERT INTO `t_sensor_config` VALUES (24, '数控机床', 'pressure', 1, 130, '2026-05-05 14:38:26', '2026-05-05 14:38:26');
INSERT INTO `t_sensor_config` VALUES (25, '输送设备', 'pressure', 1, 130, '2026-05-05 14:38:26', '2026-05-05 14:38:26');
INSERT INTO `t_sensor_config` VALUES (26, '焊接设备', 'vibration', 1, 0.6, '2026-05-05 14:38:26', '2026-05-05 14:38:26');
INSERT INTO `t_sensor_config` VALUES (27, '焊接设备', 'pressure', 1, 150, '2026-05-05 14:38:26', '2026-05-05 14:38:26');
INSERT INTO `t_sensor_config` VALUES (28, '压力设备', 'vibration', 1, 0.6, '2026-05-05 14:38:26', '2026-05-05 14:38:26');

SET FOREIGN_KEY_CHECKS = 1;
