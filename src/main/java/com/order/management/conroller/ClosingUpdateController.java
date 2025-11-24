package com.order.management.conroller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Comparator;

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

import com.order.management.entity.ClosingUpdate;
import com.order.management.entity.ClosingUpdateInstDtls;
import com.order.management.entity.JudgmentCase;
import com.order.management.entity.Order;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.TaxDetails;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders/closingUpdate")
public class ClosingUpdateController {
	
	private static final Logger logger = Logger.getLogger(ClosingUpdateController.class);
	
	@Autowired
	private OrderService orderService;
	

	@GetMapping("/{orderId}")
	public String showClosingUpdatePage(@PathVariable int orderId, Model model) {
		Order order = orderService.getOrderDetails(orderId);
		boolean isClosingUpdateDownload = orderService.isClosingUpdateAbstractDownload(orderId);
		ClosingUpdate clud  = order.getClosingUpdate();
		if(clud != null && !clud.getInstrDtls().isEmpty()) {
			logger.info("Sorting the instrument details based on record date from oldest to latest");
			clud.getInstrDtls().sort(Comparator.comparing(ClosingUpdateInstDtls::getRecDt)); //Sorting to display oldest instrument first
		}
		model.addAttribute("order", order);
		model.addAttribute("orderRunSheet", new OrderRunSheet());
		model.addAttribute("orderRunSheet1", order.getOrderRunSheet().isEmpty() ? new OrderRunSheet() : order.getOrderRunSheet().get(0));
		model.addAttribute("closingUpdate", order.getClosingUpdate()!=null ? order.getClosingUpdate() : new ClosingUpdate());
		model.addAttribute("clud", new ClosingUpdate());
		model.addAttribute("instDtl", new ClosingUpdateInstDtls());
		model.addAttribute("taxDtls", order.getTaxDtls()!=null ? order.getTaxDtls() : new TaxDetails());
		model.addAttribute("isAbstractDownload", isClosingUpdateDownload);

		return "closingUpdateAbstract";
	}
	
	@PostMapping("/{orderId}/updateOrderRunSheet")
	public String updateOrderRunSheet(@PathVariable int orderId,
			@RequestParam(required = false) boolean isAddrChanged,
			@ModelAttribute OrderRunSheet orderRunSheet, Model model) {
		
		orderService.updateRunSheet(orderId, isAddrChanged, orderRunSheet);
		return "redirect:/orders/closingUpdate/" + orderId +"?tab=run-sheet-tab";
	}
	
	@PostMapping("/{orderId}/verifyOrderRunSheet")
	public String verifyOrderRunSheet(@PathVariable int orderId, @ModelAttribute OrderRunSheet orderRunSheet) {
		
		orderService.verifyRunSheet(orderId, orderRunSheet.isVerified());
		return "redirect:/orders/closingUpdate/" + orderId +"?tab=run-sheet-tab";
	}
	
	@PostMapping("/{orderId}/deleteOrderRunSheet")
	public String deleteOrderRunSheet(@PathVariable int orderId,
			@ModelAttribute OrderRunSheet orderRunSheet, Model model) {
		
		orderService.deleteRunSheet(orderId, orderRunSheet);
		return "redirect:/orders/closingUpdate/" + orderId +"?tab=run-sheet-tab";
	}
	
	@PostMapping("/updateOrderWorkSheet")
	public String updateOrderWorkSheet(@ModelAttribute("order") Order orderToUpdate, Model model) {
		
		orderService.updateWorkSheet(orderToUpdate);
		return "redirect:/orders/closingUpdate/" + orderToUpdate.getId() +"?tab=work-sheet-tab";
	}
	
	@PostMapping("/{orderId}/updateClosingUpdateInfo")
	public String updateClosingUpdateInfo(@PathVariable int orderId, 
			@RequestParam(required = false) boolean isSplReq,
			@RequestParam(required = false) boolean isComments,
            @RequestParam(required = false) boolean isVerification,
			@ModelAttribute ClosingUpdate closingUpdate, Model model) {
		
		orderService.updateOrderClosingUpdate(orderId, closingUpdate, isSplReq, isComments, isVerification);
		return "redirect:/orders/closingUpdate/" + orderId +"?tab=closing-update-tab";
	}
	
	@PostMapping("/{orderId}/addInstrumentDtls")
	public String addInstrumentDtls(@PathVariable int orderId,
			@ModelAttribute("instDtls") ClosingUpdateInstDtls closingUpdateInstDtls, Model model) {
		
		orderService.updateOrderClosingUpdateInstDtls(orderId, closingUpdateInstDtls);
		return "redirect:/orders/closingUpdate/" + orderId +"?tab=closing-update-tab";
	}
	
	
	@PostMapping("/{orderId}/updateTaxDtls")
	public String updateTaxDtls(@PathVariable int orderId,
			@RequestParam(required = false) boolean  isComments,
			@RequestParam(required = false) boolean isSplReq,
			@RequestParam(required = false) boolean isVerification,
			@ModelAttribute TaxDetails taxDtls, Model model) {
		
		orderService.updateOrderTaxDetials(orderId, taxDtls, isSplReq, isVerification, isComments);
		return "redirect:/orders/closingUpdate/" + orderId +"?tab=tax-dtls-tab";
	}
	
	
	@GetMapping("/{orderId}/download")
	public void downloadAbstractInfo(@PathVariable int orderId, 
			HttpServletResponse response) throws IOException {
		
		String fileName = orderService.downloadClosingUpdateAbstract(orderId);
		Path filePath = Paths.get(fileName);

		if (Files.exists(filePath)) {
			response.setContentType("application/vnd.openxmlformats-officedocument.wordprocessingml.document");
		    response.setHeader("Content-Disposition", "attachment; filename=\"" + filePath.getFileName() + "\"");
		    response.setContentLength((int) Files.size(filePath));

			Files.copy(filePath, response.getOutputStream());
			response.getOutputStream().flush();
		} else {
			logger.info("Failed to generate the report");
			response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found");
		}

	}
	
}

