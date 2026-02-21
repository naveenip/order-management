package com.order.management.service.impl;

import com.order.management.dao.CountyDao;
import com.order.management.dao.StateCountyCEDao;
import com.order.management.dao.StateDao;
import com.order.management.entity.County;
import com.order.management.entity.State;
import com.order.management.entity.StateCountyCE;
import com.order.management.service.StateCountyCEService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class StateCountyCEServiceImpl implements StateCountyCEService {

    @Autowired
    private StateCountyCEDao ceDao;

    @Autowired
    private StateDao stateDao;

    @Autowired
    private CountyDao countyDao;

    @Override
    @Transactional
    public void createCE(Long stateId, Long countyId, String ceName, String emailId,
                        String address, String contactNo,
                        String costCurrentOwner, String costTwoOwner, String costFcReport,
                        String cost20Yrs, String cost30Yrs, String cost40YrsFs,
                        String cost50Yrs, String cost60Yrs, String costFull,
                        String costClosingUpdate, String costTaxes, String costJudgmentProbate,
                        String costDocRetrieval, String costCopyCost,
                        LocalDate eoDate, Integer numberOfOrders, String priority,
                        String username) {
        State state = stateDao.findById(stateId)
            .orElseThrow(() -> new RuntimeException("State not found"));
        County county = countyDao.findById(countyId)
            .orElseThrow(() -> new RuntimeException("County not found"));

        StateCountyCE ce = new StateCountyCE();
        ce.setState(state);
        ce.setCounty(county);
        ce.setCeName(ceName);
        ce.setEmailId(emailId);
        ce.setAddress(address);
        ce.setContactNo(contactNo);
        
        // Set all cost fields
        ce.setCostCurrentOwner(costCurrentOwner);
        ce.setCostTwoOwner(costTwoOwner);
        ce.setCostFcReport(costFcReport);
        ce.setCost20Yrs(cost20Yrs);
        ce.setCost30Yrs(cost30Yrs);
        ce.setCost40YrsFs(cost40YrsFs);
        ce.setCost50Yrs(cost50Yrs);
        ce.setCost60Yrs(cost60Yrs);
        ce.setCostFull(costFull);
        ce.setCostClosingUpdate(costClosingUpdate);
        ce.setCostTaxes(costTaxes);
        ce.setCostJudgmentProbate(costJudgmentProbate);
        ce.setCostDocRetrieval(costDocRetrieval);
        ce.setCostCopyCost(costCopyCost);
        
        ce.setEoDate(eoDate);
        ce.setNumberOfOrders(numberOfOrders);
        ce.setPriority(priority);
        
        ce.setCreatedBy(username);
        ce.setCreatedDate(LocalDateTime.now());
        ce.setActive(true);

        ceDao.save(ce);
    }

    @Override
    @Transactional
    public void updateCE(Long id, String ceName, String emailId, String address, String contactNo,
                        String costCurrentOwner, String costTwoOwner, String costFcReport,
                        String cost20Yrs, String cost30Yrs, String cost40YrsFs,
                        String cost50Yrs, String cost60Yrs, String costFull,
                        String costClosingUpdate, String costTaxes, String costJudgmentProbate,
                        String costDocRetrieval, String costCopyCost,
                        LocalDate eoDate, Integer numberOfOrders, String priority,
                        String username) {
        StateCountyCE ce = ceDao.findById(id)
            .orElseThrow(() -> new RuntimeException("CE not found"));

        ce.setCeName(ceName);
        ce.setEmailId(emailId);
        ce.setAddress(address);
        ce.setContactNo(contactNo);
        
        // Update all cost fields
        ce.setCostCurrentOwner(costCurrentOwner);
        ce.setCostTwoOwner(costTwoOwner);
        ce.setCostFcReport(costFcReport);
        ce.setCost20Yrs(cost20Yrs);
        ce.setCost30Yrs(cost30Yrs);
        ce.setCost40YrsFs(cost40YrsFs);
        ce.setCost50Yrs(cost50Yrs);
        ce.setCost60Yrs(cost60Yrs);
        ce.setCostFull(costFull);
        ce.setCostClosingUpdate(costClosingUpdate);
        ce.setCostTaxes(costTaxes);
        ce.setCostJudgmentProbate(costJudgmentProbate);
        ce.setCostDocRetrieval(costDocRetrieval);
        ce.setCostCopyCost(costCopyCost);
        
        ce.setEoDate(eoDate);
        ce.setNumberOfOrders(numberOfOrders);
        ce.setPriority(priority);
        
        ce.setModifiedBy(username);
        ce.setModifiedDate(LocalDateTime.now());

        ceDao.update(ce);
    }

    @Override
    @Transactional
    public void deleteCE(Long id) {
        StateCountyCE ce = ceDao.findById(id)
            .orElseThrow(() -> new RuntimeException("CE not found"));
        
        // Soft delete
        ce.setActive(false);
        ceDao.update(ce);
    }

    @Override
    @Transactional(readOnly = true)
    public StateCountyCE getCEById(Long id) {
        return ceDao.findById(id)
            .orElseThrow(() -> new RuntimeException("CE not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<StateCountyCE> getCEsByStateAndCounty(Long stateId, Long countyId) {
        return ceDao.findByStateAndCounty(stateId, countyId);
    }
}