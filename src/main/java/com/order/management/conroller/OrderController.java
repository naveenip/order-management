package com.order.management.conroller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.google.gson.Gson;
import com.order.management.dto.CommentWrapper;
import com.order.management.dto.CountyDto;
import com.order.management.dto.OrderModal;
import com.order.management.entity.InvoiceComments;
import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalCosts;
import com.order.management.entity.OrderCEDtls;
import com.order.management.entity.OrderComments;
import com.order.management.entity.OrderGeneralChk;
import com.order.management.entity.OrderJLChk;
import com.order.management.entity.OrderPIPDtls;
import com.order.management.entity.OrderQueryInvDtls;
import com.order.management.entity.OrderRequirements;
import com.order.management.entity.OrderTaskDtls;
import com.order.management.entity.OrderTaxChk;
import com.order.management.entity.OrderUserActions;
import com.order.management.entity.SpecialRequirement;
import com.order.management.entity.State;
import com.order.management.entity.StateCountyCE;
import com.order.management.entity.StateCountyRequirement;
import com.order.management.entity.StateCountySearchLink;
import com.order.management.service.OrderService;
import com.order.management.service.StateCountyCEService;
import com.order.management.service.StateCountyRequirementService;
import com.order.management.service.StateCountySearchLinkService;
import com.order.management.service.StateCountyService;

@Controller
@RequestMapping("/orders")
public class OrderController {
	
	private static final Logger logger = Logger.getLogger(OrderController.class);
	
	@Autowired
	private OrderService orderService;
	
	@Autowired
	HashMap<String, String> actionDescMap;
	
	@Autowired
	private StateCountyService stateCountyService;
	
	@Autowired
    private StateCountySearchLinkService searchLinkService;
	
	@Autowired
    private StateCountyRequirementService requirementService;
	
	@Autowired
	private StateCountyCEService ceService;

	
	@GetMapping("/dashboard")
	public String home(HttpSession session) {
		LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM/dd/yyyy HH:mm:ss");
        String formattedDateTime = now.format(formatter);
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        String roles = authentication.getAuthorities().stream()
                .map(GrantedAuthority::getAuthority)
                .collect(Collectors.joining(", "));
        logger.info("Logged in user::  "+ authentication.getName() + "  roles:: "+roles);
		
        session.setAttribute("loggedInTime", formattedDateTime);
        session.setAttribute("username", authentication.getName());	
        session.setAttribute("roles", roles);	
        
		return "dashboard";
	}
	
	@GetMapping("/orderManagement")
	public String openOrderManagementPage(Model model) {
		return "orderManagement";
	}
	
	@GetMapping("/create")
	public String createOrder(Model model) {
		Order newOrder = new Order();
		//Map<String, List<String>> stateCountyMap = orderService.loadStatesAndCounty();
       // Gson gson = new Gson();
       // String stateCountyMapJson = gson.toJson(stateCountyMap);
		List<State> states = stateCountyService.getAllStates();
        
        LocalDate currentDate = LocalDate.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMM");
        String orderRefNoPrefix = currentDate.format(formatter);
        logger.info("orderRefNoPrefix: "+orderRefNoPrefix);
		
       // List<String> states = stateCountyMap.keySet().stream().sorted().collect(Collectors.toList());
		//model.addAttribute("stateCountyMap", stateCountyMapJson);
		model.addAttribute("states", states);
		model.addAttribute("order", newOrder);
		model.addAttribute("orderRefNoPrefix",orderRefNoPrefix);
		return "orderForm";
	}
	
	@PostMapping("/saveOrder")
	public String saveOrder(@ModelAttribute("order") Order newOrder) {
		
		orderService.saveOrder(newOrder);
		return "redirect:/orders/list";
	}
	
	@GetMapping("/list")
	public String getAllorders(Model model) {
		
		Map<String, List<Order>> ordersMap = orderService.getOrders();
		
		model.addAttribute("rushOrders", ordersMap.get("RUSH"));
		model.addAttribute("closingUpdateOrders", ordersMap.get("CLUP"));
		model.addAttribute("generalOrders", ordersMap.get("GEN"));
		
	    return "ordersList";
	}
	
