package com.order.management.service;

import java.util.List;
import java.util.Map;

import com.order.management.dto.CommentWrapper;
import com.order.management.dto.OrderModal;
import com.order.management.entity.ClosingUpdate;
import com.order.management.entity.ClosingUpdateInstDtls;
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
import com.order.management.entity.OrderQueryInvDtls;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.OrderSearchLinks;
import com.order.management.entity.OrderTaskDtls;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.OrderUserActions;
import com.order.management.entity.PropertyInsight;
import com.order.management.entity.SpecialRequirement;
import com.order.management.entity.TaxDetails;

public interface OrderService {

	public Map<String, List<Order>> getOrders();

	public void saveOrder(Order order);
	public void updateSplRequirements(int orderId, SpecialRequirement req);
	public void deleteSplRequirement(int orderId, SpecialRequirement req);
	public void updatePipDtls(int orderId, OrderPIPDtls pip);
	public void deletePipDtls(int orderId, OrderPIPDtls pip);
	public void updateTaskDtls(int orderId, OrderTaskDtls task);
	public void deleteTaskDtls(int orderId, OrderTaskDtls task);
	public void updateQueryInvDtls(int orderId, OrderQueryInvDtls pip);
	public void deleteQueryInvDtls(int orderId, OrderQueryInvDtls pip);
	public void updateAddlCostDtls(int orderId, OrderAdditionalCosts pip);
	public void deleteAddlCostDtls(int orderId, OrderAdditionalCosts pip);
	
	public void updateOrder(Order order);
	public void updateOrderSearchLink(int orderId, OrderSearchLinks link);
	public void deleteOrderSearchLink(int orderId, OrderSearchLinks link);
	public void updateWorkSheet(Order order);
	public void updateRunSheet(int orderId, boolean isAddrChanged, OrderRunSheet order);
	public void deleteRunSheet(int orderId, OrderRunSheet order);
	public void updatePropertyInfo(Order order);
	public void updateOrderInvoice(int orderId, OrderInvoice invoice);
	public void updateCEDtls(int orderId, OrderCEDtls ceDtls);
	public void deleteCEDtls(int orderId, OrderCEDtls ceDtls);
	
	public Order getOrderDetails(int orderId);
	public Map<String, List<Order>> searchMatchingOrders(OrderModal order);
	public Map<String, List<String>> loadStatesAndCounty();
	
	public void verifyRunSheet(int orderId, boolean verifyFlag);
	public void verifyPropertyInfo(int orderId, boolean verifyFlag);
	public void updateOrderDeedInfo(int orderId, OrderDeedInfo deedInfo);
	public void verifyOrderDeedInfo(int orderId, boolean verifyFlag);
	public void updateOrderMortgageInfo(int orderId, OrderMortgageInfo mortgageInfo);
	public void verifyOrderMortgageInfo(int orderId, boolean verifyFlag);
	public void updateOrderLegalInfo(int orderId, OrderLegalInfo legalInfo);
	public void verifyOrderLegalInfo(int orderId, boolean verifyFlag);
	public void updateOrderChainOfTitle(int orderId, OrderChainOfTitle title);
	public void verifyOrderChainOfTitle(int orderId, boolean verifyFlag);
	public void updateOrderJudgments(int orderId, OrderJudgLiens judgment);
	public void updateOrderJudgCaseDtls(int orderId, int judgId, JudgmentCase judgCaseDtls);
	public void verifyOrderJudgments(int orderId, boolean verifyFlag);
	public void updateOrderCRs(int orderId, OrderCRs cr);
	public void verifyOrderCRs(int orderId, boolean verifyFlag);
	public void updateOrderAdditionalInfo(int orderId, OrderAdditionalInfo addlData);
	public void verifyOrderAdditionalInfo(int orderId, boolean verifyFlag);
	public void updateOrderTax(int orderId, OrderTaxAssesment tax);
	public void verifyOrderTax(int orderId, boolean verifyFlag);
	public void verifyOrderInvoice(Order order);
	
	public void saveUserAction(int orderId, OrderUserActions userAction);
	public List<Order> getUserWorkStatus(String user);
	public List<CommentWrapper> mergeAndSortComments(Order order);
	
	public boolean verifyAbstractDownloadCriteria(Order order);
	public void downloadOrderAbstractReport(int orderId, String filePath);
	public void downloadOrderInvoice(int orderId, String filePath);
	public String downloadOrderCe(int orderId, int ceId);

	public List<Order> searchRushOrder(OrderModal order);
	public List<Map<String, Object>> getStatusWiseOrders(String status, Long stateCd, Long countyCd);
	
	public void updateOrderInvoiceComments(int orderId, InvoiceComments invoiceComments);
	public void deleteOrderInvoiceComments(int orderId, InvoiceComments invoiceComments);
	
	public void updateOrderComments(int orderId, OrderComments orderComments);
	public void deleteOrderComments(int orderId, OrderComments orderComments);
	
	public void updateOrderClosingUpdate(int orderId, ClosingUpdate clud, boolean isSplReq, boolean isComments, boolean isVerification);
	public void updateOrderClosingUpdateInstDtls(int orderId, ClosingUpdateInstDtls cludInstDtls);
	public void updateOrderTaxDetials(int orderId, TaxDetails taxDtls, boolean isSplReq, boolean isVerification, boolean  isComments);
	public boolean isClosingUpdateAbstractDownload(int orderId);
	public String downloadClosingUpdateAbstract(int orderId);
	public String downloadGeneralOrderAbstract(int orderId);
	
	public void verifyPropertyInsight(int orderId, boolean verifyFlag);
	public void deletePropertyInsight(int orderId, PropertyInsight propertyInsight);
	public void updatePropertyInsight(int orderId, PropertyInsight propertyInsight);
	public void updateOrderPropInsightComments(int orderId, PropertyInsight propertyInsight);
	
//	void rebuildJudgmentsCaseDtls(Order order, List<String> caseTypes);
}
