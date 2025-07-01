package com.order.management.conroller;

import java.util.ArrayList;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalCosts;
import com.order.management.entity.OrderSearchLinks;
import com.order.management.entity.OrderTaskDtls;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders/additionalCosts")
public class AddlCostsController {

	private static final Logger logger = Logger.getLogger(AddlCostsController.class);
	
	@Autowired
	private OrderService orderService;
	
	@GetMapping("/{orderId}")
	public String showAdditionalCosts(@PathVariable("orderId") int orderId, Model model) {
		
		Order order = orderService.getOrderDetails(orderId);
		if(order.getOrderAddlCosts()== null) {
			order.setOrderAddlCosts(new ArrayList<OrderAdditionalCosts>());
		}
		model.addAttribute("order", order);
		model.addAttribute("addlCost", new OrderAdditionalCosts());
		
		return "addlCostsViewUpdate";
	}

	@PostMapping("/update/{orderId}")
	public String updateOrderAddlCostDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("addlCost") OrderAdditionalCosts cost, Model model) {
		
		orderService.updateAddlCostDtls(orderId, cost);
		return "redirect:/orders/additionalCosts/"+orderId;
	}
	
	@PostMapping("/delete/{orderId}")
	public String deleteOrderAddlCostDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("addlCost") OrderAdditionalCosts cost, Model model) {
		
		orderService.deleteAddlCostDtls(orderId, cost);
		logger.info("Additional cost deleted successfully!");
		return "redirect:/orders/additionalCosts/"+orderId;
	}
}
