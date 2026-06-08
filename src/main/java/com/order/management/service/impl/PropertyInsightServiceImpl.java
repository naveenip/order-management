package com.order.management.service.impl;

import com.order.management.dao.PropertyInsightDao;
import com.order.management.entity.PropertyInsight;
import com.order.management.service.PropertyInsightService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
public class PropertyInsightServiceImpl implements PropertyInsightService {

    @Autowired
    private PropertyInsightDao propertyInsightDao;

    @Override
    @Transactional
    public void createPropertyInsight(String firstName, String lastName, String comments, String createdBy) {
        PropertyInsight propertyInsight = new PropertyInsight();
        propertyInsight.setFirstName(firstName);
        propertyInsight.setLastName(lastName);
        propertyInsight.setComments(comments);
        propertyInsight.setCreatedBy(createdBy);
        propertyInsight.setVerified(false);
        propertyInsight.setCreatedTs(new Date());

        propertyInsightDao.save(propertyInsight);
    }

    @Override
    @Transactional
    public void updatePropertyInsight(Long id, String firstName, String lastName, 
                                     String comments, Boolean isVerified, String modifiedBy) {
        PropertyInsight propertyInsight = propertyInsightDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Property Insight not found"));

        propertyInsight.setFirstName(firstName);
        propertyInsight.setLastName(lastName);
        propertyInsight.setComments(comments);
        propertyInsight.setVerified(isVerified);
        propertyInsight.setModifiedBy(modifiedBy);
        propertyInsight.setModifiedTs(new Date());

        propertyInsightDao.update(propertyInsight);
    }

    @Override
    @Transactional
    public void deletePropertyInsight(Long id) {
        propertyInsightDao.delete(id);
    }

    @Override
    @Transactional(readOnly = true)
    public PropertyInsight getPropertyInsightById(Long id) {
        return propertyInsightDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Property Insight not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<PropertyInsight> getAllPropertyInsights() {
        return propertyInsightDao.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public List<PropertyInsight> searchPropertyInsights(String searchTerm) {
        return propertyInsightDao.search(searchTerm);
    }

    @Override
    @Transactional(readOnly = true)
    public List<PropertyInsight> getVerifiedPropertyInsights() {
        return propertyInsightDao.findByVerified(true);
    }

    @Override
    @Transactional(readOnly = true)
    public List<PropertyInsight> getUnverifiedPropertyInsights() {
        return propertyInsightDao.findByVerified(false);
    }

    @Override
    @Transactional
    public void verifyPropertyInsight(Long id, String modifiedBy) {
        PropertyInsight propertyInsight = propertyInsightDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Property Insight not found"));

        propertyInsight.setVerified(true);
        propertyInsight.setModifiedBy(modifiedBy);
        propertyInsight.setModifiedTs(new Date());

        propertyInsightDao.update(propertyInsight);
    }

    @Override
    @Transactional
    public void unverifyPropertyInsight(Long id, String modifiedBy) {
        PropertyInsight propertyInsight = propertyInsightDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Property Insight not found"));

        propertyInsight.setVerified(false);
        propertyInsight.setModifiedBy(modifiedBy);
        propertyInsight.setModifiedTs(new Date());

        propertyInsightDao.update(propertyInsight);
    }
}