package com.order.management.conroller;

import com.order.management.entity.StateCountySearchLink;
import com.order.management.service.StateCountySearchLinkService;
import com.order.management.service.StateCountyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/state-county/search-links")
public class StateCountySearchLinkController {

    @Autowired
    private StateCountySearchLinkService searchLinkService;

    @Autowired
    private StateCountyService stateCountyService;

    // Show search links page
    @GetMapping
    public String showSearchLinks(
            @RequestParam(value = "stateId", required = false) Long stateId,
            @RequestParam(value = "countyId", required = false) Long countyId,
            Model model) {
        
        model.addAttribute("states", stateCountyService.getAllStates());
        model.addAttribute("categories", searchLinkService.getSearchLinkCategories());
        
        if (stateId != null && countyId != null) {
            List<StateCountySearchLink> searchLinks = 
                searchLinkService.getSearchLinksByStateAndCounty(stateId, countyId);
            model.addAttribute("searchLinks", searchLinks);
            model.addAttribute("selectedStateId", stateId);
            model.addAttribute("selectedCountyId", countyId);
            model.addAttribute("selectedState", stateCountyService.getStateById(stateId));
            model.addAttribute("selectedCounty", stateCountyService.getCountyById(countyId));
        }
        
        return "state-county-search-links";
    }

    // Create search link
    @PostMapping("/save")
    public String saveSearchLink(
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            @RequestParam(required = false) Long id,
            @RequestParam String category,
            @RequestParam String name,
            @RequestParam String url,
            @RequestParam(required = false) String userId,
            @RequestParam(required = false) String password,
            @RequestParam(required = false) String notes,
            Principal principal,
            RedirectAttributes redirectAttributes) {
        
        try {
            String username = principal.getName();
            
            if (id != null && id > 0) {
                // Update
                searchLinkService.updateSearchLink(id, category, name, url, 
                    userId, password, notes, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Search Link updated successfully!");
            } else {
                // Create
                searchLinkService.createSearchLink(stateId, countyId, category, name, 
                    url, userId, password, notes, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Search Link created successfully!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/search-links?stateId=" + stateId + "&countyId=" + countyId;
    }

    // Delete search link
    @PostMapping("/delete")
    public String deleteSearchLink(
            @RequestParam Long id,
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            RedirectAttributes redirectAttributes) {
        
        try {
            searchLinkService.deleteSearchLink(id);
            redirectAttributes.addFlashAttribute("successMessage", 
                "Search Link deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/search-links?stateId=" + stateId + "&countyId=" + countyId;
    }

    // Reorder links (AJAX)
    @PostMapping("/reorder")
    @ResponseBody
    public ResponseEntity<?> reorderLinks(@RequestBody List<Map<String, Object>> orderData) {
        try {
            searchLinkService.reorderLinks(orderData);
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "Order updated successfully");
            return ResponseEntity.ok().body(response);
        } catch (Exception e) {
        	Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }
}