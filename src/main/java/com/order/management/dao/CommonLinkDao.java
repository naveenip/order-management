package com.order.management.dao;

import com.order.management.entity.CommonLink;
import java.util.List;
import java.util.Optional;

public interface CommonLinkDao {
    void save(CommonLink commonLink);
    void update(CommonLink commonLink);
    void delete(CommonLink commonLink);
    Optional<CommonLink> findById(Long id);
    List<CommonLink> findAllActive();
    Integer getMaxDisplayOrder();
    void updateDisplayOrder(Long id, Integer displayOrder);
}