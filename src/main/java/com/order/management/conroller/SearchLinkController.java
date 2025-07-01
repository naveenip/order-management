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
@RequestMapping("/orders/searchLinks")
public class SearchLinkController {

	private static final Logger logger = Logger.getLogger(SearchLinkController.class);
	
	@Autowired
	private OrderService orderService;
	
	@GetMapping("/{orderId}")
	public String showOrderSearchLinks(@PathVariable("orderId") int orderId, Model model) {
		
		Order order = orderService.getOrderDetails(orderId);
		if(order.getOrderSearchLinks() == null) {
			order.setOrderSearchLinks(new ArrayList<OrderSearchLinks>());
		}
		model.addAttribute("order", order);
		model.addAttribute("orderSearchLink", new OrderSearchLinks());
		
		return "searchLinksViewUpdate";
	}

	@PostMapping("/update/{orderId}")
	public String updateOrderSearchLinks(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderSearchLink") OrderSearchLinks searchLink, Model model) {
		
		orderService.updateOrderSearchLink(orderId, searchLink);
		return "redirect:/orders/searchLinks/"+orderId;
	}
	
	@PostMapping("/delete/{orderId}")
	public String deleteSearchLinks(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderSearchLink") OrderSearchLinks searchLink, Model model) {
		
		orderService.deleteOrderSearchLink(orderId, searchLink);
		return "redirect:/orders/searchLinks/"+orderId;
	}
}
