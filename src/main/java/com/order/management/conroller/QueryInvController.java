package com.order.management.conroller;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.order.management.entity.OrderQueryInvDtls;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders")
public class QueryInvController {


	private static final Logger logger = Logger.getLogger(QueryInvController.class);
	
	@Autowired
	private OrderService orderService;

	@PostMapping("/updateOrderQueryInvDtls/{orderId}")
	public String updateOrderQueryInvDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderQueryInvDtls") OrderQueryInvDtls query, Model model) {
		
		orderService.updateQueryInvDtls(orderId, query);
		return "redirect:/orders/"+orderId;
	}
	
	@PostMapping("/deleteOrderQueryInvDtls/{orderId}")
	public String deleteOrderQueryInvDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderQueryInvDelDtls") OrderQueryInvDtls query, Model model) {
		
		orderService.deleteQueryInvDtls(orderId, query);
		return "redirect:/orders/"+orderId;
	}
}
