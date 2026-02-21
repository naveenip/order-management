package com.order.management.conroller;

import com.order.management.entity.StateCountyRequirement;
import com.order.management.service.StateCountyRequirementService;
import com.order.management.service.StateCountyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.util.List;

@Controller
@RequestMapping("/state-county/requirements")
public class StateCountyRequirementController {

    @Autowired
    private StateCountyRequirementService requirementService;

    @Autowired
    private StateCountyService stateCountyService;

    // Show requirements page
    @GetMapping
    public String showRequirements(
            @RequestParam(value = "stateId", required = false) Long stateId,
            @RequestParam(value = "countyId", required = false) Long countyId,
            Model model) {
        
        model.addAttribute("states", stateCountyService.getAllStates());
        model.addAttribute("requirementTypes", requirementService.getRequirementTypes());
        
        if (stateId != null && countyId != null) {
            List<StateCountyRequirement> requirements = 
                requirementService.getRequirementsByStateAndCounty(stateId, countyId);
            model.addAttribute("requirements", requirements);
            model.addAttribute("selectedStateId", stateId);
            model.addAttribute("selectedCountyId", countyId);
            model.addAttribute("selectedState", stateCountyService.getStateById(stateId));
            model.addAttribute("selectedCounty", stateCountyService.getCountyById(countyId));
        }
        
        return "state-county-requirements";
    }

    // Save requirement
    @PostMapping("/save")
    public String saveRequirement(
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            @RequestParam(required = false) Long id,
            @RequestParam String requirementType,
            @RequestParam String content,
            Principal principal,
            RedirectAttributes redirectAttributes) {
        
        try {
            String username = principal.getName();
            
            if (id != null && id > 0) {
                // Update
                requirementService.updateRequirement(id, requirementType, content, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Requirement updated successfully!");
            } else {
                // Create or update
                requirementService.saveRequirement(stateId, countyId, requirementType, 
                    content, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Requirement saved successfully!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/requirements?stateId=" + stateId + "&countyId=" + countyId;
    }

    // Delete requirement
    @PostMapping("/delete")
    public String deleteRequirement(
            @RequestParam Long id,
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            RedirectAttributes redirectAttributes) {
        
        try {
            requirementService.deleteRequirement(id);
            redirectAttributes.addFlashAttribute("successMessage", 
                "Requirement deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/requirements?stateId=" + stateId + "&countyId=" + countyId;
    }
}