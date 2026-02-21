package com.order.management.service;

import com.order.management.entity.StateCountySearchLink;
import java.util.List;
import java.util.Map;

public interface StateCountySearchLinkService {
    void createSearchLink(Long stateId, Long countyId, String category, String name, 
                         String url, String userId, String password, String notes, String username);
    void updateSearchLink(Long id, String category, String name, String url, 
                         String userId, String password, String notes, String username);
    void deleteSearchLink(Long id);
    StateCountySearchLink getSearchLinkById(Long id);
    List<StateCountySearchLink> getSearchLinksByStateAndCounty(Long stateId, Long countyId);
    void reorderLinks(List<Map<String, Object>> orderData);
    List<String> getSearchLinkCategories();
}