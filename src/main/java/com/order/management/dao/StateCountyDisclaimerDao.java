package com.order.management.dao;

import com.order.management.entity.StateCountyDisclaimer;
import java.util.List;
import java.util.Optional;

public interface StateCountyDisclaimerDao {
    void save(StateCountyDisclaimer disclaimer);
    void update(StateCountyDisclaimer disclaimer);
    void delete(StateCountyDisclaimer disclaimer);
    Optional<StateCountyDisclaimer> findById(Long id);
    List<StateCountyDisclaimer> findByStateAndCounty(Long stateId, Long countyId);
    Optional<StateCountyDisclaimer> findByStateCountyAndType(Long stateId, Long countyId, String type);
}