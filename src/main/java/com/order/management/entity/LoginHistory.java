package com.order.management.entity;

import javax.persistence.*;
import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Entity
@Table(name = "login_history", 
    indexes = {
        @Index(name = "idx_username", columnList = "username"),
        @Index(name = "idx_login_time", columnList = "login_time"),
        @Index(name = "idx_status", columnList = "status"),
        @Index(name = "idx_session_id", columnList = "session_id"),
        @Index(name = "idx_username_login_time", columnList = "username,login_time"),
        @Index(name = "idx_status_login_time", columnList = "status,login_time")
    }
)
public class LoginHistory {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false)
    private String username;
    
    @Column(name = "login_time", nullable = false)
    private LocalDateTime loginTime;
    
    @Column(name = "logout_time")
    private LocalDateTime logoutTime;
    
    @Column(name = "ip_address", length = 45)
    private String ipAddress;
    
    @Column(name = "user_agent", columnDefinition = "TEXT")
    private String userAgent;
    
    @Column(name = "session_id")
    private String sessionId;
    
    @Column(nullable = false, length = 20)
    private String status;
    
    @Column(name = "failure_reason", length = 500)
    private String failureReason;

    private static final DateTimeFormatter FORMATTER = 
        DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    // Constructors
    public LoginHistory() {
    }

    public LoginHistory(String username, LocalDateTime loginTime, String ipAddress, 
                       String userAgent, String sessionId, String status) {
        this.username = username;
        this.loginTime = loginTime;
        this.ipAddress = ipAddress;
        this.userAgent = userAgent;
        this.sessionId = sessionId;
        this.status = status;
    }

    // Helper methods for formatting
    public String getFormattedLoginTime() {
        return loginTime != null ? loginTime.format(FORMATTER) : "";
    }
    
    public String getFormattedLogoutTime() {
        return logoutTime != null ? logoutTime.format(FORMATTER) : "";
    }
    
    public String getSessionDuration() {
        if (loginTime != null && logoutTime != null) {
            Duration duration = Duration.between(loginTime, logoutTime);
            long hours = duration.toHours();
            long minutes = duration.toMinutes() % 60;
            
            if (hours > 0) {
                return hours + "h " + minutes + "m";
            } else {
                return minutes + "m";
            }
        }
        return "-";
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public LocalDateTime getLoginTime() {
        return loginTime;
    }

    public void setLoginTime(LocalDateTime loginTime) {
        this.loginTime = loginTime;
    }

    public LocalDateTime getLogoutTime() {
        return logoutTime;
    }

    public void setLogoutTime(LocalDateTime logoutTime) {
        this.logoutTime = logoutTime;
    }

    public String getIpAddress() {
        return ipAddress;
    }

    public void setIpAddress(String ipAddress) {
        this.ipAddress = ipAddress;
    }

    public String getUserAgent() {
        return userAgent;
    }

    public void setUserAgent(String userAgent) {
        this.userAgent = userAgent;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getFailureReason() {
        return failureReason;
    }

    public void setFailureReason(String failureReason) {
        this.failureReason = failureReason;
    }
}