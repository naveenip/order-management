package com.order.management.dao;

import com.order.management.entity.State;
import java.util.List;
import java.util.Optional;

public interface StateDao {
    Optional<State> findById(Long id);
    Optional<State> findByCode(String code);
    List<State> findAll();
    void save(State state);
}