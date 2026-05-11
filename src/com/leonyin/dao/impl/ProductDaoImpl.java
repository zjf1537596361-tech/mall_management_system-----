package com.leonyin.dao.impl;

import com.leonyin.dao.ProductDao;
import com.leonyin.entity.DTO.PageInfo;
import com.leonyin.entity.Product;
import com.leonyin.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * 商品数据访问实现类
 * 负责执行商品相关的数据库操作，包括查询、添加、更新、删除等
 */
public class ProductDaoImpl implements ProductDao {

    /**
     * 根据商品ID查询商品信息
     * @param id 商品唯一标识符
     * @return Product 商品对象，若未找到返回null
     */
    @Override
    public Product findById(String id) {
        String sql = "SELECT * FROM product WHERE id = ? AND id_delete = 0";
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

    /**
     * 查询所有未删除的商品
     * @return List<Product> 商品列表
     */
    @Override
    public List<Product> findAll() {
        String sql = "SELECT * FROM product WHERE id_delete = 0";
        List<Product> list = new ArrayList<>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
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

    /**
     * 插入新的商品记录
     * @param product 商品对象
     * @return int 受影响的行数，插入成功返回1
     */
    @Override
    public int insert(Product product) {
        String sql = "INSERT INTO product (id, name, category_id, price, stock, status, description, image_url, create_time, update_time, id_delete) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0)";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, product.getId());
            ps.setString(2, product.getName());
            ps.setString(3, product.getCategoryId());
            ps.setDouble(4, product.getPrice());
            ps.setInt(5, product.getStock());
            ps.setInt(6, product.getStatus());
            ps.setString(7, product.getDescription());
            ps.setString(8, product.getImageUrl());
            ps.setLong(9, product.getCreateTime());
            ps.setLong(10, product.getUpdateTime());
            return ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
        return 0;
    }

    /**
     * 更新商品信息
     * @param product 商品对象
     * @return int 受影响的行数，更新成功返回1
     */
    @Override
    public int update(Product product) {
        String sql = "UPDATE product SET name=?, category_id=?, price=?, stock=?, status=?, description=?, image_url=?, update_time=? WHERE id=? AND id_delete = 0";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, product.getName());
            ps.setString(2, product.getCategoryId());
            ps.setDouble(3, product.getPrice());
            ps.setInt(4, product.getStock());
            ps.setInt(5, product.getStatus());
            ps.setString(6, product.getDescription());
            ps.setString(7, product.getImageUrl());
            ps.setLong(8, product.getUpdateTime());
            ps.setString(9, product.getId());
            return ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
        return 0;
    }

    /**
     * 软删除商品（将id_delete标记为1）
     * @param id 商品唯一标识符
     * @return int 受影响的行数，删除成功返回1
     */
    @Override
    public int delete(String id) {
        String sql = "UPDATE product SET id_delete = 1 WHERE id = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, id);
            return ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
        return 0;
    }

    /**
     * 根据上下架状态统计商品数量
     * @param status 商品状态（0下架，1上架）
     * @return int 商品数量
     */
    @Override
    public int countProductsBySalesAndStatus(int status) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM product WHERE status = ? AND id_delete = 0";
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

