package com.order.management.security;

import com.order.management.dao.LoginHistoryDao;
import com.order.management.entity.LoginHistory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Component
public class SessionCleanupScheduler {

    @Autowired
    private LoginHistoryDao loginHistoryDao;

    // Run every hour
    @Scheduled(cron = "0 0 * * * ?")
    @Transactional
    public void markStaleSessionsAsTimedOut() {
        // Get all active sessions
        List<LoginHistory> activeSessions = loginHistoryDao.findByStatus("ACTIVE");
        
        LocalDateTime cutoffTime = LocalDateTime.now().minusMinutes(30); // 30 min timeout
        
        int markedCount = 0;
        for (LoginHistory history : activeSessions) {
            // If login was more than 30 minutes ago and still active, mark as timed out
            if (history.getLoginTime().isBefore(cutoffTime)) {
                history.setLogoutTime(LocalDateTime.now());
                history.setStatus("TIMED_OUT");
                loginHistoryDao.update(history);
                markedCount++;
            }
        }
        
        System.out.println("Marked " + markedCount + " stale sessions as TIMED_OUT");
    }
}