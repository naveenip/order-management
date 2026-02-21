package com.order.management.dao;

import java.util.List;
import java.util.Optional;
import java.util.Set;

import com.order.management.entity.Role;

public interface RoleDao {
	
    List<Role> getAllRoles();
    Optional<Role> findById(Long id);
    List<Role> findAll();
    Set<Role> findByIds(Set<Long> ids);
}
