package com.order.management.conroller;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.order.management.entity.OrderPIPDtls;
import com.order.management.entity.SpecialRequirement;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders")
public class PipController {
	
	private static final Logger logger = Logger.getLogger(PipController.class);
	
	@Autowired
	private OrderService orderService;

	@PostMapping("/updateOrderPIPDtls/{orderId}")
	public String updateOrderSplRequirement(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderPipDtls") OrderPIPDtls pip, Model model) {
		
		orderService.updatePipDtls(orderId, pip);
		return "redirect:/orders/"+orderId;
	}
	
	@PostMapping("/deleteOrderPIPDtls/{orderId}")
	public String deleteOrderPIPDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderDelPipDtls") OrderPIPDtls pip, Model model) {
		
		orderService.deletePipDtls(orderId, pip);
		return "redirect:/orders/"+orderId;
	}
}
