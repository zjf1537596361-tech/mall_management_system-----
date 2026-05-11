package com.leonyin.util;

public class PageUtil {
    public static int calculateTotalPage(int totalCount, int pageSize) {
        return (totalCount + pageSize - 1) / pageSize;
    }
}
