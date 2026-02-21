package com.order.management.dao.impl;

import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;

import org.apache.log4j.Logger;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.util.StringUtils;

import com.order.management.dao.SearchOrderDao;
import com.order.management.dto.OrderModal;
import com.order.management.entity.Order;

@Repository
public class SearchOrderDaoImpl implements SearchOrderDao {
	
private static final Logger logger = Logger.getLogger(OrderDaoImpl.class);
	
	@Autowired
	SessionFactory sessionFactory;
	
	@PersistenceContext
	EntityManager entityManager;

	@SuppressWarnings("unchecked")
	@Override
	public List<Order> searchRushOrder(OrderModal order) {
		logger.info("Inside the searchRushOrder");
		
		StringBuilder sqlBuilder = new StringBuilder("SELECT * FROM GN_ORDER WHERE ORDER_CATEGORY='RUSH'");
		Map<String, Object> parameters = new HashMap<>();
		
		String state = order.getState();
		String county = order.getCounty();
		String status = order.getStatus();
		Date fromDt = order.getCreatedTs();
		Date toDt = order.getToDt();
		
		if(null != state && !state.isEmpty()) {
			sqlBuilder.append(" AND state LIKE :state");
            parameters.put("state", "%" + state + "%");
		}
		if(null != county && !county.isEmpty()) {
			sqlBuilder.append(" AND county LIKE :county");
            parameters.put("county", "%" + county + "%");
		}
		if(null != status && !status.isEmpty()) {
			sqlBuilder.append(" AND status LIKE :status");
            parameters.put("status", "%" + status + "%");
		}
		if(null != fromDt) {
			sqlBuilder.append(" AND created_ts >= :startDt");
            parameters.put("startDt", getStartDate(fromDt));
		}
		if (toDt != null) {
		    sqlBuilder.append(" AND created_ts <= :endDt");
		    parameters.put("endDt", getEndDate(toDt));
		}
		
		logger.info("Search SQL: "+ sqlBuilder.toString());
		logger.info("SQL Params: "+ parameters);
		
		Session currentSession = sessionFactory.getCurrentSession();
		EntityManager entityManager = currentSession.getEntityManagerFactory().createEntityManager();
		Query query = entityManager.createNativeQuery(sqlBuilder.toString(), Order.class);

        for (Map.Entry<String, Object> entry : parameters.entrySet()) {
            query.setParameter(entry.getKey(), entry.getValue());
        }
		return query.getResultList();
	}
	
	@SuppressWarnings("unchecked")
	@Override
	public List<Order> searchMatchingOrders(String orderRefNo, String custRefNo, String address, String state,
			String county, String borrowerName, String parcelId, String buyerName, Date fromDt, Date toDt) {
		
		Query query = buildNativeQuery(orderRefNo, custRefNo, address, state,
				county, borrowerName, parcelId, buyerName, fromDt, toDt);
		
		return query.getResultList();
	}
	
	public Query buildNativeQuery(String orderRefNo, String custRefNo, String address, String state,
			String county, String borrowerName, String parcelId, String buyerName, Date fromDt, Date toDt) {
		StringBuilder sqlBuilder = new StringBuilder("SELECT * FROM GN_ORDER WHERE 1=1");
		Map<String, Object> parameters = new HashMap<>();
		
		if(!StringUtils.isEmpty(orderRefNo)) {
			sqlBuilder.append(" AND order_ref_no LIKE :orderRefNo");
            parameters.put("orderRefNo", "%" + orderRefNo + "%");
		}
		if(!StringUtils.isEmpty(custRefNo)) {
			sqlBuilder.append(" AND cust_ref_no LIKE :custRefNo");
            parameters.put("custRefNo", "%" + custRefNo + "%");
		}
		if(!StringUtils.isEmpty(address)) {
			sqlBuilder.append(" AND address LIKE :address");
            parameters.put("address", "%" + address + "%");
		}
		if(!StringUtils.isEmpty(state)) {
			sqlBuilder.append(" AND state LIKE :state");
            parameters.put("state", "%" + state + "%");
		}
		if(!StringUtils.isEmpty(county)) {
			sqlBuilder.append(" AND county LIKE :county");
            parameters.put("county", "%" + county + "%");
		}
		if(!StringUtils.isEmpty(borrowerName)) {
			sqlBuilder.append(" AND borrower_name LIKE :borrowerName");
            parameters.put("borrowerName", "%" + borrowerName + "%");
		}
		if(!StringUtils.isEmpty(parcelId)) {
			sqlBuilder.append(" AND parcel_id LIKE :parcelId");
            parameters.put("parcelId", "%" + parcelId + "%");
		}
		if(buyerName.length()>0) {
			sqlBuilder.append(" AND buyer_name LIKE :buyerName");
            parameters.put("buyerName", "%" + buyerName + "%");
		}
		
		if(null != fromDt) {
			sqlBuilder.append(" AND created_ts >= :startDt");
            parameters.put("startDt", getStartDate(fromDt));
		}
		if (toDt != null) {
		    sqlBuilder.append(" AND created_ts <= :endDt");
		    parameters.put("endDt", getEndDate(toDt));
		}
		
		logger.info("Search SQL: "+ sqlBuilder.toString());
		
		Session currentSession = sessionFactory.getCurrentSession();
		EntityManager entityManager = currentSession.getEntityManagerFactory().createEntityManager();
		Query query = entityManager.createNativeQuery(sqlBuilder.toString(), Order.class);

        //Set the parameters
        for (Map.Entry<String, Object> entry : parameters.entrySet()) {
            query.setParameter(entry.getKey(), entry.getValue());
        }
		
		return query;
	}
	
	public Date getStartDate(Date startDt) {
		Calendar startCal = Calendar.getInstance();
		startCal.setTime(startDt);
		startCal.set(Calendar.HOUR_OF_DAY, 0);
		startCal.set(Calendar.MINUTE, 0);
		startCal.set(Calendar.SECOND, 0);
		startCal.set(Calendar.MILLISECOND, 0);
		return startCal.getTime();
	}
	
	public Date getEndDate(Date endDt) {
		Calendar endCal = Calendar.getInstance();
		endCal.setTime(endDt);
		endCal.set(Calendar.HOUR_OF_DAY, 23);
		endCal.set(Calendar.MINUTE, 59);
		endCal.set(Calendar.SECOND, 59);
		endCal.set(Calendar.MILLISECOND, 999);
		return endCal.getTime();
	}
}
