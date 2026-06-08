package com.order.management.service.impl;

import java.io.FileOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

import javax.transaction.Transactional;

import org.apache.log4j.Logger;
import org.apache.poi.wp.usermodel.HeaderFooterType;
import org.apache.poi.xwpf.usermodel.Borders;
import org.apache.poi.xwpf.usermodel.ParagraphAlignment;
import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.apache.poi.xwpf.usermodel.XWPFFooter;
import org.apache.poi.xwpf.usermodel.XWPFHeader;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFRun;
import org.apache.poi.xwpf.usermodel.XWPFTable;
import org.apache.poi.xwpf.usermodel.XWPFTableCell;
import org.apache.poi.xwpf.usermodel.XWPFTableRow;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTTcPr;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.STFldCharType;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.STMerge;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

import com.order.management.dao.OrderDao;
import com.order.management.dao.SearchOrderDao;
import com.order.management.dao.StateDao;
import com.order.management.dto.CommentWrapper;
import com.order.management.dto.OrderModal;
import com.order.management.entity.ClosingUpdate;
import com.order.management.entity.ClosingUpdateInstDtls;
import com.order.management.entity.County;
import com.order.management.entity.InvoiceComments;
import com.order.management.entity.JudgmentCase;
import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalCosts;
import com.order.management.entity.OrderAdditionalInfo;
import com.order.management.entity.OrderCEDtls;
import com.order.management.entity.OrderCRs;
import com.order.management.entity.OrderChainOfTitle;
import com.order.management.entity.OrderComments;
import com.order.management.entity.OrderDeedInfo;
import com.order.management.entity.OrderInvoice;
import com.order.management.entity.OrderJudgLiens;
import com.order.management.entity.OrderLegalInfo;
import com.order.management.entity.OrderMortgageInfo;
import com.order.management.entity.OrderPIPDtls;
import com.order.management.entity.OrderPropertyInfo;
import com.order.management.entity.OrderQueryInvDtls;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.OrderSearchLinks;
import com.order.management.entity.OrderStatusHistory;
import com.order.management.entity.OrderTaskDtls;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.OrderUserActions;
import com.order.management.entity.PropertyInsight;
import com.order.management.entity.SpecialRequirement;
import com.order.management.entity.State;
import com.order.management.entity.States;
import com.order.management.entity.TaxDetails;
import com.order.management.service.OrderService;
import com.order.management.utils.OrderManagementUtils;

@Transactional
@Service
public class OrderServiceImpl implements OrderService {
	
	private static final Logger logger = Logger.getLogger(OrderServiceImpl.class);
	
	@Autowired
	private OrderDao orderDao;

	@Autowired
	private SearchOrderDao searchOrderDao;
	
	@Autowired
    private StateDao stateDao;

	
	@Value("${gn.report.path}")
	private String gnReportPath;
	
	@Value("${gn.template.path}")
	private String gnTemplatePath;
	
	@Override
	public Map<String, List<Order>> getOrders() {
		Map<String, List<Order>>  ordersListMap = new HashMap<String, List<Order>>();
		List<Order> orders =  orderDao.getAllOrders();
		setQTime(orders);
		
//		List<State> states = stateDao.findAll();
//
//		// Create lookup maps for fast access
//		Map<Long, State> stateMap = states.stream()
//		    .collect(Collectors.toMap(State::getId, state -> state));
//
//		Map<Long, County> countyMap = states.stream()
//		    .flatMap(state -> state.getCounties().stream())
//		    .collect(Collectors.toMap(County::getId, county -> county));
//
//		// Set state and county names in orders
//		orders.forEach(order -> {
//		    State state = stateMap.get(order.getState());
//		    if (state != null) {
//		        order.setStateName(state.getName());
//		    }
//		    
//		    County county = countyMap.get(order.getCounty());
//		    if (county != null) {
//		        order.setCountyName(county.getName());
//		    }
//		});
		
    	List<Order> filteredOrders = orders.stream()
			    .filter(order -> !"Completed".equalsIgnoreCase(order.getStatus()) 
			    		      && !"DELETED".equalsIgnoreCase(order.getStatus()))
			    .collect(Collectors.toList());
    	ordersListMap = filteredOrders.stream().collect(Collectors.groupingBy(Order::getOrderCategory));
    	logger.info("filtred the orders");
        
		return ordersListMap;
	}

	private void setQTime(List<Order> orders) {
		orders.forEach(o -> {
			o.getOrderStatusHistory().forEach(s -> {
				long qTime = new Date().getTime() - s.getCreatedTs().getTime();
				long days = TimeUnit.MILLISECONDS.toDays(qTime);
		        long hours = TimeUnit.MILLISECONDS.toHours(qTime) % 24;
		        String qTimeStr = days+"days "+hours +"hr";
		        logger.info("Calculated qtime: "+ qTimeStr);
		        s.setqTime(qTimeStr);
			});
		});
	}

	@Override
	public void saveOrder(Order newOrder) {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		newOrder.setCreatedBy(loggedInUser);
		newOrder.setCreatedTs(timeNow);
		newOrder.setModifiedBy(loggedInUser);
		newOrder.setModifiedTs(timeNow);
		
		logger.info("Adding the initial order status history details");
		OrderStatusHistory statusHis = new OrderStatusHistory();
		statusHis.setCreatedBy(loggedInUser);
		statusHis.setCreatedTs(timeNow);
		statusHis.setFromStatus(newOrder.getStatus());
		statusHis.setToStatus(newOrder.getStatus());
		newOrder.addStatusHistory(statusHis);
		
		logger.info("Adding the pre defined list of tasks to order");
		newOrder.addTaskDtls(createNewTask(timeNow, "Tax Calling"));
		newOrder.addTaskDtls(createNewTask(timeNow, "Tax Proof"));
		newOrder.addTaskDtls(createNewTask(timeNow, "Search Proof"));
		newOrder.addTaskDtls(createNewTask(timeNow, "Jud Proof"));
		newOrder.addTaskDtls(createNewTask(timeNow, "Abstract"));
		newOrder.addTaskDtls(createNewTask(timeNow, "Abstract Proof"));
		newOrder.addTaskDtls(createNewTask(timeNow, "Estate Search Proof"));
		newOrder.addTaskDtls(createNewTask(timeNow, "Copies"));
		
		orderDao.saveOrder(newOrder);
	}

	private OrderTaskDtls createNewTask(Date timeNow, String taskDesc) {
		OrderTaskDtls task = new OrderTaskDtls();
		task.setCategory("Mandatory");
		task.setCreatedBy("System");
		task.setCreatedTs(timeNow);
		task.setStatus("Open");
		task.setTaskDesc(taskDesc);
		return task;
	}
	
	@Override
	public void updateOrder(Order order) {
		orderDao.updateOrder(order);
	}

	@Override
	public Order getOrderDetails(int orderId) {
		Order order = orderDao.getOrderById(orderId);
		Optional<State> state = stateDao.findById(order.getState());

		if (state.isPresent()) {
		    State s = state.get();
		    order.setStateName(s.getName());
		    
		    Optional<County> county = s.getCounties().stream()
		        .filter(c -> c.getId().equals(order.getCounty()))
		        .findFirst();
		    
		    if (county.isPresent()) {
		        order.setCountyName(county.get().getName());
		    }
		}
		return order;
	}

	@Override
	public Map<String, List<Order>> searchMatchingOrders(OrderModal order) {
		// orderRefNo, custRefNo, address, state, country, borrowerName, parcelId, BuyerName
		List<Order> orders =  searchOrderDao.searchMatchingOrders(order.getOrderRefNo(), order.getCustRefNo(),
				order.getAddress(), order.getStateName(), order.getCountyName(),
				order.getBorrowerName(), order.getParcelId(), order.getBuyerName(), order.getCreatedTs(), order.getToDt());
		setQTime(orders);

		return orders.stream().collect(Collectors.groupingBy(Order::getOrderCategory));
	}

