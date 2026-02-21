package com.order.management.service.impl;

import com.order.management.dao.CountyDao;
import com.order.management.dao.StateCountyRequirementDao;
import com.order.management.dao.StateDao;
import com.order.management.entity.County;
import com.order.management.entity.State;
import com.order.management.entity.StateCountyRequirement;
import com.order.management.service.StateCountyRequirementService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

@Service
public class StateCountyRequirementServiceImpl implements StateCountyRequirementService {

    @Autowired
    private StateCountyRequirementDao requirementDao;

    @Autowired
    private StateDao stateDao;

    @Autowired
    private CountyDao countyDao;

    @Override
    @Transactional
    public void saveRequirement(Long stateId, Long countyId, String requirementType,
                               String content, String username) {
        State state = stateDao.findById(stateId)
            .orElseThrow(() -> new RuntimeException("State not found"));
        County county = countyDao.findById(countyId)
            .orElseThrow(() -> new RuntimeException("County not found"));

        // Check if requirement already exists for this state/county/type
        Optional<StateCountyRequirement> existing = 
            requirementDao.findByStateCountyAndType(stateId, countyId, requirementType);

        if (existing.isPresent()) {
            // Update existing
            StateCountyRequirement requirement = existing.get();
            requirement.setContent(content);
            requirement.setModifiedBy(username);
            requirement.setModifiedDate(LocalDateTime.now());
            requirementDao.update(requirement);
        } else {
            // Create new
            StateCountyRequirement requirement = new StateCountyRequirement();
            requirement.setState(state);
            requirement.setCounty(county);
            requirement.setRequirementType(requirementType);
            requirement.setContent(content);
            requirement.setCreatedBy(username);
            requirement.setCreatedDate(LocalDateTime.now());
            requirement.setActive(true);
            requirementDao.save(requirement);
        }
    }

    @Override
    @Transactional
    public void updateRequirement(Long id, String requirementType, String content, String username) {
        StateCountyRequirement requirement = requirementDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Requirement not found"));

        requirement.setRequirementType(requirementType);
        requirement.setContent(content);
        requirement.setModifiedBy(username);
        requirement.setModifiedDate(LocalDateTime.now());

        requirementDao.update(requirement);
    }

    @Override
    @Transactional
    public void deleteRequirement(Long id) {
        StateCountyRequirement requirement = requirementDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Requirement not found"));
        
        // Soft delete
        requirement.setActive(false);
        requirementDao.update(requirement);
    }

    @Override
    @Transactional(readOnly = true)
    public StateCountyRequirement getRequirementById(Long id) {
        return requirementDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Requirement not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<StateCountyRequirement> getRequirementsByStateAndCounty(Long stateId, Long countyId) {
        return requirementDao.findByStateAndCounty(stateId, countyId);
    }

    @Override
    public List<String> getRequirementTypes() {
        return Arrays.asList(
            "DEED WITH 24 MONTH COT",
            "DOT/MORTGAGE & ASSOC. DOCS",
            "JUDGMENTS",
            "ESTATE SEARCH",
            "TAXES",
            "PLAT MAP",
            "C&R ROW",
            "PUD/HOA",
            "BANKRUPTCY",
            "PATRIOT"
        );
    }
}