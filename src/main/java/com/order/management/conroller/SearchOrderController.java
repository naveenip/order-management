package com.order.management.conroller;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.google.gson.Gson;
import com.order.management.entity.Order;
import com.order.management.entity.OrderPIPDtls;
import com.order.management.entity.SpecialRequirement;
import com.order.management.model.OrderModal;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders")
public class SearchOrderController {
	
	private static final Logger logger = Logger.getLogger(SearchOrderController.class);
	
	@Autowired
	private OrderService orderService;

	@GetMapping("/search")
	public String showSearchOrder(Model model) {
		OrderModal toBeSearched = new OrderModal();
		
		Map<String, List<String>> stateCountyMap = orderService.loadStatesAndCounty();
        Gson gson = new Gson();
        List<String> states = stateCountyMap.keySet().stream().sorted().collect(Collectors.toList());
        String stateCountyMapJson = gson.toJson(stateCountyMap);
		model.addAttribute("stateCountyMap", stateCountyMapJson);
		model.addAttribute("states", states);
		
		model.addAttribute("order", toBeSearched);
		return "orderSearch";
	}
	
	@PostMapping("/searchOrder")
	public String getMatchingOrdersList(@ModelAttribute("order") OrderModal filtredOrder, Model model) {
		Map<String, List<Order>> matchingOrdersMap = orderService.searchMatchingOrders(filtredOrder);
		model.addAttribute("rushOrders", matchingOrdersMap.get("RUSH"));
		model.addAttribute("closingUpdateOrders", matchingOrdersMap.get("CLUP"));
		model.addAttribute("generalOrders", matchingOrdersMap.get("GEN"));
		return "searchOrderList";
	}
	
	@PostMapping("/searchRushOrder")
	public String searchRushOrder(@ModelAttribute("order") OrderModal filtredOrder, Model model) {
		List<Order> matchingOrders = orderService.searchRushOrder(filtredOrder);
		
		Map<String, List<String>> stateCountyMap = orderService.loadStatesAndCounty();
        Gson gson = new Gson();
        String stateCountyMapJson = gson.toJson(stateCountyMap);
        List<String> states = stateCountyMap.keySet().stream().sorted().collect(Collectors.toList());
		
		model.addAttribute("stateCountyMap", stateCountyMapJson);
		model.addAttribute("states", states);
		model.addAttribute("rushOrders", matchingOrders);
//		model.addAttribute("order", filtredOrder);
		
		return "orderListRush";
	}
}