	@GetMapping("/{orderId}")
	public String showOrderFormToUpdate(@PathVariable("orderId") int orderId, Model model) {
        
		Order order = orderService.getOrderDetails(orderId);
		//Map<String, List<String>> stateCountyMap = orderService.loadStatesAndCounty();
		
		if(null == order.getOrderGeneralChecks()) {
			OrderGeneralChk genChk = new OrderGeneralChk();
			order.setOrderGeneralChecks(genChk);
		}
		
		if(null == order.getOrderJLChecks()) {
			OrderJLChk jlChk = new OrderJLChk();
			order.setOrderJLChecks(jlChk);
		}
		
		if(null == order.getOrderTaxChecks()) {
			OrderTaxChk taxChk = new OrderTaxChk();
			order.setOrderTaxChecks(taxChk);
		}
		
		if(null == order.getOrderRequirements()) {
			OrderRequirements req = new OrderRequirements();
			order.setOrderRequirements(req);
		}
		
		List<State> states = stateCountyService.getAllStates();
		List<CountyDto> counties = stateCountyService.getCountiesDtoByStateId(order.getState());
		model.addAttribute("states", states);
		model.addAttribute("counties",counties);
		model.addAttribute("county",order.getCounty());
		model.addAttribute("order", order);
		model.addAttribute("orderId", orderId);
		model.addAttribute("userAction", new OrderUserActions());
		model.addAttribute("ceDtls", new OrderCEDtls());
		model.addAttribute("orderSplReq", new SpecialRequirement());
		model.addAttribute("orderSplDelReq", new SpecialRequirement());
		model.addAttribute("orderPipDtls", new OrderPIPDtls());
		model.addAttribute("orderDelPipDtls", new OrderPIPDtls());
		model.addAttribute("orderTaskDtls", new OrderTaskDtls());
		model.addAttribute("orderDelTaskDtls", new OrderTaskDtls());
		model.addAttribute("orderQueryInvDelDtls", new OrderQueryInvDtls());
		model.addAttribute("orderQueryInvDtls", new OrderQueryInvDtls());
		model.addAttribute("addlCost", new OrderAdditionalCosts());
//		model.addAttribute("orderAddlCostDtls", new OrderAdditionalCosts());
		model.addAttribute("orderComments", new OrderComments());
		model.addAttribute("orderInvoiceComments", new InvoiceComments());
		
		String userActionType="";
//		Map<String, ArrayList<String>> userActionTypeMap = new HashMap<String, ArrayList<String>>();
		List<Map<String, String>> actionsMapList = new ArrayList<Map<String,String>>();
		SimpleDateFormat formatter = new SimpleDateFormat("MM/dd/yyyy HH:mm:ss");
		
		//Sorting to get the latest action first 
	    List<OrderUserActions> userActions = order.getOrderUserActions();
	    if(!userActions.isEmpty()) {
	    	userActions.sort(Comparator.comparing(OrderUserActions::getCreatedTs).reversed());
			OrderUserActions action = userActions.get(0);
			userActionType = !"COMPLETED".equals(action.getStatus()) ? action.getType() : "";
	    }
	    
		for(OrderUserActions a:  userActions) {
			Map<String, String> map = new HashMap<String, String>();
			map.put("type", a.getType());
			map.put("status", a.getStatus());
			map.put("createdBy", a.getCreatedBy());
			map.put("createdTs", formatter.format(a.getCreatedTs()));
			actionsMapList.add(map);
			
		}
		model.addAttribute("userActions", new Gson().toJson(actionsMapList));
		logger.info("User Action Type:"+ userActionType);
		model.addAttribute("actionType", userActionType);
		model.addAttribute("userActionType", actionDescMap.get(userActionType));
		
		Long stateId = order.getState();
		Long countyId = order.getCounty();
		List<StateCountySearchLink> searchLinks = searchLinkService.getSearchLinksByStateAndCounty(stateId, countyId);
        model.addAttribute("searchLinks", searchLinks);
		
		List<StateCountyRequirement> requirements = requirementService.getRequirementsByStateAndCounty(stateId, countyId);
	    Map<String, String> requirementMap = new HashMap<>();
	    for (StateCountyRequirement r : requirements) {
	        requirementMap.put(r.getRequirementType(), r.getContent());
	    }
	    model.addAttribute("requirementMap", requirementMap);
	    
	    List<StateCountyCE> ceList = ceService.getCEsByStateAndCounty(stateId, countyId);
	    model.addAttribute("ceList", ceList);
	    
	    // Merge and sort all comments chronologically
        List<CommentWrapper> allComments = orderService.mergeAndSortComments(order);
        model.addAttribute("allComments", allComments);
		
		return "viewOrderAndUpdate";
	}
	