	@Override
	public Map<String, List<String>>loadStatesAndCounty() {
		Map<String, List<String>> stateCountyMap = new HashMap<>();
		
		List<States> states =  orderDao.featchAllStateCounty();
		for(States state: states) {
			String stateName = state.getState();
			if(stateCountyMap.containsKey(stateName)) {
				stateCountyMap.get(stateName).add(state.getCounty());
			} else {
				List<String> counties = new ArrayList<>();
				counties.add(state.getCounty());
				stateCountyMap.put(stateName, counties);
			}
		}
		
		return stateCountyMap;
	}

	@Override
	public void updateWorkSheet(Order order) {
		orderDao.updateWorkSheet(order);
	}

	@Override
	public void updateRunSheet(int orderId, boolean isAddrChanged, OrderRunSheet orderRunSheet) {
		orderDao.updateRunSheet(orderId, isAddrChanged, orderRunSheet);
	}
	
	@Override
	public void deleteRunSheet(int orderId, OrderRunSheet orderRunSheet) {
		orderDao.deleteRunSheet(orderId, orderRunSheet);
	}

	@Override
	public void updatePropertyInfo(Order order) {
		orderDao.updatePropertyInfo(order);
	}
	
	@Override
	public void verifyPropertyInfo(int id, boolean verifyFlag) {
		orderDao.verifyPropertyInfo(id, verifyFlag);
	}

	@Override
	public void updateOrderInvoice(int orderId, OrderInvoice invoice) {
		orderDao.updateOrderInvoice(orderId, invoice);
	}

	@Override
	public void updateOrderDeedInfo(int orderId, OrderDeedInfo deedInfo) {
		orderDao.updateOrderDeedInfo(orderId, deedInfo);
		
	}

	@Override
	public void updateOrderMortgageInfo(int orderId, OrderMortgageInfo mortgageInfo) {
//		String othersType = mortgageInfo.getOthersType();
//		if(null != othersType) {
//			mortgageInfo.setMortgageType(othersType);
//			logger.info("Mortgage others type is updated with the others type: "+ othersType);
//		}
		orderDao.updateOrderMortgageInfo(orderId, mortgageInfo);
	}

	@Override
	public void updateOrderChainOfTitle(int orderId, OrderChainOfTitle title) {
		orderDao.updateOrderChainOfTitle(orderId, title);
	}

	@Override
	public void updateOrderJudgments(int orderId, OrderJudgLiens judgment) {
		orderDao.updateOrderJudgments(orderId, judgment);
	}
	
	@Override
	public void updateOrderJudgCaseDtls(int orderId, int judgId, JudgmentCase judgCaseDtls) {
		judgCaseDtls.setJudgLien(null);
		orderDao.updateOrderJudgCaseDtls(orderId, judgId, judgCaseDtls);
	}

	@Override
	public void updateOrderCRs(int orderId, OrderCRs cr) {
		orderDao.updateOrderCRs(orderId, cr);
	}

	@Override
	public void updateOrderAdditionalInfo(int orderId, OrderAdditionalInfo addlData) {
		orderDao.updateOrderAdditionalInfo(orderId, addlData);
	}

	@Override
	public void updateOrderTax(int orderId, OrderTaxAssesment tax) {
		orderDao.updateOrderTaxAssesment(orderId, tax);
	}

	@Override
	public void verifyOrderDeedInfo(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderDeedInfo(orderId, verifyFlag);
	}

	@Override
	public void verifyOrderMortgageInfo(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderMortgageInfo(orderId,verifyFlag);
	}

	@Override
	public void verifyOrderChainOfTitle(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderChainOfTitle(orderId, verifyFlag);
	}

	@Override
	public void verifyOrderJudgments(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderJudgments(orderId, verifyFlag);
	}

	@Override
	public void verifyOrderCRs(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderCRs(orderId, verifyFlag);
	}

	@Override
	public void verifyOrderAdditionalInfo(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderAdditionalInfo(orderId, verifyFlag);
	}

	@Override
	public void verifyOrderTax(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderTax(orderId, verifyFlag);
	}

	@Override
	public void verifyRunSheet(int orderId, boolean verifyFlag) {
		orderDao.verifyRunSheet(orderId, verifyFlag);
	}

	@Override
	public void saveUserAction(int orderId, OrderUserActions userAction) {
		orderDao.saveUserAction(orderId, userAction);
	}

	@Override
	public List<Order> getUserWorkStatus(String user) {
		return orderDao.getUserWorkStatus(user);
	}

	@Override
	public void updateCEDtls(int orderId, OrderCEDtls ceDtls) {
		orderDao.updateCEDtls(orderId, ceDtls);
	}
	
	@Override
	public void deleteCEDtls(int orderId, OrderCEDtls ceDtls) {
		orderDao.deleteCEDtls(orderId, ceDtls);
	}
	
//	@Override
//	public void downloadOrderInvoice(int orderId, String filePath) {
//		Order order = orderDao.getOrderById(orderId);
//		OrderInvoice invoice = order.getOrderInvoice();
//		
//		LocalDate today = LocalDate.now();
//		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MMMM dd, yyyy");
//		String formattedDate = today.format(formatter);
//
//		try (XWPFDocument document = new XWPFDocument();
//				FileOutputStream out = new FileOutputStream(filePath)) {
//
//			XWPFParagraph logoAndHeading = document.createParagraph();
//			logoAndHeading.setAlignment(ParagraphAlignment.LEFT);
//
//			XWPFRun logoRun = logoAndHeading.createRun();
//			String imagePath = "/opt/reports/logo.png";
//			FileInputStream imageStream = new FileInputStream(imagePath);
//			try {
//				logoRun.addPicture(imageStream,
//						XWPFDocument.PICTURE_TYPE_PNG,
//						imagePath,
//						100 * 9525,
//						100 * 9525);
//			} catch (InvalidFormatException e) {
//				e.printStackTrace();
//			} 
//
//			imageStream.close();
//
//			logoRun.addTab();
//			logoRun.addTab();
//			XWPFRun titleRun = logoAndHeading.createRun();
//			titleRun.setText("INVOICE");
//			titleRun.setBold(true);
//			titleRun.setFontSize(25);
//			titleRun.setColor("ebba34");
//
//			//Add a date & Invoice No
//			XWPFParagraph dateSec = document.createParagraph();
//			dateSec.setAlignment(ParagraphAlignment.RIGHT);
//
//			XWPFRun dateSecRun = dateSec.createRun();
//			dateSecRun.setText("Date: " + formattedDate);
//			dateSecRun.addBreak();
//			dateSecRun.setText("Invoice No: 323INV001");
//			dateSecRun.setFontSize(12);
//
//			// Add TO address
//			XWPFParagraph subtitle = document.createParagraph();
//			subtitle.setAlignment(ParagraphAlignment.LEFT);
//
//			XWPFRun subtitleRun = subtitle.createRun();
//			subtitleRun.setText("TO,");
//			subtitleRun.addBreak();
//			subtitleRun.setText("AVENUE 365 LENDER SERVICES, LLC");
//			subtitleRun.addBreak();
//			subtitleRun.setText("One Oxford Valley | 2300 East Lincoln Highway | Suite 700");
//			subtitleRun.addBreak();
//			subtitleRun.setText("Langhorne, PA 19047");
//			subtitleRun.setFontSize(12);
//			subtitleRun.addBreak();
//
//
//			// Add a table
//			XWPFTable table = document.createTable();
//			table.setTableAlignment(TableRowAlign.CENTER);
//			XWPFTableRow row1 = table.getRow(0);
//			row1.getCell(0).setText("Invoice Attached");
//			row1.addNewTableCell().setText("Exemptions (if any)");
//			row1.addNewTableCell().setText("Payment Status");
//			row1.addNewTableCell().setText("Total Additional Cost");
//			row1.addNewTableCell().setText("Fee Approval from Client");
//			row1.addNewTableCell().setText("Search Cost");
//			row1.addNewTableCell().setText("Other Cost");
//			row1.addNewTableCell().setText("Total Charges");
//			
//			for (XWPFTableCell cell : row1.getTableCells()) {
//				XWPFParagraph paragraph = cell.getParagraphs().get(0);
//				XWPFRun run = paragraph.createRun();
//				run.setBold(true);
//				run.setText(cell.getText()); 
//				for (int i = 0; i < paragraph.getRuns().size(); i++) {
//					paragraph.removeRun(0);
//				}
//				paragraph.addRun(run);
//			}
//
//			XWPFTableRow row2 = table.createRow();
//			row2.getCell(0).setText( (invoice.isInvAttached()) ? "Yes" : "No");
//			row2.getCell(1).setText( invoice.isExemptions()? "Yes" : "No");
//			row2.getCell(2).setText(invoice.getPayStatus());
//			row2.getCell(3).setText(invoice.getTotAddlCost().toString());
//			row2.getCell(4).setText(invoice.getFeeApproval().toString());
//			row2.getCell(5).setText(invoice.getSearchCost().toString());
//			row2.getCell(6).setText(invoice.getOtherCost().toString());
//			String total = (invoice.getSearchCost()!=null?invoice.getSearchCost():BigDecimal.ZERO)
//							.add(invoice.getOtherCost()!=null? invoice.getOtherCost(): BigDecimal.ZERO)
//							.add(invoice.getTotAddlCost()!=null? invoice.getTotAddlCost(): BigDecimal.ZERO).toString();
//			row2.getCell(7).setText(total);
//
//
//			// Add a footer text
//			XWPFParagraph paragraph = document.createParagraph();
//			paragraph.setAlignment(ParagraphAlignment.CENTER);
//			XWPFRun footerParaRun = paragraph.createRun();
//			footerParaRun.addBreak();
//			footerParaRun.addBreak();
//			footerParaRun.addBreak();
//			footerParaRun.addBreak();
//			footerParaRun.setText("Make all checks payable to 'GN² Solutions");
//			footerParaRun.addBreak();
//			footerParaRun.setText("Thank you for your business!");
//			footerParaRun.addBreak();
//			footerParaRun.setText("Now accepting payments via: Check, ACH, Wire, Credit Card, & Paymints.io");
//			footerParaRun.addBreak();
//			footerParaRun.setText("All payments are due within 15 days or are subject to eighteen percent per annum interest and costs of collection.");
//			footerParaRun.addBreak();
//			footerParaRun.setText("All returned checks are subject to a thirty-dollar bank fee.");
//			footerParaRun.addBreak();
//			footerParaRun.setText("GN² Solutions");
//			footerParaRun.addBreak();
//			footerParaRun.setText("117 RPC Layout, Bangalore, Karnataka, India-560040. +91-(974) 314-8933 Ph:  Fax:  E-mail: orders@gn2solutions.com");
//			footerParaRun.setFontSize(10);
//
//			// Save the document
//			document.write(out);
//			logger.info("Invoice word document written successfully: " + filePath);
//
//		} catch (IOException e) {
//			e.printStackTrace();
//		}
//	}

