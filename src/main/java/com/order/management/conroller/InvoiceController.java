package com.order.management.conroller;

import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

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

import com.order.management.entity.InvoiceComments;
import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalCosts;
import com.order.management.entity.OrderInvoice;
import com.order.management.entity.OrderRunSheet;
import com.order.management.service.OrderService;

@Controller
@RequestMapping("/orders/invoice")
public class InvoiceController {
	
	private static final Logger logger = Logger.getLogger(OrderController.class);
	
	@Autowired
	private OrderService orderService;
	
	@GetMapping("/{orderId}")
	public String showOrderInvoice(@PathVariable("orderId") int orderId, Model model) {
		
		Order order = orderService.getOrderDetails(orderId);
		if(order.getOrderInvoice() == null) {
			order.setOrderInvoice(new OrderInvoice());
		}
		BigDecimal addlCost = BigDecimal.ZERO;
		if(!order.getOrderAddlCosts().isEmpty()) {
			addlCost = order.getOrderAddlCosts().stream()
									 .map(OrderAdditionalCosts::getCost)
									 .reduce(BigDecimal.ZERO, BigDecimal::add);
			logger.info("Calculated the additional cost:"+ addlCost);
		}
		
		model.addAttribute("order", order);
		model.addAttribute("totAddlCost", addlCost);
		
		return "addInvoice";
	}
	
	@PostMapping("/saveOrderInvoice")
	public String saveOrderInvoice(@ModelAttribute("order") Order order) {
		
		orderService.updateOrderInvoice(order.getId(), order.getOrderInvoice());
		return "redirect:/orders/" + order.getId();
	}
	
	@PostMapping("/verify")
	public String verifyOrderInvoice(@ModelAttribute("order") Order order) {
		
		orderService.verifyOrderInvoice(order);
		return "redirect:/orders/invoice/" + order.getId();
	}

	@PostMapping("/{orderId}/deleteOrderInvoiceComments")
	public String deleteOrderInvoiceComments(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderInvoiceComments") InvoiceComments invoiceComments) {
		
		orderService.deleteOrderInvoiceComments(orderId, invoiceComments);
		return "redirect:/orders/" + orderId;
	}
	
	@PostMapping("/{orderId}/updateOrderInvoiceComments")
	public String updateOrderInvoiceComments(@PathVariable("orderId") int orderId,
			@ModelAttribute("orderInvoiceComments") InvoiceComments invoiceComments) {
		
		orderService.updateOrderInvoiceComments(orderId, invoiceComments);
		return "redirect:/orders/" + orderId;
	}

	@GetMapping("/{orderId}/download")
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
}
