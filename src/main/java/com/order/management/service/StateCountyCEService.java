package com.order.management.service;

import com.order.management.entity.StateCountyCE;
import java.time.LocalDate;
import java.util.List;

public interface StateCountyCEService {
    void createCE(Long stateId, Long countyId, String ceName, String emailId, 
                 String address, String contactNo,
                 String costCurrentOwner, String costTwoOwner, String costFcReport,
                 String cost20Yrs, String cost30Yrs, String cost40YrsFs,
                 String cost50Yrs, String cost60Yrs, String costFull,
                 String costClosingUpdate, String costTaxes, String costJudgmentProbate,
                 String costDocRetrieval, String costCopyCost,
                 LocalDate eoDate, Integer numberOfOrders, String priority,
                 String username);
                 
    void updateCE(Long id, String ceName, String emailId, String address, String contactNo,
                 String costCurrentOwner, String costTwoOwner, String costFcReport,
                 String cost20Yrs, String cost30Yrs, String cost40YrsFs,
                 String cost50Yrs, String cost60Yrs, String costFull,
                 String costClosingUpdate, String costTaxes, String costJudgmentProbate,
                 String costDocRetrieval, String costCopyCost,
                 LocalDate eoDate, Integer numberOfOrders, String priority,
                 String username);
                 
    void deleteCE(Long id);
    StateCountyCE getCEById(Long id);
    List<StateCountyCE> getCEsByStateAndCounty(Long stateId, Long countyId);
}