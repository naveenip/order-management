package com.order.management.security;

import com.order.management.service.LoginHistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationListener;
import org.springframework.security.core.session.SessionDestroyedEvent;
import org.springframework.stereotype.Component;

import java.util.logging.Logger;

@Component
public class SessionDestroyedListener implements ApplicationListener<SessionDestroyedEvent> {

    private static final Logger logger = Logger.getLogger(SessionDestroyedListener.class.getName());

    @Autowired
    private LoginHistoryService loginHistoryService;

    @Override
    public void onApplicationEvent(SessionDestroyedEvent event) {
        String sessionId = event.getId();
        
        logger.info("Session destroyed: " + sessionId);
        
        try {
            // Record logout for expired/destroyed sessions
            loginHistoryService.recordLogout(sessionId);
        } catch (Exception e) {
            logger.severe("Failed to record session destruction: " + e.getMessage());
        }
    }
}