	@Override
	public void downloadOrderAbstractReport(int orderId, String filePath) {
        Order orderEn = orderDao.getOrderById(orderId);

        try (XWPFDocument document = new XWPFDocument();
        		FileOutputStream out = new FileOutputStream(filePath)) {

        	XWPFParagraph logoAndHeading = document.createParagraph();
        	logoAndHeading.setAlignment(ParagraphAlignment.LEFT);

            createHeader(document, "CONFIDENTITAL - Company Name");
            createFooter(document, "Page ");

            logger.info("Client Information Section");
            addSectionHeader(document, "Client Information", "D9D9D9");
            addKeyValuePair(document, "Client ID:", orderEn.getClientId(), false);
            addKeyValuePair(document, "Ref. No:", orderEn.getOrderRefNo(), false);
            document.createParagraph().setSpacingAfter(200);
            
            addSectionHeader(document, "Property Information", "D9D9D9");
            addPropertyInfoSection(document, orderEn);
            document.createParagraph().setSpacingAfter(200);
            
            logger.info("Adding the Deed Information");
            List<OrderDeedInfo> deedInfos = orderEn.getOrderDeedInfo();
            addMainHeader(document, "DEED Information");
            addDeedInfoSection(document, deedInfos);
            
            logger.info("Adding the Mortgage information");
            addMainHeader(document, "MORTGAGE HISTORY");
            List<OrderMortgageInfo> mortgages = orderEn.getOrderMortgageInfo();
            addMortgageInfoSection(document, mortgages);
            
            logger.info("Adding the chain of title information");
            addMainHeader(document, "CHAIN OF TITLE");
            List<OrderChainOfTitle> titles = orderEn.getOrderChainOfTitle();
            addChainOfTtitleSection(document, titles);

            addMainHeader(document, "Judgments and Liens Information");
            addJudgLienSection(document, orderEn.getOrderJudgLiens());
            
            logger.info("Adding the Bankruptcy information");
            addMainHeader(document, "BANKRUPTCY");
            addBankruptcySection(document);
            
            addSectionHeader(document, "Exception's (CC&R's, Easements, ROW, etc", "D9D9D9");
            addExceptionsSection(document, orderEn.getOrderCRs());
            addSectionHeader(document, "Additional Information", "D9D9D9");
            addAdditionalInformationSection(document, orderEn.getOrderAddlInfo());
            
            addSectionHeader(document, "Taxes and Assessment Information", "D9D9D9");
            addTaxesAndAssessmentSection(document, orderEn.getOrderTaxAssesments());
            
            addMainHeader(document, "DISCLAIMER");
            addDisclaimerSection(document);

        	// Save the document
        	document.write(out);
        	logger.info("Word document written successfully: " + filePath);

        } catch (IOException e) {
            e.printStackTrace();
        }
	}

	private void addMortgageInfoSection(XWPFDocument document, List<OrderMortgageInfo> mortgages) {
		int count=1;
		for(OrderMortgageInfo mortgage: mortgages) {
			 addSectionHeader(document, "MORTGAGE ("+ count++ +")", "D9E1F2");
		     addKeyValuePair(document, "Mortgagor(s):", mortgage.getMortagagor(), false);
		     addKeyValuePair(document, "Mortgagee(s):", mortgage.getMortagee(), false);
		     addKeyValuePair(document, "Amount:", mortgage.getAmount() != null? mortgage.getAmount().toPlainString():"", false);
		     addKeyValuePair(document, "Date:", mortgage.getDt() != null? mortgage.getDt().toString():"", false);
		     addKeyValuePair(document, "Recording:", mortgage.getRec() != null? mortgage.getRec().toString():"", false);
//                 addKeyValuePair(document, "Close End:", mortgages.get(i).get != null? mortgages.get(i).getDt().toString():"", false);
		     addKeyValuePair(document, "Book/Page:", mortgage.getPg()+"/"+ mortgage.getPg(), false);
		     addKeyValuePair(document, "Comments:", mortgage.getComments(), false);
		     addSeparator(document);
		}
		document.createParagraph().createRun().addBreak();
	}

	private void addChainOfTtitleSection(XWPFDocument document, List<OrderChainOfTitle> titles) {
		int count=1;
		for(OrderChainOfTitle title: titles) {
			 addSectionHeader(document, "CHAIN OF TITLE ("+ count++ +")", "D9E1F2");
		     addKeyValuePair(document, "Deed Type:", title.getDeedType(), false);
		     addKeyValuePair(document, "Grantee(s):", title.getGrantee(), false);
		     addKeyValuePair(document, "Grantor(s):", title.getGrantor(), false);
		     addKeyValuePair(document, "Vesting:", title.getVestee(), false);
		     addKeyValuePair(document, "Consideration:", title.getConsideration()!=null?title.getConsideration().toPlainString():"", false);
		     addKeyValuePair(document, "Date:", title.getDt()!=null?title.getDt().toString():"", false);
		     addKeyValuePair(document, "Recording:", title.getRec()!=null?title.getRec().toString():"", false);
		     addKeyValuePair(document, "Deed Attached:", title.getDeedAttached(), false);
		     addKeyValuePair(document, "Vol/Page:", title.getDocId()+"/"+ title.getPg(), false);
		     addKeyValuePair(document, "Comments:", title.getComments(), false);
		     addSeparator(document);
		}
		document.createParagraph().createRun().addBreak();
	}

