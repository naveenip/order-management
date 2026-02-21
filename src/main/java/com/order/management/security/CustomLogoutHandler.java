package com.order.management.security;

import com.order.management.service.LoginHistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.logout.LogoutHandler;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.util.logging.Logger;

@Component
public class CustomLogoutHandler implements LogoutHandler {

    private static final Logger logger = Logger.getLogger(CustomLogoutHandler.class.getName());

    @Autowired
    private LoginHistoryService loginHistoryService;

    @Override
    public void logout(HttpServletRequest request,
                      HttpServletResponse response,
                      Authentication authentication) {

        logger.info("=== LOGOUT HANDLER TRIGGERED (BEFORE INVALIDATION) ===");

        HttpSession session = request.getSession(false);
        
        if (session != null) {
            String sessionId = session.getId();
            String username = authentication != null ? authentication.getName() : "Unknown";

            logger.info("LOGOUT | user=" + username +
                    " | sessionId=" + sessionId +
                    " | time=" + LocalDateTime.now());

            try {
                loginHistoryService.recordLogout(sessionId);
                logger.info("Logout recorded successfully for session: " + sessionId);
            } catch (Exception e) {
                logger.severe("Failed to record logout: " + e.getMessage());
                e.printStackTrace();
            }
        } else {
            logger.warning("No session found during logout");
        }
    }
}