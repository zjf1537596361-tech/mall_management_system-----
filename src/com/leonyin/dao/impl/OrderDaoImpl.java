package com.leonyin.dao.impl;

import com.leonyin.dao.OrderDao;
import com.leonyin.entity.DTO.OrderItemWithProduct;
import com.leonyin.entity.DTO.PageInfo;
import com.leonyin.entity.Order;
import com.leonyin.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDaoImpl implements OrderDao {

    @Override
    public Order findById(String id) {
        String sql = "SELECT * FROM `order` WHERE id = ? AND id_delete = 0";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return null;
    }

    @Override
    public List<Order> findByUserId(String userId) {
        String sql = "SELECT * FROM `order` WHERE user_id = ? AND id_delete = 0";
        List<Order> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, userId);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return list;
    }

    @Override
    public void insert(Order order) {
        String sql = "INSERT INTO `order` (id, user_id, status, total_amount, create_time, pay_time, id_delete) VALUES (?, ?, ?, ?, ?, ?, 0)";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, order.getId());
            ps.setString(2, order.getUserId());
            ps.setInt(3, order.getStatus());
            ps.setDouble(4, order.getTotalAmount());
            ps.setLong(5, order.getCreateTime());
            ps.setLong(6, order.getPayTime());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
    }

    @Override
    public void update(Order order) {
        String sql = "UPDATE `order` SET status=?, total_amount=?, create_time=?, pay_time=? WHERE id=? AND id_delete = 0";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, order.getStatus());
            ps.setDouble(2, order.getTotalAmount());
            ps.setLong(3, order.getCreateTime());
            ps.setLong(4, order.getPayTime());
            ps.setString(5, order.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
    }

    @Override
    public void delete(String id) {
        String sql = "UPDATE `order` SET id_delete = 1 WHERE id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
    }

    @Override
    public int countByUserId(String id) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM `order` WHERE user_id = ? AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setString(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return 0;
    }

    @Override
    public List<Order> findByUserId(String userId, int offset, int limit) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Order> orders = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT * FROM `order` WHERE user_id = ? AND id_delete = 0 ORDER BY create_time DESC LIMIT ?, ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, userId);
            ps.setInt(2, offset);
            ps.setInt(3, limit);
            rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getString("id"));
                order.setUserId(rs.getString("user_id"));
                order.setStatus(rs.getInt("status"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setCreateTime(rs.getLong("create_time"));
                order.setPayTime(rs.getLong("pay_time"));
                orders.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return orders;
    }

    @Override
    public int countPendingOrdersBySales() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM `order` WHERE status = 1 AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return 0;
    }
    @Override
    public double getMonthlySalesBySales(String month) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT SUM(total_amount) FROM `order` " +
                    "WHERE DATE_FORMAT(FROM_UNIXTIME(create_time/1000), '%Y-%m') = ? " +
                    "AND status IN (2, 3) AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setString(1, month);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return 0.0;
    }
    @Override
    public List<Order> getRecentOrdersBySales(int limit) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Order> orders = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT * FROM `order` WHERE id_delete = 0 ORDER BY create_time DESC LIMIT ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, limit);
            rs = ps.executeQuery();
            while (rs.next()) {
                orders.add(mapRow(rs));
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return orders;
    }
    @Override
    public int countNewOrdersSince(long timestamp) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM `order` WHERE create_time > ? AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setLong(1, timestamp);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return 0;
    }
    @Override
    public boolean isOrderBelongsToSales(String orderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM `order` WHERE id = ? AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setString(1, orderId);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return false;
    }
    @Override
    public boolean shipOrder(String orderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "UPDATE `order` SET status = 2 WHERE id = ? AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setString(1, orderId);
            return ps.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
        return false;
    }

    @Override
    public List<OrderItemWithProduct> getOrderItemsWithProduct(String orderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<OrderItemWithProduct> orderItems = new ArrayList<>();

        try {
            conn = JDBCUtil.getConnection();
            // 关联查询订单项和商品表
            String sql = "SELECT oi.*, p.name AS product_name " +
                    "FROM order_item oi " +
                    "LEFT JOIN product p ON oi.product_id = p.id " +
                    "WHERE oi.order_id = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, orderId);
            rs = ps.executeQuery();

            while (rs.next()) {
                OrderItemWithProduct item = new OrderItemWithProduct();
                // 设置基础订单项属性
                item.setId(rs.getString("id"));
                item.setOrderId(rs.getString("order_id"));
                item.setProductId(rs.getString("product_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setUnitPrice(rs.getDouble("unit_price"));

                // 设置商品扩展信息
                item.setProductName(rs.getString("product_name"));

                orderItems.add(item);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }

        return orderItems;
    }

    @Override
    public int countAllOrders() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM `order` WHERE id_delete = 0";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return 0;
    }

    @Override
    public int countOrdersByStatus(int status) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM `order` WHERE status = ? AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, status);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return 0;
    }

    @Override
    public double getTodaySales() {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT SUM(total_amount) FROM `order` " +
                    "WHERE DATE(FROM_UNIXTIME(create_time/1000)) = CURDATE() " +
                    "AND status IN (2, 3) AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return 0.0;
    }

    @Override
    public PageInfo<Order> findOrdersByCondition(String keyword, Integer status, int pageNum, int pageSize) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        PageInfo<Order> pageInfo = new PageInfo<>();

        try {
            conn = JDBCUtil.getConnection();

            // 构建基础SQL
            StringBuilder sql = new StringBuilder("SELECT * FROM `order` WHERE id_delete = 0");
            StringBuilder countSql = new StringBuilder("SELECT COUNT(*) FROM `order` WHERE id_delete = 0");

            // 添加条件
            if (keyword != null && !keyword.isEmpty()) {
                sql.append(" AND id LIKE ?");
                countSql.append(" AND id LIKE ?");
            }
            if (status != null) {
                sql.append(" AND status = ?");
                countSql.append(" AND status = ?");
            }

            // 添加排序和分页
            sql.append(" ORDER BY create_time DESC LIMIT ?, ?");

            // 计算分页参数
            int offset = (pageNum - 1) * pageSize;

            // 获取总数
            ps = conn.prepareStatement(countSql.toString());
            int paramIndex = 1;
            if (keyword != null && !keyword.isEmpty()) {
                ps.setString(paramIndex++, "%" + keyword + "%");
            }
            if (status != null) {
                ps.setInt(paramIndex++, status);
            }
            rs = ps.executeQuery();
            if (rs.next()) {
                pageInfo.setTotal(rs.getInt(1));
            }
            JDBCUtil.close(rs, ps,null);

            // 获取分页数据
            ps = conn.prepareStatement(sql.toString());
            paramIndex = 1;
            if (keyword != null && !keyword.isEmpty()) {
                ps.setString(paramIndex++, "%" + keyword + "%");
            }
            if (status != null) {
                ps.setInt(paramIndex++, status);
            }
            ps.setInt(paramIndex++, offset);
            ps.setInt(paramIndex, pageSize);

            rs = ps.executeQuery();
            List<Order> orders = new ArrayList<>();
            while (rs.next()) {
                orders.add(mapRow(rs));
            }

            pageInfo.setPageNum(pageNum);
            pageInfo.setPageSize(pageSize);
            pageInfo.setList(orders);
            pageInfo.setPages((int) Math.ceil((double) pageInfo.getTotal() / pageSize));

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }

        return pageInfo;
    }

    @Override
    public boolean cancelOrder(String orderId) {
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "UPDATE `order` SET status = 4 WHERE id = ? AND id_delete = 0 AND status = 0";
            ps = conn.prepareStatement(sql);
            ps.setString(1, orderId);
            return ps.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
        return false;
    }



    private Order mapRow(ResultSet rs) throws SQLException {
        Order order = new Order();
        order.setId(rs.getString("id"));
        order.setUserId(rs.getString("user_id"));
        order.setStatus(rs.getInt("status"));
        order.setTotalAmount(rs.getDouble("total_amount"));
        order.setCreateTime(rs.getLong("create_time"));
        order.setPayTime(rs.getLong("pay_time"));
        order.setIdDelete(rs.getInt("id_delete"));
        return order;
    }
}