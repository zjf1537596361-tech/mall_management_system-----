package com.leonyin.util;

import java.sql.*;

/**
 * JDBC数据库连接工具类
 * 负责管理与MySQL数据库的连接，提供获取连接和关闭资源的方法
 */
public class JDBCUtil {
    // 数据库连接URL，指定编码为UTF-8
    public static String Url = "jdbc:mysql://localhost:3306/mall_management_system?characterEncoding=utf8";
    // 数据库用户名
    public static String User = "root";
    // 数据库密码
    public static String Password = "153759";

    /**
     * 获取数据库连接
     * @return Connection 数据库连接对象
     * @throws ClassNotFoundException 如果驱动类未找到
     * @throws SQLException 如果连接失败
     */
    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        // 加载MySQL JDBC驱动
        Class.forName("com.mysql.cj.jdbc.Driver");
        // 建立数据库连接
        return DriverManager.getConnection(Url,User,Password);
    }

    /**
     * 关闭数据库资源
     * 按照最佳实践，先关闭ResultSet，再关闭Statement，最后关闭Connection
     * @param rs ResultSet结果集
     * @param stmt PreparedStatement语句对象
     * @param conn Connection数据库连接
     */
    public static void close(ResultSet rs, Statement stmt, Connection conn) {
        // 关闭ResultSet结果集
        if (rs != null) {
            try {
                rs.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }finally {
                rs = null;
            }
        }

        // 关闭Statement语句对象
        if (stmt != null) {
            try {
                stmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }finally {
                stmt = null;
            }
        }

        // 关闭Connection数据库连接
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }finally {
                conn = null;
            }
        }
    }
}
