package com.order.management.service.impl;

import com.order.management.dao.CountyDao;
import com.order.management.dao.StateCountyDisclaimerDao;
import com.order.management.dao.StateDao;
import com.order.management.entity.County;
import com.order.management.entity.State;
import com.order.management.entity.StateCountyDisclaimer;
import com.order.management.service.StateCountyDisclaimerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

@Service
public class StateCountyDisclaimerServiceImpl implements StateCountyDisclaimerService {

    @Autowired
    private StateCountyDisclaimerDao disclaimerDao;

    @Autowired
    private StateDao stateDao;

    @Autowired
    private CountyDao countyDao;

    @Override
    @Transactional
    public void saveDisclaimer(Long stateId, Long countyId, String disclaimerType,
                              String content, String username) {
        State state = stateDao.findById(stateId)
            .orElseThrow(() -> new RuntimeException("State not found"));
        County county = countyDao.findById(countyId)
            .orElseThrow(() -> new RuntimeException("County not found"));

        // Check if disclaimer already exists for this state/county/type
        Optional<StateCountyDisclaimer> existing = 
            disclaimerDao.findByStateCountyAndType(stateId, countyId, disclaimerType);

        if (existing.isPresent()) {
            // Update existing
            StateCountyDisclaimer disclaimer = existing.get();
            disclaimer.setContent(content);
            disclaimer.setModifiedBy(username);
            disclaimer.setModifiedDate(LocalDateTime.now());
            disclaimerDao.update(disclaimer);
        } else {
            // Create new
            StateCountyDisclaimer disclaimer = new StateCountyDisclaimer();
            disclaimer.setState(state);
            disclaimer.setCounty(county);
            disclaimer.setDisclaimerType(disclaimerType);
            disclaimer.setContent(content);
            disclaimer.setCreatedBy(username);
            disclaimer.setCreatedDate(LocalDateTime.now());
            disclaimer.setActive(true);
            disclaimerDao.save(disclaimer);
        }
    }

    @Override
    @Transactional
    public void updateDisclaimer(Long id, String disclaimerType, String content, String username) {
        StateCountyDisclaimer disclaimer = disclaimerDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Disclaimer not found"));

        disclaimer.setDisclaimerType(disclaimerType);
        disclaimer.setContent(content);
        disclaimer.setModifiedBy(username);
        disclaimer.setModifiedDate(LocalDateTime.now());

        disclaimerDao.update(disclaimer);
    }

    @Override
    @Transactional
    public void deleteDisclaimer(Long id) {
        StateCountyDisclaimer disclaimer = disclaimerDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Disclaimer not found"));
        
        // Soft delete
        disclaimer.setActive(false);
        disclaimerDao.update(disclaimer);
    }

    @Override
    @Transactional(readOnly = true)
    public StateCountyDisclaimer getDisclaimerById(Long id) {
        return disclaimerDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Disclaimer not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<StateCountyDisclaimer> getDisclaimersByStateAndCounty(Long stateId, Long countyId) {
        return disclaimerDao.findByStateAndCounty(stateId, countyId);
    }

    @Override
    public List<String> getDisclaimerTypes() {
        return Arrays.asList(
            "Judgment & Lien Disclaimer",
            "Tax Disclaimer",
            "General Disclaimer",
            "Legal Disclaimer"
        );
    }
}