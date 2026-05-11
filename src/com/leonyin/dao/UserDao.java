package com.leonyin.dao;

import com.leonyin.entity.User;

import java.util.List;

public interface UserDao {
    User findById(String id);

    User findByEmail(String email);

    List<User> findAll();
    void insert(User user);
    void update(User user);
    void delete(String id);

    List<User> findAllUser();
}
