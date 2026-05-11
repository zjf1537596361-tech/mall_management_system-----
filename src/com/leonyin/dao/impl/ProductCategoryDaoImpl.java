package com.leonyin.dao.impl;

import com.leonyin.dao.ProductCategoryDao;
import com.leonyin.entity.ProductCategory;
import com.leonyin.util.JDBCUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductCategoryDaoImpl implements ProductCategoryDao {

    @Override
    public ProductCategory findById(String id) {
        String sql = "SELECT * FROM product_category WHERE id = ? AND id_delete = 0";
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
    public List<ProductCategory> findAll() {
        String sql = "SELECT * FROM product_category WHERE id_delete = 0";
        List<ProductCategory> list = new ArrayList<>();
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

    @Override
    public void insert(ProductCategory category) {
        String sql = "INSERT INTO product_category (id, name, create_time, id_delete) VALUES (?, ?, ?, 0)";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, category.getId());
            ps.setString(2, category.getName());
            ps.setLong(3, category.getCreateTime());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
    }

    @Override
    public void update(ProductCategory category) {
        String sql = "UPDATE product_category SET name=?, create_time=? WHERE id=? AND id_delete = 0";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = JDBCUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, category.getName());
            ps.setLong(2, category.getCreateTime());
            ps.setString(3, category.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            JDBCUtil.close(null, ps, conn);
        }
    }

    @Override
    public void delete(String id) {
        String sql = "UPDATE product_category SET id_delete = 1 WHERE id = ?";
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

    private ProductCategory mapRow(ResultSet rs) throws SQLException {
        ProductCategory category = new ProductCategory();
        category.setId(rs.getString("id"));
        category.setName(rs.getString("name"));
        category.setCreateTime(rs.getLong("create_time"));
        category.setIdDelete(rs.getInt("id_delete"));
        return category;
    }
}