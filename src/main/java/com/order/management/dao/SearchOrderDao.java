package com.order.management.dao;

import java.util.Date;
import java.util.List;

import com.order.management.entity.Order;
import com.order.management.model.OrderModal;

public interface SearchOrderDao {
	
	public List<Order> searchMatchingOrders(String orderRefNo, String custRefNo,
			String address, String state, String county, String borrowerName,
			String parcelId, String BuyerName, Date fromDt, Date toDt);
	public List<Order> searchRushOrder(OrderModal order);
}
