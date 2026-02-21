package com.order.management.conroller;

import com.order.management.entity.StateCountyCE;
import com.order.management.service.StateCountyCEService;
import com.order.management.service.StateCountyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.time.LocalDate;
import java.util.List;

@Controller
@RequestMapping("/state-county/ce")
public class StateCountyCEController {

    @Autowired
    private StateCountyCEService ceService;

    @Autowired
    private StateCountyService stateCountyService;

    @GetMapping
    public String showCE(
            @RequestParam(value = "stateId", required = false) Long stateId,
            @RequestParam(value = "countyId", required = false) Long countyId,
            Model model) {
        
        model.addAttribute("states", stateCountyService.getAllStates());
        
        if (stateId != null && countyId != null) {
            List<StateCountyCE> ceList = ceService.getCEsByStateAndCounty(stateId, countyId);
            model.addAttribute("ceList", ceList);
            model.addAttribute("selectedStateId", stateId);
            model.addAttribute("selectedCountyId", countyId);
            model.addAttribute("selectedState", stateCountyService.getStateById(stateId));
            model.addAttribute("selectedCounty", stateCountyService.getCountyById(countyId));
        }
        
        return "state-county-ce";
    }

    @PostMapping("/save")
    public String saveCE(
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            @RequestParam(required = false) Long id,
            @RequestParam String ceName,
            @RequestParam(required = false) String emailId,
            @RequestParam(required = false) String address,
            @RequestParam(required = false) String contactNo,
            @RequestParam(required = false) String costCurrentOwner,
            @RequestParam(required = false) String costTwoOwner,
            @RequestParam(required = false) String costFcReport,
            @RequestParam(required = false) String cost20Yrs,
            @RequestParam(required = false) String cost30Yrs,
            @RequestParam(required = false) String cost40YrsFs,
            @RequestParam(required = false) String cost50Yrs,
            @RequestParam(required = false) String cost60Yrs,
            @RequestParam(required = false) String costFull,
            @RequestParam(required = false) String costClosingUpdate,
            @RequestParam(required = false) String costTaxes,
            @RequestParam(required = false) String costJudgmentProbate,
            @RequestParam(required = false) String costDocRetrieval,
            @RequestParam(required = false) String costCopyCost,
            @RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate eoDate,
            @RequestParam(required = false) Integer numberOfOrders,
            @RequestParam(required = false) String priority,
            Principal principal,
            RedirectAttributes redirectAttributes) {
        
        try {
            String username = principal.getName();
            
            if (id != null && id > 0) {
                // Update
                ceService.updateCE(id, ceName, emailId, address, contactNo,
                    costCurrentOwner, costTwoOwner, costFcReport,
                    cost20Yrs, cost30Yrs, cost40YrsFs,
                    cost50Yrs, cost60Yrs, costFull,
                    costClosingUpdate, costTaxes, costJudgmentProbate,
                    costDocRetrieval, costCopyCost,
                    eoDate, numberOfOrders, priority,
                    username);
                redirectAttributes.addFlashAttribute("successMessage", "CE updated successfully!");
            } else {
                // Create
                ceService.createCE(stateId, countyId, ceName, emailId, address, contactNo,
                    costCurrentOwner, costTwoOwner, costFcReport,
                    cost20Yrs, cost30Yrs, cost40YrsFs,
                    cost50Yrs, cost60Yrs, costFull,
                    costClosingUpdate, costTaxes, costJudgmentProbate,
                    costDocRetrieval, costCopyCost,
                    eoDate, numberOfOrders, priority,
                    username);
                redirectAttributes.addFlashAttribute("successMessage", "CE created successfully!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/ce?stateId=" + stateId + "&countyId=" + countyId;
    }

    @PostMapping("/delete")
    public String deleteCE(
            @RequestParam Long id,
            @RequestParam Long stateId,
            @RequestParam Long countyId,
            RedirectAttributes redirectAttributes) {
        
        try {
            ceService.deleteCE(id);
            redirectAttributes.addFlashAttribute("successMessage", "CE deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        return "redirect:/state-county/ce?stateId=" + stateId + "&countyId=" + countyId;
    }
}