	@PostMapping("/updateOrder")
	public String updateOrderDtls(@ModelAttribute("order") Order orderToUpdate) {
		
		orderService.updateOrder(orderToUpdate);
		return "redirect:/orders/"+orderToUpdate.getId();
	}
	
	@PostMapping("/{orderId}/updateOrderComments")
	public String updateOrderComments(@PathVariable("orderId") int orderId, 
			@ModelAttribute("orderComments") OrderComments orderComments) {
		
		orderService.updateOrderComments(orderId, orderComments);
		return "redirect:/orders/"+orderId;
	}
	
	@PostMapping("/{orderId}/deleteOrderComments")
	public String deleteOrderComments(@PathVariable("orderId") int orderId, 
			@ModelAttribute("orderComments") OrderComments orderComments) {
		
		orderService.deleteOrderComments(orderId, orderComments);
		return "redirect:/orders/"+orderId;
	}
	
	@PostMapping("/{orderId}/saveCEDtls")
	public String updateOrderCEDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("ceDtls") OrderCEDtls ceDtls) {
		
		orderService.updateCEDtls(orderId, ceDtls);
		return "redirect:/orders/"+orderId;
	}
	
	@PostMapping("/{orderId}/deleteCEDtls")
	public String deleteOrderCEDtls(@PathVariable("orderId") int orderId,
			@ModelAttribute("ceDtls") OrderCEDtls ceDtls) {
		
		orderService.deleteCEDtls(orderId, ceDtls);
		return "redirect:/orders/"+orderId;
	}
	
	
	@GetMapping("/assigned")
	public String listAssignedOrders() {
		return "orderListAssigned";
	}
	
	@GetMapping("/rush")
	public String listRushOrders(Model model) {
		Map<String, List<String>> stateCountyMap = orderService.loadStatesAndCounty();
        Gson gson = new Gson();
        String stateCountyMapJson = gson.toJson(stateCountyMap);
        List<String> states = stateCountyMap.keySet().stream().sorted().collect(Collectors.toList());
        
		model.addAttribute("stateCountyMap", stateCountyMapJson);
		model.addAttribute("states", states);
		
		Map<String, List<Order>> ordersMap = orderService.getOrders();
		List<Order> rushOrders = ordersMap.get("RUSH");
		model.addAttribute("rushOrders", rushOrders);
		model.addAttribute("order", new OrderModal());
		return "orderListRush";
	}
	
	@PostMapping("/{orderId}/action")
	public String saveUserAction(@PathVariable("orderId") int orderId, @ModelAttribute("userAction") OrderUserActions userAction) {
		
		orderService.saveUserAction(orderId, userAction);
		return "redirect:/orders/"+  orderId;
	}
	
	@GetMapping("/userWorkStatus")
	public String getUserOrders(@PathVariable("user") String user, Model model) {
		
		model.addAttribute("userActions", orderService.getUserWorkStatus(user));
		return "workStatus";
	}
	
	@GetMapping("/{orderId}/invoice/download")
	public void downloadFile(@PathVariable("orderId") int orderId, HttpServletResponse response) throws IOException {
		LocalDateTime now = LocalDateTime.now();
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MMddyyyyHHmmss");
		String formattedDate = now.format(formatter);
		String file = "/opt/reports/invoice_"+formattedDate+".docx";
	    Path filePath = Paths.get(file);
	    
	    orderService.downloadOrderInvoice(orderId, file);
	    
	    if (Files.exists(filePath)) {
	    	response.setContentType("application/octet-stream");
	    	response.setHeader("Content-Disposition", "attachment; filename=\"" + filePath.getFileName() + "\"");

	    	Files.copy(filePath, response.getOutputStream());
	    	response.getOutputStream().flush();
	    } else {
	        response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found");
	    }
	}
	
		
	@PostMapping("/addOrderSplRequirement/{orderId}")
	public String addOrderSplRequirement(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderSplReq") SpecialRequirement req, Model model) {
		
		orderService.updateSplRequirements(orderId, req);
		return "redirect:/orders/create";
	}
	
	@PostMapping("/updateOrderSplRequirement/{orderId}")
	public String updateOrderSplRequirement(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderSplReq") SpecialRequirement req, Model model) {
		
		orderService.updateSplRequirements(orderId, req);
		return "redirect:/orders/"+orderId;
	}
	
	@PostMapping("/deleteSplRequirement/{orderId}")
	public String deleteSplRequirement(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderSplDelReq") SpecialRequirement req, Model model) {
		
		orderService.deleteSplRequirement(orderId, req);
		return "redirect:/orders/"+orderId;
	}
	
