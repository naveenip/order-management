package com.order.management.security;

import com.order.management.service.LoginHistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.authentication.AuthenticationFailureHandler;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.logging.Logger;

@Component
public class CustomAuthFailureHandler implements AuthenticationFailureHandler {

    private static final Logger logger = Logger.getLogger(CustomAuthFailureHandler.class.getName());

    @Autowired
    private LoginHistoryService loginHistoryService;

    @Override
    public void onAuthenticationFailure(HttpServletRequest request,
                                       HttpServletResponse response,
                                       AuthenticationException exception)
            throws IOException {

        String username = request.getParameter("username");
        String ip = request.getRemoteAddr();
        String failureReason = exception.getMessage();

        logger.warning("LOGIN FAILED | user=" + username +
                " | ip=" + ip +
                " | reason=" + failureReason +
                " | time=" + LocalDateTime.now());

        // Save failed login attempt
        try {
            loginHistoryService.recordFailedLogin(username, ip, failureReason);
        } catch (Exception e) {
            logger.severe("Failed to record login failure: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/login?error");
    }
}