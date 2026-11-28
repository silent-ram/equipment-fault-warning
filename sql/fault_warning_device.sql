/*
 Navicat Premium Dump SQL

 Source Server         : cy
 Source Server Type    : MySQL
 Source Server Version : 80040 (8.0.40)
 Source Host           : localhost:3306
 Source Schema         : fault_warning_device

 Target Server Type    : MySQL
 Target Server Version : 80040 (8.0.40)
 File Encoding         : 65001

 Date: 03/06/2026 12:23:09
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_device
-- ----------------------------
DROP TABLE IF EXISTS `t_device`;
CREATE TABLE `t_device`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `device_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备名称',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备类型',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NORMAL' COMMENT '设备状态：NORMAL/WARNING/FAULT/OFFLINE',
  `location` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '设备位置',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `simulation_enabled` tinyint(1) NULL DEFAULT 1 COMMENT '模拟开关',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `device_no`(`device_no` ASC) USING BTREE,
  INDEX `idx_device_no`(`device_no` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_type`(`type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 50 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '设备表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_device
-- ----------------------------
INSERT INTO `t_device` VALUES (44, 'DEV001', '工业机器人A1', '工业机器人', 'OFFLINE', '车间1-A区', '2026-05-05 14:37:00', '2026-06-02 18:44:43', 1);
INSERT INTO `t_device` VALUES (45, 'DEV002', '数控机床B2', '数控机床', 'OFFLINE', '车间1-B区', '2026-05-05 14:37:00', '2026-05-05 15:56:37', 1);
INSERT INTO `t_device` VALUES (46, 'DEV003', '输送带C3', '输送设备', 'OFFLINE', '车间2-A区', '2026-05-05 14:37:01', '2026-05-05 15:59:14', 0);
INSERT INTO `t_device` VALUES (47, 'DEV004', '焊接机D4', '焊接设备', 'OFFLINE', '车间2-B区', '2026-05-05 14:37:01', '2026-05-05 15:58:51', 0);
INSERT INTO `t_device` VALUES (48, 'DEV005', '压力机E5', '压力设备', 'OFFLINE', '车间3-A区', '2026-05-05 14:37:01', '2026-05-05 15:58:56', 0);
INSERT INTO `t_device` VALUES (49, 'DEV006', '包装机F6', '包装设备', 'OFFLINE', '车间3-B区', '2026-05-05 14:37:02', '2026-05-07 03:31:32', 0);

-- ----------------------------
-- Table structure for t_maintenance
-- ----------------------------
DROP TABLE IF EXISTS `t_maintenance`;
CREATE TABLE `t_maintenance`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `device_id` bigint NOT NULL COMMENT '设备ID',
  `alert_id` bigint NULL DEFAULT NULL COMMENT '关联告警ID',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '维修类型',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '故障描述',
  `action_taken` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '处理措施',
  `operator_id` bigint NULL DEFAULT NULL COMMENT '维修人员ID',
  `repaired_at` datetime NULL DEFAULT NULL COMMENT '维修时间',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING' COMMENT '维修状态：PENDING/IN_PROGRESS/COMPLETED',
  `fault_category` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_device_id`(`device_id` ASC) USING BTREE,
  INDEX `idx_alert_id`(`alert_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  CONSTRAINT `t_maintenance_ibfk_1` FOREIGN KEY (`device_id`) REFERENCES `t_device` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 59 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '维修记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_maintenance
-- ----------------------------
INSERT INTO `t_maintenance` VALUES (53, 45, 1162, '', '', '', NULL, '2026-05-05 15:56:37', 'COMPLETED', '', '2026-05-05 15:56:38', '2026-05-05 15:56:38');
INSERT INTO `t_maintenance` VALUES (54, 48, 1161, '', '', '', NULL, '2026-05-05 15:56:42', 'COMPLETED', '', '2026-05-05 15:56:43', '2026-05-05 15:56:43');
INSERT INTO `t_maintenance` VALUES (55, 44, 1163, 'ROUTINE', '当前故障概率: 1.00', '1111', NULL, '2026-05-05 18:05:36', 'COMPLETED', '', '2026-05-05 18:05:36', '2026-05-05 18:05:36');
INSERT INTO `t_maintenance` VALUES (56, 44, 1164, '', '', '', NULL, '2026-05-12 16:12:36', 'COMPLETED', '', '2026-05-12 16:12:37', '2026-05-12 16:12:37');
INSERT INTO `t_maintenance` VALUES (57, 44, 1165, '', '', '', NULL, '2026-05-12 16:12:45', 'COMPLETED', '', '2026-05-12 16:12:47', '2026-05-12 16:12:47');
INSERT INTO `t_maintenance` VALUES (58, 44, 1166, '', '', '停机', NULL, '2026-05-12 16:15:35', 'COMPLETED', '', '2026-05-12 16:15:36', '2026-05-12 16:15:36');

SET FOREIGN_KEY_CHECKS = 1;
