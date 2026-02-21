package com.order.management.service;

import com.order.management.entity.StateCountyRequirement;
import java.util.List;

public interface StateCountyRequirementService {
    void saveRequirement(Long stateId, Long countyId, String requirementType, 
                        String content, String username);
    void updateRequirement(Long id, String requirementType, String content, String username);
    void deleteRequirement(Long id);
    StateCountyRequirement getRequirementById(Long id);
    List<StateCountyRequirement> getRequirementsByStateAndCounty(Long stateId, Long countyId);
    List<String> getRequirementTypes();
}