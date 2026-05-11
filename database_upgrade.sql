-- 商品表添加图片字段
ALTER TABLE product ADD COLUMN IF NOT EXISTS image_url VARCHAR(255) DEFAULT NULL COMMENT '商品图片路径';

-- 为现有商品设置默认图片（使用原有的命名方式）
UPDATE product SET image_url = CONCAT('/images/products/', id, '.jpg') WHERE image_url IS NULL;
