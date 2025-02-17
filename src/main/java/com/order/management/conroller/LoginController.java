package com.order.management.conroller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class LoginController {

	@GetMapping("/login")
    public String login() {
        return "login";
    }
	
	@GetMapping("/logout")
	public String logout(Model model) {
		return "login";
	}
	
	
	@GetMapping("/workStatus")
	public String openWorkStatus(Model model) {
		return "workStatus";
	}
	
	@GetMapping("/error")
	public String openOrderCreation(Model model) {
		return "error";
	}
	
}