	private void addDeedInfoSection(XWPFDocument document, List<OrderDeedInfo> deedInfos) {
		int deedIndex=1;
		for(OrderDeedInfo deedInfo : deedInfos) {
			XWPFParagraph subHeader = document.createParagraph();
		    XWPFRun subHeaderRun = subHeader.createRun();
		    subHeaderRun.setText("CURRENT DEED INFORMATION ("+ deedIndex++ +")");
		    subHeaderRun.setBold(true);
		    subHeaderRun.setFontSize(12);
		    subHeader.setAlignment(ParagraphAlignment.CENTER);
		    
		    subHeader.getCTP().getPPr().addNewShd().setFill("D9E1F2"); // Light blue background
		    addKeyValuePair(document, "Deed Type:", deedInfo.getDeedType(), false);
		    addKeyValuePair(document, "Title Vested In:", deedInfo.getVestee(), false);
		    addKeyValuePair(document, "Grantor(s):", deedInfo.getGrantor(), false);
		    addKeyValuePair(document, "Vesting:", deedInfo.getVestee(), false);
		    addKeyValuePair(document, "Consideration:", deedInfo.getConsideration()!=null?deedInfo.getConsideration().toPlainString():"", false);
		    addKeyValuePair(document, "Date:", deedInfo.getDt()!=null?deedInfo.getDt().toString():"", false);
		    addKeyValuePair(document, "Recording:", deedInfo.getRec()!=null?deedInfo.getRec().toString():"", false);
//                addKeyValuePair(document, "Fee Type:", deedInfo.get, false);
		    addKeyValuePair(document, "Book/Page:", deedInfo.getBk()+"/"+deedInfo.getPg(), false);
		    addKeyValuePair(document, "Comments:", deedInfo.getComments(), false);
		    addSeparator(document);
		}
		document.createParagraph().createRun().addBreak();
	}

	

	private static void addKeyValuePair(XWPFDocument document, String key, String value, boolean isBold) {
		XWPFParagraph paragraph = document.createParagraph();
		paragraph.setSpacingAfter(0); 
        paragraph.setSpacingBefore(0);
		XWPFRun run = paragraph.createRun();
		run.setText(key);
		run.setBold(true);

		if (value!=null && !value.isEmpty()) {
			run = paragraph.createRun();
			run.setText(" " + value);
			run.setBold(isBold);
		}
	}
	
    private static void addMainHeader(XWPFDocument document, String text) {
        XWPFParagraph header = document.createParagraph();
        header.setAlignment(ParagraphAlignment.CENTER);
        XWPFRun run = header.createRun();
        run.setText(text);
        run.setBold(true);
        run.setFontSize(14);
        header.setSpacingAfter(200);
    }

    private static void addSectionHeader(XWPFDocument document, String text, String bkColor) {
        XWPFParagraph sectionHeader = document.createParagraph();
        sectionHeader.setAlignment(ParagraphAlignment.CENTER);
        XWPFRun run = sectionHeader.createRun();
        run.setText(text);
        run.setBold(true);
        run.setFontSize(12);
        sectionHeader.getCTP().getPPr().addNewShd().setFill(bkColor); // Light blue background
        sectionHeader.setSpacingAfter(100);
    }

    private static void addSeparator(XWPFDocument document) {
        XWPFParagraph separator = document.createParagraph();
        separator.setBorderBottom(Borders.SINGLE);
        separator.setSpacingAfter(300);
    }
    
    private static void addJudgLienSection(XWPFDocument document, List<OrderJudgLiens> judgLiens) {
    
    	for(OrderJudgLiens judg: judgLiens) {
    		XWPFTable table = document.createTable(2, 2);
            table.setWidth("100%");
            table.getRow(0).getCell(0).setText("NAMES RUN:");
            table.getRow(0).getCell(1).setText(judg.getNamesRun());

            table.getRow(1).getCell(0).setText("Names Comment:");
            table.getRow(1).getCell(1).setText(judg.getNamesComments());

            document.createParagraph();
            XWPFTable table2 = document.createTable(1, 7);
            table2.setWidth("100%");
            table2.getRow(0).getCell(0).setText("JUDG: X");
            table2.getRow(0).getCell(1).setText("FTL: X");
            table2.getRow(0).getCell(2).setText("STL: X");
            table2.getRow(0).getCell(3).setText("LIENS: X");
            table2.getRow(0).getCell(4).setText("LIS: X");
            table2.getRow(0).getCell(5).setText("UCC: X");
            table2.getRow(0).getCell(6).setText("OTHER: X");

    		addJudgmentDetails(document,judg);
    		addLiensBlockSection(document, judg);
    		addSeparator(document);
    	}
    	addDisclaimerText(document);
        document.createParagraph().createRun().addBreak();
    }

    // Helper method to add "Judgment - Details"
    private static void addJudgmentDetails(XWPFDocument document, OrderJudgLiens judgLiens) {
    	document.createParagraph();
    	int count=1;
        for(JudgmentCase judgCase:judgLiens.getJudgCases()) {
        	 addSectionHeader(document, "JUDGMENT - Details ("+ count++ +")", "D9E1F2");
             XWPFTable detailsTable = document.createTable(3, 2);
             detailsTable.setWidth("100%");
             detailsTable.getRow(0).getCell(0).setText("Case #: "+ judgCase.getCaseNo());
             detailsTable.getRow(0).getCell(1).setText("Recorded: "+ judgCase.getRecordedDt());
             detailsTable.getRow(1).getCell(0).setText("Inst/Book/Page: "+judgCase.getDocId());
             detailsTable.getRow(1).getCell(1).setText("Amount: "+ judgCase.getCaseAmt() + "$");
             detailsTable.getRow(2).getCell(0).setText("Plaintiff: "+ judgCase.getPlaintiff());
             detailsTable.getRow(2).getCell(1).setText("Defendant: "+judgCase.getDependent());
        }
    }

    // Helper method to add "Liens Against Block & Lot" section
    private static void addLiensBlockSection(XWPFDocument document, OrderJudgLiens judgLien) {
        addSectionHeader(document, "LIENS AGAINST BLOCK & LOT: NOT RUN", "D9E1F2");

        XWPFTable detailsTable = document.createTable(1, 2);
        detailsTable.setWidth("100%");
        detailsTable.getRow(0).getCell(0).setText("Comments: ");
        detailsTable.getRow(0).getCell(1).setText(judgLien.getComments());
    }

    private static void addDisclaimerText(XWPFDocument document) {
        XWPFParagraph disclaimer = document.createParagraph();
        disclaimer.setSpacingAfter(100);
        XWPFRun run = disclaimer.createRun();
        run.setText("Judgment & Lien Disclaimer:");
        run.setBold(true);

        run = disclaimer.createRun();
        run.setText(" We only search for judgments and liens which are filed in the respective County Department/Court System indices where local and State law specifically mandates...");
    }
    
    private static void addBankruptcySection(XWPFDocument document) {
        XWPFTable table = document.createTable();

        // Add headers
        XWPFTableRow headerRow = table.getRow(0);
        headerRow.getCell(0).setText("NAMES RUN");
        headerRow.addNewTableCell().setText("SSN");
        headerRow.addNewTableCell().setText("RESULTS");

        // Add data rows
        addTableRow(table, "VIRGINIA GAMBLE / VIRGINIA GAMBLE", "NOT AVAILABLE", "NO RESULTS FOUND");
        addTableRow(table, "ROBERT GAMBLE", "NOT AVAILABLE", "RESULTS FOUND SEE ATTACHED INDEX");
        document.createParagraph().createRun().addBreak();
    }

