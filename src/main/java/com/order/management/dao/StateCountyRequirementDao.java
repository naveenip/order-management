package com.order.management.dao;

import com.order.management.entity.StateCountyRequirement;
import java.util.List;
import java.util.Optional;

public interface StateCountyRequirementDao {
    void save(StateCountyRequirement requirement);
    void update(StateCountyRequirement requirement);
    void delete(StateCountyRequirement requirement);
    Optional<StateCountyRequirement> findById(Long id);
    List<StateCountyRequirement> findByStateAndCounty(Long stateId, Long countyId);
    Optional<StateCountyRequirement> findByStateCountyAndType(Long stateId, Long countyId, String type);
}