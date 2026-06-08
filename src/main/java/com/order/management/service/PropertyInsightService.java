package com.order.management.service;

import com.order.management.entity.PropertyInsight;
import java.util.List;

public interface PropertyInsightService {
    void createPropertyInsight(String firstName, String lastName, String comments, String createdBy);
    void updatePropertyInsight(Long id, String firstName, String lastName, String comments, Boolean isVerified, String modifiedBy);
    void deletePropertyInsight(Long id);
    PropertyInsight getPropertyInsightById(Long id);
    List<PropertyInsight> getAllPropertyInsights();
    List<PropertyInsight> searchPropertyInsights(String searchTerm);
    List<PropertyInsight> getVerifiedPropertyInsights();
    List<PropertyInsight> getUnverifiedPropertyInsights();
    void verifyPropertyInsight(Long id, String modifiedBy);
    void unverifyPropertyInsight(Long id, String modifiedBy);
}