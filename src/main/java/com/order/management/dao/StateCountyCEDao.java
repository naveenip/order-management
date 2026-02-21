package com.order.management.dao;

import com.order.management.entity.StateCountyCE;
import java.util.List;
import java.util.Optional;

public interface StateCountyCEDao {
    void save(StateCountyCE ce);
    void update(StateCountyCE ce);
    void delete(StateCountyCE ce);
    Optional<StateCountyCE> findById(Long id);
    List<StateCountyCE> findByStateAndCounty(Long stateId, Long countyId);
}