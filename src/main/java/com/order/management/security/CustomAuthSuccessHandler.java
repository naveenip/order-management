package com.order.management.security;

import com.order.management.service.LoginHistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.logging.Logger;

@Component
public class CustomAuthSuccessHandler implements AuthenticationSuccessHandler {

    private static final Logger logger = Logger.getLogger(CustomAuthSuccessHandler.class.getName());

    @Autowired
    private LoginHistoryService loginHistoryService;

    @Override
    public void onAuthenticationSuccess(HttpServletRequest request,
                                        HttpServletResponse response,
                                        Authentication authentication)
            throws IOException {

        String username = authentication.getName();
        String ip = request.getRemoteAddr();
        String userAgent = request.getHeader("User-Agent");
        HttpSession session = request.getSession();
        String sessionId = session.getId();

        // Log to console/file
        logger.info("LOGIN SUCCESS | user=" + username +
                " | ip=" + ip +
                " | sessionId=" + sessionId +
                " | time=" + LocalDateTime.now());

        // Save to database
        try {
            loginHistoryService.recordLogin(username, ip, userAgent, sessionId);
        } catch (Exception e) {
            logger.severe("Failed to record login history: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/orders/dashboard");
    }
}