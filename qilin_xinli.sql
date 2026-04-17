/*
 Navicat Premium Data Transfer

 Source Server         : 本地
 Source Server Type    : MySQL
 Source Server Version : 50726 (5.7.26)
 Source Host           : localhost:3306
 Source Schema         : qilin_xinli

 Target Server Type    : MySQL
 Target Server Version : 50726 (5.7.26)
 File Encoding         : 65001

 Date: 03/04/2025 13:31:22
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '配置文件' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES (1, '轮播图1', 'http://localhost:8080/qilin/upload/config1.jpg');
INSERT INTO `config` VALUES (2, '轮播图2', 'http://localhost:8080/qilin/upload/config2.jpg');
INSERT INTO `config` VALUES (3, '轮播图3', 'http://localhost:8080/qilin/upload/config3.jpg');

-- ----------------------------
-- Table structure for dictionary
-- ----------------------------
DROP TABLE IF EXISTS `dictionary`;
CREATE TABLE `dictionary`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dic_code` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字段',
  `dic_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '字段名',
  `code_index` int(11) NULL DEFAULT NULL COMMENT '编码',
  `index_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '编码名字  Search111 ',
  `super_id` int(11) NULL DEFAULT NULL COMMENT '父字段id',
  `beizhu` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '字典' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dictionary
-- ----------------------------
INSERT INTO `dictionary` VALUES (1, 'sex_types', '性别类型', 1, '男', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (2, 'sex_types', '性别类型', 2, '女', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (3, 'zixunshi_collection_types', '收藏表类型', 1, '收藏', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (4, 'zixunshi_order_yesno_types', '预约状态', 1, '待审核', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (5, 'zixunshi_order_yesno_types', '预约状态', 2, '同意', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (6, 'zixunshi_order_yesno_types', '预约状态', 3, '拒绝', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (7, 'gonggao_types', '公告类型', 1, '公告类型1', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (8, 'gonggao_types', '公告类型', 2, '公告类型2', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (9, 'examquestion_types', '试题类型', 1, '单选题', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (10, 'examquestion_types', '试题类型', 2, '多选题', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (11, 'examquestion_types', '试题类型', 3, '判断题', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (12, 'examquestion_types', '试题类型', 4, '填空题', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (13, 'exampaper_types', '试卷状态', 1, '启用', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (14, 'exampaper_types', '试卷状态', 2, '禁用', NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `dictionary` VALUES (15, 'gonggao_types', '公告类型', 3, '公告类型3', NULL, '', '2025-04-01 20:52:48');

-- ----------------------------
-- Table structure for exampaper
-- ----------------------------
DROP TABLE IF EXISTS `exampaper`;
CREATE TABLE `exampaper`  (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `exampaper_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '试卷名称 Search111',
  `exampaper_date` int(11) NOT NULL COMMENT '考试时长(分钟)',
  `exampaper_myscore` int(20) NOT NULL DEFAULT 0 COMMENT '试卷总分数',
  `exampaper_types` int(11) NOT NULL DEFAULT 0 COMMENT '试卷状态 Search111',
  `exampaper_delete` int(255) NULL DEFAULT 0 COMMENT '逻辑删除（1代表未删除 2代表已删除）',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间 show2 photoShow',
  `exampaper_scorerange` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '试卷表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exampaper
-- ----------------------------
INSERT INTO `exampaper` VALUES (9, '自尊量表（SES）', 10, 0, 1, 1, '2025-04-02 21:30:52', '[{\"range\":\"10-24\",\"description\":\"自尊水平较低\\n你的自尊水平较低，对自己持有怀疑甚至否定的态度，认为自己没多少价值，比不上别人，甚至在某些情况下，你会认为自己一无是处。 对自己的低评价会让你不太敢表达自己真实的感受。对你来说，在交流表达和对方冲突的观点是比较困难的，因为你害怕冲突，一旦对方反驳的想法，你就会不自觉地妥协。你很在意别人怎么看待，评价你。如果人夸你，你会觉得不自在，有时候甚至想反驳他们；如果别人批评你，你负面的评价，你又会因此而情绪低落。你很难向他人敞开心扉，所以并没有多少真正信任的朋友。实际上，你缺乏自信，并不相信自己。你愿相信他人，这种相信会让你产生依赖。这种依赖会让别人觉得你缺乏主动动性和责任感。回避挑战，拒绝变化是你的行动准则，但是，你有没有想过，其实你的能力比想象中要强得多。\"},{\"range\":\"25-35\",\"description\":\"自尊水平正常\\n你的自尊水平处于正常范围。相对来说，你对自己持有较为肯定的态度，你会觉得自己还是有价值的，对自己的评价也比较客观。所以，你也能够接纳自己。尽管有些时候，你也会在意别人的评价，受到别人评价的影响，甚至影响自己的情绪和行动，但是，在大部分时候，你都能够通过各种方式从这种情绪中走出来，这一点非常棒！总体来说，你是一个懂得表达自己情绪和真实感受的人，因此，无论是在生活中还是在工作中，你都能够把自己的想法和见解表达出来，让别人感受到你的存在。就算跟他人意见不合，产生冲突，在多数情况下你还是能够客观面对。尽管别人的想法和意见会对你产生干扰，但是在大部分时候，你还是会相信自己。有时，错误和挫折并不一定是阻碍你前进的路障，反而可能是助你跳得更高、更远的跳板。\"},{\"range\":\"36-40\",\"description\":\"自尊水平较高\\n你的自尊水平偏高。相信你是一个非常自信的人，你能够感受到自己的价值，并且对自己比较满意，自我评价也比较高。总体来说，你是一个接纳自己，懂得表达自己的人。很多时候，你会把事情往积极方面想，但也因此可能出现以自我为中心的倾向。这时候你可以思考一下，自己的控制欲是不是特别强？你会不会特别希望别人按照你的方式去做事？如果别人不按照你的想法去做，你是不是就会很生气？如果你的回答是“是”的话，那么就要小心这种高自尊带来的消极影响，小心掉入“自恋与自负”的陷阱中。\"}]');

-- ----------------------------
-- Table structure for examquestion
-- ----------------------------
DROP TABLE IF EXISTS `examquestion`;
CREATE TABLE `examquestion`  (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `exampaper_id` int(20) NOT NULL COMMENT '所属试卷id（外键）',
  `examquestion_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '试题名称 Search111',
  `examquestion_options` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '选项，json字符串',
  `examquestion_score` int(20) NULL DEFAULT 0 COMMENT '分值 Search111',
  `examquestion_answer` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '正确答案',
  `examquestion_analysis` longtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '答案解析',
  `examquestion_types` int(20) NULL DEFAULT 0 COMMENT '试题类型',
  `examquestion_sequence` int(20) NULL DEFAULT 100 COMMENT '试题排序，值越大排越前面',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '试题表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of examquestion
-- ----------------------------
INSERT INTO `examquestion` VALUES (12, 9, '我感到我是一个有价值的人，至少与其他人在同一水平。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"4\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"3\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"2\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"1\"}]', 0, NULL, NULL, 1, 1, '2025-04-02 21:33:09');
INSERT INTO `examquestion` VALUES (13, 9, '我感到我有许多好的品质。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"4\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"3\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"2\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"1\"}]', 0, NULL, NULL, 1, 2, '2025-04-03 11:24:27');
INSERT INTO `examquestion` VALUES (14, 9, '归根结底，我倾向于觉得自己是一个失败者。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"1\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"2\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"3\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"4\"}]', 0, NULL, NULL, 1, 3, '2025-04-03 11:25:16');
INSERT INTO `examquestion` VALUES (15, 9, '我能像大多数人一样把事情做好。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"4\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"3\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"2\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"1\"}]', 0, NULL, NULL, 1, 4, '2025-04-03 11:26:06');
INSERT INTO `examquestion` VALUES (16, 9, '我感到自己值得豪的地方不多。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"1\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"2\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"3\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"4\"}]', 0, NULL, NULL, 1, 5, '2025-04-03 11:26:50');
INSERT INTO `examquestion` VALUES (17, 9, '我对自己持肯定态度。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"4\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"3\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"2\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"1\"}]', 0, NULL, NULL, 1, 6, '2025-04-03 11:27:32');
INSERT INTO `examquestion` VALUES (18, 9, '总的来说，我对自己是满意的。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"4\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"3\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"2\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"1\"}]', 0, NULL, NULL, 1, 7, '2025-04-03 11:28:10');
INSERT INTO `examquestion` VALUES (19, 9, '我希望我能为自己赢得更多尊重。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"1\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"2\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"3\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"4\"}]', 0, NULL, NULL, 1, 8, '2025-04-03 11:28:58');
INSERT INTO `examquestion` VALUES (20, 9, '我确实时常感到毫无用处。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"1\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"2\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"3\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"4\"}]', 0, NULL, NULL, 1, 9, '2025-04-03 11:29:49');
INSERT INTO `examquestion` VALUES (21, 9, '我时常认为自己一无是处。', '[{\"text\":\"非常符合\",\"code\":\"A\",\"number\":\"1\"},{\"text\":\"符合\",\"code\":\"B\",\"number\":\"2\"},{\"text\":\"不符合\",\"code\":\"C\",\"number\":\"3\"},{\"text\":\"很不符合\",\"code\":\"D\",\"number\":\"4\"}]', 0, NULL, NULL, 1, 10, '2025-04-03 11:30:31');

-- ----------------------------
-- Table structure for examrecord
-- ----------------------------
DROP TABLE IF EXISTS `examrecord`;
CREATE TABLE `examrecord`  (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `examrecord_uuid_number` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '考试编号',
  `yonghu_id` int(20) NOT NULL COMMENT '考试用户',
  `exampaper_id` int(20) NOT NULL COMMENT '所属试卷id（外键）',
  `total_score` int(200) NULL DEFAULT NULL COMMENT '所得总分',
  `insert_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '考试时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '考试记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of examrecord
-- ----------------------------
INSERT INTO `examrecord` VALUES (12, '1743600801732', 1, 9, 0, '2025-04-02 21:33:22', '2025-04-02 21:33:22');
INSERT INTO `examrecord` VALUES (13, '1743602734829', 1, 9, 0, '2025-04-02 22:05:35', '2025-04-02 22:05:35');
INSERT INTO `examrecord` VALUES (14, '1743650525751', 1, 9, 0, '2025-04-03 11:22:06', '2025-04-03 11:22:06');
INSERT INTO `examrecord` VALUES (15, '1743651055229', 1, 9, 0, '2025-04-03 11:30:55', '2025-04-03 11:30:55');

-- ----------------------------
-- Table structure for examredetails
-- ----------------------------
DROP TABLE IF EXISTS `examredetails`;
CREATE TABLE `examredetails`  (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `examredetails_uuid_number` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '试卷编号',
  `yonghu_id` int(20) NOT NULL COMMENT '用户id',
  `examquestion_id` int(20) NOT NULL COMMENT '试题id（外键）',
  `examredetails_myanswer` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '考生答案',
  `examredetails_myscore` int(20) NOT NULL DEFAULT 0 COMMENT '试题得分',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '答题详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of examredetails
-- ----------------------------
INSERT INTO `examredetails` VALUES (27, '1743600801732', 1, 12, '4', 12, '2025-04-02 21:33:26');
INSERT INTO `examredetails` VALUES (28, '1743650525751', 1, 12, '3', 3, '2025-04-03 11:22:12');
INSERT INTO `examredetails` VALUES (29, '1743651055229', 1, 21, '1', 1, '2025-04-03 11:30:59');
INSERT INTO `examredetails` VALUES (30, '1743651055229', 1, 20, '2', 2, '2025-04-03 11:31:02');
INSERT INTO `examredetails` VALUES (31, '1743651055229', 1, 19, '4', 4, '2025-04-03 11:31:06');
INSERT INTO `examredetails` VALUES (32, '1743651055229', 1, 18, '1', 1, '2025-04-03 11:31:08');
INSERT INTO `examredetails` VALUES (33, '1743651055229', 1, 17, '3', 3, '2025-04-03 11:31:11');
INSERT INTO `examredetails` VALUES (34, '1743651055229', 1, 16, '3', 3, '2025-04-03 11:31:13');
INSERT INTO `examredetails` VALUES (35, '1743651055229', 1, 15, '1', 1, '2025-04-03 11:31:16');
INSERT INTO `examredetails` VALUES (36, '1743651055229', 1, 14, '2', 2, '2025-04-03 11:31:18');
INSERT INTO `examredetails` VALUES (37, '1743651055229', 1, 13, '4', 4, '2025-04-03 11:31:21');
INSERT INTO `examredetails` VALUES (38, '1743651055229', 1, 12, '3', 3, '2025-04-03 11:31:25');

-- ----------------------------
-- Table structure for examrewrongquestion
-- ----------------------------
DROP TABLE IF EXISTS `examrewrongquestion`;
CREATE TABLE `examrewrongquestion`  (
  `id` int(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `yonghu_id` int(20) NOT NULL COMMENT '用户id',
  `exampaper_id` int(20) NOT NULL COMMENT '试卷（外键）',
  `examquestion_id` int(20) NOT NULL COMMENT '试题id（外键）',
  `examredetails_myanswer` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '考生作答',
  `insert_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录时间',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间 show3',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '错题表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of examrewrongquestion
-- ----------------------------

-- ----------------------------
-- Table structure for gonggao
-- ----------------------------
DROP TABLE IF EXISTS `gonggao`;
CREATE TABLE `gonggao`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键 ',
  `gonggao_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '公告名称 Search111  ',
  `gonggao_photo` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '公告图片 ',
  `gonggao_types` int(11) NOT NULL COMMENT '公告类型 Search111 ',
  `insert_time` timestamp NULL DEFAULT NULL COMMENT '公告发布时间 ',
  `gonggao_content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '公告详情 ',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间 show1 show2 nameShow',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '公告' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gonggao
-- ----------------------------
INSERT INTO `gonggao` VALUES (1, '公告名称1', 'http://localhost:8080/qilin/upload/gonggao1.jpg', 2, '2025-04-01 20:52:48', '公告详情1', '2025-04-01 20:52:48');
INSERT INTO `gonggao` VALUES (2, '公告名称2', 'http://localhost:8080/qilin/upload/gonggao2.jpg', 2, '2025-04-01 20:52:48', '公告详情2', '2025-04-01 20:52:48');
INSERT INTO `gonggao` VALUES (3, '公告名称3', 'http://localhost:8080/qilin/upload/gonggao3.jpg', 1, '2025-04-01 20:52:48', '公告详情3', '2025-04-01 20:52:48');
INSERT INTO `gonggao` VALUES (4, '公告名称4', 'http://localhost:8080/qilin/upload/gonggao4.jpg', 1, '2025-04-01 20:52:48', '公告详情4', '2025-04-01 20:52:48');
INSERT INTO `gonggao` VALUES (5, '公告名称5', 'http://localhost:8080/qilin/upload/gonggao5.jpg', 1, '2025-04-01 20:52:48', '公告详情5', '2025-04-01 20:52:48');
INSERT INTO `gonggao` VALUES (6, 'csss', 'http://localhost:8080/qilin/upload/1743515625751.png', 2, '2025-04-01 21:53:48', '<p>ccssdds</p>', '2025-04-01 21:53:48');

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `tablename` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '表名',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '角色',
  `token` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'token表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES (1, 6, 'admin', 'users', '管理员', 'eg6iqhz48gofmetrgj5x7yimj29t1vzp', '2025-04-01 20:52:48', '2025-04-03 12:23:28');
INSERT INTO `token` VALUES (2, 1, 'a1', 'yonghu', '用户', '577viv4uyailwkeqh1yn4dka5en9bf82', '2025-04-01 20:52:48', '2025-04-03 12:30:52');
INSERT INTO `token` VALUES (3, 1, 'a1', 'zixunshi', '咨询师', '56sba0o9nn0bxfzlzw1iayqbpx0y9ax3', '2025-04-01 20:52:48', '2025-04-01 22:55:07');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `role` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '管理员' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (6, 'admin', 'admin', '管理员', '2025-04-01 20:52:48');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账户',
  `password` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `yonghu_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户姓名 Search111 ',
  `yonghu_phone` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户手机号',
  `yonghu_id_number` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户身份证号',
  `yonghu_photo` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户头像',
  `sex_types` int(11) NULL DEFAULT NULL COMMENT '性别',
  `yonghu_email` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电子邮箱',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES (1, 'a1', '123456', '用户姓名11', '17703786901', '410224199610232001', 'http://localhost:8080/qilin/upload/yonghu1.jpg', 2, '1@qq.com', '2025-04-01 20:52:48');
INSERT INTO `yonghu` VALUES (2, 'a2', '123456', '用户姓名2', '17703786902', '410224199610232002', 'http://localhost:8080/qilin/upload/yonghu2.jpg', 2, '2@qq.com', '2025-04-01 20:52:48');
INSERT INTO `yonghu` VALUES (3, 'a3', '123456', '用户姓名3', '17703786903', '410224199610232003', 'http://localhost:8080/qilin/upload/yonghu3.jpg', 1, '3@qq.com', '2025-04-01 20:52:48');

-- ----------------------------
-- Table structure for zixunshi
-- ----------------------------
DROP TABLE IF EXISTS `zixunshi`;
CREATE TABLE `zixunshi`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账户',
  `password` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `zixunshi_name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '咨询师姓名 Search111 ',
  `zixunshi_phone` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '咨询师手机号',
  `zixunshi_id_number` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '咨询师身份证号',
  `sex_types` int(11) NULL DEFAULT NULL COMMENT '性别',
  `zixunshi_email` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电子邮箱',
  `zixunshi_photo` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '咨询师头像',
  `zixunshi_congye` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '从业时长',
  `zixunshi_shanchang` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '擅长',
  `zixunshi_content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '咨询师详细介绍 ',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间  show1 show2 photoShow',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '咨询师' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zixunshi
-- ----------------------------
INSERT INTO `zixunshi` VALUES (1, 'a1', '123456', '医生姓名1', '17703786901', '410224199610232001', 1, '1@qq.com', 'http://localhost:8080/qilin/upload/zixunshi1.jpg', '从业时长1', '擅长1硕大的', '<p>医生详细介绍1山东省党的舒适度</p>', '2025-04-01 20:52:52');
INSERT INTO `zixunshi` VALUES (2, 'a2', '123456', '医生姓名2', '17703786902', '410224199610232002', 2, '2@qq.com', 'http://localhost:8080/qilin/upload/zixunshi2.jpg', '从业时长2', '擅长2', '医生详细介绍2', '2025-04-01 20:52:52');
INSERT INTO `zixunshi` VALUES (3, 'a3', '123456', '医生姓名3', '17703786903', '410224199610232003', 2, '3@qq.com', 'http://localhost:8080/qilin/upload/zixunshi3.jpg', '从业时长3', '擅长3', '医生详细介绍3', '2025-04-01 20:52:52');

-- ----------------------------
-- Table structure for zixunshi_collection
-- ----------------------------
DROP TABLE IF EXISTS `zixunshi_collection`;
CREATE TABLE `zixunshi_collection`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `zixunshi_id` int(11) NULL DEFAULT NULL COMMENT '咨询师',
  `yonghu_id` int(11) NULL DEFAULT NULL COMMENT '用户',
  `zixunshi_collection_types` int(11) NULL DEFAULT NULL COMMENT '类型',
  `insert_time` timestamp NULL DEFAULT NULL COMMENT '收藏时间',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间 show3 photoShow',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '咨询师收藏' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zixunshi_collection
-- ----------------------------
INSERT INTO `zixunshi_collection` VALUES (1, 2, 2, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_collection` VALUES (2, 1, 2, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_collection` VALUES (3, 3, 2, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_collection` VALUES (4, 3, 2, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_collection` VALUES (5, 2, 2, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_collection` VALUES (7, 2, 1, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48');

-- ----------------------------
-- Table structure for zixunshi_liuyan
-- ----------------------------
DROP TABLE IF EXISTS `zixunshi_liuyan`;
CREATE TABLE `zixunshi_liuyan`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `zixunshi_id` int(11) NULL DEFAULT NULL COMMENT '咨询师',
  `yonghu_id` int(11) NULL DEFAULT NULL COMMENT '用户',
  `zixunshi_liuyan_text` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '留言内容',
  `insert_time` timestamp NULL DEFAULT NULL COMMENT '留言时间',
  `reply_text` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '回复内容',
  `update_time` timestamp NULL DEFAULT NULL COMMENT '回复时间',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '咨询师留言' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zixunshi_liuyan
-- ----------------------------
INSERT INTO `zixunshi_liuyan` VALUES (1, 3, 1, '留言内容1', '2025-04-01 20:52:48', '回复信息1', '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_liuyan` VALUES (2, 2, 3, '留言内容2', '2025-04-01 20:52:48', '回复信息2', '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_liuyan` VALUES (3, 1, 3, '留言内容3', '2025-04-01 20:52:48', '回复信息3', '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_liuyan` VALUES (4, 2, 3, '留言内容4', '2025-04-01 20:52:48', '回复信息4', '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_liuyan` VALUES (5, 2, 2, '留言内容5', '2025-04-01 20:52:48', '回复信息5', '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_liuyan` VALUES (6, 3, 1, 'dsshs', '2025-04-01 20:52:48', NULL, '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_liuyan` VALUES (7, 1, 1, '少时诵诗书所', '2025-04-01 20:52:48', '飒飒噶事搭嘎的', '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_liuyan` VALUES (8, 2, 1, '对对对', '2025-04-01 20:52:48', NULL, '2025-04-01 20:52:48', '2025-04-01 20:52:48');

-- ----------------------------
-- Table structure for zixunshi_order
-- ----------------------------
DROP TABLE IF EXISTS `zixunshi_order`;
CREATE TABLE `zixunshi_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `zixunshi_order_uuid_number` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '预约单号 Search111 ',
  `zixunshi_id` int(11) NULL DEFAULT NULL COMMENT '咨询师',
  `yonghu_id` int(11) NULL DEFAULT NULL COMMENT '用户',
  `insert_time` timestamp NULL DEFAULT NULL COMMENT '申请时间',
  `yuyue_time` timestamp NULL DEFAULT NULL COMMENT '预约时间 Search111 ',
  `zixunshi_order_yesno_types` int(11) NULL DEFAULT NULL COMMENT '预约状态 Search111 ',
  `zixunshi_order_yesno_text` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '审核回复',
  `zixunshi_order_shenhe_time` timestamp NULL DEFAULT NULL COMMENT '审核时间',
  `create_time` timestamp NULL DEFAULT NULL COMMENT '创建时间 show3',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '咨询师预约' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of zixunshi_order
-- ----------------------------
INSERT INTO `zixunshi_order` VALUES (1, '1651064536602', 1, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48', 1, NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `zixunshi_order` VALUES (2, '1651065152031', 3, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48', 1, NULL, NULL, '2025-04-01 20:52:48');
INSERT INTO `zixunshi_order` VALUES (3, '1651065168666', 1, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48', 2, '同意 到时候按时来吧', '2025-04-01 20:52:48', '2025-04-01 20:52:48');
INSERT INTO `zixunshi_order` VALUES (4, '1743515733030', 1, 1, '2025-04-01 20:52:48', '2025-04-01 20:52:48', 2, 'cs', '2025-04-01 20:52:48', '2025-04-01 20:52:48');

SET FOREIGN_KEY_CHECKS = 1;