    private static void addTableRow(XWPFTable table, String col1, String col2, String col3) {
        XWPFTableRow row = table.createRow();
        row.getCell(0).setText(col1);
        row.getCell(1).setText(col2);
        row.getCell(2).setText(col3);
    }

    // Helper method to add Taxes and Assessment Information section
    private static void addTaxesAndAssessmentSection(XWPFDocument document, List<OrderTaxAssesment> taxAssesments) {
    	XWPFTable table = document.createTable();
    	for(OrderTaxAssesment tax: taxAssesments) {
    		XWPFTableRow row1 = table.getRow(0);
    		row1.getCell(0).setText("Parcel ID:"+ tax.getParcelId());
    		row1.addNewTableCell().setText("Assessment Information");
    		row1.getCell(1).getCTTc().addNewTcPr().addNewGridSpan().setVal(new BigInteger("3")); // Span across 3 columns

    		// Add second row: Assessment Year
    		XWPFTableRow row2 = table.createRow();
    		row2.getCell(0).setText("Assessment Year:"+tax.getAssessYear());
    		row2.addNewTableCell().setText("Land:"+ tax.getLand());
    		row2.addNewTableCell().setText("Building:"+tax.getBuilding());
    		row2.addNewTableCell().setText("Assessed Value:"+tax.getAssessVal());

    		// Add Jurisdiction - County Tax
    		XWPFTableRow row3 = table.createRow();
    		row3.getCell(0).setText("Tax Authority");
    		row3.addNewTableCell().setText("SUMTER COUNTY");
    		row3.addNewTableCell().setText("AccountNo");
    		row3.addNewTableCell().setText("");

    		XWPFTableRow row4 = table.createRow();
    		row4.getCell(0).setText("Payment Address");
    		row4.addNewTableCell().setText("13 EAST CANAL ST.");
    		row4.addNewTableCell().setText("Phone No");
    		row4.addNewTableCell().setText("803-436-2213");

    		XWPFTableRow row5 = table.createRow();
    		row5.getCell(0).setText("");
    		row5.addNewTableCell().setText("SUMTER, S.C.");
    		row5.addNewTableCell().setText("ZipCode");
    		row5.addNewTableCell().setText("29150");

    		XWPFTableRow row6 = table.createRow();
    		row6.getCell(0).setText("Payable To");
    		row6.addNewTableCell().setText("SUMTER COUNTY TREASURER");
    		row6.addNewTableCell().setText("");
    		row6.addNewTableCell().setText("");

    		// Add County Tax section
    		XWPFParagraph countyTaxHeader = document.createParagraph();
    		countyTaxHeader.setSpacingBefore(200);
    		XWPFRun run = countyTaxHeader.createRun();
    		run.setText("County Tax");
    		run.setBold(true);

    		XWPFTable countyTaxTable = document.createTable();
    		XWPFTableRow ctRow1 = countyTaxTable.getRow(0);
    		ctRow1.getCell(0).setText("Tax Year: 2023");
    		ctRow1.addNewTableCell().setText("Yearly");

    		XWPFTableRow ctRow2 = countyTaxTable.createRow();
    		ctRow2.getCell(0).setText("Base Tax: $");
    		ctRow2.addNewTableCell().setText("Status");

    		XWPFTableRow ctRow3 = countyTaxTable.createRow();
    		ctRow3.getCell(0).setText("Interest: $");
    		ctRow3.addNewTableCell().setText("Amount");

    		XWPFTableRow ctRow4 = countyTaxTable.createRow();
    		ctRow4.getCell(0).setText("Date");
    		ctRow4.addNewTableCell().setText("1/15/2024");

    		XWPFTableRow ctRow5 = countyTaxTable.createRow();
    		ctRow5.getCell(0).setText("Actual Due Date");
    		ctRow5.addNewTableCell().setText("1/15/2024");

    		XWPFTableRow ctRow6 = countyTaxTable.createRow();
    		ctRow6.getCell(0).setText("Delinquent: NONE");
    		ctRow6.addNewTableCell().setText("Delinquency Good Through Date:");

    		// Add Comments section
    		XWPFParagraph comments = document.createParagraph();
    		comments.setSpacingBefore(200);
    		XWPFRun commentsRun = comments.createRun();
    		commentsRun.setText("Comments:");
    		commentsRun.setBold(true);
    		commentsRun.addBreak();
    		commentsRun.setText("2023 TAX INCLUDES FEES AMOUNT.");
    		commentsRun.addBreak();
    	}
        
        // Add Disclaimer
    	XWPFParagraph disclaimer = addBorderedParagraph(document);
        disclaimer.setSpacingBefore(200);
        XWPFRun disclaimerRun = disclaimer.createRun();
        disclaimerRun.setText("Disclaimer: Current year property taxes are provided as a courtesy...");
        disclaimerRun.setFontSize(10);
        document.createParagraph().createRun().addBreak();
    }
    
    private static void addExceptionsSection(XWPFDocument document, List<OrderCRs> crs) {
    	XWPFParagraph paragraph = addBorderedParagraph(document);
        XWPFRun run = paragraph.createRun();
        run.setFontSize(12);
        
        for(OrderCRs cr: crs) {
        	run.setText(cr.getCrRow());
            run.addBreak();
        }

        //Disclaimer
        XWPFParagraph noteParagraph = addBorderedParagraph(document);
        noteParagraph.setSpacingBefore(150);
        XWPFRun noteRun = noteParagraph.createRun();
        noteRun.setFontSize(11);
        noteRun.setBold(true);
        noteRun.setText("NOTE:");
        noteRun.addBreak();
        noteRun.setFontSize(11);
        noteRun.setBold(false);
        noteRun.setText("IF A DECLARATION IS REPORTED, IT IS EXTREMELY IMPORTANT TO KNOW THAT WE HAVE NOT READ/EXAMINED THE DOCUMENT VERBATIM.");
        noteRun.addBreak();
        noteRun.setText("KINDLY REVIEW THE DECLARATION IN ITS ENTIRETY IN ORDER TO DETERMINE IF ANY FRONT FOOT BENEFIT ASSESSMENTS (FFBA) AND POSSIBLE UTILITY EASEMENTS/ASSESSMENTS ARE APPLICABLE FOR THIS PROPERTY.");
    }

    // Helper method to add Additional Information section
    private static void addAdditionalInformationSection(XWPFDocument document, OrderAdditionalInfo addlInfo) {
    	XWPFParagraph paragraph = addBorderedParagraph(document);
    	XWPFRun run = paragraph.createRun();
    	run.setFontSize(12);

    	run.setText(addlInfo.getAddlInfo());
    	run.addBreak();

    }

    // Helper method to add Disclaimer section
    private static void addDisclaimerSection(XWPFDocument document) {
        XWPFParagraph paragraph = addBorderedParagraph(document);
        XWPFRun run = paragraph.createRun();
        run.setFontSize(10);
        run.setText("This report is intended for informational purposes only. It is not an opinion of title, nor a policy of title insurance, nor a commitment to issue such a policy.");
        run.addBreak();
        run.setText("All information contained herein was obtained from an examination of specific public records, primarily those kept and maintained by the County Land Records Department in the above-named jurisdiction.");
        run.addBreak();
        run.setText("Liability is predicated upon the payment of the invoice and is expressly limited to the amount paid for such service.");
        run.addBreak();
        run.setText("No liability will be assumed for documents not properly indexed by the respective County or Government Agency; this includes documents mis-indexed on a different spelling of the concerned party's name.");
        run.addBreak();
        run.setText("It is extremely important to know that we only research owners during their time in title; we do not search those names for any land record documents filed either before they came into title or after they conveyed out.");
        run.addBreak();
        run.setText("Examiners have not conducted a search of any Oil & Gas or Mineral Estate which may exist on, in or under the surface of the subject lands.");
        run.addBreak();
        run.setText("If the search parameters were incomplete, or if you feel this report does not meet your office's requirements, please contact us immediately.");
        run.addBreak();
        run.setText("Additional fees may apply in order to have additional research performed.");
    }

