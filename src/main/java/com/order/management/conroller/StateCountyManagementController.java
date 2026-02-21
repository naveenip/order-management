package com.order.management.conroller;

import com.order.management.dto.CountyDto;
import com.order.management.entity.County;
import com.order.management.entity.State;
import com.order.management.service.StateCountyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/state-county")
public class StateCountyManagementController {

    @Autowired
    private StateCountyService stateCountyService;

 // Landing page
    @GetMapping
    public String landingPage(Model model) {
        List<State> states = stateCountyService.getAllStates();
        model.addAttribute("states", states);
        return "state-county-management";
    }

    // AJAX endpoint - returns DTO instead of entity to avoid LazyInitializationException
    @GetMapping("/counties/{stateId}")
    @ResponseBody
    public ResponseEntity<List<CountyDto>> getCountiesByState(@PathVariable Long stateId) {
        try {
            List<CountyDto> counties = stateCountyService.getCountiesDtoByStateId(stateId);
            return ResponseEntity.ok(counties);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
}