/*
 Navicat Premium Data Transfer

 Source Server         : MairaDB
 Source Server Type    : MariaDB
 Source Server Version : 101006 (10.10.6-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : mall_management_system

 Target Server Type    : MariaDB
 Target Server Version : 101006 (10.10.6-MariaDB)
 File Encoding         : 65001

 Date: 04/05/2025 15:25:16
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cart_item
-- ----------------------------
DROP TABLE IF EXISTS `cart_item`;
CREATE TABLE `cart_item`  (
  `id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '购物车项ID',
  `user_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '所属用户ID',
  `product_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品ID',
  `quantity` int(11) NOT NULL COMMENT '商品数量',
  `add_time` bigint(20) NULL DEFAULT NULL COMMENT '添加时间（时间戳）',
  `id_delete` int(11) NOT NULL DEFAULT 0 COMMENT '是否删除（0.未删除 1.已删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_cart_user`(`user_id` ASC) USING BTREE,
  INDEX `fk_cart_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_cart_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '购物车表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart_item
-- ----------------------------
INSERT INTO `cart_item` VALUES ('04efe2ef-fb99-42c0-a2a7-0546de8c5a4d', 'e0c613c8-a079-4315-8702-a8cd5b17fd7b', 'p006', 3, 1746343208671, 1);
INSERT INTO `cart_item` VALUES ('14b1f5ac-37dd-48e9-9529-32642a77f612', 'ac81feb1-a357-4f9a-866c-3c1a47f5a13c', 'c63d8795-c46a-4b7c-8533-56c8987d1505', 2, 1746343387580, 1);
INSERT INTO `cart_item` VALUES ('1d1d4b0c-a6e7-4af8-ac1d-9af3fcd875a5', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p006', 3, 1746284042217, 1);
INSERT INTO `cart_item` VALUES ('36cbbbf1-23e0-4eae-8ec9-04785711b694', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p011', 1, 1746284247249, 1);
INSERT INTO `cart_item` VALUES ('45d9d19d-b91d-4c6d-8141-533512d6500b', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p006', 1, 1746326360586, 0);
INSERT INTO `cart_item` VALUES ('55d6f7ba-dfca-47e8-8234-d8449c5e2220', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p007', 1, 1746285853760, 1);
INSERT INTO `cart_item` VALUES ('5a2b81b5-1ae7-4b6b-bda2-00ed7a862d5f', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p008', 1, 1746284221984, 1);
INSERT INTO `cart_item` VALUES ('5bf9126b-1b55-4023-a850-2ac90bb388c8', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p006', 1, 1746286117490, 1);
INSERT INTO `cart_item` VALUES ('86f067da-ed57-411e-9177-4e659a511686', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p007', 17, 1746284048556, 1);
INSERT INTO `cart_item` VALUES ('b249b844-e774-48ca-b9df-4bbbca58c073', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p012', 4, 1746284277204, 1);
INSERT INTO `cart_item` VALUES ('b80701fc-f011-44ee-ab3a-bd8ecf47e8a4', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p007', 1, 1746285720295, 1);
INSERT INTO `cart_item` VALUES ('c715ebfb-02b8-4001-bc35-396ba6cf9095', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p007', 1, 1746284220375, 1);
INSERT INTO `cart_item` VALUES ('ca5bba2b-3ce9-4827-838f-b7f170f03f29', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p009', 2, 1746284223277, 1);
INSERT INTO `cart_item` VALUES ('cd102acb-86b5-4c1a-b93f-daeaa6780b5e', 'ac81feb1-a357-4f9a-866c-3c1a47f5a13c', 'p006', 1, 1746343385273, 1);
INSERT INTO `cart_item` VALUES ('eddf4cb7-9aa1-4809-b2be-297ee8059b3b', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 'p013', 1, 1746284256858, 1);

-- ----------------------------
-- Table structure for order
-- ----------------------------
DROP TABLE IF EXISTS `order`;
CREATE TABLE `order`  (
  `id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '订单ID',
  `user_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '下单用户ID',
  `status` int(11) NULL DEFAULT 0 COMMENT '订单状态（0未支付，1已支付，2已发货，3已完成，4取消）',
  `total_amount` decimal(10, 2) NOT NULL COMMENT '订单总金额',
  `create_time` bigint(20) NULL DEFAULT NULL COMMENT '订单创建时间（时间戳）',
  `pay_time` bigint(20) NULL DEFAULT NULL COMMENT '支付时间（时间戳）',
  `id_delete` int(11) NOT NULL DEFAULT 0 COMMENT '是否删除（0.未删除 1.已删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_order_user`(`user_id` ASC) USING BTREE,
  CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order
-- ----------------------------
INSERT INTO `order` VALUES ('5afabbe5-7252-45f0-8305-3c855e33ed5b', 'ac81feb1-a357-4f9a-866c-3c1a47f5a13c', 2, 1299.00, 1746343393588, 1746343396375, 0);
INSERT INTO `order` VALUES ('7ffa40b9-cb13-4dd9-a0ec-a415cb6f6b08', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 2, 79.90, 1746285859885, 1746323658214, 0);
INSERT INTO `order` VALUES ('82996031-b96d-4182-9eab-570114d3655e', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 4, 1299.00, 1746286119919, 1746286126953, 0);
INSERT INTO `order` VALUES ('913786e1-9423-4370-9f0b-9d21517a6cdf', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 3, 79.90, 1746285741399, 0, 0);
INSERT INTO `order` VALUES ('c38daa9c-33da-42ea-b697-622b0a622bc4', 'e0c613c8-a079-4315-8702-a8cd5b17fd7b', 1, 3897.00, 1746343211271, 1746343214726, 0);
INSERT INTO `order` VALUES ('c9071488-b61d-438b-a19a-176c5b8c1dda', 'd32a2761-7b20-41f6-bd11-8b84f1095ff3', 2, 4255.80, 1746285537540, 0, 0);

-- ----------------------------
-- Table structure for order_item
-- ----------------------------
DROP TABLE IF EXISTS `order_item`;
CREATE TABLE `order_item`  (
  `id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '订单项ID',
  `order_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '所属订单ID',
  `product_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品ID',
  `quantity` int(11) NOT NULL COMMENT '购买数量',
  `unit_price` decimal(10, 2) NOT NULL COMMENT '下单时商品单价',
  `id_delete` int(11) NOT NULL DEFAULT 0 COMMENT '是否删除（0.未删除 1.已删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_orderitem_order`(`order_id` ASC) USING BTREE,
  INDEX `fk_orderitem_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_orderitem_order` FOREIGN KEY (`order_id`) REFERENCES `order` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_orderitem_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '订单详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_item
-- ----------------------------
INSERT INTO `order_item` VALUES ('14896e85-8b6b-4095-8b96-9ef05a63cb93', 'c9071488-b61d-438b-a19a-176c5b8c1dda', 'p009', 2, 89.90, 0);
INSERT INTO `order_item` VALUES ('1922dfae-30e8-40ad-b3a3-4e6f061dc03c', 'c38daa9c-33da-42ea-b697-622b0a622bc4', 'p006', 3, 1299.00, 0);
INSERT INTO `order_item` VALUES ('1c581da2-eb04-4353-9a54-f9db5be16289', 'c9071488-b61d-438b-a19a-176c5b8c1dda', 'p006', 3, 1299.00, 0);
INSERT INTO `order_item` VALUES ('73d3ac21-921d-4b4a-8c7c-e8f073400bf3', 'c9071488-b61d-438b-a19a-176c5b8c1dda', 'p011', 1, 179.00, 0);
INSERT INTO `order_item` VALUES ('8ef860d2-8da2-4f65-82dd-4ade456d2aa4', '82996031-b96d-4182-9eab-570114d3655e', 'p006', 1, 1299.00, 0);
INSERT INTO `order_item` VALUES ('9aa78388-1bc0-4f3f-b4a6-670cc3097579', '913786e1-9423-4370-9f0b-9d21517a6cdf', 'p007', 1, 79.90, 0);
INSERT INTO `order_item` VALUES ('a9d15891-ce82-45cf-9cd0-26707cc8cfaf', '7ffa40b9-cb13-4dd9-a0ec-a415cb6f6b08', 'p007', 1, 79.90, 0);
INSERT INTO `order_item` VALUES ('aa5106f8-8d32-4fc4-a201-ae32f521116d', '5afabbe5-7252-45f0-8305-3c855e33ed5b', 'p006', 1, 1299.00, 0);

-- ----------------------------
-- Table structure for product
-- ----------------------------
DROP TABLE IF EXISTS `product`;
CREATE TABLE `product`  (
  `id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品名称',
  `category_id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '商品所属分类ID',
  `price` decimal(10, 2) NOT NULL COMMENT '商品价格',
  `stock` int(11) NULL DEFAULT 0 COMMENT '商品库存',
  `status` int(11) NULL DEFAULT 1 COMMENT '上架状态（0下架，1上架）',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '商品描述',
  `create_time` bigint(20) NULL DEFAULT NULL COMMENT '创建时间（时间戳）',
  `update_time` bigint(20) NULL DEFAULT NULL COMMENT '更新时间（时间戳）',
  `id_delete` int(11) NOT NULL DEFAULT 0 COMMENT '是否删除（0.未删除 1.已删除）',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_product_category`(`category_id` ASC) USING BTREE,
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `product_category` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '商品表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product
-- ----------------------------
INSERT INTO `product` VALUES ('c63d8795-c46a-4b7c-8533-56c8987d1505', '儿童书桌', 'C4', 400.00, 13, 0, 'sssssssssssssss', 1746339316492, 1746343417157, 0);
INSERT INTO `product` VALUES ('p006', '4K显示器', 'C1', 1299.00, 15, 1, '27寸高清4K显示器，护眼屏', 1714741200000, 1714741200000, 0);
INSERT INTO `product` VALUES ('p007', '便携充电宝', 'C1', 79.90, 60, 1, '10000mAh双口快充充电宝', 1714744800000, 1714744800000, 0);
INSERT INTO `product` VALUES ('p008', '蓝牙音箱', 'C1', 249.00, 35, 1, '户外便携音箱，IPX7防水', 1714748400000, 1714748400000, 0);
INSERT INTO `product` VALUES ('p009', '无线鼠标', 'C1', 89.90, 80, 1, '办公专用无线鼠标，静音设计', 1714752000000, 1714752000000, 0);
INSERT INTO `product` VALUES ('p010', '平板电脑', 'C1', 1599.00, 10, 1, '10.5英寸高性能安卓平板', 1714755600000, 1714755600000, 0);
INSERT INTO `product` VALUES ('p011', '键鼠套装', 'C1', 179.00, 25, 1, '简约风格无线键盘+鼠标套装', 1714759200000, 1714759200000, 0);
INSERT INTO `product` VALUES ('p012', 'VR眼镜', 'C1', 999.00, 5, 1, '沉浸式VR游戏体验，支持多平台', 1714762800000, 1714762800000, 0);
INSERT INTO `product` VALUES ('p013', '智能插座', 'C1', 59.90, 200, 1, '远程控制插座，支持语音', 1714766400000, 1714766400000, 0);
INSERT INTO `product` VALUES ('p014', '降噪耳塞', 'C1', 39.90, 150, 1, '物理降噪硅胶耳塞，舒适贴合', 1714770000000, 1714770000000, 0);
INSERT INTO `product` VALUES ('p015', '电竞椅', 'C1', 899.00, 12, 0, '可调节靠背+腰托，专业电竞椅', 1714773600000, 1714773600000, 0);
INSERT INTO `product` VALUES ('p101', '夏季短袖T恤', 'C2', 49.90, 100, 1, '纯棉短袖，舒适透气', 1714780000000, 1714780000000, 0);
INSERT INTO `product` VALUES ('p102', '修身牛仔裤', 'C2', 129.00, 80, 1, '高弹力修身牛仔裤，时尚百搭', 1714780100000, 1714780100000, 0);
INSERT INTO `product` VALUES ('p103', '连帽卫衣', 'C2', 159.00, 60, 1, '秋冬厚款连帽卫衣，保暖舒适', 1714780200000, 1714780200000, 0);
INSERT INTO `product` VALUES ('p104', '防晒外套', 'C2', 99.90, 120, 1, '轻薄防晒服，夏日出行必备', 1714780300000, 1714780300000, 0);
INSERT INTO `product` VALUES ('p105', '运动短裤', 'C2', 59.00, 90, 1, '弹力透气面料，运动专用', 1714780400000, 1714780400000, 0);
INSERT INTO `product` VALUES ('p106', '纯棉睡衣套装', 'C2', 89.90, 50, 1, '家居舒适睡衣，亲肤面料', 1714780500000, 1714780500000, 0);
INSERT INTO `product` VALUES ('p107', '羽绒服', 'C2', 399.00, 30, 0, '厚款保暖羽绒服，适合冬季户外', 1714780600000, 1714780600000, 0);
INSERT INTO `product` VALUES ('p108', '棉质打底衫', 'C2', 39.90, 70, 1, '百搭内搭打底衫，简约设计', 1714780700000, 1714780700000, 0);
INSERT INTO `product` VALUES ('p109', '连衣裙', 'C2', 189.00, 40, 1, '夏季修身碎花连衣裙', 1714780800000, 1714780800000, 0);
INSERT INTO `product` VALUES ('p110', '西装外套', 'C2', 299.00, 20, 1, '商务休闲西装，修身版型', 1714780900000, 1714780900000, 0);
INSERT INTO `product` VALUES ('p201', 'Java编程思想', 'C3', 88.00, 100, 1, '经典Java开发书籍，第四版', 1714790000000, 1714790000000, 0);
INSERT INTO `product` VALUES ('p202', '深入理解计算机系统', 'C3', 108.00, 50, 1, '系统级开发者必读', 1714790100000, 1714790100000, 0);
INSERT INTO `product` VALUES ('p203', '数据结构与算法分析', 'C3', 69.00, 70, 1, '算法学习入门到进阶', 1714790200000, 1714790200000, 0);
INSERT INTO `product` VALUES ('p204', '解忧杂货店', 'C3', 39.80, 120, 1, '东野圭吾暖心小说', 1714790300000, 1714790300000, 0);
INSERT INTO `product` VALUES ('p205', '三体全集', 'C3', 129.00, 40, 1, '刘慈欣硬科幻经典系列', 1714790400000, 1714790400000, 0);
INSERT INTO `product` VALUES ('p206', '百年孤独', 'C3', 49.00, 60, 1, '魔幻现实主义巨作', 1714790500000, 1714790500000, 0);
INSERT INTO `product` VALUES ('p207', '算法图解', 'C3', 75.00, 30, 1, '图文并茂通俗易懂的算法书', 1714790600000, 1714790600000, 0);
INSERT INTO `product` VALUES ('p208', '人类简史', 'C3', 69.90, 45, 1, '尤瓦尔·赫拉利的历史通识作品', 1714790700000, 1714790700000, 0);
INSERT INTO `product` VALUES ('p209', '自控力', 'C3', 35.00, 80, 1, '提高自律性的实用心理学书籍', 1714790800000, 1714790800000, 0);
INSERT INTO `product` VALUES ('p210', '你当像鸟飞往你的山', 'C3', 59.90, 55, 1, '真实励志的自传类作品', 1714790900000, 1714790900000, 0);
INSERT INTO `product` VALUES ('p301', '实木电脑桌', 'C4', 399.00, 20, 1, '简约北欧风格，带抽屉', 1714800000000, 1714800000000, 0);
INSERT INTO `product` VALUES ('p302', '懒人沙发', 'C4', 299.00, 15, 1, '可折叠，柔软舒适', 1714800100000, 1714800100000, 0);
INSERT INTO `product` VALUES ('p303', '床头柜', 'C4', 129.00, 35, 1, '双层抽屉，储物便利', 1714800200000, 1714800200000, 0);
INSERT INTO `product` VALUES ('p304', '衣帽架', 'C4', 89.90, 50, 1, '可移动落地衣帽架', 1714800300000, 1714800300000, 0);
INSERT INTO `product` VALUES ('p305', '收纳柜', 'C4', 159.00, 25, 1, '多层塑料收纳柜，家居必备', 1714800400000, 1714800400000, 0);
INSERT INTO `product` VALUES ('p306', '折叠餐桌', 'C4', 399.00, 10, 1, '节省空间，适合小户型', 1714800500000, 1714800500000, 0);
INSERT INTO `product` VALUES ('p307', '办公椅', 'C4', 289.00, 18, 1, '透气网布椅背，升降旋转', 1714800600000, 1714800600000, 0);
INSERT INTO `product` VALUES ('p308', '化妆台', 'C4', 459.00, 8, 1, '带镜子和灯，抽屉多', 1714800700000, 1714800700000, 0);
INSERT INTO `product` VALUES ('p309', '电视柜', 'C4', 369.00, 13, 1, '120cm 长，简约风格', 1714800800000, 1746338693329, 0);
INSERT INTO `product` VALUES ('p310', '儿童书桌', 'C4', 499.00, 6, 0, '可升降学习桌，防磕碰设计', 1714800900000, 1714800900000, 1);

-- ----------------------------
-- Table structure for product_category
-- ----------------------------
DROP TABLE IF EXISTS `product_category`;
CREATE TABLE `product_category`  (
  `id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '分类ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '分类名称',
  `create_time` bigint(20) NULL DEFAULT NULL COMMENT '创建时间（时间戳）',
  `id_delete` int(11) NOT NULL DEFAULT 0 COMMENT '是否删除（0.未删除 1.已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '商品分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_category
-- ----------------------------
INSERT INTO `product_category` VALUES ('C1', '电子产品', 40253629189000, 0);
INSERT INTO `product_category` VALUES ('C2', '服装', 40253629189000, 0);
INSERT INTO `product_category` VALUES ('C3', '图书', 40253629189000, 0);
INSERT INTO `product_category` VALUES ('C4', '家具用品', 40253629189000, 0);

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '密码（加密）',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '邮箱地址',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '手机号',
  `status` int(11) NULL DEFAULT 2 COMMENT '用户状态（0禁用，1正常，2.审核中）',
  `type` int(11) NOT NULL COMMENT '账号类型（0.普通用户，1.管理员，2.销售人员）',
  `register_time` bigint(20) NULL DEFAULT NULL COMMENT '注册时间（时间戳）',
  `id_delete` int(11) NOT NULL DEFAULT 0 COMMENT '是否删除（0.未删除 1.已删除）',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('23f6ffbb-68ca-4503-884a-fa7e3f9f5bc1', '小军同学', 'user123456', 'user2@qq.com', '1234567891', 1, 2, 1746342974410, 0);
INSERT INTO `user` VALUES ('30275297-2534-4fab-8dff-6653b784ac2c', '李销售', 'sale123456', 'sale@qq.com', '1234567891', 1, 2, 1746328143951, 0);
INSERT INTO `user` VALUES ('9da5a8e2-bf95-42c0-955d-3ea207a83605', 'admin', 'admin123456', 'admin@qq.com', '123456789', 2, 1, 1746341753864, 0);
INSERT INTO `user` VALUES ('ac81feb1-a357-4f9a-866c-3c1a47f5a13c', '小辉同学', 'user123456', 'user4@qq.com', '1234567891', 1, 0, 1746343338932, 0);
INSERT INTO `user` VALUES ('d32a2761-7b20-41f6-bd11-8b84f1095ff3', '小明同学', 'user123456', 'user@qq.com', '18647814175', 0, 0, 1746324372746, 0);
INSERT INTO `user` VALUES ('e0c613c8-a079-4315-8702-a8cd5b17fd7b', '小丽同学', 'user123456', 'user3@qq.com', '1234567891', 1, 0, 1746343146936, 0);

SET FOREIGN_KEY_CHECKS = 1;
