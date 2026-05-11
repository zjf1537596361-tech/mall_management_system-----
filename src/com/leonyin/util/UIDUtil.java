package com.leonyin.util;

import java.util.UUID;

public class UIDUtil {

        // 生成唯一的 UUID
        public static String generateUUID() {
            // 返回一个随机的UUID字符串
            return UUID.randomUUID().toString();
        }

}
