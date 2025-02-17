package com.order.management.conroller;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.order.management.service.OrderService;

@Controller
public class HomeController {
	
	private static final Logger logger = Logger.getLogger(HomeController.class);
	
	@Autowired
	private OrderService orderService;

	@GetMapping("/workStatus/{user}")
	public String showWorkStatus(@PathVariable("user") String user, Model model) {
		
		model.addAttribute("userActions", orderService.getUserWorkStatus(user));
		return "workStatus";
	}
	
	@GetMapping("/myLogs")
	public String showMyLogs() {
		return "myLogs";
	}
	
	@GetMapping("/logMain")
	public String showLogMain() {
		return "logMain";
	}
	
	@GetMapping("/notificationHistory")
	public String showNotificationHistory() {
		return "notificationHistory";
	}
	
	@GetMapping("/calendar")
	public String showCalendar() {
		return "calendar";
	}
	
	@GetMapping("/hrDesk")
	public String showHrDesk() {
		return "hrDesk";
	}
	
	@GetMapping("/myProfile")
	public String showMyProfile() {
		return "myProfile";
	}
	
	@GetMapping("/addlInfo")
	public String showAdditionalInfo() {
		return "addlInfo";
	}
	
	@GetMapping("/contactDetails")
	public String showContactDetails() {
		return "contactDetails";
	}
	
	@GetMapping("/counties")
	public String showListOfCountiesClosed() {
		return "counties";
	}
}
