package com.order.management.dao;

import java.util.List;

import com.order.management.entity.Order;
import com.order.management.entity.OrderAdditionalInfo;
import com.order.management.entity.OrderCEDtls;
import com.order.management.entity.OrderCRs;
import com.order.management.entity.OrderChainOfTitle;
import com.order.management.entity.OrderDeedInfo;
import com.order.management.entity.OrderInvoice;
import com.order.management.entity.OrderJudgLiens;
import com.order.management.entity.OrderMortgageInfo;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.OrderUserActions;
import com.order.management.entity.States;
import com.order.management.entity.User;

public interface OrderDAO {
	
	public List<Order> getAllOrders();
	public void saveOrder(Order order);
	public void updateOrder(Order order);
	public void updateWorkSheet(Order order);
	public void updateRunSheet(int orderId, OrderRunSheet orderRunSheet);
	public void deleteRunSheet(int orderId, OrderRunSheet orderRunSheet);
	public void updatePropertyInfo(Order order);
	
	public Order getOrderById(int id);
	public List<Order> searchMatchingOrders(String orderRefNo, String custRefNo,
			String address, String state, String country, String borrowerName,
			String parcelId, String BuyerName);
	public List<States> featchAllStateCoounty();
	public void updateOrderInvoce(int orderId, OrderInvoice invoice);
	public void updateCEDtls(int orderId, OrderCEDtls ceDtls);
	
	public void verifyRunSheet(int orderId, boolean verifyFlag);
	public void verifyPropertyInfo(int orderId, boolean verifyFlag);
	public void updateOrderDeedInfo(int orderId, OrderDeedInfo deedInfo);
	public void verifyOrderDeedInfo(int orderId, boolean verifyFlag);
	public void updateOrderMortgageInfo(int orderId, OrderMortgageInfo mortgageInfo);
	public void verifyOrderMortgageInfo(int orderId, boolean verifyFlag);
	public void updateOrderChainOfTitle(int orderId, OrderChainOfTitle title);
	public void verifyOrderChainOfTitle(int orderId, boolean verifyFlag);
	public void updateOrderJudgments(int orderId, OrderJudgLiens judgment);
	public void verifyOrderJudgments(int orderId, boolean verifyFlag);
	public void updateOrderCRs(int orderId, OrderCRs cr);
	public void verifyOrderCRs(int orderId, boolean verifyFlag);
	public void updateOrderAdditionalInfo(int orderId, OrderAdditionalInfo addlData);
	public void verifyOrderAdditionalInfo(int orderId, boolean verifyFlag);
	public void updateOrderTax(int orderId, OrderTaxAssesment tax);
	public void verifyOrderTax(int orderId, boolean verifyFlag);
	
	public void saveUserAction(int orderId, OrderUserActions userAction);
	public List<Order> getUserWorkStatus(String user);
}
