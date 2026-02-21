package com.order.management.dao;

import java.util.List;
import java.util.Optional;

import com.order.management.entity.User;

public interface UserDao {
	void save(User user);
    void delete(User user);
    Optional<User> findById(Long id);
    Optional<User> findByUsername(String username);
    Optional<User> findByEmail(String email);
    List<User> findAll();
    List<User> searchUsers(String keyword);
    List<User> findByRole(Long roleId);
    List<User> findByStatus(boolean enabled);
}
