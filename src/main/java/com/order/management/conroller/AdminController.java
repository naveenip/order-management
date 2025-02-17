package com.order.management.conroller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller("/admin")
public class AdminController {

	@GetMapping("/home")
	public String welcomeToAdmin() {
		return "admin";
	}

}