	private static XWPFParagraph addBorderedParagraph(XWPFDocument document) {
		XWPFParagraph paragraph = document.createParagraph();
        paragraph.setBorderTop(Borders.SINGLE);
        paragraph.setBorderBottom(Borders.SINGLE);
        paragraph.setBorderLeft(Borders.SINGLE);
        paragraph.setBorderRight(Borders.SINGLE);
        paragraph.setAlignment(ParagraphAlignment.LEFT);
		return paragraph;
	}
    
    private static void createHeader(XWPFDocument document, String headerText) {
        XWPFHeader header = document.createHeader(HeaderFooterType.DEFAULT);
        XWPFParagraph headerParagraph = header.createParagraph();
        headerParagraph.setAlignment(ParagraphAlignment.CENTER);
        XWPFRun run = headerParagraph.createRun();
        run.setText(headerText);
        run.setFontSize(12);
        run.setBold(true);
    }

    private static void createFooter(XWPFDocument document, String footerText) {
        XWPFFooter footer = document.createFooter(HeaderFooterType.DEFAULT);
        XWPFParagraph footerParagraph = footer.createParagraph();
        footerParagraph.setAlignment(ParagraphAlignment.CENTER);

        XWPFRun run = footerParagraph.createRun();
        run.setText(footerText);

        // Add page number field
        run.addTab();
        run.getCTR().addNewFldChar().setFldCharType(STFldCharType.BEGIN);
        run.setText(" PAGE ");
        run.getCTR().addNewFldChar().setFldCharType(STFldCharType.SEPARATE);
        run.setText("1");
        run.getCTR().addNewFldChar().setFldCharType(STFldCharType.END);
    }
    
    private static void addClientInformation(XWPFDocument document, Order order) {
    	XWPFTable table = document.createTable(3, 2);
    	table.setWidth("100%");

    	XWPFTableRow titleRow = table.getRow(0);
    	XWPFTableCell titleCell = titleRow.getCell(0);
    	titleCell.setText("Client Information");
    	CTTcPr titleCellPr = titleCell.getCTTc().addNewTcPr();
    	titleCellPr.addNewShd().setFill("D9D9D9"); // Gray background

    	// Merge the header cell across both columns
    	titleRow.getCell(1).getCTTc().addNewTcPr().addNewVMerge().setVal(STMerge.CONTINUE);
    	titleCellPr.addNewGridSpan().setVal(BigInteger.valueOf(2)); // Spans 2 columns

    	XWPFTableRow nameRow = table.getRow(1);
    	nameRow.getCell(0).setText("Name:");
    	nameRow.getCell(1).setText(order.getClientId());

    	XWPFTableRow refRow = table.getRow(2);
    	refRow.getCell(0).setText("Ref. No.:");
    	refRow.getCell(1).setText(order.getOrderRefNo());
    }
    
    private static void addPropertyInfoSection(XWPFDocument document, Order order) {
    	 XWPFTable table = document.createTable(6, 4);
         table.setWidth("100%");

         // Second Row: Borrower/Owner
         XWPFTableRow ownerRow = table.getRow(0);
         ownerRow.getCell(0).setText("Borrower/Owner Name(s):");
         ownerRow.getCell(1).setText(order.getBorrowerName());
         ownerRow.getCell(2).setText("Address:");
         ownerRow.getCell(3).setText(order.getAddress());

         XWPFTableRow propertyTypeRow = table.getRow(1);
         propertyTypeRow.getCell(0).setText("Property Type:");
         propertyTypeRow.getCell(1).setText(order.getPropertyType());
         propertyTypeRow.getCell(2).setText("Address Searched:");
         propertyTypeRow.getCell(3).setText(order.getAddress());
         
         XWPFTableRow stateRow = table.getRow(2);
         stateRow.getCell(0).setText("State:");
         stateRow.getCell(1).setText(order.getStateName());
         stateRow.getCell(2).setText("County:");
         stateRow.getCell(3).setText(order.getCountyName());

         OrderPropertyInfo propInfo = order.getOrderPropertyInfo();
         XWPFTableRow sectionRow = table.getRow(3);
         sectionRow.getCell(0).setText("Section:");
         sectionRow.getCell(1).setText(propInfo.getSection());
         sectionRow.getCell(2).setText("Block/Square:");
         sectionRow.getCell(3).setText(propInfo.getBlock());
//         sectionRow.addNewTableCell().setText(propInfo.getPlat());

         XWPFTableRow parcelRow = table.getRow(4);
         parcelRow.getCell(0).setText("Parcel ID:");
         parcelRow.getCell(1).setText(order.getParcelId());
         parcelRow.getCell(2).setText("Subdivision:");
         parcelRow.getCell(3).setText(propInfo.getSubDiv());

         // Ninth Row: PUD/HOA Details
         XWPFTableRow pudRow = table.getRow(5);
         pudRow.getCell(0).setText("PUD/HOA:");
         pudRow.getCell(1).setText(propInfo.getPuHoa());
         CTTcPr cellPr = pudRow.getCell(1).getCTTc().addNewTcPr();
         cellPr.addNewGridSpan().setVal(BigInteger.valueOf(3)); // Merge 3 cells (1st + 2nd + 3rd columns)
    }

	@Override
	public boolean verifyAbstractDownloadCriteria(Order order) {
		boolean isEligible = true;
//		boolean isRunSheet= !order.getOrderRunSheet().isEmpty() && order.getOrderRunSheet().stream().anyMatch(OrderRunSheet::isVerified);
//		boolean isPropInfo= order.getOrderPropertyInfo()!=null && order.getOrderPropertyInfo().isVerified();
//		boolean isDeedInfo= !order.getOrderDeedInfo().isEmpty() && order.getOrderDeedInfo().stream().anyMatch(OrderDeedInfo::isVerified);
//		boolean isMortgage= !order.getOrderMortgageInfo().isEmpty() && order.getOrderMortgageInfo().stream().anyMatch(OrderMortgageInfo::isVerified);
//		boolean isTitle= !order.getOrderChainOfTitle().isEmpty() && order.getOrderChainOfTitle().stream().anyMatch(OrderChainOfTitle::isVerified);
//		boolean isJudgLiens= !order.getOrderJudgLiens().isEmpty() && order.getOrderJudgLiens().stream().anyMatch(OrderJudgLiens::isVerified);
//		boolean isCrAddl= !order.getOrderCRs().isEmpty()&&order.getOrderCRs().stream().anyMatch(OrderCRs::isVerified)&&order.getOrderAddlInfo()!=null&& order.getOrderAddlInfo().isVerified();
//		boolean isTax= !order.getOrderTaxAssesments().isEmpty() && order.getOrderTaxAssesments().stream().anyMatch(OrderTaxAssesment::isVerified);
		
		boolean isRunSheet = order.getOrderRunSheet() == null 
		        || order.getOrderRunSheet().isEmpty() 
		        || order.getOrderRunSheet().stream().anyMatch(OrderRunSheet::isVerified);
		boolean isDeedInfo= order.getOrderDeedInfo() == null
				|| order.getOrderDeedInfo().isEmpty()
				|| order.getOrderDeedInfo().stream().anyMatch(OrderDeedInfo::isVerified);
		boolean isMortgage= order.getOrderMortgageInfo() == null
				|| order.getOrderMortgageInfo().isEmpty() 
				|| order.getOrderMortgageInfo().stream().anyMatch(OrderMortgageInfo::isVerified);
		boolean isTitle= order.getOrderChainOfTitle() == null
				|| order.getOrderChainOfTitle().isEmpty() 
				|| order.getOrderChainOfTitle().stream().anyMatch(OrderChainOfTitle::isVerified);
		boolean isJudgLiens= order.getOrderJudgLiens() == null 
				|| order.getOrderJudgLiens().isEmpty() 
				|| order.getOrderJudgLiens().stream().anyMatch(OrderJudgLiens::isVerified);
		boolean isCr= order.getOrderCRs() == null 
				|| order.getOrderCRs().isEmpty()
				|| order.getOrderCRs().stream().anyMatch(OrderCRs::isVerified);
		boolean isTax= order.getOrderTaxAssesments() == null
				|| order.getOrderTaxAssesments().isEmpty() 
				|| order.getOrderTaxAssesments().stream().anyMatch(OrderTaxAssesment::isVerified);
		boolean isPorpInsight= order.getPropertyInsight() == null
				|| order.getPropertyInsight().isEmpty()
				|| order.getPropertyInsight().stream().anyMatch(PropertyInsight::isVerified);
		boolean isAddlInfo= order.getOrderAddlInfo() == null || order.getOrderAddlInfo().isVerified();
		boolean isPropInfo= order.getOrderPropertyInfo() == null || order.getOrderPropertyInfo().isVerified();
		boolean isLegalInfo= order.getOrderLegalInfo() == null || order.getOrderLegalInfo().isVerified();
		
		logger.info("isRunSheet:"+ isRunSheet +" isPropInfo:"+isPropInfo+ " isDeedInfo:"+isDeedInfo+ " isMortgage:"+isMortgage+ " isLegalInfo:"+ isLegalInfo+
				" isTitle:"+isTitle+ " isJudgLiens:"+isJudgLiens +" isCr:"+isCr+ " isAddlInfo:"+isAddlInfo + " isTax:"+ isTax + " isPi:"+isPorpInsight ); 
		isEligible = isRunSheet && isPropInfo && isDeedInfo && isMortgage && isLegalInfo && isTitle && isJudgLiens && isCr && isAddlInfo && isTax;
		if(Long.valueOf(61L).equals(order.getState())) {
			isEligible = isEligible && isPropInfo;
		}
		logger.info("Abstract verification:: "+ isEligible);
		return isEligible;
	}

