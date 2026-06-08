package com.order.management.service.impl;

import com.order.management.dao.CountyDao;
import com.order.management.dao.StateCountySearchLinkDao;
import com.order.management.dao.StateDao;
import com.order.management.entity.County;
import com.order.management.entity.State;
import com.order.management.entity.StateCountySearchLink;
import com.order.management.service.StateCountySearchLinkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

@Service
public class StateCountySearchLinkServiceImpl implements StateCountySearchLinkService {

    @Autowired
    private StateCountySearchLinkDao searchLinkDao;

    @Autowired
    private StateDao stateDao;

    @Autowired
    private CountyDao countyDao;

    @Override
    @Transactional
    public void createSearchLink(Long stateId, Long countyId, String category, String name,
                                String url, String userId, String password, String notes, String username) {
        State state = stateDao.findById(stateId)
            .orElseThrow(() -> new RuntimeException("State not found"));
        County county = countyDao.findById(countyId)
            .orElseThrow(() -> new RuntimeException("County not found"));

        Integer maxOrder = searchLinkDao.getMaxDisplayOrder(stateId, countyId);

        StateCountySearchLink link = new StateCountySearchLink();
        link.setState(state);
        link.setCounty(county);
        link.setCategory(category);
        link.setName(name);
        link.setUrl(url);
        link.setUserId(userId);
        link.setPassword(password);
        link.setNotes(notes);
        link.setDisplayOrder(maxOrder + 1);
        link.setCreatedBy(username);
        link.setCreatedDate(LocalDateTime.now());
        link.setActive(true);

        searchLinkDao.save(link);
    }

    @Override
    @Transactional
    public void updateSearchLink(Long id, String category, String name, String url,
                                String userId, String password, String notes, String username) {
        StateCountySearchLink link = searchLinkDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Search Link not found"));

        link.setCategory(category);
        link.setName(name);
        link.setUrl(url);
        link.setUserId(userId);
        link.setPassword(password);
        link.setNotes(notes);
        link.setModifiedBy(username);
        link.setModifiedDate(LocalDateTime.now());

        searchLinkDao.update(link);
    }

    @Override
    @Transactional
    public void deleteSearchLink(Long id) {
        StateCountySearchLink link = searchLinkDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Search Link not found"));
        
        // Soft delete
        link.setActive(false);
        searchLinkDao.update(link);
    }

    @Override
    @Transactional(readOnly = true)
    public StateCountySearchLink getSearchLinkById(Long id) {
        return searchLinkDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Search Link not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<StateCountySearchLink> getSearchLinksByStateAndCounty(Long stateId, Long countyId) {
        return searchLinkDao.findByStateAndCounty(stateId, countyId);
    }

    @Override
    @Transactional
    public void reorderLinks(List<Map<String, Object>> orderData) {
        for (Map<String, Object> item : orderData) {
            Long id = Long.valueOf(item.get("id").toString());
            Integer order = Integer.valueOf(item.get("order").toString());
            searchLinkDao.updateDisplayOrder(id, order);
        }
    }

    @Override
    public List<String> getSearchLinkCategories() {
        return Arrays.asList(
            "ACCESSORS/MAPS",
            "TAX",
            "LAND RECORDS",
            "CASE/COURT SEARCH",
            "PROBATE/ESTATE RECORDS",
            "OTHER"
        );
    }
}