package com.order.management.dao;

import com.order.management.entity.County;
import java.util.List;
import java.util.Optional;

public interface CountyDao {
    Optional<County> findById(Long id);
    List<County> findByStateId(Long stateId);
    List<County> findAll();
    void save(County county);
}