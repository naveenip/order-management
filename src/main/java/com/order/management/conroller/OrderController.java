package com.order.management.conroller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.datetime.DateFormatter;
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

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.order.management.entity.JudgmentCase;
import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalInfo;
import com.order.management.entity.OrderCEDtls;
import com.order.management.entity.OrderCRs;
import com.order.management.entity.OrderChainOfTitle;
import com.order.management.entity.OrderDeedInfo;
import com.order.management.entity.OrderGeneralChk;
import com.order.management.entity.OrderInvoice;
import com.order.management.entity.OrderJLChk;
import com.order.management.entity.OrderJudgLiens;
import com.order.management.entity.OrderMortgageInfo;
import com.order.management.entity.OrderPropertyInfo;
import com.order.management.entity.OrderRequirements;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.OrderTaxChk;
import com.order.management.entity.OrderUserActions;
import com.order.management.model.JudgmentCaseModel;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders")
public class OrderController {
	
	private static final Logger logger = Logger.getLogger(OrderController.class);
	
	@Autowired
	private OrderService orderService;
	
	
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
		Map<String, List<String>> stateCountyMap = orderService.loadStatesAndCounty();
        Gson gson = new Gson();
        String stateCountyMapJson = gson.toJson(stateCountyMap);
		
		model.addAttribute("stateCountyMap", stateCountyMapJson);
		model.addAttribute("states", stateCountyMap.keySet());
		model.addAttribute("order", newOrder);
		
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
		Map<String, List<String>> stateCountyMap = orderService.loadStatesAndCounty();
		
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
//			req.setCreatedBy(authentication.getName());
//			req.setCreatedTs(timeNow);
			order.setOrderRequirements(req);
		}
		
		
		model.addAttribute("states", stateCountyMap.keySet());
		model.addAttribute("order", order);
		model.addAttribute("orderId", orderId);
		model.addAttribute("userAction", new OrderUserActions());
		model.addAttribute("ceDtls", new OrderCEDtls());
		
		return "viewOrderAndUpdate";
	}
	
	@PostMapping("/updateOrder")
	public String updateOrderDtls(@ModelAttribute("order") Order orderToUpdate) {
		
		orderService.updateOrder(orderToUpdate);
		return "redirect:/orders/list";
	}
	
	@PostMapping("/{orderId}/saveCEDtls")
	public String updateOrderDtls(@PathVariable("orderId") int orderId, @ModelAttribute("ceDtls") OrderCEDtls ceDtls) {
		
		orderService.updateCEDtls(orderId, ceDtls);
		return "redirect:/orders/list";
	}
	
	@GetMapping("/invoice/{orderId}")
	public String showOrderInvoice(@PathVariable("orderId") int orderId, Model model) {
		
		Order order = orderService.getOrderDetails(orderId);
		if(order.getOrderInvoice() == null) {
			order.setOrderInvoice(new OrderInvoice());
		}
		model.addAttribute("order", order);
		
		return "addInvoice";
	}
	
	@PostMapping("/invoice/saveOrderInvoice")
	public String saveOrderInvoice(@ModelAttribute("order") Order order) {
		
		orderService.updateOrderInvoice(order.getId(), order.getOrderInvoice());
		return "redirect:/orders/" + order.getId();
	}
	
	
	@GetMapping("/search")
	public String showSearchOrder(Model model) {
		Order toBeSearched = new Order();
		model.addAttribute("order", toBeSearched);
		return "orderSearch";
	}
	
	@PostMapping("/searchOrder")
	public String getMatchingOrdersList(@ModelAttribute("order") Order filtredOrder, Model model) {
		Map<String, List<Order>> matchingOrdersMap = orderService.searchMatchingOrders(filtredOrder);
		model.addAttribute("rushOrders", matchingOrdersMap.get("RUSH"));
		model.addAttribute("closingUpdateOrders", matchingOrdersMap.get("CLUP"));
		model.addAttribute("generalOrders", matchingOrdersMap.get("GEN"));
		return "ordersList";
	}
	
	@GetMapping("/assigned")
	public String listAssignedOrders() {
		return "orderListAssigned";
	}
	
	@GetMapping("/rush")
	public String listRushOrders(Model model) {
		Map<String, List<Order>> ordersMap = orderService.getOrders();
		List<Order> rushOrders = ordersMap.get("RUSH");
		
		model.addAttribute("rushOrders", rushOrders);
		return "orderListRush";
	}
	
	@GetMapping("/abstract/{orderId}")
	public String showAbstarctPage(@PathVariable("orderId") int orderId, Model model) {
		Order order = orderService.getOrderDetails(orderId);
		boolean isAstractDownload = orderService.verifyAbstractDownloadCriteria(order);

		model.addAttribute("order", order);
		model.addAttribute("orderRunSheet", new OrderRunSheet());
		model.addAttribute("propInfo", order.getOrderPropertyInfo()==null ? new OrderPropertyInfo() : order.getOrderPropertyInfo());
		model.addAttribute("deedInfo", new OrderDeedInfo());
		model.addAttribute("mortgageInfo", new OrderMortgageInfo());
		model.addAttribute("title", new OrderChainOfTitle());
		model.addAttribute("judg", new OrderJudgLiens());
		model.addAttribute("crs", new OrderCRs());
		model.addAttribute("addlInfo", order.getOrderAddlInfo()==null ? new OrderAdditionalInfo() : order.getOrderAddlInfo());
		model.addAttribute("taxAssesment", new OrderTaxAssesment());
		model.addAttribute("isAbstractDownload", isAstractDownload);

		String judgCasesJson = "";
		try {
			List<OrderJudgLiens> judgLiens = order.getOrderJudgLiens();
			if(judgLiens.size()>0) {
				SimpleDateFormat df = new SimpleDateFormat("MM/dd/yyyy");
				List<JudgmentCaseModel> caseList = new ArrayList<JudgmentCaseModel>();
				for(OrderJudgLiens j: judgLiens) {
					List<JudgmentCase> cases = j.getJudgCases();
					for(JudgmentCase c: cases) {
						JudgmentCaseModel jc = new JudgmentCaseModel();
						jc.setId(c.getId());
						jc.setJudgLienId(j.getId());
						jc.setAmount(c.getAmount());
						jc.setCaseNo(c.getCaseNo());
						jc.setCaseType(c.getCaseType());
						jc.setComments(c.getComments());
						jc.setDependent(c.getDependent());
						jc.setId(c.getId());
						jc.setPgBkInstNo(c.getPgBkInstNo());
						jc.setPlaintiff(c.getPlaintiff());
						jc.setRecordedDt(df.format(c.getRecordedDt()));
						jc.setCaseType(c.getCaseType());
						
						caseList.add(jc);
					}
					
					Gson gson = new Gson();
					
					judgCasesJson = gson.toJson(caseList);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		

		model.addAttribute("judgCasesJson", judgCasesJson);

		return "abstract";
	}
	
	@PostMapping("/abstract/{orderId}/updateOrderRunSheet")
	public String updateOrderRunSheet(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderRunSheet") OrderRunSheet orderRunSheet, Model model) {
		
		orderService.updateRunSheet(orderId, orderRunSheet);
		return "redirect:/orders/abstract/" + orderId;
	}
	
	@PostMapping("/abstract/{orderId}/verifyOrderRunSheet")
	public String verifyOrderRunSheet(@PathVariable("orderId") int orderId, @ModelAttribute("orderRunSheet") OrderRunSheet orderRunSheet) {
		
		orderService.verifyRunSheet(orderId, orderRunSheet.isVerified());
		return "redirect:/orders/abstract/" + orderId;
	}
	
	@PostMapping("/abstract/{orderId}/deleteOrderRunSheet")
	public String deleteOrderRunSheet(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderRunSheet") OrderRunSheet orderRunSheet, Model model) {
		
		orderService.deleteRunSheet(orderId, orderRunSheet);
		return "redirect:/orders/abstract/" + orderId;
	}
	
	@PostMapping("/abstract/updateOrderWorkSheet")
	public String updateOrderWorkSheet(@ModelAttribute("order") Order orderToUpdate, Model model) {
		
		orderService.updateWorkSheet(orderToUpdate);
		return "redirect:/orders/abstract/" + orderToUpdate.getId() +"?tab=work-sheet-tab";
	}
	
	@PostMapping("/abstract/updateOrderPropertyInfo")
	public String updateOrderPropertyInfo(@ModelAttribute("order") Order orderToUpdate, Model model) {
		
		orderService.updatePropertyInfo(orderToUpdate);
		return "redirect:/orders/abstract/" + orderToUpdate.getId() +"?tab=property-info-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyPropertyInfo")
	public String verifyPropertyInfo(@PathVariable("orderId") int orderId, @ModelAttribute("propInfo") OrderPropertyInfo propInfo) {
		
		orderService.verifyPropertyInfo(orderId, propInfo.isVerified());
		return "redirect:/orders/abstract/"+ orderId +"?tab=property-info-tab";
	}
	
	@PostMapping("/abstract/{orderId}/updateOrderDeedInfo")
	public String updateOrderDeedInfo(@PathVariable("orderId") int orderId,
			@ModelAttribute("deedInfo") OrderDeedInfo deedInfo, Model model) {
		
		orderService.updateOrderDeedInfo(orderId, deedInfo);
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyDeed")
	public String verifyDeed(@PathVariable("orderId") int orderId, @ModelAttribute("deedInfo") OrderDeedInfo deedInfo) {
		
		orderService.verifyOrderDeedInfo(orderId, deedInfo.isVerified());
		return "redirect:/orders/abstract/"+ orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/abstract/{orderId}/updateOrderMortgageInfo")
	public String updateOrderMortgageInfo(@PathVariable("orderId") int orderId,
			@ModelAttribute("mortgage") OrderMortgageInfo mortgageInfo, Model model) {
		
		orderService.updateOrderMortgageInfo(orderId, mortgageInfo);
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyMortgage")
	public String verifverifyMortgageyDeed(@PathVariable("orderId") int orderId, @ModelAttribute("mortgage") OrderMortgageInfo mortgageInfo) {
		
		orderService.verifyOrderMortgageInfo(orderId, mortgageInfo.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/abstract/{orderId}/updateOrderChainOfTitle")
	public String updateOrderChainOfTitle(@PathVariable("orderId") int orderId,
			@ModelAttribute("title") OrderChainOfTitle title, Model model) {
		
		orderService.updateOrderChainOfTitle(orderId, title);
		return "redirect:/orders/abstract/" + orderId +"?tab=chain-of-title-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyChainOfTitle")
	public String verifyChainOfTitle(@PathVariable("orderId") int orderId, @ModelAttribute("title") OrderChainOfTitle title) {
		
		orderService.verifyOrderChainOfTitle(orderId, title.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=chain-of-title-tab";
	}
	
	@PostMapping("/abstract/{orderId}/updateOrderJudgment")
	public String updateOrderJudgment(@PathVariable("orderId") int orderId, @ModelAttribute("judg") OrderJudgLiens judg, Model model) {
		
		orderService.updateOrderJudgments(orderId, judg);
		return "redirect:/orders/abstract/" + orderId +"?tab=judge-lines-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyJudgment")
	public String verifyJudgment(@PathVariable("orderId") int orderId, @ModelAttribute("judg") OrderJudgLiens judg) {
		
		orderService.verifyOrderJudgments(orderId, judg.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=judge-lines-tab";
	}
	
	@PostMapping("/abstract/{orderId}/updateOrderCRs")
	public String updateOrderCRs(@PathVariable("orderId") int orderId,
			@ModelAttribute("crs") OrderCRs crs, Model model) {
		
		orderService.updateOrderCRs(orderId, crs);
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyCrs")
	public String verifyCrs(@PathVariable("orderId") int orderId, @ModelAttribute("crs") OrderCRs crs) {
		
		orderService.verifyOrderCRs(orderId, crs.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	}
	
	@PostMapping("/abstract/{orderId}/updateOrderAddlData")
	public String updateOrderAddlData(@PathVariable("orderId") int orderId,
			@ModelAttribute("order") Order order, Model model) {
		
		orderService.updateOrderAdditionalInfo(orderId, order.getOrderAddlInfo());
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyAddlData")
	public String verifyAddlData(@PathVariable("orderId") int orderId, @ModelAttribute("adlInfo") OrderAdditionalInfo addlInfo) {
		
		orderService.verifyOrderAdditionalInfo(orderId, addlInfo.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	} 
	
	@PostMapping("/abstract/{orderId}/updateOrderTaxAssessment")
	public String updateOrderTaxAssessment(@PathVariable("orderId") int orderId, @ModelAttribute("taxAssesment") OrderTaxAssesment taxAssesment, Model model) {
		
		orderService.updateOrderTax(orderId, taxAssesment);
		return "redirect:/orders/abstract/" + orderId +"?tab=taxes-tab";
	}
	
	@PostMapping("/abstract/{orderId}/verifyTaxAssessment")
	public String verifyTaxAssessment(@PathVariable("orderId") int orderId, @ModelAttribute("taxAssesment") OrderTaxAssesment taxAssesment) {
		
		orderService.verifyOrderTax(orderId, taxAssesment.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=taxes-tab";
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
		String file = "/reports/invoice_"+formattedDate+".docx";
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
	
	@GetMapping("/abstract/{orderId}/download")
	public void downloadAbstractInfo(@PathVariable("orderId") int orderId, HttpServletResponse response) throws IOException {
		LocalDateTime now = LocalDateTime.now();
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MMddyyyyHHmmss");
		String formattedDate = now.format(formatter);
		String fileName="/reports/abstract_report_"+ formattedDate+".docx";
		Path filePath = Paths.get(fileName);
		orderService.downloadOrderAbstractReport(orderId, filePath.toString());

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

