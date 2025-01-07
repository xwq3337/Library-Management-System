/*
 Navicat Premium Dump SQL

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80100 (8.1.0)
 Source Host           : localhost:3306
 Source Schema         : bms

 Target Server Type    : MySQL
 Target Server Version : 80100 (8.1.0)
 File Encoding         : 65001

 Date: 07/01/2025 22:39:28
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for book
-- ----------------------------
DROP TABLE IF EXISTS `book`;
CREATE TABLE `book`  (
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `author` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `publisher` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `pdate` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `price` int NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`number`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of book
-- ----------------------------
INSERT INTO `book` VALUES ('978-7-02-011709-3', '苏轼诗词选', '陈迩东', '人民文学出版社', '2017-07', 42, 3);
INSERT INTO `book` VALUES ('978-7-115-19122-0', 'MYSQL必知必会', 'Ben Forta', '人民邮电出版社', '2009', 49, 3);
INSERT INTO `book` VALUES ('978-7-115-48034-7', 'Python3网络爬虫开发实战', '崔庆才', '人民邮电出版社', '2018-04', 99, 3);
INSERT INTO `book` VALUES ('978-7-117-13821-5', '中医诊断学', '朱文峰,袁肇凯', '人民卫生出版社', '2023-06', 128, 3);
INSERT INTO `book` VALUES ('978-7-118-12278-7', '数学建模算法与应用', '司守奎,孙玺菁', '国防工业出版社', '2023-02', 69, 3);
INSERT INTO `book` VALUES ('978-7-121-16072-1', '白帽子讲web安全', '吴瀚清', '电子工业出版社', '2012-03', 69, 3);
INSERT INTO `book` VALUES ('978-7-121-27713-9', 'Python绝技', 'Tj.O’Connor', '电子工业出版社', '2016-01', 79, 3);
INSERT INTO `book` VALUES ('978-7-302-42328-7', '机器学习', '周志华', '清华大学出版社', '2016-01', 108, 3);
INSERT INTO `book` VALUES ('978-7-302-61521-7', '算法竞赛', '罗勇军,郭卫斌', '清华大学出版社', '2022-10', 168, 3);
INSERT INTO `book` VALUES ('978-7-5100-8645-8', '大学英语四级考试', '夏丹', '兴墨图书出版社', '2023-09', 59, 3);
INSERT INTO `book` VALUES ('978-7-5113-7271-0', '人间词话', '王国维', '中国华侨出版社', '2018-01', 38, 3);
INSERT INTO `book` VALUES ('978-7-5302-1879-2', '人生', '路遥', '北京十月文艺出版社', '2021-07', 40, 3);
INSERT INTO `book` VALUES ('978-7-5302-2153-2', 'To Live', '余华', '北京十月文艺出版社', '2021-07', 45, 2);
INSERT INTO `book` VALUES ('978-7-5313-5410-9', '月亮与六便士', '威廉·萨默塞特·毛姆', '春风文艺出版社', '2018-11', 25, 2);
INSERT INTO `book` VALUES ('978-7-5377-5568-9', '针灸大全', '杨继洲(明)', '山西科学技术出版社', '2017-10', 29, 3);
INSERT INTO `book` VALUES ('978-7-5443-3453-2', '梅花易数', '邵雍(宋)', '海南出版社', '2011-04', 35, 3);
INSERT INTO `book` VALUES ('978-7-5609-2699-5', 'STL源码剖析', '侯捷', '华中科技大学出版社', '2022-06', 79, 3);
INSERT INTO `book` VALUES ('978-7-5641-5911-5', 'effective modern c++', 'Scott Meyers', '东南大学出版社', '2015-09', 62, 3);
INSERT INTO `book` VALUES ('978-7-83009-313-6', '算法竞赛进阶指南', '李煜东', '河北电子音影出版社', '2018-01', 79, 3);

-- ----------------------------
-- Table structure for record
-- ----------------------------
DROP TABLE IF EXISTS `record`;
CREATE TABLE `record`  (
  `uuid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `bookname` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `userid` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `operation` int NOT NULL,
  `time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`uuid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of record
-- ----------------------------
INSERT INTO `record` VALUES ('03a3a5bcbe3847afaebb8f5cb9c296e0', '兄弟', 'mx', 1, '07-09 16:30:59');
INSERT INTO `record` VALUES ('051a9ac1bc9f4c6988e9bd76768be81a', 'Python3网络爬虫开发实战', 'mlf', 1, '07-02 23:22:58');
INSERT INTO `record` VALUES ('0aa5b4225599491a9e16ac2e1b70dba6', '兄弟', '陈玉帆', -1, '07-12 15:10:16');
INSERT INTO `record` VALUES ('1c6d34c13ad64b7cbfa0ca83b2712f08', '三体', 'cyf', -1, '07-10 18:29:51');
INSERT INTO `record` VALUES ('256edfa61a6c4ba183f1c1cbf962379f', 'Python绝技', 'mlf', -1, '07-02 16:36:45');
INSERT INTO `record` VALUES ('40844ea27e2e4e7aa664b515999c864e', '苏轼诗词选', 'mx', 1, '07-09 16:31:37');
INSERT INTO `record` VALUES ('5ab5b3afff7e49ccb89368b2f479e9d1', '苏轼诗词选', 'mx', -1, '07-09 16:31:31');
INSERT INTO `record` VALUES ('5ef52d211ee549559937c0c1c73e38b2', '人生', '', -1, '07-09 16:10:36');
INSERT INTO `record` VALUES ('6b664c59bfe34dc486ae369fb905c6fd', 'ACM/ICPC算法训练教程', 'xwq', -1, '07-06 12:24:50');
INSERT INTO `record` VALUES ('7cdff0b759f94ff59eb780d5f2e3290f', '人间词话', 'clp', -1, '07-01 17:09:36');
INSERT INTO `record` VALUES ('a081a0a645ef4add9f96fd967f951913', '兄弟', '陈玉帆', -1, '07-12 15:10:27');
INSERT INTO `record` VALUES ('a2c740ef78614b9d8aa6616395be4688', '中医诊断学', 'xwq', 1, '07-02 22:13:21');
INSERT INTO `record` VALUES ('ac6729663ae34784ad267015c3590b0f', '苏轼诗词选', 'mx', -1, '07-10 09:06:01');
INSERT INTO `record` VALUES ('b1142102da36408e8e2e00d0e601ccaf', '中医诊断学', 'mx', 1, '07-10 09:05:14');
INSERT INTO `record` VALUES ('bbf4edb4ac1a4f65ae750537e4908472', '兄弟', '陈玉帆', 1, '07-12 15:10:22');
INSERT INTO `record` VALUES ('c4fa0377092e4bf59a5bf8d5b5c60250', '人生', '', 1, '07-09 16:11:49');
INSERT INTO `record` VALUES ('c8c97b8397b54b35994b8d69ec4e4c3d', '人生', 'cyf', -1, '07-10 18:39:48');
INSERT INTO `record` VALUES ('cc513451327a437d958be72750751e50', '兄弟', 'mx', -1, '07-09 16:25:02');
INSERT INTO `record` VALUES ('d2a23af443e34b0ca19e4a6cbbb4ebcd', '中医诊断学', 'xwq', -1, '07-01 14:25:27');
INSERT INTO `record` VALUES ('dcfb2054df3a4990b32189f0ab991af6', 'Python3网络爬虫开发实战', 'mlf', -1, '07-02 16:36:56');
INSERT INTO `record` VALUES ('ddf1a69781954139a96f746dc6351296', '人间词话', '徐文强', -1, '07-12 10:52:37');
INSERT INTO `record` VALUES ('e072f6830a4b4eb8a591fef04d4f33e4', '中医诊断学', 'mx', -1, '07-09 16:24:27');
INSERT INTO `record` VALUES ('e6893d32fd2b4821a0286571ac8542e3', '人间词话', '徐文强', 1, '07-12 10:52:49');
INSERT INTO `record` VALUES ('f8323b09bb9c433794d42351e9977174', '算法竞赛进阶指南', 'xwq', -1, '07-01 17:00:59');
INSERT INTO `record` VALUES ('fec31a9835f146029972ac74904a529c', '人生', 'mx', -1, '07-10 18:40:20');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `userId` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `pwd` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `admin` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` int NULL DEFAULT NULL,
  PRIMARY KEY (`userId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('2204240902', '96cae35ce8a9b0244178bf28e4966c2ce1b8385723a96a6b838858cdd6ca0a1e', '0', 0);
INSERT INTO `user` VALUES ('clp', '0cb6a51c7043809547a3b1bdfd9481b137df6c43d0111821fcc834b306c4f6f5', '1', 0);
INSERT INTO `user` VALUES ('cyf', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '0', 0);
INSERT INTO `user` VALUES ('mlf', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '1', 0);
INSERT INTO `user` VALUES ('mx', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', '0', 0);
INSERT INTO `user` VALUES ('xwq', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', '1', 0);
INSERT INTO `user` VALUES ('徐文强', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', '0', 0);
INSERT INTO `user` VALUES ('梅博', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', '0', 0);
INSERT INTO `user` VALUES ('陈玉帆', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', '0', 0);

SET FOREIGN_KEY_CHECKS = 1;
