package com.order.management.service;

import com.order.management.entity.LoginHistory;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

public interface LoginHistoryService {
    void recordLogin(String username, String ipAddress, String userAgent, String sessionId);
    void recordLogout(String sessionId);
    void recordFailedLogin(String username, String ipAddress, String failureReason);
    
    // Paginated queries
    Map<String, Object> getLoginHistoryPaginated(String username, LocalDateTime startDate, 
                                                 LocalDateTime endDate, int page, int size);
    List<LoginHistory> getRecentLogins(int days);  // Default to last 7 days
    List<LoginHistory> getActiveSessionsByUsername(String username);
    
    // Statistics
    Map<String, Long> getStatistics(LocalDateTime startDate, LocalDateTime endDate);
}