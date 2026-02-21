//package com.order.management.scheduled;
//
//import org.hibernate.Session;
//import org.hibernate.SessionFactory;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.scheduling.annotation.Scheduled;
//import org.springframework.stereotype.Component;
//import org.springframework.transaction.annotation.Transactional;
//
//import java.time.LocalDateTime;
//import java.util.logging.Logger;
//
//@Component
//public class LoginHistoryArchivalJob {
//
//    private static final Logger logger = Logger.getLogger(LoginHistoryArchivalJob.class.getName());
//
//    @Autowired
//    private SessionFactory sessionFactory;
//
//    // Run every day at 2 AM
//    @Scheduled(cron = "0 0 2 * * ?")
//    @Transactional
//    public void archiveOldRecords() {
//        try {
//            LocalDateTime cutoffDate = LocalDateTime.now().minusMonths(6); // Keep 6 months
//            
//            Session session = sessionFactory.getCurrentSession();
//            
//            // Option 1: Delete old records
//            int deletedCount = session.createQuery(
//                "DELETE FROM LoginHistory WHERE loginTime < :cutoffDate")
//                .setParameter("cutoffDate", cutoffDate)
//                .executeUpdate();
//            
//            logger.info("Archived (deleted) " + deletedCount + " login history records older than " + cutoffDate);
//            
//            // Option 2: Move to archive table (create login_history_archive table)
//            // ... implementation depends on your archival strategy
//            
//        } catch (Exception e) {
//            logger.severe("Failed to archive login history: " + e.getMessage());
//        }
//    }
//}