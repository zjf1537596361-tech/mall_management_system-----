package com.leonyin.Test;

import com.leonyin.util.JDBCUtil;
import com.leonyin.util.timeUtil;

import java.sql.Connection;
import java.sql.SQLException;

public class test {
    public static void main(String[] args) throws SQLException, ClassNotFoundException {
        Connection connection = JDBCUtil.getConnection();
        System.out.println(timeUtil.getCurrentTimeInMillis());
    }
}
