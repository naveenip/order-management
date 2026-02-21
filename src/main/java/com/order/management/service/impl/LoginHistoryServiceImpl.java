package com.order.management.service.impl;

import com.order.management.dao.LoginHistoryDao;
import com.order.management.entity.LoginHistory;
import com.order.management.service.LoginHistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
public class LoginHistoryServiceImpl implements LoginHistoryService {

    @Autowired
    private LoginHistoryDao loginHistoryDao;

    @Override
    @Transactional
    public void recordLogin(String username, String ipAddress, String userAgent, String sessionId) {
        LoginHistory loginHistory = new LoginHistory(
            username, 
            LocalDateTime.now(), 
            ipAddress, 
            userAgent, 
            sessionId, 
            "ACTIVE"
        );
        loginHistoryDao.save(loginHistory);
    }

    @Override
    @Transactional
    public void recordLogout(String sessionId) {
        Optional<LoginHistory> optionalLoginHistory = loginHistoryDao.findBySessionId(sessionId);
        if (optionalLoginHistory.isPresent()) {
            LoginHistory loginHistory = optionalLoginHistory.get();
            loginHistory.setLogoutTime(LocalDateTime.now());
            loginHistory.setStatus("LOGGED_OUT");
            loginHistoryDao.update(loginHistory);
        }
    }

    @Override
    @Transactional
    public void recordFailedLogin(String username, String ipAddress, String failureReason) {
        LoginHistory loginHistory = new LoginHistory();
        loginHistory.setUsername(username);
        loginHistory.setLoginTime(LocalDateTime.now());
        loginHistory.setIpAddress(ipAddress);
        loginHistory.setStatus("FAILED");
        loginHistory.setFailureReason(failureReason);
        loginHistoryDao.save(loginHistory);
    }

    @Override
    @Transactional(readOnly = true)
    public Map<String, Object> getLoginHistoryPaginated(String username, LocalDateTime startDate, 
                                                       LocalDateTime endDate, int page, int size) {
        List<LoginHistory> loginHistories;
        long totalRecords;

        if (username != null && !username.trim().isEmpty()) {
            loginHistories = loginHistoryDao.findByUsername(username, page, size);
            totalRecords = loginHistoryDao.countByUsername(username);
        } else if (startDate != null && endDate != null) {
            loginHistories = loginHistoryDao.findByDateRange(startDate, endDate, page, size);
            totalRecords = loginHistoryDao.countByDateRange(startDate, endDate);
        } else {
            // Default: last 7 days
            startDate = LocalDateTime.now().minusDays(7);
            endDate = LocalDateTime.now();
            loginHistories = loginHistoryDao.findByDateRange(startDate, endDate, page, size);
            totalRecords = loginHistoryDao.countByDateRange(startDate, endDate);
        }

        Map<String, Object> result = new HashMap<>();
        result.put("loginHistories", loginHistories);
        result.put("totalRecords", totalRecords);
        result.put("totalPages", (int) Math.ceil((double) totalRecords / size));
        result.put("currentPage", page);
        result.put("pageSize", size);
        
        return result;
    }

    @Override
    @Transactional(readOnly = true)
    public List<LoginHistory> getRecentLogins(int days) {
        return loginHistoryDao.findRecentLogins(days);
    }

    @Override
    @Transactional(readOnly = true)
    public List<LoginHistory> getActiveSessionsByUsername(String username) {
        return loginHistoryDao.findActiveSessionsByUsername(username);
    }

    @Override
    @Transactional(readOnly = true)
    public Map<String, Long> getStatistics(LocalDateTime startDate, LocalDateTime endDate) {
        List<LoginHistory> records;
        
        if (startDate == null || endDate == null) {
            // Default to last 7 days
            startDate = LocalDateTime.now().minusDays(7);
            endDate = LocalDateTime.now();
        }
        
        records = loginHistoryDao.findByDateRange(startDate, endDate, 0, Integer.MAX_VALUE);
        
        long totalLogins = records.stream()
            .filter(h -> "ACTIVE".equals(h.getStatus()) || "LOGGED_OUT".equals(h.getStatus()))
            .count();
        
        long activeSessions = records.stream()
            .filter(h -> "ACTIVE".equals(h.getStatus()))
            .count();
        
        long failedAttempts = records.stream()
            .filter(h -> "FAILED".equals(h.getStatus()))
            .count();

        Map<String, Long> stats = new HashMap<>();
        stats.put("totalLogins", totalLogins);
        stats.put("activeSessions", activeSessions);
        stats.put("failedAttempts", failedAttempts);
        
        return stats;
    }
}