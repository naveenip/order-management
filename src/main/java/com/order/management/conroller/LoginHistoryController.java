package com.order.management.conroller;

import com.order.management.entity.LoginHistory;
import com.order.management.service.LoginHistoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/admin")
public class LoginHistoryController {

    @Autowired
    private LoginHistoryService loginHistoryService;

    @GetMapping("/login-history")
    public String viewLoginHistory(
            @RequestParam(value = "username", required = false) String username,
            @RequestParam(value = "startDate", required = false) 
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime startDate,
            @RequestParam(value = "endDate", required = false) 
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE_TIME) LocalDateTime endDate,
            @RequestParam(value = "page", defaultValue = "0") int page,
            @RequestParam(value = "size", defaultValue = "50") int size,
            Model model) {

        // Default to last 7 days if no date range specified
        if (startDate == null && endDate == null && (username == null || username.trim().isEmpty())) {
            startDate = LocalDateTime.now().minusDays(7);
            endDate = LocalDateTime.now();
        }

        // Get paginated results
        Map<String, Object> paginatedData = loginHistoryService.getLoginHistoryPaginated(
            username, startDate, endDate, page, size);

        @SuppressWarnings("unchecked")
        List<LoginHistory> loginHistories = (List<LoginHistory>) paginatedData.get("loginHistories");
        
        // Get statistics for the date range
        Map<String, Long> stats = loginHistoryService.getStatistics(startDate, endDate);

        model.addAttribute("loginHistories", loginHistories);
        model.addAttribute("totalLogins", stats.get("totalLogins"));
        model.addAttribute("activeSessions", stats.get("activeSessions"));
        model.addAttribute("failedAttempts", stats.get("failedAttempts"));
        
        // Pagination attributes
        model.addAttribute("currentPage", paginatedData.get("currentPage"));
        model.addAttribute("totalPages", paginatedData.get("totalPages"));
        model.addAttribute("totalRecords", paginatedData.get("totalRecords"));
        model.addAttribute("pageSize", size);
        
        // Filter attributes
        model.addAttribute("username", username);
        model.addAttribute("startDate", startDate);
        model.addAttribute("endDate", endDate);

        return "loginHistory";
    }
}