	@Override
	public List<Order> searchRushOrder(OrderModal order) {
		return searchOrderDao.searchRushOrder(order);
	}

	@Override
	public void updateOrderSearchLink(int orderId, OrderSearchLinks link) {
		 orderDao.updateOrderSearchLink(orderId, link);
	}

	@Override
	public void deleteOrderSearchLink(int orderId, OrderSearchLinks link) {
		orderDao.deleteOrderSearchLink(orderId, link);
	}

	@Override
	public void updateSplRequirements(int orderId, SpecialRequirement req) {
		orderDao.updateSplRequirements(orderId, req);
	}

	@Override
	public void deleteSplRequirement(int orderId, SpecialRequirement req) {
		orderDao.deleteSplRequirement(orderId, req);
	}

	@Override
	public void updatePipDtls(int orderId, OrderPIPDtls pip) {
		orderDao.updatePipDtls(orderId, pip);
	}

	@Override
	public void deletePipDtls(int orderId, OrderPIPDtls pip) {
		orderDao.deletePipDtls(orderId, pip);
	}

	@Override
	public void updateTaskDtls(int orderId, OrderTaskDtls task) {
		orderDao.updateTaskDtls(orderId, task);
	}

	@Override
	public void deleteTaskDtls(int orderId, OrderTaskDtls task) {
		orderDao.deleteTaskDtls(orderId, task);
	}

	@Override
	public void updateQueryInvDtls(int orderId, OrderQueryInvDtls query) {
		orderDao.updateQueryInvDtls(orderId, query);
	}

	@Override
	public void deleteQueryInvDtls(int orderId, OrderQueryInvDtls query) {
		orderDao.deleteQueryInvDtls(orderId, query);
	}

	@Override
	public void updateAddlCostDtls(int orderId, OrderAdditionalCosts cost) {
		orderDao.updateAddlCostDtls(orderId, cost);
	}

	@Override
	public void deleteAddlCostDtls(int orderId, OrderAdditionalCosts cost) {
		orderDao.deleteAddlCostDtls(orderId, cost);
	}

	@Override
	public void verifyOrderInvoice(Order order) {
		orderDao.verifyOrderInvoice(order);
	}

	@Override
	public void updateOrderInvoiceComments(int orderId, InvoiceComments invoiceComments) {
		String commentText = invoiceComments.getComments();
		if (commentText != null) {
			String[] lines = commentText.split("\\r?\\n"); // Split into lines
			// Trim spaces from each line
			for (int i = 0; i < lines.length; i++) {
				lines[i] = lines[i].trim();
			}
			String cleanedComment = String.join("\n", lines); // Join lines back with single newline
			invoiceComments.setComments(cleanedComment);
			logger.info("Enriched the comments text");
		}
		orderDao.updateOrderInvoiceComments(orderId, invoiceComments);
	}

	@Override
	public void updateOrderComments(int orderId, OrderComments orderComments) {
		String commentText = orderComments.getComments();
		if (commentText != null) {
			String[] lines = commentText.split("\\r?\\n"); // Split into lines
			// Trim spaces from each line
			for (int i = 0; i < lines.length; i++) {
				lines[i] = lines[i].trim();
			}
			String cleanedComment = String.join("\n", lines); // Join lines back with single newline
			orderComments.setComments(cleanedComment);
			logger.info("Enriched the comments text");
		}
		orderDao.updateOrderComments(orderId, orderComments);
	}

	@Override
	public List<Map<String, Object>> getStatusWiseOrders(String status, Long stateCd, Long countyCd) {
		List<Order> orders =  orderDao.getAllOrders();
		
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        String roles = authentication.getAuthorities().stream()
                .map(GrantedAuthority::getAuthority)
                .collect(Collectors.joining(", "));
		
        logger.info("Before calclating the queue time");
        setQTime(orders);
		
		Map<String, List<Order>> ordersMap =  orders.stream().collect(Collectors.groupingBy(Order::getStatus));

		logger.info("Applying the filters if any for the status:"+ status);
		List<Order> filteredOrders = ordersMap.get(status);
	
        if (stateCd != null) {
            filteredOrders = filteredOrders.stream()
                    .filter(o -> Objects.equals(stateCd, o.getState()))
                    .collect(Collectors.toList());
        }
        if (countyCd != null) {
            filteredOrders = filteredOrders.stream()
                    .filter(o -> Objects.equals(countyCd, o.getCounty()))
                    .collect(Collectors.toList());
        }

		List<Map<String, Object>> tabs = new ArrayList<>();
	    tabs.add(tab("Open", "Open Orders", "Open", ordersMap.get("Open")));
	    tabs.add(tab("Process", "In Process", "Process", ordersMap.get("Process")));
	    tabs.add(tab("To_be_proof", "To Be Proof", "To be proof", ordersMap.get("To be proof")));
	    tabs.add(tab("Wait_Judg", "Waiting for Judgment", "Wait Judgment", ordersMap.get("Wait Judgment")));
	    tabs.add(tab("Abstract", "Abstract Orders", "Abstract", ordersMap.get("Abstract")));
	    tabs.add(tab("Abst_proof", "Abstract Proof", "Abstract Proof", ordersMap.get("Abstract Proof")));
	    tabs.add(tab("Copies", "Copies", "Copies", ordersMap.get("Copies")));
	    tabs.add(tab("Taxes", "Taxes", "Taxes", ordersMap.get("Taxes")));
	    tabs.add(tab("Judg_ordered", "Judgment Ordered", "Judgment Ordered", ordersMap.get("Judgment Ordered")));
	    tabs.add(tab("Judg_rcvd", "Judgment Received", "Judgment Received", ordersMap.get("Judgment Received")));
	    tabs.add(tab("Move_to_ce", "Move to CE", "Move to CE", ordersMap.get("Move to CE")));
	    tabs.add(tab("Rcvd", "Received Orders", "Received", ordersMap.get("Received")));
	    
	    if(roles.contains("ROLE_MANAGER")) {
	    	tabs.add(tab("Completed", "Completed", "Completed", ordersMap.get("Completed")));
		    tabs.add(tab("Sent", "Sent Orders", "Sent", ordersMap.get("Sent")));
		    tabs.add(tab("Addl_info", "Additional Info", "Additional Info", ordersMap.get("Additional Info")));
		    tabs.add(tab("Fee_approval", "Fee Approval", "Fee Approval", ordersMap.get("Fee Approval")));
		    tabs.add(tab("Cancelled", "Cancelled", "Cancelled", ordersMap.get("Cancelled")));
	    } else {
	    	logger.info("Excluding few of status orders as user is not having the MANAGER role");
	    }
	    
	    // update filtered tab
        for (Map<String, Object> tab : tabs) {
            if (tab.get("status").equals(status)) {
                tab.put("orders",filteredOrders);
            }
        }
		
		return tabs;
	}
	
