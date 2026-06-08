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

    @Scheduled(cron = "0 0 * * * ?")
    @Transactional
    public void markStaleSessionsAsTimedOut() {
        List<LoginHistory> activeSessions = loginHistoryDao.findByStatus("ACTIVE");

        // Use 31 minutes to avoid race condition with the 30-min session timeout
        LocalDateTime cutoffTime = LocalDateTime.now().minusMinutes(31);

        int markedCount = 0;
        for (LoginHistory history : activeSessions) {
            if (history.getLoginTime().isBefore(cutoffTime)) {
                history.setLogoutTime(LocalDateTime.now());
                history.setStatus("TIMED_OUT");
                loginHistoryDao.update(history);
                markedCount++;
            }
        }
        System.out.println("[SessionCleanupScheduler] Marked " + markedCount + " stale sessions as TIMED_OUT");
    }
}