    /**
     * 获取最新上架的商品列表（按创建时间倒序）
     * @param limit 返回的商品数量限制
     * @return List<Product> 商品列表
     */
    @Override
    public List<Product> getProductsBySales(int limit) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        List<Product> products = new ArrayList<>();
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT * FROM product WHERE id_delete = 0 ORDER BY create_time DESC LIMIT ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, limit);
            rs = ps.executeQuery();
            while (rs.next()) {
                products.add(mapRow(rs));
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return products;
    }

    /**
     * 验证商品是否属于指定销售人员（暂时未完全实现）
     * @param productId 商品ID
     * @param salesId 销售人员ID
     * @return boolean 是否属于
     */
    @Override
    public boolean isProductBelongsToSales(String productId, String salesId) {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "SELECT COUNT(*) FROM product WHERE id = ? AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setString(1, salesId);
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

    /**
     * 修改商品上下架状态
     * @param productId 商品ID
     * @param status 新状态（0下架，1上架）
     * @return boolean 是否修改成功
     */
    @Override
    public boolean changeProductStatus(String productId, int status) {
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            String sql = "UPDATE product SET status = ? WHERE id = ? AND id_delete = 0";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, status);
            ps.setString(2, productId);
            return ps.executeUpdate() > 0;
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
        return false;
    }

    /**
     * 分页查询商品列表，支持关键字、分类、状态筛选
     * @param pageNum 当前页码（从1开始）
     * @param pageSize 每页显示数量
     * @param keyword 搜索关键字（匹配商品名称或描述）
     * @param categoryId 商品分类ID
     * @param status 商品状态（上下架）
     * @return PageInfo<Product> 包含分页信息的商品列表
     */
    @Override
    public PageInfo<Product> getProducts(int pageNum, int pageSize, String keyword, String categoryId, Integer status) {
        Connection conn = null;
        PreparedStatement ps = null;
        PreparedStatement countPs = null;
        ResultSet rs = null;
        ResultSet countRs = null;

        try {
            conn = JDBCUtil.getConnection();

            // 1. 先查询总记录数
            StringBuilder countSql = new StringBuilder("SELECT COUNT(*) FROM product WHERE id_delete = 0");
            StringBuilder whereClause = new StringBuilder();
            List<Object> params = new ArrayList<>();

            // 构建WHERE条件
            if (keyword != null && !keyword.trim().isEmpty()) {
                whereClause.append(" AND (name LIKE ? OR description LIKE ?)");
                params.add("%" + keyword + "%");
                params.add("%" + keyword + "%");
            }
            if (categoryId != null) {
                whereClause.append(" AND category_id = ?");
                params.add(categoryId);
            }
            if (status != null) {
                whereClause.append(" AND status = ?");
                params.add(status);
            }

            countSql.append(whereClause);
            countPs = conn.prepareStatement(countSql.toString());

            // 设置参数
            for (int i = 0; i < params.size(); i++) {
                countPs.setObject(i + 1, params.get(i));
            }

            countRs = countPs.executeQuery();
            long total = 0;
            if (countRs.next()) {
                total = countRs.getLong(1);
            }

            // 2. 查询当前页数据
            StringBuilder dataSql = new StringBuilder("SELECT * FROM product WHERE id_delete = 0");
            dataSql.append(whereClause);
            dataSql.append(" ORDER BY create_time DESC LIMIT ?, ?");
            params.add((pageNum - 1) * pageSize);
            params.add(pageSize);

            ps = conn.prepareStatement(dataSql.toString());

            // 设置参数
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            rs = ps.executeQuery();
            List<Product> productList = new ArrayList<>();
            while (rs.next()) {
                productList.add(mapRow(rs));
            }

            // 3. 构建PageInfo对象
            return new PageInfo<>(pageNum, pageSize, total, productList);

        } catch (Exception e) {
            e.printStackTrace();
            throw new RuntimeException("查询商品列表失败", e);
        } finally {
            JDBCUtil.close(countRs, countPs, null);
            JDBCUtil.close(rs, ps, conn);
        }
    }

    /**
     * 将ResultSet结果集映射为Product对象
     * @param rs ResultSet结果集
     * @return Product 商品对象
     * @throws SQLException 如果映射过程出错
     */
    private Product mapRow(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setId(rs.getString("id"));
        product.setName(rs.getString("name"));
        product.setCategoryId(rs.getString("category_id"));
        product.setPrice(rs.getDouble("price"));
        product.setStock(rs.getInt("stock"));
        product.setStatus(rs.getInt("status"));
        product.setDescription(rs.getString("description"));
        product.setImageUrl(rs.getString("image_url"));
        product.setCreateTime(rs.getLong("create_time"));
        product.setUpdateTime(rs.getLong("update_time"));
        product.setIdDelete(rs.getInt("id_delete"));
        return product;
    }

    @Override
    public String getMaxProductIdByPrefix(String prefix) {
        String sql = "SELECT id FROM product WHERE id LIKE ? AND id_delete = 0 ORDER BY id DESC LIMIT 1";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, prefix + "%");
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("id");
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(rs, ps, conn);
        }
        return null;
    }
}
