package com.leonyin.util;

import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.time.*;
import java.time.format.DateTimeFormatter;

public class timeUtil {
    public static Timestamp getCurrentTime() {
        LocalDateTime now = LocalDateTime.now();
        Instant instant = now.atZone(ZoneId.systemDefault()).toInstant();
        // 将Instant转换为Timestamp
        Timestamp timestamp = Timestamp.from(instant);
        return timestamp;
    }

    public static String getStringTime(){
        LocalDateTime dateTime = LocalDateTime.now();
        // 定义日期格式
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

        // 转换为字符串
        String formattedDate;
        return formattedDate = dateTime.format(formatter);
    }

    public static String convertTimestampToDateString(Timestamp timestamp) {
        // 创建一个日期对象
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

        // 格式化Timestamp对象为字符串
        return sdf.format(timestamp);
    }

    public static Long getCurrentTimeInMillis() {
        return Instant.now().toEpochMilli();
    }

    public static String convertMillisToDateTime(Long millis) {
        // 将毫秒数转换为 Instant 对象
        Instant instant = Instant.ofEpochMilli(millis);
        // 转换为系统默认时区的日期时间
        ZonedDateTime dateTime = instant.atZone(ZoneId.systemDefault());
        // 格式化为字符串
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        return dateTime.format(formatter);
    }

    public static String convertMillisToDateTime(Long millis,String dateFormat) {
        // 将毫秒数转换为 Instant 对象
        Instant instant = Instant.ofEpochMilli(millis);
        // 转换为系统默认时区的日期时间
        ZonedDateTime dateTime = instant.atZone(ZoneId.systemDefault());
        // 格式化为字符串
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern(dateFormat);
        return dateTime.format(formatter);
    }

    public static long stringToTimestamp(String dateString, String dateFormat) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern(dateFormat);
        LocalDate localDate = LocalDate.parse(dateString, formatter);
        return localDate
                .atStartOfDay(ZoneId.systemDefault())
                .toInstant()
                .toEpochMilli();
    }


}
