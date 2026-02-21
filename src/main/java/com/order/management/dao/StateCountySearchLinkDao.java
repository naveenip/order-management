package com.order.management.dao;

import com.order.management.entity.StateCountySearchLink;
import java.util.List;
import java.util.Optional;

public interface StateCountySearchLinkDao {
    void save(StateCountySearchLink link);
    void update(StateCountySearchLink link);
    void delete(StateCountySearchLink link);
    Optional<StateCountySearchLink> findById(Long id);
    List<StateCountySearchLink> findByStateAndCounty(Long stateId, Long countyId);
    Integer getMaxDisplayOrder(Long stateId, Long countyId);
    void updateDisplayOrder(Long id, Integer displayOrder);
}