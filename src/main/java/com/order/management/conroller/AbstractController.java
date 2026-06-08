package com.order.management.conroller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.order.management.dao.OrderDao;
import com.order.management.entity.Comment;
import com.order.management.entity.JudgmentCase;
import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalInfo;
import com.order.management.entity.OrderCRs;
import com.order.management.entity.OrderChainOfTitle;
import com.order.management.entity.OrderDeedInfo;
import com.order.management.entity.OrderJudgLiens;
import com.order.management.entity.OrderLegalInfo;
import com.order.management.entity.OrderMortgageInfo;
import com.order.management.entity.OrderPropertyInfo;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.PropertyInsight;
import com.order.management.entity.StateCountyRequirement;
import com.order.management.service.CommentService;
import com.order.management.service.OrderService;
import com.order.management.service.StateCountyRequirementService;
import com.order.management.utils.OrderManagementUtils;

@Controller
@RequestMapping("/orders/abstract")
public class AbstractController {
	
	private static final Logger logger = Logger.getLogger(AbstractController.class);
	
	@Autowired
	private OrderService orderService;
	
	@Autowired
    private StateCountyRequirementService requirementService;
	
	@Autowired
	private CommentService commentService;
	
	@Autowired
	private OrderDao orderDao;
	

	@GetMapping("/{orderId}")
	public String showAbstarctPage(@PathVariable int orderId, Model model) {
		Order order = orderService.getOrderDetails(orderId);
		boolean isAstractDownload = orderService.verifyAbstractDownloadCriteria(order);

		model.addAttribute("order", order);
		model.addAttribute("orderRunSheet", new OrderRunSheet());
		model.addAttribute("orderRunSheet1", order.getOrderRunSheet().isEmpty() ? new OrderRunSheet() : order.getOrderRunSheet().get(0)); 
		model.addAttribute("propInfo", order.getOrderPropertyInfo()==null ? new OrderPropertyInfo() : order.getOrderPropertyInfo());
		model.addAttribute("deedInfo", new OrderDeedInfo());
		model.addAttribute("mortgageInfo", new OrderMortgageInfo());
		model.addAttribute("legalInfo", new OrderLegalInfo());
		model.addAttribute("title", new OrderChainOfTitle());
		model.addAttribute("judg", new OrderJudgLiens());
		JudgmentCase judgCaseDtls = new JudgmentCase();
		judgCaseDtls.setJudgLien(new OrderJudgLiens());
		model.addAttribute("judgCaseDtls", judgCaseDtls);
		model.addAttribute("crs", new OrderCRs());
		model.addAttribute("addlInfo", order.getOrderAddlInfo()==null ? new OrderAdditionalInfo() : order.getOrderAddlInfo());
		
		model.addAttribute("taxAssesment", new OrderTaxAssesment());
		model.addAttribute("propertyInsight", new PropertyInsight());
		model.addAttribute("isAbstractDownload", isAstractDownload);
		
		List<StateCountyRequirement> requirements = 
				requirementService.getRequirementsByStateAndCounty(order.getState(), order.getCounty());
	    Map<String, String> requirementMap = new HashMap<>();
	    for (StateCountyRequirement r : requirements) {
	        requirementMap.put(r.getRequirementType(), r.getContent());
	    }
	    model.addAttribute("requirementMap", requirementMap);
	    
	    Map<String, List<Comment>> commentsMap = commentService.getCommentsGroupedByCategory();
        model.addAttribute("commentsMap", commentsMap);

	    logger.info("Added all abstarct page info");
		OrderManagementUtils.rebuildJudgmentsCaseDtls(order);

		return "abstract";
	}

	
	@PostMapping("/{orderId}/updateOrderRunSheet")
	public String updateOrderRunSheet(@PathVariable("orderId") int orderId,
			@RequestParam(required = false) boolean isAddrChanged,
			@ModelAttribute("orderRunSheet") OrderRunSheet orderRunSheet, Model model) {
		
		orderService.updateRunSheet(orderId, isAddrChanged, orderRunSheet);
		return "redirect:/orders/abstract/" + orderId +"?tab=run-sheet-tab";
	}
	
