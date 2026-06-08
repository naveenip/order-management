package com.order.management.dao;

import com.order.management.entity.PropertyInsight;
import java.util.List;
import java.util.Optional;

public interface PropertyInsightDao {
    void save(PropertyInsight propertyInsight);
    void update(PropertyInsight propertyInsight);
    void delete(Long id);
    Optional<PropertyInsight> findById(Long id);
    List<PropertyInsight> findAll();
    List<PropertyInsight> findByFirstName(String firstName);
    List<PropertyInsight> findByLastName(String lastName);
    List<PropertyInsight> findByVerified(Boolean isVerified);
    List<PropertyInsight> search(String searchTerm);
}