//	@GetMapping("/statusTab")
//	public String showStatusTab(Model model,
//			@RequestParam(name = "status", defaultValue = "OPEN") String selectedStatus,
//            @RequestParam(required = false) String state,
//            @RequestParam(required = false) String county) {
//		List<Map<String, Object>> tabs = orderService.getStatusWiseOrders(selectedStatus, state, county);
//
//		String activeTabId = "open";
//		for(Map<String,Object> tab : tabs) {
//			if(tab.get("status").equals(selectedStatus)) {
//				activeTabId = (String) tab.get("id");
//			}
//		}
//	    model.addAttribute("tabs", tabs);
//        model.addAttribute("activeTab", activeTabId);
//        model.addAttribute("state", state);
//        model.addAttribute("county", county);
//        
//	    return "statusTabsMain";
//	}
	
	@GetMapping("/statusTab")
	public String showStatusTab(Model model, @ModelAttribute("order") OrderModal orderModal) {
		
		String selectedStatus = orderModal.getStatus()!=null? orderModal.getStatus(): "Open";
		Long state = orderModal.getState();
		Long county = orderModal.getCounty();
	    Date rcvdDt = orderModal.getReceivedDt();
	    Date createdTs = orderModal.getCreatedTs();
	    
	    List<State> states = stateCountyService.getAllStates();
	    List<CountyDto> counties = stateCountyService.getCountiesDtoByStateId(orderModal.getState());
		model.addAttribute("states", states);
		model.addAttribute("counties",counties);
		
		List<Map<String, Object>> tabs = orderService.getStatusWiseOrders(selectedStatus,
				state, county);

		String activeTabId = "Open";
		for(Map<String,Object> tab : tabs) {
			if(tab.get("status").equals(selectedStatus)) {
				activeTabId = (String) tab.get("id");
			}
		}
		
	    model.addAttribute("tabs", tabs);
        model.addAttribute("activeTab", activeTabId);
        model.addAttribute("order", orderModal);
	    return "statusTabsMain";
	}
	
	@GetMapping("/{orderId}/ce/{ceId}/download")
	public void downloadAbstractInfo(@PathVariable("orderId") int orderId, @PathVariable("ceId") int ceId,
			HttpServletResponse response) throws IOException {
		
		String fileName = orderService.downloadOrderCe(orderId, ceId);
		Path filePath = Paths.get(fileName);

		if (Files.exists(filePath)) {
			response.setContentType("application/octet-stream");
			response.setHeader("Content-Disposition", "attachment; filename=\"" + filePath.getFileName() + "\"");

			Files.copy(filePath, response.getOutputStream());
			response.getOutputStream().flush();
		} else {
			response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found");
		}

	}
	

}