	private Map<String, Object> tab(String id, String title, String statusCode, List<Order> orders) {
	    Map<String, Object> map = new HashMap<>();
	    map.put("id", id);
	    map.put("title", title);
	    map.put("status", statusCode);
	    map.put("orders", orders);
	    return map;
	}

	@Override
	public void deleteOrderInvoiceComments(int orderId, InvoiceComments invoiceComments) {
		orderDao.deleteOrderInvoiceComments(orderId, invoiceComments);
	}

	@Override
	public void deleteOrderComments(int orderId, OrderComments orderComments) {
		orderDao.deleteOrderComments(orderId, orderComments);
	}

	@Override
	public void updateOrderLegalInfo(int orderId, OrderLegalInfo legalInfo) {
		orderDao.updateOrderLegalInfo(orderId, legalInfo);
	}

	@Override
	public void verifyOrderLegalInfo(int orderId, boolean verifyFlag) {
		orderDao.verifyOrderLegalInfo(orderId, verifyFlag);
	}

	@Override
	public void updateOrderClosingUpdate(int orderId, ClosingUpdate clud, boolean isSplReq, boolean isComments, boolean isVerification) {
		orderDao.updateOrderClosingUpdate(orderId, clud, isSplReq, isComments, isVerification);
	}

	@Override
	public void updateOrderClosingUpdateInstDtls(int orderId, ClosingUpdateInstDtls cludInstDtls) {
		orderDao.updateOrderClosingUpdateInstDtls(orderId, cludInstDtls.getClosingUpdate().getId(), cludInstDtls);
	}


	@Override
	public void updateOrderTaxDetials(int orderId, TaxDetails taxDtls, boolean isSplReq, boolean isVerification, boolean  isComments) {
		orderDao.updateOrderTaxDetials(orderId, taxDtls, isSplReq, isVerification, isComments);
	}

	@Override
	public boolean isClosingUpdateAbstractDownload(int orderId) {
		Order order = getOrderDetails(orderId);
		boolean isEligible = true;
		boolean isRunSheet= !order.getOrderRunSheet().isEmpty() && order.getOrderRunSheet().stream().allMatch(OrderRunSheet::isVerified);
		boolean isClud= order.getClosingUpdate()!=null && order.getClosingUpdate().isVerified();
		boolean isTax= order.getTaxDtls()!=null && order.getTaxDtls().isVerified();
		
		isEligible = isRunSheet && isClud && isTax;
		logger.info("Closing Update Abstract verification:: "+ isEligible);
		return isEligible;
	}

	@Override
	public String downloadClosingUpdateAbstract(int orderId) {
		Order order = getOrderDetails(orderId);
		logger.info("gnReportPath: "+ gnReportPath);
		
		String fileName=gnReportPath+ order.getCustRefNo() +"_closing_update.docx";
		try {
			OrderManagementUtils.generateClosingUpdateReport(order, fileName);
		} catch (Exception e) {
			logger.error("Exception while genertaing the report");
			logger.error(e);
		}
		return fileName;
	}

	@Override
	public String downloadGeneralOrderAbstract(int orderId) {
		Order order = getOrderDetails(orderId);
		String fileName=gnReportPath+ order.getCustRefNo() +"_abstract_report.docx";
		try {
			OrderManagementUtils.generateAbstractReport(order, fileName);
		} catch (Exception e) {
			logger.error("Exception while generating the general report: ", e);
		}
		return fileName;
	}
	
	@Override
	public String downloadOrderCe(int orderId, int ceId) {
		Order order = getOrderDetails(orderId);
		OrderCEDtls ce = order.getOrderCeDtls()
		        .stream()
		        .filter(c -> c.getId() == ceId)
		        .findFirst()
		        .orElse(null);
		
		String fileName= gnReportPath + order.getOrderRefNo() +"_ce.docx";
		String template = gnTemplatePath + buildTemplateName(ce.getProductType());
		try {
			OrderManagementUtils.generateOrderCe(order, ce, fileName, template);
		} catch (Exception e) {
			logger.error("Exception while generating the ce document: ", e);
		}
		
		return fileName;
	}
	
	public static String buildTemplateName(String input) {

	    List<String> validValues = Arrays.asList(
	            "Current Owner Search",
	            "Two Owner Search",
	            "Fore Closure Search",
	            "Document Retrieval",
	            "Full Search"
	    );

	    if (input == null || !validValues.contains(input)) {
	        return "current_owner_search_ce.docx";
	    }

	    return input.trim()
	            .toLowerCase()
	            .replaceAll("\\s+", "_")
	            + "_ce.docx";
	}

	@Override
	public void downloadOrderInvoice(int orderId, String filePath) {
		Order order = getOrderDetails(orderId);
		try {
			OrderManagementUtils.generateOrderInvoice(order, filePath);
		} catch (Exception e) {
			logger.error("Exception while generating the invoice: ", e);
		}
	}

	@Override
	public List<CommentWrapper> mergeAndSortComments(Order order) {
		List<CommentWrapper> allComments = new ArrayList<>();
        
        // Add PIP comments (msgFromClient and closingComments)
        if (order.getOrderPIPDtls() != null) {
            for (OrderPIPDtls pip : order.getOrderPIPDtls()) {
                // Add client message
                if (pip.getMsgFromClient() != null && !pip.getMsgFromClient().trim().isEmpty()) {
                    allComments.add(new CommentWrapper(
                        pip.getId(),
                        pip.getMsgFromClient(),
                        pip.getCreatedBy(),
                        pip.getCreatedTs(),
                        "PIP_CLIENT"
                    ));
                }
                
                // Add closing comments
                if (pip.getClosingComments() != null && !pip.getClosingComments().trim().isEmpty()) {
                    allComments.add(new CommentWrapper(
                        pip.getId(),
                        pip.getClosingComments(),
                        pip.getCreatedBy(),
                        pip.getCreatedTs(),
                        "PIP_CLOSING"
                    ));
                }
            }
        }
        
        // Add Order Comments
        if (order.getOrderComments() != null) {
            for (OrderComments comment : order.getOrderComments()) {
                allComments.add(new CommentWrapper(
                    comment.getId(),
                    comment.getComments(),
                    comment.getCreatedBy(),
                    comment.getCreatedTs(),
                    "ORDER_COMMENT",
                    comment.getActionType()
                ));
            }
        }
        
        // Sort by date (oldest first)
        Collections.sort(allComments);
        
        return allComments;
	}

	@Override
	public void verifyPropertyInsight(int orderId, boolean verifyFlag) {
		orderDao.verifyPropertyInsight(orderId, verifyFlag);
		
	}

	@Override
	public void deletePropertyInsight(int orderId, PropertyInsight propertyInsight) {
		orderDao.deletePropertyInsight(orderId, propertyInsight);
		
	}

	@Override
	public void updatePropertyInsight(int orderId, PropertyInsight propertyInsight) {
		orderDao.updatePropertyInsight(orderId, propertyInsight);
	}

	@Override
	public void updateOrderPropInsightComments(int orderId, PropertyInsight propertyInsight) {
		orderDao.updateOrderPropInsightComments(orderId, propertyInsight.getComments());
		
	}

	
}
