package com.order.management.service;

import com.order.management.entity.StateCountyDisclaimer;
import java.util.List;

public interface StateCountyDisclaimerService {
    void saveDisclaimer(Long stateId, Long countyId, String disclaimerType, 
                       String content, String username);
    void updateDisclaimer(Long id, String disclaimerType, String content, String username);
    void deleteDisclaimer(Long id);
    StateCountyDisclaimer getDisclaimerById(Long id);
    List<StateCountyDisclaimer> getDisclaimersByStateAndCounty(Long stateId, Long countyId);
    List<String> getDisclaimerTypes();
}