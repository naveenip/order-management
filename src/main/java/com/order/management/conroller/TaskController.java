package com.order.management.conroller;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.order.management.entity.OrderTaskDtls;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders")
public class TaskController {
	private static final Logger logger = Logger.getLogger(TaskController.class);
	
	@Autowired
	private OrderService orderService;

	@PostMapping("/updateOrderTaskDtls/{orderId}")
	public String updateOrderTaskDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderTaskDtls") OrderTaskDtls task, Model model) {
		
		orderService.updateTaskDtls(orderId, task);
		return "redirect:/orders/"+orderId;
	}
	
	@PostMapping("/deleteOrderTaskDtls/{orderId}")
	public String deleteOrderTaskDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderDelTaskDtls") OrderTaskDtls task, Model model) {
		
		orderService.deleteTaskDtls(orderId, task);
		return "redirect:/orders/"+orderId;
	}
}
