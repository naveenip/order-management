package com.order.management.conroller;

import com.order.management.entity.StateCountyDisclaimer;
import com.order.management.service.StateCountyDisclaimerService;
import com.order.management.service.StateCountyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.util.List;

@Controller
@RequestMapping("/state-county/disclaimers")
public class StateCountyDisclaimerController {

    @Autowired
    private StateCountyDisclaimerService disclaimerService;

    @Autowired
    private StateCountyService stateCountyService;

    // Show disclaimers page
    @GetMapping
    public String showDisclaimers(
            @RequestParam(value = "stateId", required = false) Long stateId,
            @RequestParam(value = "countyId", required = false) Long countyId,
            Model model) {
        
        model.addAttribute("states", stateCountyService.getAllStates());
        model.addAttribute("disclaimerTypes", disclaimerService.getDisclaimerTypes());
        
        if (stateId != null && countyId != null) {
            List<StateCountyDisclaimer> disclaimers = 
                disclaimerService.getDisclaimersByStateAndCounty(stateId, countyId);
            model.addAttribute("disclaimers", disclaimers);
            model.addAttribute("selectedStateId", stateId);
            model.addAttribute("selectedCountyId", countyId);
            model.addAttribute("selectedState", stateCountyService.getStateById(stateId));
            model.addAttribute("selectedCounty", stateCountyService.getCountyById(countyId));
        }
        
        return "state-county-disclaimers";
    }

    // Save disclaimer
    @PostMapping("/save")
    public String saveDisclaimer(
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            @RequestParam(required = false) Long id,
            @RequestParam String disclaimerType,
            @RequestParam String content,
            Principal principal,
            RedirectAttributes redirectAttributes) {
        
        try {
            String username = principal.getName();
            
            if (id != null && id > 0) {
                // Update
                disclaimerService.updateDisclaimer(id, disclaimerType, content, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Disclaimer updated successfully!");
            } else {
                // Create or update
                disclaimerService.saveDisclaimer(stateId, countyId, disclaimerType, 
                    content, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Disclaimer saved successfully!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/disclaimers?stateId=" + stateId + "&countyId=" + countyId;
    }

    // Delete disclaimer
    @PostMapping("/delete")
    public String deleteDisclaimer(
            @RequestParam Long id,
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            RedirectAttributes redirectAttributes) {
        
        try {
            disclaimerService.deleteDisclaimer(id);
            redirectAttributes.addFlashAttribute("successMessage", 
                "Disclaimer deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/disclaimers?stateId=" + stateId + "&countyId=" + countyId;
    }
}