	@PostMapping("/{orderId}/verifyOrderRunSheet")
	public String verifyOrderRunSheet(@PathVariable("orderId") int orderId, @ModelAttribute("orderRunSheet") OrderRunSheet orderRunSheet) {
		
		orderService.verifyRunSheet(orderId, orderRunSheet.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=run-sheet-tab";
	}
	
	@PostMapping("/{orderId}/deleteOrderRunSheet")
	public String deleteOrderRunSheet(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderRunSheet") OrderRunSheet orderRunSheet, Model model) {
		
		orderService.deleteRunSheet(orderId, orderRunSheet);
		return "redirect:/orders/abstract/" + orderId +"?tab=run-sheet-tab";
	}
	
	@PostMapping("/updateOrderWorkSheet")
	public String updateOrderWorkSheet(@ModelAttribute("order") Order orderToUpdate, Model model) {
		
		orderService.updateWorkSheet(orderToUpdate);
		return "redirect:/orders/abstract/" + orderToUpdate.getId() +"?tab=work-sheet-tab";
	}
	
	@PostMapping("/updateOrderPropertyInfo")
	public String updateOrderPropertyInfo(@ModelAttribute("order") Order orderToUpdate, Model model) {
		
		orderService.updatePropertyInfo(orderToUpdate);
		return "redirect:/orders/abstract/" + orderToUpdate.getId() +"?tab=property-info-tab";
	}
	
	@PostMapping("/{orderId}/verifyPropertyInfo")
	public String verifyPropertyInfo(@PathVariable("orderId") int orderId, @ModelAttribute("propInfo") OrderPropertyInfo propInfo) {
		
		orderService.verifyPropertyInfo(orderId, propInfo.isVerified());
		return "redirect:/orders/abstract/"+ orderId +"?tab=property-info-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderDeedInfo")
	public String updateOrderDeedInfo(@PathVariable("orderId") int orderId,
			@ModelAttribute("deedInfo") OrderDeedInfo deedInfo, Model model) {
		
		orderService.updateOrderDeedInfo(orderId, deedInfo);
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/{orderId}/verifyDeed")
	public String verifyDeed(@PathVariable("orderId") int orderId, @ModelAttribute("deedInfo") OrderDeedInfo deedInfo) {
		
		orderService.verifyOrderDeedInfo(orderId, deedInfo.isVerified());
		return "redirect:/orders/abstract/"+ orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderMortgageInfo")
	public String updateOrderMortgageInfo(@PathVariable("orderId") int orderId,
			@ModelAttribute("mortgage") OrderMortgageInfo mortgageInfo, Model model) {
		
		orderService.updateOrderMortgageInfo(orderId, mortgageInfo);
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/{orderId}/verifyMortgage")
	public String verifverifyMortgageyDeed(@PathVariable("orderId") int orderId, @ModelAttribute("mortgage") OrderMortgageInfo mortgageInfo) {
		
		orderService.verifyOrderMortgageInfo(orderId, mortgageInfo.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderLegalInfo")
	public String updateOrderLegalInfo(@PathVariable("orderId") int orderId, @ModelAttribute("legalInfo") Order order, Model model) {
		
		orderService.updateOrderLegalInfo(orderId, order.getOrderLegalInfo());
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/{orderId}/verifyOrderLegalInfo")
	public String verifyOrderLegalInfo(@PathVariable("orderId") int orderId, @ModelAttribute("legalInfo") OrderLegalInfo legalInfo) {
		
		orderService.verifyOrderLegalInfo(orderId, legalInfo.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=dead-mortgage-legal-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderChainOfTitle")
	public String updateOrderChainOfTitle(@PathVariable("orderId") int orderId,
			@ModelAttribute("title") OrderChainOfTitle title, Model model) {
		
		orderService.updateOrderChainOfTitle(orderId, title);
		return "redirect:/orders/abstract/" + orderId +"?tab=chain-of-title-tab";
	}
	
	@PostMapping("/{orderId}/verifyChainOfTitle")
	public String verifyChainOfTitle(@PathVariable("orderId") int orderId, @ModelAttribute("title") OrderChainOfTitle title) {
		
		orderService.verifyOrderChainOfTitle(orderId, title.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=chain-of-title-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderJudgment")
	public String updateOrderJudgment(@PathVariable("orderId") int orderId, @ModelAttribute("judg") OrderJudgLiens judg, Model model) {
		
		orderService.updateOrderJudgments(orderId, judg);
		return "redirect:/orders/abstract/" + orderId +"?tab=judge-lines-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderJudgmentCaseDtls")
	public String updateOrderJudgment(@PathVariable("orderId") int orderId, @ModelAttribute("judgCaseDtls") JudgmentCase judgCaseDtls, Model model) {
		
		orderService.updateOrderJudgCaseDtls(orderId, judgCaseDtls.getJudgLien().getId(), judgCaseDtls);
		return "redirect:/orders/abstract/" + orderId +"?tab=judge-lines-tab";
	}
	
	@PostMapping("/{orderId}/verifyJudgment")
	public String verifyJudgment(@PathVariable("orderId") int orderId, @ModelAttribute("judg") OrderJudgLiens judg) {
		
		orderService.verifyOrderJudgments(orderId, judg.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=judge-lines-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderCRs")
	public String updateOrderCRs(@PathVariable("orderId") int orderId,
			@ModelAttribute("crs") OrderCRs crs, Model model) {
		
		orderService.updateOrderCRs(orderId, crs);
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	}
	
	@PostMapping("/{orderId}/verifyCrs")
	public String verifyCrs(@PathVariable("orderId") int orderId, @ModelAttribute("crs") OrderCRs crs) {
		
		orderService.verifyOrderCRs(orderId, crs.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderAddlData")
	public String updateOrderAddlData(@PathVariable("orderId") int orderId,
			@ModelAttribute("order") Order order, Model model) {
		
		orderService.updateOrderAdditionalInfo(orderId, order.getOrderAddlInfo());
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	}
	
	@PostMapping("/{orderId}/verifyAddlData")
	public String verifyAddlData(@PathVariable("orderId") int orderId, @ModelAttribute("adlInfo") OrderAdditionalInfo addlInfo) {
		
		orderService.verifyOrderAdditionalInfo(orderId, addlInfo.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=cr-additional-data-tab";
	} 
	
	@PostMapping("/{orderId}/updateOrderTaxAssessment")
	public String updateOrderTaxAssessment(@PathVariable("orderId") int orderId, @ModelAttribute("taxAssesment") OrderTaxAssesment taxAssesment, Model model) {
		
		orderService.updateOrderTax(orderId, taxAssesment);
		return "redirect:/orders/abstract/" + orderId +"?tab=taxes-tab";
	}
	
	@PostMapping("/{orderId}/verifyTaxAssessment")
	public String verifyTaxAssessment(@PathVariable("orderId") int orderId, @ModelAttribute("taxAssesment") OrderTaxAssesment taxAssesment) {
		
		orderService.verifyOrderTax(orderId, taxAssesment.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=prop-insight-tab";
	}
	
	
	@PostMapping("/{orderId}/updatePropertyInsight")
	public String updatePropertyInsight(@PathVariable("orderId") int orderId,
			@ModelAttribute("propertyInsight") PropertyInsight piModal, Model model) {
		
		orderService.updatePropertyInsight(orderId, piModal);
		return "redirect:/orders/abstract/" + orderId +"?tab=prop-insight-tab";
	}
	
	@PostMapping("/{orderId}/updateOrderPropInsightComments")
	public String updateOrderPropInsightComments(@PathVariable("orderId") int orderId,
			@ModelAttribute("propertyInsight") PropertyInsight piModal, Model model) {
		
		orderService.updateOrderPropInsightComments(orderId, piModal);
		return "redirect:/orders/abstract/" + orderId +"?tab=prop-insight-tab";
	}
	
	@PostMapping("/{orderId}/verifyPropertyInsight")
	public String verifyPropertyInsight(@PathVariable("orderId") int orderId, @ModelAttribute("propertyInsight") PropertyInsight piModal) {
		
		orderService.verifyPropertyInsight(orderId, piModal.isVerified());
		return "redirect:/orders/abstract/" + orderId +"?tab=prop-insight-tab";
	}
	
	@PostMapping("/{orderId}/deletePropertyInsight")
	public String deletePropertyInsight(@PathVariable("orderId") int orderId,
			@ModelAttribute("propertyInsight") PropertyInsight piModal, Model model) {
		
		orderService.deletePropertyInsight(orderId, piModal);
		return "redirect:/orders/abstract/" + orderId +"?tab=run-sheet-tab";
	}
	
	
	@GetMapping("/{orderId}/download")
	public void downloadAbstractInfo(@PathVariable("orderId") int orderId, HttpServletResponse response) throws IOException {
		
		
//		orderService.downloadOrderAbstractReport(orderId, filePath.toString());
		String fileName = orderService.downloadGeneralOrderAbstract(orderId);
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

