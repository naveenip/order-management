package com.order.management.conroller;

import com.order.management.dto.CommonLinkDto;
import com.order.management.entity.CommonLink;
import com.order.management.service.CommonLinkService;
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
@RequestMapping("/common-links")
public class CommonLinkController {

    @Autowired
    private CommonLinkService commonLinkService;

    // Main page - List all common links
    @GetMapping
    public String listCommonLinks(Model model) {
        List<CommonLink> commonLinks = commonLinkService.getAllCommonLinks();
        
        model.addAttribute("commonLinks", commonLinks);
        model.addAttribute("commonLinkDto", new CommonLinkDto());
        
        return "common-links";
    }

    // Save (Create or Update)
    @PostMapping("/save")
    public String saveCommonLink(@ModelAttribute CommonLinkDto commonLinkDto,
                                Principal principal,
                                RedirectAttributes redirectAttributes) {
        try {
            String username = principal.getName();
            
            if (commonLinkDto.getId() != null && commonLinkDto.getId() > 0) {
                // Update
                commonLinkService.updateCommonLink(commonLinkDto, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Common Link updated successfully!");
            } else {
                // Create
                commonLinkService.createCommonLink(commonLinkDto, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Common Link created successfully!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/common-links";
    }

    // Delete
    @PostMapping("/delete")
    public String deleteCommonLink(@ModelAttribute CommonLinkDto commonLinkDto,
                                  RedirectAttributes redirectAttributes) {
        try {
            commonLinkService.deleteCommonLink(commonLinkDto.getId());
            redirectAttributes.addFlashAttribute("successMessage", 
                "Common Link deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/common-links";
    }

    // Reorder links (AJAX endpoint)
    @PostMapping("/reorder")
    @ResponseBody
    public ResponseEntity<?> reorderLinks(@RequestBody List<Map<String, Object>> orderData) {
        try {
            commonLinkService.reorderLinks(orderData);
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