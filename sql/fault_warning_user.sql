/*
 Navicat Premium Dump SQL

 Source Server         : cy
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : fault_warning_user

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 03/06/2026 12:23:15
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_operation_log
-- ----------------------------
DROP TABLE IF EXISTS `t_operation_log`;
CREATE TABLE `t_operation_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `operation_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `operation_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `device_id` bigint NULL DEFAULT NULL,
  `ip_address` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user`(`user_id` ASC) USING BTREE,
  INDEX `idx_type`(`operation_type` ASC) USING BTREE,
  INDEX `idx_created`(`created_at` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 495 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_operation_log
-- ----------------------------
INSERT INTO `t_operation_log` VALUES (1, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 21:34:17');
INSERT INTO `t_operation_log` VALUES (2, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 21:34:24');
INSERT INTO `t_operation_log` VALUES (3, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 21:34:34');
INSERT INTO `t_operation_log` VALUES (4, 0, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-06 21:34:34');
INSERT INTO `t_operation_log` VALUES (5, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 21:34:40');
INSERT INTO `t_operation_log` VALUES (6, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 21:35:46');
INSERT INTO `t_operation_log` VALUES (7, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 21:38:17');
INSERT INTO `t_operation_log` VALUES (8, 0, 'unknown', 'DEVICE', '更新设备状态: Test Device -> NORMAL', 42, '127.0.0.1', '2026-04-06 22:01:09');
INSERT INTO `t_operation_log` VALUES (9, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理: 当前故障概率: 1.00', 42, '127.0.0.1', '2026-04-06 22:01:09');
INSERT INTO `t_operation_log` VALUES (10, 0, 'admin', 'ALERT', '处理告警ID:1122 - 已维修', 42, '127.0.0.1', '2026-04-06 22:01:10');
INSERT INTO `t_operation_log` VALUES (11, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 22:08:01');
INSERT INTO `t_operation_log` VALUES (12, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 22:16:13');
INSERT INTO `t_operation_log` VALUES (13, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 22:16:24');
INSERT INTO `t_operation_log` VALUES (14, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 22:19:29');
INSERT INTO `t_operation_log` VALUES (15, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-06 22:21:12');
INSERT INTO `t_operation_log` VALUES (16, 0, 'admin', 'DEVICE', '更新模拟开关: Test Device -> 开启', 42, '127.0.0.1', '2026-04-06 22:43:14');
INSERT INTO `t_operation_log` VALUES (17, 0, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-06 22:44:14');
INSERT INTO `t_operation_log` VALUES (18, 0, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-06 22:44:22');
INSERT INTO `t_operation_log` VALUES (19, 0, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-06 22:44:27');
INSERT INTO `t_operation_log` VALUES (20, 0, 'admin', 'ALERT', '处理告警ID:1123 - 待维修', 42, '127.0.0.1', '2026-04-06 22:45:35');
INSERT INTO `t_operation_log` VALUES (21, 0, 'admin', 'MAINTENANCE', '更新维修记录ID:13', 38, '127.0.0.1', '2026-04-06 22:53:12');
INSERT INTO `t_operation_log` VALUES (22, 0, 'admin', 'MAINTENANCE', '更新维修记录ID:13', 38, '127.0.0.1', '2026-04-06 22:53:29');
INSERT INTO `t_operation_log` VALUES (23, 0, 'admin', 'MAINTENANCE', '更新维修记录ID:13', 38, '127.0.0.1', '2026-04-06 22:53:45');
INSERT INTO `t_operation_log` VALUES (24, 0, 'admin', 'MAINTENANCE', '更新维修记录ID:15', 34, '127.0.0.1', '2026-04-06 22:53:55');
INSERT INTO `t_operation_log` VALUES (25, 0, 'admin', 'ALERT', '处理告警ID:1124 - 待维修', 42, '127.0.0.1', '2026-04-06 22:54:38');
INSERT INTO `t_operation_log` VALUES (26, 0, 'unknown', 'DEVICE', '更新设备状态: Test Device -> NORMAL', 42, '127.0.0.1', '2026-04-06 22:55:27');
INSERT INTO `t_operation_log` VALUES (27, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理: 当前故障概率: 1.00', 42, '127.0.0.1', '2026-04-06 22:55:28');
INSERT INTO `t_operation_log` VALUES (28, 0, 'admin', 'ALERT', '处理告警ID:1125 - 已维修', 42, '127.0.0.1', '2026-04-06 22:55:28');
INSERT INTO `t_operation_log` VALUES (29, 0, 'admin', 'MAINTENANCE', '更新维修记录ID:15', 34, '127.0.0.1', '2026-04-06 22:59:16');
INSERT INTO `t_operation_log` VALUES (30, 0, 'admin', 'MAINTENANCE', '更新维修记录ID:13', 38, '127.0.0.1', '2026-04-06 23:08:03');
INSERT INTO `t_operation_log` VALUES (31, 0, 'admin', 'MAINTENANCE', '更新维修记录ID:15', 34, '127.0.0.1', '2026-04-06 23:08:07');
INSERT INTO `t_operation_log` VALUES (32, 0, 'unknown', 'DEVICE', '更新设备状态: Test Device -> NORMAL', 42, '127.0.0.1', '2026-04-06 23:08:15');
INSERT INTO `t_operation_log` VALUES (33, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理: 当前故障概率: 1.00', 42, '127.0.0.1', '2026-04-06 23:08:15');
INSERT INTO `t_operation_log` VALUES (34, 0, 'admin', 'ALERT', '处理告警ID:1126 - 已维修', 42, '127.0.0.1', '2026-04-06 23:08:15');
INSERT INTO `t_operation_log` VALUES (35, 0, 'admin', 'DEVICE', '更新模拟开关: Test Device -> 开启', 42, '127.0.0.1', '2026-04-06 23:14:58');
INSERT INTO `t_operation_log` VALUES (36, 0, 'admin', 'DEVICE', '更新模拟开关: Test Device -> 关闭', 42, '127.0.0.1', '2026-04-06 23:14:58');
INSERT INTO `t_operation_log` VALUES (37, 0, 'unknown', 'DEVICE', '更新设备状态: Test Device -> NORMAL', 42, '127.0.0.1', '2026-04-06 23:17:35');
INSERT INTO `t_operation_log` VALUES (38, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理: 当前故障概率: 1.00', 42, '127.0.0.1', '2026-04-06 23:17:35');
INSERT INTO `t_operation_log` VALUES (39, 0, 'admin', 'ALERT', '处理告警ID:1127 - 已维修', 42, '127.0.0.1', '2026-04-06 23:17:36');
INSERT INTO `t_operation_log` VALUES (40, 0, 'admin', 'DEVICE', '更新设备状态: Test Device -> OFFLINE', 42, '127.0.0.1', '2026-04-07 19:59:35');
INSERT INTO `t_operation_log` VALUES (41, 0, 'admin', 'DEVICE', '更新设备状态: Test Device -> OFFLINE', 42, '127.0.0.1', '2026-04-07 20:00:06');
INSERT INTO `t_operation_log` VALUES (42, 0, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-07 20:04:26');
INSERT INTO `t_operation_log` VALUES (43, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-07 20:21:43');
INSERT INTO `t_operation_log` VALUES (44, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-07 20:23:04');
INSERT INTO `t_operation_log` VALUES (45, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-07 20:23:21');
INSERT INTO `t_operation_log` VALUES (46, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-07 20:28:43');
INSERT INTO `t_operation_log` VALUES (47, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-07 20:30:13');
INSERT INTO `t_operation_log` VALUES (48, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-07 20:40:42');
INSERT INTO `t_operation_log` VALUES (49, 3, 'admin', 'DEVICE', '创建设备: test1', NULL, '127.0.0.1', '2026-04-07 20:42:33');
INSERT INTO `t_operation_log` VALUES (50, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-07 20:42:42');
INSERT INTO `t_operation_log` VALUES (51, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-07 23:35:39');
INSERT INTO `t_operation_log` VALUES (52, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-07 23:35:43');
INSERT INTO `t_operation_log` VALUES (53, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-07 23:56:14');
INSERT INTO `t_operation_log` VALUES (54, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-07 23:59:11');
INSERT INTO `t_operation_log` VALUES (55, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:06:58');
INSERT INTO `t_operation_log` VALUES (56, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:06:59');
INSERT INTO `t_operation_log` VALUES (57, 3, 'admin', 'ALERT', '处理告警ID:1128 - 停机', 34, '127.0.0.1', '2026-04-08 00:06:59');
INSERT INTO `t_operation_log` VALUES (58, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-08 00:07:02');
INSERT INTO `t_operation_log` VALUES (59, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-08 00:07:02');
INSERT INTO `t_operation_log` VALUES (60, 3, 'admin', 'ALERT', '处理告警ID:1129 - 停机', 43, '127.0.0.1', '2026-04-08 00:07:02');
INSERT INTO `t_operation_log` VALUES (61, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:07:06');
INSERT INTO `t_operation_log` VALUES (62, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 0.99', 34, '127.0.0.1', '2026-04-08 00:07:06');
INSERT INTO `t_operation_log` VALUES (63, 3, 'admin', 'ALERT', '处理告警ID:1130 - 停机', 34, '127.0.0.1', '2026-04-08 00:07:06');
INSERT INTO `t_operation_log` VALUES (64, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-08 00:07:09');
INSERT INTO `t_operation_log` VALUES (65, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-08 00:07:09');
INSERT INTO `t_operation_log` VALUES (66, 3, 'admin', 'ALERT', '处理告警ID:1131 - 停机', 43, '127.0.0.1', '2026-04-08 00:07:10');
INSERT INTO `t_operation_log` VALUES (67, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:07:16');
INSERT INTO `t_operation_log` VALUES (68, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:07:16');
INSERT INTO `t_operation_log` VALUES (69, 3, 'admin', 'ALERT', '处理告警ID:1132 - 停机', 34, '127.0.0.1', '2026-04-08 00:07:17');
INSERT INTO `t_operation_log` VALUES (70, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-08 00:07:19');
INSERT INTO `t_operation_log` VALUES (71, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-08 00:07:20');
INSERT INTO `t_operation_log` VALUES (72, 3, 'admin', 'ALERT', '处理告警ID:1133 - 停机', 43, '127.0.0.1', '2026-04-08 00:07:20');
INSERT INTO `t_operation_log` VALUES (73, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:07:27');
INSERT INTO `t_operation_log` VALUES (74, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:07:27');
INSERT INTO `t_operation_log` VALUES (75, 3, 'admin', 'ALERT', '处理告警ID:1134 - 停机', 34, '127.0.0.1', '2026-04-08 00:07:27');
INSERT INTO `t_operation_log` VALUES (76, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-08 00:07:41');
INSERT INTO `t_operation_log` VALUES (77, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 0.99', 43, '127.0.0.1', '2026-04-08 00:07:41');
INSERT INTO `t_operation_log` VALUES (78, 3, 'admin', 'ALERT', '处理告警ID:1135 - 停机', 43, '127.0.0.1', '2026-04-08 00:07:41');
INSERT INTO `t_operation_log` VALUES (79, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:07:45');
INSERT INTO `t_operation_log` VALUES (80, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:07:46');
INSERT INTO `t_operation_log` VALUES (81, 3, 'admin', 'ALERT', '处理告警ID:1136 - 停机', 34, '127.0.0.1', '2026-04-08 00:07:46');
INSERT INTO `t_operation_log` VALUES (82, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-08 00:07:49');
INSERT INTO `t_operation_log` VALUES (83, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-08 00:07:49');
INSERT INTO `t_operation_log` VALUES (84, 3, 'admin', 'ALERT', '处理告警ID:1137 - 停机', 43, '127.0.0.1', '2026-04-08 00:07:50');
INSERT INTO `t_operation_log` VALUES (85, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:07:54');
INSERT INTO `t_operation_log` VALUES (86, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:07:54');
INSERT INTO `t_operation_log` VALUES (87, 3, 'admin', 'ALERT', '处理告警ID:1138 - 停机', 34, '127.0.0.1', '2026-04-08 00:07:54');
INSERT INTO `t_operation_log` VALUES (88, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-08 00:07:57');
INSERT INTO `t_operation_log` VALUES (89, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-08 00:07:57');
INSERT INTO `t_operation_log` VALUES (90, 3, 'admin', 'ALERT', '处理告警ID:1139 - 停机', 43, '127.0.0.1', '2026-04-08 00:07:58');
INSERT INTO `t_operation_log` VALUES (91, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:08:01');
INSERT INTO `t_operation_log` VALUES (92, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:08:02');
INSERT INTO `t_operation_log` VALUES (93, 3, 'admin', 'ALERT', '处理告警ID:1140 - 停机', 34, '127.0.0.1', '2026-04-08 00:08:02');
INSERT INTO `t_operation_log` VALUES (94, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:08:05');
INSERT INTO `t_operation_log` VALUES (95, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:08:05');
INSERT INTO `t_operation_log` VALUES (96, 3, 'admin', 'ALERT', '处理告警ID:1141 - 停机', 34, '127.0.0.1', '2026-04-08 00:08:05');
INSERT INTO `t_operation_log` VALUES (97, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 00:10:55');
INSERT INTO `t_operation_log` VALUES (98, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:11:13');
INSERT INTO `t_operation_log` VALUES (99, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:11:13');
INSERT INTO `t_operation_log` VALUES (100, 3, 'admin', 'ALERT', '处理告警ID:1142 - 停机', 34, '127.0.0.1', '2026-04-08 00:11:14');
INSERT INTO `t_operation_log` VALUES (101, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 00:13:50');
INSERT INTO `t_operation_log` VALUES (102, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-待维修: 当前故障概率: 0.99', 34, '127.0.0.1', '2026-04-08 00:15:42');
INSERT INTO `t_operation_log` VALUES (103, 3, 'admin', 'ALERT', '处理告警ID:1143 - 待维修', 34, '127.0.0.1', '2026-04-08 00:15:43');
INSERT INTO `t_operation_log` VALUES (104, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:21:51');
INSERT INTO `t_operation_log` VALUES (105, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:21:51');
INSERT INTO `t_operation_log` VALUES (106, 3, 'admin', 'ALERT', '处理告警ID:1144 - 停机', 34, '127.0.0.1', '2026-04-08 00:21:51');
INSERT INTO `t_operation_log` VALUES (107, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 00:21:57');
INSERT INTO `t_operation_log` VALUES (108, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-08 00:21:57');
INSERT INTO `t_operation_log` VALUES (109, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-待维修: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:23:42');
INSERT INTO `t_operation_log` VALUES (110, 3, 'admin', 'ALERT', '处理告警ID:1145 - 待维修', 34, '127.0.0.1', '2026-04-08 00:23:42');
INSERT INTO `t_operation_log` VALUES (111, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:23:48');
INSERT INTO `t_operation_log` VALUES (112, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-08 00:23:49');
INSERT INTO `t_operation_log` VALUES (113, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 00:23:49');
INSERT INTO `t_operation_log` VALUES (114, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-08 00:23:50');
INSERT INTO `t_operation_log` VALUES (115, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:38:30');
INSERT INTO `t_operation_log` VALUES (116, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 00:39:05');
INSERT INTO `t_operation_log` VALUES (117, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-08 00:39:05');
INSERT INTO `t_operation_log` VALUES (118, 3, 'admin', 'ALERT', '处理告警ID:1146 - 停机', 34, '127.0.0.1', '2026-04-08 00:39:05');
INSERT INTO `t_operation_log` VALUES (119, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:04:31');
INSERT INTO `t_operation_log` VALUES (120, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:04:35');
INSERT INTO `t_operation_log` VALUES (121, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-08 19:04:35');
INSERT INTO `t_operation_log` VALUES (122, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:04:37');
INSERT INTO `t_operation_log` VALUES (123, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-08 19:04:38');
INSERT INTO `t_operation_log` VALUES (124, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:05:03');
INSERT INTO `t_operation_log` VALUES (125, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:09:59');
INSERT INTO `t_operation_log` VALUES (126, 0, 'unknown', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-08 19:10:10');
INSERT INTO `t_operation_log` VALUES (127, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:11:12');
INSERT INTO `t_operation_log` VALUES (128, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:11:17');
INSERT INTO `t_operation_log` VALUES (129, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:11:24');
INSERT INTO `t_operation_log` VALUES (130, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:11:27');
INSERT INTO `t_operation_log` VALUES (131, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:11:31');
INSERT INTO `t_operation_log` VALUES (132, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:11:33');
INSERT INTO `t_operation_log` VALUES (133, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:11:38');
INSERT INTO `t_operation_log` VALUES (134, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:11:41');
INSERT INTO `t_operation_log` VALUES (135, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:11:43');
INSERT INTO `t_operation_log` VALUES (136, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:11:48');
INSERT INTO `t_operation_log` VALUES (137, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:11:53');
INSERT INTO `t_operation_log` VALUES (138, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:11:57');
INSERT INTO `t_operation_log` VALUES (139, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-08 19:11:57');
INSERT INTO `t_operation_log` VALUES (140, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:19:28');
INSERT INTO `t_operation_log` VALUES (141, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:19:33');
INSERT INTO `t_operation_log` VALUES (142, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-08 19:19:33');
INSERT INTO `t_operation_log` VALUES (143, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:20:47');
INSERT INTO `t_operation_log` VALUES (144, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:21:47');
INSERT INTO `t_operation_log` VALUES (145, 0, 'unknown', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-08 19:22:18');
INSERT INTO `t_operation_log` VALUES (146, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:24:50');
INSERT INTO `t_operation_log` VALUES (147, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:24:58');
INSERT INTO `t_operation_log` VALUES (148, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:25:07');
INSERT INTO `t_operation_log` VALUES (149, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-08 19:27:52');
INSERT INTO `t_operation_log` VALUES (150, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-08 19:27:52');
INSERT INTO `t_operation_log` VALUES (151, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-08 19:27:54');
INSERT INTO `t_operation_log` VALUES (152, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-08 19:27:54');
INSERT INTO `t_operation_log` VALUES (153, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:06:25');
INSERT INTO `t_operation_log` VALUES (154, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:06:27');
INSERT INTO `t_operation_log` VALUES (155, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:06:30');
INSERT INTO `t_operation_log` VALUES (156, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:06:35');
INSERT INTO `t_operation_log` VALUES (157, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:08:16');
INSERT INTO `t_operation_log` VALUES (158, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:08:21');
INSERT INTO `t_operation_log` VALUES (159, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:08:46');
INSERT INTO `t_operation_log` VALUES (160, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:15:16');
INSERT INTO `t_operation_log` VALUES (161, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:15:20');
INSERT INTO `t_operation_log` VALUES (162, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:16:27');
INSERT INTO `t_operation_log` VALUES (163, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:17:22');
INSERT INTO `t_operation_log` VALUES (164, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:17:28');
INSERT INTO `t_operation_log` VALUES (165, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:17:35');
INSERT INTO `t_operation_log` VALUES (166, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:17:55');
INSERT INTO `t_operation_log` VALUES (167, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:17:55');
INSERT INTO `t_operation_log` VALUES (168, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:20:28');
INSERT INTO `t_operation_log` VALUES (169, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:23:01');
INSERT INTO `t_operation_log` VALUES (170, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:23:37');
INSERT INTO `t_operation_log` VALUES (171, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:25:34');
INSERT INTO `t_operation_log` VALUES (172, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:31:16');
INSERT INTO `t_operation_log` VALUES (173, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 17:35:11');
INSERT INTO `t_operation_log` VALUES (174, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 18:09:39');
INSERT INTO `t_operation_log` VALUES (175, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 18:10:28');
INSERT INTO `t_operation_log` VALUES (176, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 18:15:01');
INSERT INTO `t_operation_log` VALUES (177, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 18:21:16');
INSERT INTO `t_operation_log` VALUES (178, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-09 18:27:13');
INSERT INTO `t_operation_log` VALUES (179, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-10 01:09:42');
INSERT INTO `t_operation_log` VALUES (180, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-10 01:12:40');
INSERT INTO `t_operation_log` VALUES (181, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-10 01:13:05');
INSERT INTO `t_operation_log` VALUES (182, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-10 01:13:05');
INSERT INTO `t_operation_log` VALUES (183, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-10 01:13:07');
INSERT INTO `t_operation_log` VALUES (184, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-10 01:13:07');
INSERT INTO `t_operation_log` VALUES (185, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-10 01:22:01');
INSERT INTO `t_operation_log` VALUES (186, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-10 01:22:35');
INSERT INTO `t_operation_log` VALUES (187, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-10 01:22:37');
INSERT INTO `t_operation_log` VALUES (188, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-10 01:22:48');
INSERT INTO `t_operation_log` VALUES (189, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-10 01:22:48');
INSERT INTO `t_operation_log` VALUES (190, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-10 01:22:50');
INSERT INTO `t_operation_log` VALUES (191, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-10 01:22:50');
INSERT INTO `t_operation_log` VALUES (192, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-10 01:22:52');
INSERT INTO `t_operation_log` VALUES (193, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-10 01:22:52');
INSERT INTO `t_operation_log` VALUES (194, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-10 01:22:53');
INSERT INTO `t_operation_log` VALUES (195, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-10 01:22:54');
INSERT INTO `t_operation_log` VALUES (196, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-10 01:22:57');
INSERT INTO `t_operation_log` VALUES (197, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-10 01:22:57');
INSERT INTO `t_operation_log` VALUES (198, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-10 01:22:58');
INSERT INTO `t_operation_log` VALUES (199, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-10 01:22:58');
INSERT INTO `t_operation_log` VALUES (200, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-10 01:25:27');
INSERT INTO `t_operation_log` VALUES (201, 3, 'admin', 'MAINTENANCE', '更新维修记录ID:37', 34, '127.0.0.1', '2026-04-10 01:32:12');
INSERT INTO `t_operation_log` VALUES (202, 3, 'admin', 'MAINTENANCE', '更新维修记录ID:35', 34, '127.0.0.1', '2026-04-10 01:32:20');
INSERT INTO `t_operation_log` VALUES (203, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-10 01:43:53');
INSERT INTO `t_operation_log` VALUES (204, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-10 01:44:18');
INSERT INTO `t_operation_log` VALUES (205, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-10 01:44:18');
INSERT INTO `t_operation_log` VALUES (206, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-10 01:44:43');
INSERT INTO `t_operation_log` VALUES (207, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-10 01:44:43');
INSERT INTO `t_operation_log` VALUES (208, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-10 01:45:12');
INSERT INTO `t_operation_log` VALUES (209, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-10 01:45:12');
INSERT INTO `t_operation_log` VALUES (210, 3, 'admin', 'ALERT', '处理告警ID:1147 - 停机', 34, '127.0.0.1', '2026-04-10 01:45:12');
INSERT INTO `t_operation_log` VALUES (211, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-待维修: 当前故障概率: 0.87', 34, '127.0.0.1', '2026-04-10 01:45:21');
INSERT INTO `t_operation_log` VALUES (212, 3, 'admin', 'ALERT', '处理告警ID:1148 - 待维修', 34, '127.0.0.1', '2026-04-10 01:45:21');
INSERT INTO `t_operation_log` VALUES (213, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-20 02:03:01');
INSERT INTO `t_operation_log` VALUES (214, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-20 02:04:23');
INSERT INTO `t_operation_log` VALUES (215, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-20 02:07:22');
INSERT INTO `t_operation_log` VALUES (216, 4, 'operator', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-20 02:08:53');
INSERT INTO `t_operation_log` VALUES (217, 4, 'operator', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-20 02:08:54');
INSERT INTO `t_operation_log` VALUES (218, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-20 02:10:29');
INSERT INTO `t_operation_log` VALUES (219, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-20 02:10:30');
INSERT INTO `t_operation_log` VALUES (220, 4, 'operator', 'ALERT', '处理告警ID:1149 - 停机', 34, '127.0.0.1', '2026-04-20 02:10:30');
INSERT INTO `t_operation_log` VALUES (221, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-20 02:10:53');
INSERT INTO `t_operation_log` VALUES (222, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-20 02:11:12');
INSERT INTO `t_operation_log` VALUES (223, 4, 'operator', 'DEVICE', '更新设备状态: 输送带C3 -> RUNNING', 36, '127.0.0.1', '2026-04-20 02:12:33');
INSERT INTO `t_operation_log` VALUES (224, 4, 'operator', 'DEVICE', '更新模拟开关: 输送带C3 -> 开启', 36, '127.0.0.1', '2026-04-20 02:12:33');
INSERT INTO `t_operation_log` VALUES (225, 4, 'operator', 'DEVICE', '更新设备状态: 输送带C3 -> OFFLINE', 36, '127.0.0.1', '2026-04-20 02:12:58');
INSERT INTO `t_operation_log` VALUES (226, 4, 'operator', 'DEVICE', '更新模拟开关: 输送带C3 -> 关闭', 36, '127.0.0.1', '2026-04-20 02:12:58');
INSERT INTO `t_operation_log` VALUES (227, 4, 'operator', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-20 02:13:05');
INSERT INTO `t_operation_log` VALUES (228, 4, 'operator', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-20 02:13:05');
INSERT INTO `t_operation_log` VALUES (229, 4, 'operator', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-20 02:14:53');
INSERT INTO `t_operation_log` VALUES (230, 4, 'operator', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-20 02:15:08');
INSERT INTO `t_operation_log` VALUES (231, 4, 'operator', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-20 02:15:24');
INSERT INTO `t_operation_log` VALUES (232, 4, 'operator', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-20 02:15:57');
INSERT INTO `t_operation_log` VALUES (233, 4, 'operator', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-20 02:15:57');
INSERT INTO `t_operation_log` VALUES (234, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 00:49:04');
INSERT INTO `t_operation_log` VALUES (235, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 00:58:52');
INSERT INTO `t_operation_log` VALUES (236, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 00:58:56');
INSERT INTO `t_operation_log` VALUES (237, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-25 00:59:16');
INSERT INTO `t_operation_log` VALUES (238, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-25 00:59:16');
INSERT INTO `t_operation_log` VALUES (239, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-25 00:59:58');
INSERT INTO `t_operation_log` VALUES (240, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-25 00:59:58');
INSERT INTO `t_operation_log` VALUES (241, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 01:18:41');
INSERT INTO `t_operation_log` VALUES (242, 4, 'operator', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-25 01:18:57');
INSERT INTO `t_operation_log` VALUES (243, 4, 'operator', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-25 01:18:57');
INSERT INTO `t_operation_log` VALUES (244, 4, 'operator', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-25 01:19:44');
INSERT INTO `t_operation_log` VALUES (245, 4, 'operator', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-25 01:19:44');
INSERT INTO `t_operation_log` VALUES (246, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:18:04');
INSERT INTO `t_operation_log` VALUES (247, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:22:20');
INSERT INTO `t_operation_log` VALUES (248, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:22:57');
INSERT INTO `t_operation_log` VALUES (249, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-25 17:22:57');
INSERT INTO `t_operation_log` VALUES (250, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-25 17:22:58');
INSERT INTO `t_operation_log` VALUES (251, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:36:26');
INSERT INTO `t_operation_log` VALUES (252, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:36:54');
INSERT INTO `t_operation_log` VALUES (253, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:36:55');
INSERT INTO `t_operation_log` VALUES (254, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:39:21');
INSERT INTO `t_operation_log` VALUES (255, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:39:22');
INSERT INTO `t_operation_log` VALUES (256, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:39:42');
INSERT INTO `t_operation_log` VALUES (257, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:41:38');
INSERT INTO `t_operation_log` VALUES (258, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:42:13');
INSERT INTO `t_operation_log` VALUES (259, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:42:13');
INSERT INTO `t_operation_log` VALUES (260, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:50:18');
INSERT INTO `t_operation_log` VALUES (261, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:52:19');
INSERT INTO `t_operation_log` VALUES (262, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:52:28');
INSERT INTO `t_operation_log` VALUES (263, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> NORMAL', 43, '127.0.0.1', '2026-04-25 17:52:28');
INSERT INTO `t_operation_log` VALUES (264, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-25 17:52:29');
INSERT INTO `t_operation_log` VALUES (265, 3, 'admin', 'ALERT', '处理告警ID:1150 - 已维修', 43, '127.0.0.1', '2026-04-25 17:52:29');
INSERT INTO `t_operation_log` VALUES (266, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:52:36');
INSERT INTO `t_operation_log` VALUES (267, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:52:43');
INSERT INTO `t_operation_log` VALUES (268, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:52:49');
INSERT INTO `t_operation_log` VALUES (269, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:53:03');
INSERT INTO `t_operation_log` VALUES (270, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:53:08');
INSERT INTO `t_operation_log` VALUES (271, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 17:55:23');
INSERT INTO `t_operation_log` VALUES (272, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-待维修: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-25 17:55:42');
INSERT INTO `t_operation_log` VALUES (273, 3, 'admin', 'ALERT', '处理告警ID:1153 - 待维修', 34, '127.0.0.1', '2026-04-25 17:55:42');
INSERT INTO `t_operation_log` VALUES (274, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-待维修: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-25 17:55:45');
INSERT INTO `t_operation_log` VALUES (275, 3, 'admin', 'ALERT', '处理告警ID:1152 - 待维修', 43, '127.0.0.1', '2026-04-25 17:55:45');
INSERT INTO `t_operation_log` VALUES (276, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-待维修: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-25 17:55:49');
INSERT INTO `t_operation_log` VALUES (277, 3, 'admin', 'ALERT', '处理告警ID:1151 - 待维修', 34, '127.0.0.1', '2026-04-25 17:55:49');
INSERT INTO `t_operation_log` VALUES (278, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-25 17:56:14');
INSERT INTO `t_operation_log` VALUES (279, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 34, '127.0.0.1', '2026-04-25 17:56:14');
INSERT INTO `t_operation_log` VALUES (280, 3, 'admin', 'ALERT', '处理告警ID:1154 - 停机', 34, '127.0.0.1', '2026-04-25 17:56:14');
INSERT INTO `t_operation_log` VALUES (281, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-25 17:58:08');
INSERT INTO `t_operation_log` VALUES (282, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-25 17:59:05');
INSERT INTO `t_operation_log` VALUES (283, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-25 17:59:05');
INSERT INTO `t_operation_log` VALUES (284, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 18:03:51');
INSERT INTO `t_operation_log` VALUES (285, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 18:04:27');
INSERT INTO `t_operation_log` VALUES (286, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 18:05:39');
INSERT INTO `t_operation_log` VALUES (287, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 18:05:46');
INSERT INTO `t_operation_log` VALUES (288, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 18:10:16');
INSERT INTO `t_operation_log` VALUES (289, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 18:10:25');
INSERT INTO `t_operation_log` VALUES (290, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 18:10:33');
INSERT INTO `t_operation_log` VALUES (291, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-25 18:12:20');
INSERT INTO `t_operation_log` VALUES (292, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-25 18:12:20');
INSERT INTO `t_operation_log` VALUES (293, 3, 'admin', 'ALERT', '处理告警ID:1155 - 停机', 43, '127.0.0.1', '2026-04-25 18:12:20');
INSERT INTO `t_operation_log` VALUES (294, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-25 18:13:02');
INSERT INTO `t_operation_log` VALUES (295, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-25 18:13:03');
INSERT INTO `t_operation_log` VALUES (296, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-25 18:14:48');
INSERT INTO `t_operation_log` VALUES (297, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-25 18:14:48');
INSERT INTO `t_operation_log` VALUES (298, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 19:18:19');
INSERT INTO `t_operation_log` VALUES (299, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 19:43:50');
INSERT INTO `t_operation_log` VALUES (300, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 19:46:30');
INSERT INTO `t_operation_log` VALUES (301, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-25 20:00:03');
INSERT INTO `t_operation_log` VALUES (302, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-25 20:00:43');
INSERT INTO `t_operation_log` VALUES (303, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-25 20:00:44');
INSERT INTO `t_operation_log` VALUES (304, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-25 20:02:36');
INSERT INTO `t_operation_log` VALUES (305, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 0.99', 43, '127.0.0.1', '2026-04-25 20:02:37');
INSERT INTO `t_operation_log` VALUES (306, 3, 'admin', 'ALERT', '处理告警ID:1156 - 停机', 43, '127.0.0.1', '2026-04-25 20:02:37');
INSERT INTO `t_operation_log` VALUES (307, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-25 20:03:51');
INSERT INTO `t_operation_log` VALUES (308, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-25 20:03:51');
INSERT INTO `t_operation_log` VALUES (309, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-25 20:05:52');
INSERT INTO `t_operation_log` VALUES (310, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-25 20:05:52');
INSERT INTO `t_operation_log` VALUES (311, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-25 20:06:35');
INSERT INTO `t_operation_log` VALUES (312, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-25 20:06:35');
INSERT INTO `t_operation_log` VALUES (313, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-25 20:07:00');
INSERT INTO `t_operation_log` VALUES (314, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-25 20:07:01');
INSERT INTO `t_operation_log` VALUES (315, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-27 20:40:48');
INSERT INTO `t_operation_log` VALUES (316, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-27 20:42:41');
INSERT INTO `t_operation_log` VALUES (317, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-27 20:42:52');
INSERT INTO `t_operation_log` VALUES (318, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-27 20:42:52');
INSERT INTO `t_operation_log` VALUES (319, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-27 20:43:13');
INSERT INTO `t_operation_log` VALUES (320, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 关闭', 43, '127.0.0.1', '2026-04-27 20:43:13');
INSERT INTO `t_operation_log` VALUES (321, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-27 20:52:36');
INSERT INTO `t_operation_log` VALUES (322, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-30 01:07:53');
INSERT INTO `t_operation_log` VALUES (323, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-30 04:21:43');
INSERT INTO `t_operation_log` VALUES (324, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-30 04:22:05');
INSERT INTO `t_operation_log` VALUES (325, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 告警处理-停机: 当前故障概率: 1.00', 43, '127.0.0.1', '2026-04-30 04:22:06');
INSERT INTO `t_operation_log` VALUES (326, 3, 'admin', 'ALERT', '处理告警ID:1157 - 停机', 43, '127.0.0.1', '2026-04-30 04:22:06');
INSERT INTO `t_operation_log` VALUES (327, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-30 06:43:02');
INSERT INTO `t_operation_log` VALUES (328, 3, 'admin', 'DEVICE', '更新设备状态: test1 -> RUNNING', 43, '127.0.0.1', '2026-04-30 06:44:19');
INSERT INTO `t_operation_log` VALUES (329, 3, 'admin', 'DEVICE', '更新模拟开关: test1 -> 开启', 43, '127.0.0.1', '2026-04-30 06:44:19');
INSERT INTO `t_operation_log` VALUES (330, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-30 06:45:44');
INSERT INTO `t_operation_log` VALUES (331, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 43, '127.0.0.1', '2026-04-30 06:45:44');
INSERT INTO `t_operation_log` VALUES (332, 3, 'admin', 'ALERT', '处理告警ID:1158 - 停机', 43, '127.0.0.1', '2026-04-30 06:45:44');
INSERT INTO `t_operation_log` VALUES (333, 0, 'unknown', 'DEVICE', '更新设备状态: test1 -> OFFLINE', 43, '127.0.0.1', '2026-04-30 06:45:55');
INSERT INTO `t_operation_log` VALUES (334, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 43, '127.0.0.1', '2026-04-30 06:45:55');
INSERT INTO `t_operation_log` VALUES (335, 3, 'admin', 'ALERT', '处理告警ID:1159 - 停机', 43, '127.0.0.1', '2026-04-30 06:45:55');
INSERT INTO `t_operation_log` VALUES (336, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-30 06:46:16');
INSERT INTO `t_operation_log` VALUES (337, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-30 19:04:36');
INSERT INTO `t_operation_log` VALUES (338, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-04-30 20:39:11');
INSERT INTO `t_operation_log` VALUES (339, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-30 20:40:51');
INSERT INTO `t_operation_log` VALUES (340, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-30 20:40:51');
INSERT INTO `t_operation_log` VALUES (341, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-30 20:44:38');
INSERT INTO `t_operation_log` VALUES (342, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-30 20:44:38');
INSERT INTO `t_operation_log` VALUES (343, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 34, '127.0.0.1', '2026-04-30 20:45:35');
INSERT INTO `t_operation_log` VALUES (344, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-04-30 20:45:35');
INSERT INTO `t_operation_log` VALUES (345, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-30 20:46:25');
INSERT INTO `t_operation_log` VALUES (346, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 34, '127.0.0.1', '2026-04-30 20:46:26');
INSERT INTO `t_operation_log` VALUES (347, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 34, '127.0.0.1', '2026-04-30 20:46:44');
INSERT INTO `t_operation_log` VALUES (348, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 34, '127.0.0.1', '2026-04-30 20:46:44');
INSERT INTO `t_operation_log` VALUES (349, 3, 'admin', 'ALERT', '处理告警ID:1160 - 停机', 34, '127.0.0.1', '2026-04-30 20:46:44');
INSERT INTO `t_operation_log` VALUES (350, 3, 'admin', 'DEVICE', '删除设备: test1', 43, '127.0.0.1', '2026-05-01 00:36:00');
INSERT INTO `t_operation_log` VALUES (351, 3, 'admin', 'DEVICE', '删除设备: Test Device', 42, '127.0.0.1', '2026-05-01 00:36:02');
INSERT INTO `t_operation_log` VALUES (352, 3, 'admin', 'DEVICE', '删除设备: Updated Device', 41, '127.0.0.1', '2026-05-01 00:36:05');
INSERT INTO `t_operation_log` VALUES (353, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-01 22:16:04');
INSERT INTO `t_operation_log` VALUES (354, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-01 22:16:15');
INSERT INTO `t_operation_log` VALUES (355, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-01 23:21:57');
INSERT INTO `t_operation_log` VALUES (356, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-04 23:19:26');
INSERT INTO `t_operation_log` VALUES (357, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-04 23:19:33');
INSERT INTO `t_operation_log` VALUES (358, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-04 23:20:24');
INSERT INTO `t_operation_log` VALUES (359, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-04 23:23:09');
INSERT INTO `t_operation_log` VALUES (360, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> NORMAL', 34, '127.0.0.1', '2026-05-05 14:26:47');
INSERT INTO `t_operation_log` VALUES (361, 0, 'unknown', 'DEVICE', '更新设备状态: 数控机床B2 -> NORMAL', 35, '127.0.0.1', '2026-05-05 14:26:48');
INSERT INTO `t_operation_log` VALUES (362, 0, 'unknown', 'DEVICE', '更新设备状态: 输送带C3 -> NORMAL', 36, '127.0.0.1', '2026-05-05 14:26:48');
INSERT INTO `t_operation_log` VALUES (363, 0, 'unknown', 'DEVICE', '更新设备状态: 焊接机D4 -> NORMAL', 37, '127.0.0.1', '2026-05-05 14:26:49');
INSERT INTO `t_operation_log` VALUES (364, 0, 'unknown', 'DEVICE', '更新设备状态: 压力机E5 -> NORMAL', 38, '127.0.0.1', '2026-05-05 14:26:49');
INSERT INTO `t_operation_log` VALUES (365, 0, 'unknown', 'DEVICE', '更新设备状态: 包装机F6 -> NORMAL', 39, '127.0.0.1', '2026-05-05 14:26:49');
INSERT INTO `t_operation_log` VALUES (366, 3, 'admin', 'DEVICE', '更新模拟开关: 焊接机D4 -> 开启', 37, '127.0.0.1', '2026-05-05 14:29:40');
INSERT INTO `t_operation_log` VALUES (367, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 34, '127.0.0.1', '2026-05-05 14:29:50');
INSERT INTO `t_operation_log` VALUES (368, 3, 'admin', 'DEVICE', '更新模拟开关: 输送带C3 -> 开启', 36, '127.0.0.1', '2026-05-05 14:29:57');
INSERT INTO `t_operation_log` VALUES (369, 0, 'unknown', 'DEVICE', '删除设备: 工业机器人A1', 34, '127.0.0.1', '2026-05-05 14:36:19');
INSERT INTO `t_operation_log` VALUES (370, 0, 'unknown', 'DEVICE', '删除设备: 数控机床B2', 35, '127.0.0.1', '2026-05-05 14:36:19');
INSERT INTO `t_operation_log` VALUES (371, 0, 'unknown', 'DEVICE', '删除设备: 输送带C3', 36, '127.0.0.1', '2026-05-05 14:36:20');
INSERT INTO `t_operation_log` VALUES (372, 0, 'unknown', 'DEVICE', '删除设备: 焊接机D4', 37, '127.0.0.1', '2026-05-05 14:36:20');
INSERT INTO `t_operation_log` VALUES (373, 0, 'unknown', 'DEVICE', '删除设备: 压力机E5', 38, '127.0.0.1', '2026-05-05 14:36:20');
INSERT INTO `t_operation_log` VALUES (374, 0, 'unknown', 'DEVICE', '删除设备: 包装机F6', 39, '127.0.0.1', '2026-05-05 14:36:20');
INSERT INTO `t_operation_log` VALUES (375, 0, 'unknown', 'DEVICE', '创建设备: 工业机器人A1', NULL, '127.0.0.1', '2026-05-05 14:37:00');
INSERT INTO `t_operation_log` VALUES (376, 0, 'unknown', 'DEVICE', '创建设备: 数控机床B2', NULL, '127.0.0.1', '2026-05-05 14:37:00');
INSERT INTO `t_operation_log` VALUES (377, 0, 'unknown', 'DEVICE', '创建设备: 输送带C3', NULL, '127.0.0.1', '2026-05-05 14:37:01');
INSERT INTO `t_operation_log` VALUES (378, 0, 'unknown', 'DEVICE', '创建设备: 焊接机D4', NULL, '127.0.0.1', '2026-05-05 14:37:01');
INSERT INTO `t_operation_log` VALUES (379, 0, 'unknown', 'DEVICE', '创建设备: 压力机E5', NULL, '127.0.0.1', '2026-05-05 14:37:01');
INSERT INTO `t_operation_log` VALUES (380, 0, 'unknown', 'DEVICE', '创建设备: 包装机F6', NULL, '127.0.0.1', '2026-05-05 14:37:02');
INSERT INTO `t_operation_log` VALUES (381, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-05-05 14:37:58');
INSERT INTO `t_operation_log` VALUES (382, 3, 'admin', 'DEVICE', '更新模拟开关: 数控机床B2 -> 开启', 45, '127.0.0.1', '2026-05-05 14:38:02');
INSERT INTO `t_operation_log` VALUES (383, 3, 'admin', 'DEVICE', '更新模拟开关: 输送带C3 -> 开启', 46, '127.0.0.1', '2026-05-05 14:38:06');
INSERT INTO `t_operation_log` VALUES (384, 3, 'admin', 'DEVICE', '更新模拟开关: 焊接机D4 -> 开启', 47, '127.0.0.1', '2026-05-05 14:38:11');
INSERT INTO `t_operation_log` VALUES (385, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 开启', 48, '127.0.0.1', '2026-05-05 14:38:15');
INSERT INTO `t_operation_log` VALUES (386, 3, 'admin', 'DEVICE', '更新模拟开关: 包装机F6 -> 开启', 49, '127.0.0.1', '2026-05-05 14:38:19');
INSERT INTO `t_operation_log` VALUES (387, 3, 'admin', 'DEVICE', '更新设备状态: 数控机床B2 -> OFFLINE', 45, '127.0.0.1', '2026-05-05 15:03:13');
INSERT INTO `t_operation_log` VALUES (388, 3, 'admin', 'DEVICE', '更新模拟开关: 数控机床B2 -> 关闭', 45, '127.0.0.1', '2026-05-05 15:03:14');
INSERT INTO `t_operation_log` VALUES (389, 3, 'admin', 'DEVICE', '更新设备状态: 压力机E5 -> OFFLINE', 48, '127.0.0.1', '2026-05-05 15:03:25');
INSERT INTO `t_operation_log` VALUES (390, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 关闭', 48, '127.0.0.1', '2026-05-05 15:03:25');
INSERT INTO `t_operation_log` VALUES (391, 3, 'admin', 'DEVICE', '更新模拟开关: 数控机床B2 -> 开启', 45, '127.0.0.1', '2026-05-05 15:26:18');
INSERT INTO `t_operation_log` VALUES (392, 3, 'admin', 'DEVICE', '更新设备状态: 数控机床B2 -> RUNNING', 45, '127.0.0.1', '2026-05-05 15:26:20');
INSERT INTO `t_operation_log` VALUES (393, 3, 'admin', 'DEVICE', '更新模拟开关: 数控机床B2 -> 开启', 45, '127.0.0.1', '2026-05-05 15:26:20');
INSERT INTO `t_operation_log` VALUES (394, 3, 'admin', 'DEVICE', '更新设备状态: 压力机E5 -> RUNNING', 48, '127.0.0.1', '2026-05-05 15:26:28');
INSERT INTO `t_operation_log` VALUES (395, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 开启', 48, '127.0.0.1', '2026-05-05 15:26:28');
INSERT INTO `t_operation_log` VALUES (396, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 开启', 48, '127.0.0.1', '2026-05-05 15:26:28');
INSERT INTO `t_operation_log` VALUES (397, 0, 'unknown', 'DEVICE', '更新设备状态: 数控机床B2 -> NORMAL', 45, '127.0.0.1', '2026-05-05 15:26:41');
INSERT INTO `t_operation_log` VALUES (398, 0, 'unknown', 'DEVICE', '更新设备状态: 压力机E5 -> NORMAL', 48, '127.0.0.1', '2026-05-05 15:26:41');
INSERT INTO `t_operation_log` VALUES (399, 0, 'unknown', 'DEVICE', '更新设备状态: 数控机床B2 -> OFFLINE', 45, '127.0.0.1', '2026-05-05 15:56:38');
INSERT INTO `t_operation_log` VALUES (400, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 45, '127.0.0.1', '2026-05-05 15:56:38');
INSERT INTO `t_operation_log` VALUES (401, 3, 'admin', 'ALERT', '处理告警ID:1162 - 停机', 45, '127.0.0.1', '2026-05-05 15:56:39');
INSERT INTO `t_operation_log` VALUES (402, 0, 'unknown', 'DEVICE', '更新设备状态: 压力机E5 -> OFFLINE', 48, '127.0.0.1', '2026-05-05 15:56:42');
INSERT INTO `t_operation_log` VALUES (403, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 48, '127.0.0.1', '2026-05-05 15:56:43');
INSERT INTO `t_operation_log` VALUES (404, 3, 'admin', 'ALERT', '处理告警ID:1161 - 停机', 48, '127.0.0.1', '2026-05-05 15:56:43');
INSERT INTO `t_operation_log` VALUES (405, 3, 'admin', 'DEVICE', '更新设备状态: 压力机E5 -> RUNNING', 48, '127.0.0.1', '2026-05-05 15:57:47');
INSERT INTO `t_operation_log` VALUES (406, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 开启', 48, '127.0.0.1', '2026-05-05 15:57:48');
INSERT INTO `t_operation_log` VALUES (407, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 关闭', 48, '127.0.0.1', '2026-05-05 15:57:55');
INSERT INTO `t_operation_log` VALUES (408, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 开启', 48, '127.0.0.1', '2026-05-05 15:57:56');
INSERT INTO `t_operation_log` VALUES (409, 3, 'admin', 'DEVICE', '更新设备状态: 焊接机D4 -> OFFLINE', 47, '127.0.0.1', '2026-05-05 15:58:51');
INSERT INTO `t_operation_log` VALUES (410, 3, 'admin', 'DEVICE', '更新模拟开关: 焊接机D4 -> 关闭', 47, '127.0.0.1', '2026-05-05 15:58:51');
INSERT INTO `t_operation_log` VALUES (411, 3, 'admin', 'DEVICE', '更新设备状态: 压力机E5 -> OFFLINE', 48, '127.0.0.1', '2026-05-05 15:58:56');
INSERT INTO `t_operation_log` VALUES (412, 3, 'admin', 'DEVICE', '更新模拟开关: 压力机E5 -> 关闭', 48, '127.0.0.1', '2026-05-05 15:58:56');
INSERT INTO `t_operation_log` VALUES (413, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 44, '127.0.0.1', '2026-05-05 15:59:03');
INSERT INTO `t_operation_log` VALUES (414, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 44, '127.0.0.1', '2026-05-05 15:59:03');
INSERT INTO `t_operation_log` VALUES (415, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-05-05 15:59:06');
INSERT INTO `t_operation_log` VALUES (416, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 44, '127.0.0.1', '2026-05-05 15:59:07');
INSERT INTO `t_operation_log` VALUES (417, 3, 'admin', 'DEVICE', '更新设备状态: 输送带C3 -> OFFLINE', 46, '127.0.0.1', '2026-05-05 15:59:14');
INSERT INTO `t_operation_log` VALUES (418, 3, 'admin', 'DEVICE', '更新模拟开关: 输送带C3 -> 关闭', 46, '127.0.0.1', '2026-05-05 15:59:14');
INSERT INTO `t_operation_log` VALUES (419, 3, 'admin', 'DEVICE', '更新设备状态: 包装机F6 -> OFFLINE', 49, '127.0.0.1', '2026-05-05 15:59:19');
INSERT INTO `t_operation_log` VALUES (420, 3, 'admin', 'DEVICE', '更新模拟开关: 包装机F6 -> 关闭', 49, '127.0.0.1', '2026-05-05 15:59:20');
INSERT INTO `t_operation_log` VALUES (421, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-05 16:14:46');
INSERT INTO `t_operation_log` VALUES (422, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 44, '127.0.0.1', '2026-05-05 17:59:57');
INSERT INTO `t_operation_log` VALUES (423, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-05-05 17:59:57');
INSERT INTO `t_operation_log` VALUES (424, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> NORMAL', 44, '127.0.0.1', '2026-05-05 18:05:36');
INSERT INTO `t_operation_log` VALUES (425, 0, 'unknown', 'MAINTENANCE', '创建维修记录: 当前故障概率: 1.00', 44, '127.0.0.1', '2026-05-05 18:05:36');
INSERT INTO `t_operation_log` VALUES (426, 3, 'admin', 'ALERT', '处理告警ID:1163 - 已维修', 44, '127.0.0.1', '2026-05-05 18:05:36');
INSERT INTO `t_operation_log` VALUES (427, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 44, '127.0.0.1', '2026-05-05 18:43:02');
INSERT INTO `t_operation_log` VALUES (428, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 44, '127.0.0.1', '2026-05-05 18:43:02');
INSERT INTO `t_operation_log` VALUES (429, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-07 03:29:52');
INSERT INTO `t_operation_log` VALUES (430, 3, 'admin', 'DEVICE', '更新设备状态: 包装机F6 -> RUNNING', 49, '127.0.0.1', '2026-05-07 03:30:04');
INSERT INTO `t_operation_log` VALUES (431, 3, 'admin', 'DEVICE', '更新模拟开关: 包装机F6 -> 开启', 49, '127.0.0.1', '2026-05-07 03:30:04');
INSERT INTO `t_operation_log` VALUES (432, 3, 'admin', 'DEVICE', '更新设备状态: 包装机F6 -> OFFLINE', 49, '127.0.0.1', '2026-05-07 03:31:31');
INSERT INTO `t_operation_log` VALUES (433, 3, 'admin', 'DEVICE', '更新模拟开关: 包装机F6 -> 关闭', 49, '127.0.0.1', '2026-05-07 03:31:31');
INSERT INTO `t_operation_log` VALUES (434, 3, 'admin', 'DEVICE', '更新设备状态: 包装机F6 -> OFFLINE', 49, '127.0.0.1', '2026-05-07 03:31:31');
INSERT INTO `t_operation_log` VALUES (435, 3, 'admin', 'DEVICE', '更新模拟开关: 包装机F6 -> 关闭', 49, '127.0.0.1', '2026-05-07 03:31:32');
INSERT INTO `t_operation_log` VALUES (436, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 15:16:09');
INSERT INTO `t_operation_log` VALUES (437, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 44, '127.0.0.1', '2026-05-12 15:33:04');
INSERT INTO `t_operation_log` VALUES (438, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-05-12 15:33:04');
INSERT INTO `t_operation_log` VALUES (439, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 44, '127.0.0.1', '2026-05-12 16:12:37');
INSERT INTO `t_operation_log` VALUES (440, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 44, '127.0.0.1', '2026-05-12 16:12:37');
INSERT INTO `t_operation_log` VALUES (441, 3, 'admin', 'ALERT', '处理告警ID:1164 - 停机', 44, '127.0.0.1', '2026-05-12 16:12:37');
INSERT INTO `t_operation_log` VALUES (442, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 44, '127.0.0.1', '2026-05-12 16:12:47');
INSERT INTO `t_operation_log` VALUES (443, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 44, '127.0.0.1', '2026-05-12 16:12:47');
INSERT INTO `t_operation_log` VALUES (444, 3, 'admin', 'ALERT', '处理告警ID:1165 - 停机', 44, '127.0.0.1', '2026-05-12 16:12:47');
INSERT INTO `t_operation_log` VALUES (445, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 44, '127.0.0.1', '2026-05-12 16:15:06');
INSERT INTO `t_operation_log` VALUES (446, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-05-12 16:15:06');
INSERT INTO `t_operation_log` VALUES (447, 0, 'unknown', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 44, '127.0.0.1', '2026-05-12 16:15:35');
INSERT INTO `t_operation_log` VALUES (448, 0, 'unknown', 'MAINTENANCE', '创建维修记录: ', 44, '127.0.0.1', '2026-05-12 16:15:36');
INSERT INTO `t_operation_log` VALUES (449, 3, 'admin', 'ALERT', '处理告警ID:1166 - 停机', 44, '127.0.0.1', '2026-05-12 16:15:36');
INSERT INTO `t_operation_log` VALUES (450, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 44, '127.0.0.1', '2026-05-12 16:17:29');
INSERT INTO `t_operation_log` VALUES (451, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 16:19:24');
INSERT INTO `t_operation_log` VALUES (452, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 16:21:07');
INSERT INTO `t_operation_log` VALUES (453, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 16:21:22');
INSERT INTO `t_operation_log` VALUES (454, 4, 'operator', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 44, '127.0.0.1', '2026-05-12 17:10:46');
INSERT INTO `t_operation_log` VALUES (455, 4, 'operator', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-05-12 17:10:46');
INSERT INTO `t_operation_log` VALUES (456, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 17:12:25');
INSERT INTO `t_operation_log` VALUES (457, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 17:13:53');
INSERT INTO `t_operation_log` VALUES (458, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 17:14:00');
INSERT INTO `t_operation_log` VALUES (459, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 17:28:46');
INSERT INTO `t_operation_log` VALUES (460, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 17:40:11');
INSERT INTO `t_operation_log` VALUES (461, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 17:41:15');
INSERT INTO `t_operation_log` VALUES (462, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 17:42:40');
INSERT INTO `t_operation_log` VALUES (463, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 44, '127.0.0.1', '2026-05-12 17:46:12');
INSERT INTO `t_operation_log` VALUES (464, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 44, '127.0.0.1', '2026-05-12 17:46:13');
INSERT INTO `t_operation_log` VALUES (465, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-12 18:44:45');
INSERT INTO `t_operation_log` VALUES (466, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 17:00:25');
INSERT INTO `t_operation_log` VALUES (467, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 17:15:31');
INSERT INTO `t_operation_log` VALUES (468, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 17:15:52');
INSERT INTO `t_operation_log` VALUES (469, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 17:20:11');
INSERT INTO `t_operation_log` VALUES (470, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 17:32:20');
INSERT INTO `t_operation_log` VALUES (471, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 17:32:27');
INSERT INTO `t_operation_log` VALUES (472, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 19:24:39');
INSERT INTO `t_operation_log` VALUES (473, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:32:10');
INSERT INTO `t_operation_log` VALUES (474, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:32:25');
INSERT INTO `t_operation_log` VALUES (475, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:32:58');
INSERT INTO `t_operation_log` VALUES (476, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:33:19');
INSERT INTO `t_operation_log` VALUES (477, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:33:41');
INSERT INTO `t_operation_log` VALUES (478, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:35:20');
INSERT INTO `t_operation_log` VALUES (479, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:36:37');
INSERT INTO `t_operation_log` VALUES (480, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:37:10');
INSERT INTO `t_operation_log` VALUES (481, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:41:27');
INSERT INTO `t_operation_log` VALUES (482, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:43:35');
INSERT INTO `t_operation_log` VALUES (483, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-05-20 20:52:13');
INSERT INTO `t_operation_log` VALUES (484, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> RUNNING', 44, '127.0.0.1', '2026-05-20 21:05:04');
INSERT INTO `t_operation_log` VALUES (485, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-05-20 21:05:04');
INSERT INTO `t_operation_log` VALUES (486, 3, 'admin', 'DEVICE', '更新设备状态: 工业机器人A1 -> OFFLINE', 44, '127.0.0.1', '2026-05-20 21:57:33');
INSERT INTO `t_operation_log` VALUES (487, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 关闭', 44, '127.0.0.1', '2026-05-20 21:57:33');
INSERT INTO `t_operation_log` VALUES (488, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-06-01 17:21:32');
INSERT INTO `t_operation_log` VALUES (489, 4, 'operator', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-06-01 17:24:48');
INSERT INTO `t_operation_log` VALUES (490, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-06-01 17:25:23');
INSERT INTO `t_operation_log` VALUES (491, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-06-01 17:47:21');
INSERT INTO `t_operation_log` VALUES (492, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-06-01 17:51:16');
INSERT INTO `t_operation_log` VALUES (493, 3, 'admin', 'LOGIN', '用户登录', NULL, '127.0.0.1', '2026-06-02 12:07:50');
INSERT INTO `t_operation_log` VALUES (494, 3, 'admin', 'DEVICE', '更新模拟开关: 工业机器人A1 -> 开启', 44, '127.0.0.1', '2026-06-02 18:44:44');

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OPERATOR' COMMENT '角色：ADMIN/OPERATOR',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE,
  INDEX `idx_username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (3, 'admin', '$2a$10$sE26teFtCPvyiXX3B.efAOFOn3YUo9xOdUxAWxfSu/a6RokjlVA0.', 'ADMIN', '2026-04-06 17:38:47', '2026-04-06 19:25:43');
INSERT INTO `t_user` VALUES (4, 'operator', '$2a$10$71GCmbm7.3VP/ItOKjHzruHbL.d.aW52AxYAm.sPyyoVE9G8mb8Mu', 'OPERATOR', '2026-04-06 17:38:47', '2026-04-06 19:24:12');

SET FOREIGN_KEY_CHECKS = 1;
