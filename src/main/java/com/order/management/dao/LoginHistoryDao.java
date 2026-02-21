package com.order.management.dao;

import com.order.management.entity.LoginHistory;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public interface LoginHistoryDao {
	void save(LoginHistory loginHistory);
    void update(LoginHistory loginHistory);
    Optional<LoginHistory> findById(Long id);
    Optional<LoginHistory> findBySessionId(String sessionId);
    
    // Paginated queries
    List<LoginHistory> findAll(int page, int size);
    List<LoginHistory> findByUsername(String username, int page, int size);
    List<LoginHistory> findByDateRange(LocalDateTime startDate, LocalDateTime endDate, int page, int size);
    List<LoginHistory> findRecentLogins(int days);  // Last N days
    
    // Count methods for pagination
    long countAll();
    long countByUsername(String username);
    long countByDateRange(LocalDateTime startDate, LocalDateTime endDate);
    
    // Statistics
    List<LoginHistory> findActiveSessionsByUsername(String username);
    List<LoginHistory> findByStatus(String status);
}