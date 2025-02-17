package com.order.management.dao;

import java.time.LocalDateTime;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.persistence.criteria.CriteriaBuilder;
import javax.persistence.criteria.CriteriaQuery;
import javax.persistence.criteria.Root;

import org.apache.log4j.Logger;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Repository;
import org.springframework.util.StringUtils;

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
import com.order.management.entity.OrderGeneralChk;
import com.order.management.entity.OrderInvoice;
import com.order.management.entity.OrderJLChk;
import com.order.management.entity.OrderJudgLiens;
import com.order.management.entity.OrderMortgageInfo;
import com.order.management.entity.OrderPIPDtls;
import com.order.management.entity.OrderPropertyInfo;
import com.order.management.entity.OrderQueryInvDtls;
import com.order.management.entity.OrderRequirements;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.OrderStatusHistory;
import com.order.management.entity.OrderTaskDtls;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.OrderTaxChk;
import com.order.management.entity.OrderUserActions;
import com.order.management.entity.OrderWorkSheet;
import com.order.management.entity.States;

@Repository 
public class OrderDaoImpl implements OrderDAO {
	
	private static final Logger logger = Logger.getLogger(OrderDaoImpl.class);
	
	@Autowired
	SessionFactory sessionFactory;
	
	@PersistenceContext
	EntityManager entityManager;
	
	@SuppressWarnings("unchecked")
	@Override
	public List<States> featchAllStateCoounty() {
		Session session = sessionFactory.getCurrentSession();
		CriteriaBuilder cb = session.getCriteriaBuilder();
		CriteriaQuery <States> cq = cb.createQuery(States.class);
		Root <States> root = cq.from(States.class);
		cq.select(root);
		Query query = session.createQuery(cq);
		return query.getResultList();
	}
	
	@SuppressWarnings("unchecked")
	@Override
	public List<Order> getAllOrders() {
		Session session = sessionFactory.getCurrentSession();
		CriteriaBuilder cb = session.getCriteriaBuilder();
		CriteriaQuery <Order> cq = cb.createQuery(Order.class);
		Root <Order> root = cq.from(Order.class);
		cq.select(root);
		Query query = session.createQuery(cq);
		return query.getResultList();
	}

	@Override
	public void saveOrder(Order order) {
		Session currentSession = sessionFactory.getCurrentSession();
		
		OrderStatusHistory statusHis = new OrderStatusHistory();
		statusHis.setCreatedBy(order.getCreatedBy());
		statusHis.setCreatedTs(order.getCreatedTs());
		statusHis.setFromStatus(order.getStatus());
		statusHis.setToStatus(order.getStatus());
		order.addStatusHistory(statusHis);
		
		currentSession.merge(order);
	}
	
	@Override
	public void updateOrder(Order order) {
		Order orderEntity = entityManager.find(Order.class, order.getId());
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new  Date();
		
		orderEntity.setPropertyType(order.getPropertyType());
		orderEntity.setBorrowerName(order.getBorrowerName());
		orderEntity.setDesiredEffDt(order.getDesiredEffDt());
		orderEntity.setReceivedMode(order.getReceivedMode());
		orderEntity.setSentDt(order.getSentDt());
		orderEntity.setSentMode(order.getSentMode());
		orderEntity.setDueDt(order.getDueDt());
		orderEntity.setSplReq(order.getSplReq());
		orderEntity.setFilePath(order.getFilePath());
		orderEntity.setNotes(order.getNotes());
		
		if(!order.getStatus().equals(orderEntity.getStatus())) {
			logger.info("Order with the ID "+ order.getId()+  "status got changed to "+order.getStatus());
			OrderStatusHistory statusHis = new OrderStatusHistory();
			statusHis.setCreatedBy(loggedInUser);
			statusHis.setCreatedTs(new Date());
			statusHis.setFromStatus(orderEntity.getStatus());
			statusHis.setToStatus(order.getStatus());
			orderEntity.addStatusHistory(statusHis);
		}
		orderEntity.setStatus(order.getStatus());
		
		OrderGeneralChk genChk = order.getOrderGeneralChecks();
		OrderGeneralChk genChkEntity = orderEntity.getOrderGeneralChecks();
		if(null == genChkEntity) {
			orderEntity.setOrderGeneralChecks(order.getOrderGeneralChecks()); //new child entry
		} else {
			genChkEntity.setAddlInfo(genChk.isAddlInfo());
			genChkEntity.setBookSearch(genChk.isBookSearch());
			genChkEntity.setBorrowerNotInTitle(genChk.isBorrowerNotInTitle());
			genChkEntity.setBuyImgInhouse(genChk.isBuyImgInhouse());
			genChkEntity.setContinuation(genChk.isContinuation());
			genChkEntity.setCopiesDownload(genChk.isCopiesDownload());
			genChkEntity.setDateTrace(genChk.isDateTrace());
			genChkEntity.setDevSearch(genChk.isDevSearch());
			genChkEntity.setNoOpenMortgage(genChk.isNoOpenMortgage());
			genChkEntity.setPaidInsite(genChk.isPaidInsite());
			genChkEntity.setPasswordBusy(genChk.isPasswordBusy());
			genChkEntity.setPending(genChk.isPending());
			genChkEntity.setPrevSearched(genChk.isPrevSearched());
			genChkEntity.setProblematicFile(genChk.isProblematicFile());
			genChkEntity.setReProcess(genChk.isReProcess());
			genChkEntity.setSiteDown(genChk.isSiteDown());
			genChkEntity.setSubscription(genChk.isSubscription());
			genChkEntity.setTitlePoint(genChk.isTitlePoint());
			genChkEntity.setTitlePolicy(genChk.isTitlePolicy());
			genChkEntity.setTroubleToCompleteInhouse(genChk.isTroubleToCompleteInhouse());
		}
		
		
		OrderJLChk jlChk = order.getOrderJLChecks();
		OrderJLChk jlChkEntity = orderEntity.getOrderJLChecks();
		if(null == jlChkEntity) {
			orderEntity.setOrderJLChecks(jlChk);
		} else {
			jlChkEntity.setCopies(jlChk.isCopies());
			jlChkEntity.setJlReview(jlChk.isJlReview());
			jlChkEntity.setJudChkd(jlChk.isJudChkd());
			jlChkEntity.setJudDl(jlChk.isJudDl());
			jlChkEntity.setJudgeSiteDown(jlChk.isJudgeSiteDown());
			jlChkEntity.setFcl(jlChk.isFcl());
			jlChkEntity.setFtl(jlChk.isFtl());
			jlChkEntity.setOrderJudgement(jlChk.isOrderJudgement());
			jlChkEntity.setPiCjSc(jlChk.isPiCjSc());
			jlChkEntity.setTideland(jlChk.isTideland());
		}
		
		OrderTaxChk taxChk = order.getOrderTaxChecks();
		OrderTaxChk taxChkEntity = orderEntity.getOrderTaxChecks();
		if(null == taxChkEntity) {
			orderEntity.setOrderTaxChecks(taxChk);
		} else {
			taxChkEntity.setCallCopies(taxChk.isCallCopies());
			taxChkEntity.setCallTaxes(taxChk.isCallTaxes());
			taxChkEntity.setDownload(taxChk.isDownload());
			taxChkEntity.setEmailSent(taxChk.isEmailSent());
			taxChkEntity.setPartialWork(taxChk.isPartialWork());
			taxChkEntity.setTaxCertificate(taxChk.isTaxCertificate());
			taxChkEntity.setTaxEntered(taxChk.isTaxEntered());
			taxChkEntity.setTaxSiteDown(taxChk.isTaxSiteDown());
		}
		
		OrderRequirements req = order.getOrderRequirements();
		OrderRequirements reqEntity = orderEntity.getOrderRequirements();
		if(reqEntity == null) {
			req.setCreatedBy(loggedInUser);
			req.setCreatedTs(timeNow);
			orderEntity.setOrderRequirements(req);
		} else {
			reqEntity.setBankruptcy(req.getBankruptcy());
			reqEntity.setCrRow(req.getCrRow());
			reqEntity.setDeed24MonthCot(req.getDeed24MonthCot());
			reqEntity.setEstateSearch(req.getEstateSearch());
			reqEntity.setJudgments(req.getJudgments());
			reqEntity.setMortgageAssocDocs(req.getMortgageAssocDocs());
			reqEntity.setPatriot(req.getPatriot());
			reqEntity.setPlatMap(req.getPlatMap());
			reqEntity.setPudHoa(req.getPudHoa());
			reqEntity.setTaxes(req.getTaxes());
			
			reqEntity.setModifiedBy(loggedInUser);
			reqEntity.setModifiedTs(timeNow);
		}
		
		List<OrderAdditionalCosts> addlCosts = order.getOrderAddlCosts();
		List<OrderAdditionalCosts> addlCostsEntity = orderEntity.getOrderAddlCosts();
		if(addlCostsEntity.isEmpty()) {
			for(OrderAdditionalCosts addlCost: addlCosts) {
				orderEntity.addAdditionalCost(addlCost);
			}
		} else {
			for(OrderAdditionalCosts addlCost: addlCosts) {
				if(addlCost.getId() == 0) {
					orderEntity.addAdditionalCost(addlCost);
				} else {
					addlCostsEntity.stream()
								   .filter(addlCostEntity -> addlCostEntity.getId()== addlCost.getId())
								   .findFirst()
								   .ifPresent(addlCostEntity -> {
									   addlCostEntity.setCostDesc(addlCost.getCostDesc());
									   addlCostEntity.setCost(addlCost.getCost());
									   addlCostEntity.setCopies(addlCost.getCopies());
								   });
				}
			}
		}
		
		List<OrderPIPDtls> pipDtls = order.getOrderPIPDtls();
		List<OrderPIPDtls> pipDtlsEntity = orderEntity.getOrderPIPDtls();
		if(pipDtlsEntity.isEmpty()) {
			for(OrderPIPDtls pip : pipDtls) {
				orderEntity.addPipDtls(pip);
			}
		} else {
			for(OrderPIPDtls pip: pipDtls) {
				if(pip.getId() == 0) {
					orderEntity.addPipDtls(pip);
				} else {
					pipDtlsEntity.stream()
								 .filter(pipEntity -> pipEntity.getId() == pip.getId())
								 .findFirst()
								 .ifPresent(pipEntity -> {
									 pipEntity.setIssueType(pip.getIssueType());
									 pipEntity.setStatus(pip.getStatus());
									 pipEntity.setSubject(pip.getSubject());
									 pipEntity.setModifiedBy(pip.getModifiedBy());
									 pipEntity.setModifiedTs(pip.getModifiedTs());
								 });
				}
			}
		}
		
		List<OrderQueryInvDtls> queryInvDtls = order.getOrderQueryInvDtls();
		List<OrderQueryInvDtls> queryInvDtlsEntity = orderEntity.getOrderQueryInvDtls();
		if(queryInvDtlsEntity.isEmpty()) {
			for(OrderQueryInvDtls query: queryInvDtls) {
				orderEntity.addQueryInvDtls(query);
			}
		} else {
			for(OrderQueryInvDtls query: queryInvDtls) {
				if(query.getId()==0) {
					orderEntity.addQueryInvDtls(query);
				} else {
					queryInvDtlsEntity.stream()
									  .filter(queryEntity -> queryEntity.getId() == query.getId())
									  .findFirst()
									  .ifPresent(queryEntity -> {
										  queryEntity.setQueryDesc(query.getQueryDesc());
										  queryEntity.setQueryType(query.getQueryType());
										  queryEntity.setModifiedBy(query.getModifiedBy());
										  queryEntity.setModifiedTs(query.getModifiedTs());
									  });
				}
			}
		}
		
		List<OrderTaskDtls> taskDtls = order.getOrderTaskDtls();
		List<OrderTaskDtls> taskDtlsEntity = orderEntity.getOrderTaskDtls();
		if(taskDtlsEntity.isEmpty()) {
			for(OrderTaskDtls task: taskDtls) {
				orderEntity.addTaskDtls(task);
			}
		} else {
			for(OrderTaskDtls task: taskDtls) {
				if(task.getId() == 0) {
					orderEntity.addTaskDtls(task);
				} else {
					taskDtlsEntity.stream()
								  .filter(taskEntity -> taskEntity.getId() == task.getId())
								  .findFirst()
								  .ifPresent(taskEntity -> {
								  		taskEntity.setCategory(task.getCategory());
								  		taskEntity.setStatus(task.getStatus());
								  		taskEntity.setTaskDesc(task.getTaskDesc());
								  		taskEntity.setCompletedBy(task.getCompletedBy());
								  		taskEntity.setCompletedTs(task.getCompletedTs());
								  });
				}
			}
		}
		
		List<OrderComments> comments = order.getOrderComments();
		List<OrderComments> commentsEntity = orderEntity.getOrderComments();
		if(commentsEntity.isEmpty()) {
			comments.forEach(comment -> orderEntity.addComments(comment));
		} else {
			for(OrderComments comment: comments) {
				if(comment.getId()==0) {
					orderEntity.addComments(comment);
				} else {
					commentsEntity.stream()
								  .filter(ce -> ce.getId() == comment.getId())
								  .findFirst()
								  .ifPresent(ce -> {
									  ce.setComments(comment.getComments());
								  });
				}
			}
		}
		
		List<OrderCEDtls> ceDtls = order.getOrderCeDtls();
		List<OrderCEDtls> ceDtlsEn = orderEntity.getOrderCeDtls();
		if(ceDtlsEn.isEmpty()) {
			ceDtls.forEach(ceDtl -> {
				ceDtl.setCreatedTs(timeNow);
				ceDtl.setCreatedBy(loggedInUser);
				orderEntity.addCEDtls(ceDtl);
			});
		} else {
			for(OrderCEDtls ce: ceDtls) {
				if(ce.getId()==0) {
					ce.setCreatedTs(timeNow);
					ce.setCreatedBy(loggedInUser);
					orderEntity.addCEDtls(ce);
				} else {
					ceDtlsEn.stream()
							.filter(c -> c.getId()==ce.getId())
							.findFirst()
							.ifPresent(ceEn -> {
								ceEn.setBorrowerName(ce.getBorrowerName());
								ceEn.setBuyerName(ce.getBuyerName());
								ceEn.setClientOrderType(ce.getClientOrderType());
								ceEn.setCreatedBy(loggedInUser);
								ceEn.setCreatedTs(ce.getCreatedTs());
								ceEn.setLaName(ce.getLaName());
								ceEn.setLaOrderType(ce.getLaOrderType());
								ceEn.setNeedDt(ce.getNeedDt());
								ceEn.setNoAddr(ce.isNoAddr());
								ceEn.setParcelId(ce.getParcelId());
								ceEn.setQueryEmailId(ce.getQueryEmailId());
								ceEn.setRush(ce.isRush());
								ceEn.setSendTs(ce.getSendTs());
								ceEn.setTownShip(ce.getTownShip());
							});
				}
			}
		}
		
		OrderInvoice invoice = order.getOrderInvoice();
		OrderInvoice invoiceEn = orderEntity.getOrderInvoice();
		if(null != invoice && !invoice.getInvoiceComments().isEmpty()) {
			if(null != invoiceEn) {
				List<InvoiceComments> invoiceComments =  invoice.getInvoiceComments();
				List<InvoiceComments> invoiceCommentsEn =  invoiceEn.getInvoiceComments();
				
				if(invoiceCommentsEn.isEmpty()) {
					invoiceComments.forEach(comment -> {
						comment.setCreatedBy(loggedInUser);
						comment.setCreatedTs(timeNow);
						invoiceEn.addInvoiceComments(comment);
					});
				} else {
					for(InvoiceComments invoiceComment: invoiceComments) {
						if(invoiceComment.getId()==0) {
							invoiceComment.setCreatedBy(loggedInUser);
							invoiceComment.setCreatedTs(timeNow);
							invoiceEn.addInvoiceComments(invoiceComment);
						} else {
							invoiceCommentsEn.stream()
											 .filter(c -> c.getId() == invoiceComment.getId())
											 .findFirst()
											 .ifPresent(commmentEn -> {
												 commmentEn.setComments(invoiceComment.getComments());
												 commmentEn.setModifiedBy(loggedInUser);
												 commmentEn.setModifiedTs(timeNow);
											 });
						}
					}
				}
			}
		}
		
		entityManager.merge(orderEntity);
	}
	
	@Override
	public void updateOrderInvoce(int orderId, OrderInvoice invoice) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		OrderInvoice invoiceEn = orderEn.getOrderInvoice();
		if(invoiceEn == null) {
			invoice.setCreateBy(loggedInUser);
			invoice.setCreatedTs(timeNow);
			orderEn.setOrderInvoice(invoice);
		} else {
			invoiceEn.setModifiedBy(loggedInUser);
			invoiceEn.setModifiedTs(timeNow);
			invoiceEn.setExemptions(invoice.isExemptions());
			invoiceEn.setFeeApproval(invoice.getFeeApproval());
			invoiceEn.setInvAttached(invoice.isInvAttached());
			invoiceEn.setPayStatus(invoice.getPayStatus());
			invoiceEn.setSearchCost(invoice.getSearchCost());
			invoiceEn.setTotAddlCost(invoice.getTotAddlCost());
			invoiceEn.setOtherCost(invoice.getOtherCost());
			invoiceEn.setTotChg(invoice.getTotChg());
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public Order getOrderById(int id) {
		Session currentSession = sessionFactory.getCurrentSession();
		
		currentSession.getEntityManagerFactory().getCriteriaBuilder();
		Order order = currentSession.get(Order.class, id);
		return order;
	}

	@SuppressWarnings("unchecked")
	@Override
	public List<Order> searchMatchingOrders(String orderRefNo, String custRefNo, String address, String state,
			String county, String borrowerName, String parcelId, String buyerName) {
		
		Query query = buildNativeQuery(orderRefNo, custRefNo, address, state,
				county, borrowerName, parcelId, buyerName);
		
		
		
		return query.getResultList();
	}
	
	public Query buildNativeQuery(String orderRefNo, String custRefNo, String address, String state,
			String county, String borrowerName, String parcelId, String buyerName) {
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
			sqlBuilder.append(" AND country LIKE :country");
            parameters.put("country", "%" + county + "%");
		}
		if(!StringUtils.isEmpty(borrowerName)) {
			sqlBuilder.append(" AND borrower_name LIKE :borrowerName");
            parameters.put("borrowerName", "%" + borrowerName + "%");
		}
		if(!StringUtils.isEmpty(parcelId)) {
			sqlBuilder.append(" AND parcel_id LIKE :parcelId");
            parameters.put("parcelId", "%" + parcelId + "%");
		}
		if(!StringUtils.isEmpty(buyerName)) {
			sqlBuilder.append(" AND buyer_name LIKE :buyerName");
            parameters.put("buyerName", "%" + buyerName + "%");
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


	@Override
	public void updateRunSheet(int orderId, OrderRunSheet orderRunSheet) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderRunSheet> runSheetsEn = orderEn.getOrderRunSheet();
		if(orderRunSheet.isVerified()) {
			runSheetsEn.forEach(runSheetEn -> {
				runSheetEn.setVerified(true);
				runSheetEn.setVerifiedBy(loggedInUser);
				runSheetEn.setModifiedBy(loggedInUser);
				runSheetEn.setModifiedTs(timeNow);
				
				if(orderRunSheet.isAddrChanged()) {
					runSheetEn.setAddrChanged(true);
				}
			});
			
		}
		else if(runSheetsEn.isEmpty() || orderRunSheet.getId()==0) {
			orderRunSheet.setCreatedBy(loggedInUser);
			orderRunSheet.setCreatedTs(timeNow);
			orderRunSheet.setModifiedBy(loggedInUser);
			orderRunSheet.setModifiedTs(timeNow);
			orderEn.addRunSheet(orderRunSheet);
		} else {
			runSheetsEn.stream()
			   .filter(runSheetEn -> runSheetEn.getId()== orderRunSheet.getId())
			   .findFirst()
			   .ifPresent(runSheetEn -> {
				   runSheetEn.setFirstName(orderRunSheet.getFirstName());
				   runSheetEn.setMiddleName(orderRunSheet.getMiddleName());
				   runSheetEn.setLastName(orderRunSheet.getLastName());
				   runSheetEn.setJudg(orderRunSheet.getJudg());
				   runSheetEn.setYear(orderRunSheet.getYear());
				   runSheetEn.setModifiedBy(loggedInUser);
				   runSheetEn.setModifiedTs(timeNow);
			   });
		}
		
		entityManager.merge(orderEn);
	}
	
	@Override
	public void deleteRunSheet(int orderId, OrderRunSheet orderRunSheet) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderRunSheet managedRunSheet = entityManager.find(OrderRunSheet.class, orderRunSheet.getId());
		if(managedRunSheet != null) {
			boolean removed = orderEn.removeRunSheet(managedRunSheet);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Run sheet entry with the ID:"+ orderRunSheet.getId() +" deleted successfully");
			}
		}
		
	}
	
	@Override
	public void updateWorkSheet(Order order) {
		Order orderEn = entityManager.find(Order.class, order.getId());
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		OrderWorkSheet workSheetEn = orderEn.getOrderWorkSheet();
		OrderWorkSheet workSheet =  order.getOrderWorkSheet();
		if(workSheetEn == null) {
			workSheet.setCreatedBy(loggedInUser);
			workSheet.setCreatedTs(timeNow);
			orderEn.setOrderWorkSheet(workSheet);
		} else {
			workSheetEn.setModifiedBy(loggedInUser);
			workSheetEn.setModifiedTs(timeNow);
			workSheetEn.setDeedOfRecord(workSheet.isDeedOfRecord());
			workSheetEn.setFullVal(workSheet.isFullVal());
			workSheetEn.setLegalDesc(workSheet.isLegalDesc());
			workSheetEn.setLienRelease(workSheet.isLienRelease());
			workSheetEn.setMergedCopies(workSheet.isMergedCopies());
			workSheetEn.setMortgageFound(workSheet.isMortgageFound());
			workSheetEn.setPlatMap(workSheet.isPlatMap());
			workSheetEn.setPrevDone(workSheet.isPrevDone());
			workSheetEn.setPrevFileNo(workSheet.getPrevFileNo());
			workSheetEn.setSearchByProcessor(workSheet.isSearchByProcessor());
			workSheetEn.setSearchVerified(workSheet.isSearchVerified());
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public void updatePropertyInfo(Order order) {
		Order orderEn = entityManager.find(Order.class, order.getId());
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		OrderPropertyInfo propInfo = order.getOrderPropertyInfo();
		OrderPropertyInfo propInfoEn = orderEn.getOrderPropertyInfo();
		if(propInfoEn==null) {
			propInfo.setCreatedBy(loggedInUser);
			propInfo.setCreatedTs(timeNow);
			propInfo.setModifiedBy(loggedInUser);
			propInfo.setModifiedTs(timeNow);
			orderEn.setOrderPropertyInfo(propInfo);
		} else {
			propInfoEn.setAcres(propInfo.getAcres());
			propInfoEn.setBlock(propInfo.getBlock());
			propInfoEn.setLot(propInfo.getLot());
			propInfoEn.setModifiedBy(loggedInUser);
			propInfoEn.setModifiedTs(timeNow);
			propInfoEn.setMunicipality(propInfo.getMunicipality());
			propInfoEn.setOtherUnits(propInfo.getOtherUnits());
			propInfoEn.setPlat(propInfo.getPlat());
			propInfoEn.setPrimaryRes(propInfo.isPrimaryRes());
			propInfoEn.setPuHoa(propInfo.getPuHoa());
			propInfoEn.setSection(propInfo.getSection());
			propInfoEn.setSubDiv(propInfo.getSubDiv());
			propInfoEn.setUnitNo(propInfo.getUnitNo());
			if(propInfo.isVerified()) {
				propInfoEn.setVerified(true);
				propInfoEn.setVerifiedBy(loggedInUser);
			}
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public void updateOrderDeedInfo(int orderId, OrderDeedInfo deedInfo) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderDeedInfo> deedInfoEn = orderEn.getOrderDeedInfo();
		if(deedInfoEn.isEmpty() || deedInfo.getId()==0) {
			deedInfo.setCreatedBy(loggedInUser);
			deedInfo.setCreatedTs(timeNow);
			deedInfo.setModifiedBy(loggedInUser);
			deedInfo.setModifiedTs(timeNow);
			orderEn.addDeedInfo(deedInfo);
		} else {
			deedInfoEn.stream()
			   .filter(deed -> deed.getId()== deedInfo.getId())
			   .findFirst()
			   .ifPresent(deedEn -> {
				   
				   if(deedInfo.isDeleted()) {
					   boolean deleted = orderEn.removeDeedInfo(deedEn);
					   if(deleted) {
						   logger.info("Deleted the DeedInfo having the ID " +deedInfo.getId());
					   }
				   } else {
					   deedEn.setArmsLength(deedInfo.isArmsLength());
					   deedEn.setBk(deedInfo.getBk());
					   deedEn.setBlank(deedInfo.isBlank());
					   deedEn.setComments(deedInfo.getComments());
					   deedEn.setConsideration(deedInfo.getConsideration());
					   deedEn.setDeedAttached(deedInfo.isDeedAttached());
					   deedEn.setDeedType(deedInfo.getDeedType());
					   deedEn.setDt(deedInfo.getDt());
					   deedEn.setGrantee(deedInfo.getGrantee());
					   deedEn.setGrantor(deedInfo.getGrantor());
					   deedEn.setModifiedBy(loggedInUser);
					   deedEn.setModifiedTs(timeNow);
					   deedEn.setNotArmsLength(deedInfo.isNotArmsLength());
					   deedEn.setOutSale(deedInfo.isOutSale());
					   deedEn.setPg(deedInfo.getPg());
					   deedEn.setRec(deedInfo.getRec());
					   deedEn.setVestee(deedInfo.getVestee());
				   }
				   
				   
			   });
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public void updateOrderMortgageInfo(int orderId, OrderMortgageInfo mortgage) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderMortgageInfo> mortgageEn = orderEn.getOrderMortgageInfo();
		if(mortgageEn.isEmpty() || mortgage.getId()==0) {
			mortgage.setCreatedBy(loggedInUser);
			mortgage.setCreatedTs(timeNow);
			mortgage.setModifiedBy(loggedInUser);
			mortgage.setModifiedTs(timeNow);
			orderEn.addMortgageInfo(mortgage);
		} else {
			mortgageEn.stream()
					  .filter(m -> m.getId()==mortgage.getId())
					  .findFirst()
					  .ifPresent(m -> {
						  
						  if(mortgage.isDeleted()) {
							   boolean deleted = orderEn.removeMortgageInfo(m);
							   if(deleted) {
								   logger.info("Deleted the Mortgage having the ID " +m.getId());
							   }
						   } else {
							   	  m.setAmount(mortgage.getAmount());
								  m.setBk(mortgage.getBk());
								  m.setBlank(mortgage.isBlank());
								  m.setClose(mortgage.isClose());
								  m.setComments(mortgage.getComments());
								  m.setDt(mortgage.getDt());
								  m.setMaturityDt(mortgage.getMaturityDt());
								  m.setModifiedBy(loggedInUser);
								  m.setModifiedTs(timeNow);
								  m.setMortagagor(mortgage.getMortagagor());
								  m.setMortagee(mortgage.getMortagee());
								  m.setMortgageType(mortgage.getMortgageType());
								  m.setOpen(mortgage.isOpen());
								  m.setPg(mortgage.getPg());
								  m.setRec(mortgage.getRec());
								  m.setTrustee(mortgage.getTrustee());
						   }
					  });
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public void updateOrderChainOfTitle(int orderId, OrderChainOfTitle title) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderChainOfTitle> titleEn = orderEn.getOrderChainOfTitle();
		if(titleEn.isEmpty() || title.getId()==0) {
			title.setCreatedBy(loggedInUser);
			title.setCreatedTs(timeNow);
			title.setModifiedBy(loggedInUser);
			title.setModifiedTs(timeNow);
			orderEn.addChainOfTitle(title);
		} else {
			titleEn.stream()
					  .filter(t -> t.getId()==title.getId())
					  .findFirst()
					  .ifPresent(t -> {
						  
						  if(title.isDeleted()) {
							   boolean deleted = orderEn.removeChainOfTitle(t);
							   if(deleted) {
								   logger.info("Deleted the chain of title having the ID " +t.getId());
							   }
						  }
						  else {
							  t.setArmsLength(title.isArmsLength());
							  t.setBk(title.getBk());
							  t.setComments(title.getComments());
							  t.setConsideration(title.getConsideration());
							  t.setDeedAttached(title.getDeedAttached());
							  t.setDeedType(title.getDeedType());
							  t.setDocId(title.getDocId());
							  t.setDt(title.getDt());
							  t.setGrantee(title.getGrantee());
							  t.setGrantor(title.getGrantor());
							  t.setModifiedBy(loggedInUser);
							  t.setModifiedTs(timeNow);
							  t.setNotArmsLength(title.isNotArmsLength());
							  t.setPg(title.getPg());
							  t.setRec(title.getRec());
						  }
						 
					  });
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public void updateOrderJudgments(int orderId, OrderJudgLiens judgment) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderJudgLiens> judgmentEn = orderEn.getOrderJudgLiens();
		if(judgmentEn.isEmpty() || judgment.getId()==0) {
			judgment.setCreatedBy(loggedInUser);
			judgment.setCreatedTs(timeNow);
			judgment.setModifiedBy(loggedInUser);
			judgment.setModifiedTs(timeNow);
			orderEn.addJudgLiens(judgment);
		} else {
			judgmentEn.stream()
					  .filter(j -> j.getId()==judgment.getId())
					  .findFirst()
					  .ifPresent(j -> {
						  j.setBankruptcy(judgment.getBankruptcy());
						  j.setBankruptcyRes(judgment.getBankruptcyRes());
						  j.setBlockLot(judgment.getBlockLot());
						  j.setCaseNos(judgment.getCaseNos());
						  j.setComments(judgment.getComments());
						  j.setEstateComments(judgment.getEstateComments());
						  j.setEstateFound(judgment.isEstateFound());
						  j.setEstateRes(judgment.getEstateRes());
						  j.setFtl(judgment.getFtl());
						  j.setJud(judgment.getJud());
						  j.setLiens(judgment.getLiens());
						  j.setLis(judgment.getLis());
						  j.setModifiedBy(loggedInUser);
						  j.setModifiedTs(timeNow);
						  j.setNamesComments(judgment.getNamesComments());
						  j.setNamesRun(judgment.getNamesRun());
						  j.setOther(judgment.getOther());
						  j.setPiCjScComments(judgment.getPiCjScComments());
						  j.setStl(judgment.getStl());
						  j.setUcc(judgment.getUcc());
						  if(judgment.isVerified()) {
							   j.setVerified(true);
							   j.setVerifiedBy(loggedInUser);
						   }
						  
						  List<JudgmentCase> judgCaseEn = j.getJudgCases();
						  List<JudgmentCase> judgCases =  judgment.getJudgCases();
						  if(!judgCases.isEmpty()) {
							  if(judgCaseEn.isEmpty()) {
								 judgCases.forEach(c -> {
									c.setCreatedBy(loggedInUser);
									c.setCreatedTs(timeNow);
									c.setModifiedBy(loggedInUser);
									c.setModifiedTs(timeNow);
									j.addJudgCase(c);
								 });
							  } else {
								  Map<Integer, JudgmentCase> judgMap = judgCaseEn.stream()
										  										 .collect(Collectors.toMap(JudgmentCase::getId, judg -> judg));
								  judgCases.forEach(c -> {
									  
									  if(c.getId() == 0) {
										  c.setCreatedBy(loggedInUser);
										  c.setCreatedTs(timeNow);
										  c.setModifiedBy(loggedInUser);
										  c.setModifiedTs(timeNow);
										  j.addJudgCase(c);
									  } else {
										  JudgmentCase caseEn = judgMap.get(c.getId());
										  caseEn.setAmount(c.getAmount());
										  caseEn.setCaseNo(c.getCaseNo());
										  caseEn.setCaseType(c.getCaseType());
										  caseEn.setComments(c.getComments());
										  caseEn.setDependent(c.getDependent());
										  caseEn.setModifiedBy(loggedInUser);
										  caseEn.setModifiedTs(timeNow);
										  caseEn.setPgBkInstNo(c.getPgBkInstNo());
										  caseEn.setPlaintiff(c.getPlaintiff());
										  caseEn.setRecordedDt(c.getRecordedDt());
									  }
								  });
							  }
						  }
						  
					  });
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public void updateOrderCRs(int orderId, OrderCRs cr) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderCRs> crEn = orderEn.getOrderCRs();
		if(crEn.isEmpty() || cr.getId()==0) {
			cr.setCreatedBy(loggedInUser);
			cr.setCreatedTs(timeNow);
			cr.setModifiedBy(loggedInUser);
			cr.setModifiedTs(timeNow);
			orderEn.addCRs(cr);
		} else {
			crEn.stream()
					  .filter(c -> c.getId()==cr.getId())
					  .findFirst()
					  .ifPresent(c -> {
						  
						  if(cr.isDeleted()) {
							   boolean deleted = orderEn.removeCRs(c);
							   if(deleted) {
								   logger.info("Deleted the CR row having the ID " +c.getId());
							   }
						  }
						  else {
							  c.setCrRow(cr.getCrRow());
							  c.setModifiedBy(loggedInUser);
							  c.setModifiedTs(timeNow);
						  }
						  
					  });
		}
		
		entityManager.merge(orderEn);
	}
	
	@Override
	public void updateOrderAdditionalInfo(int orderId, OrderAdditionalInfo addlInfo) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		OrderAdditionalInfo addlInfoEn = orderEn.getOrderAddlInfo();
		if(addlInfoEn==null) {
			addlInfo.setCreatedBy(loggedInUser);
			addlInfo.setCreatedTs(timeNow);
			addlInfo.setModifiedBy(loggedInUser);
			addlInfo.setModifiedTs(timeNow);
			orderEn.setOrderAddlInfo(addlInfo);
		} else {
			addlInfoEn.setModifiedBy(loggedInUser);
			addlInfoEn.setModifiedTs(timeNow);
			addlInfoEn.setAddlInfo(addlInfo.getAddlInfo());
			if(addlInfo.isVerified()) {
				addlInfoEn.setVerified(true);
				addlInfoEn.setVerifiedBy(loggedInUser);
			}
		}
		
		entityManager.merge(orderEn);
	}

	@Override
	public void updateOrderTax(int orderId, OrderTaxAssesment tax) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderTaxAssesment> taxEn = orderEn.getOrderTaxAssesments();
		if(taxEn.isEmpty() || tax.getId()==0) {
			tax.setCreatedBy(loggedInUser);
			tax.setCreatedTs(timeNow);
			tax.setModifiedBy(loggedInUser);
			tax.setModifiedTs(timeNow);
			orderEn.addTaxAssessments(tax);
		} else {
			taxEn.stream()
					  .filter(t -> t.getId()==tax.getId())
					  .findFirst()
					  .ifPresent(t -> {
						  
						  if(tax.isDeleted()) {
							   boolean deleted = orderEn.removeTaxAssessments(t);
							   if(deleted) {
								   logger.info("Deleted the Tax Assessment having the ID " +t.getId());
							   }
						  }
						  else {
							  t.setAmount(tax.getAmount());
							  t.setAssessVal(tax.getAssessVal());
							  t.setAssessYear(tax.getAssessYear());
							  t.setLand(tax.getLand());
							  t.setBuilding(tax.getBuilding());
							  t.setComments(tax.getComments());
							  t.setExemption(tax.getExemption());
							  t.setModifiedBy(loggedInUser);
							  t.setModifiedTs(timeNow);
							  t.setParcelId(tax.getParcelId());
							  t.setAddlTaxAdded(tax.isAddlTaxAdded());
							  t.setStroamSewerChg(tax.getStroamSewerChg());
							  t.setTaxesFound(tax.isTaxesFound());
							  t.setWaterSewerChg(tax.getWaterSewerChg());
						  }
						  
					  });
		}
		entityManager.merge(orderEn);
	}
	
	@Override
	public void verifyRunSheet(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		List<OrderRunSheet> runSheetsEn = orderEn.getOrderRunSheet();
		runSheetsEn.forEach(runSheetEn -> {
			runSheetEn.setVerified(verifyFlag);
			runSheetEn.setVerifiedBy(loggedInUser);
			runSheetEn.setModifiedBy(loggedInUser);
			runSheetEn.setModifiedTs(new Date());
		});
		
		entityManager.merge(orderEn);
	}
	
	@Override
	public void verifyPropertyInfo(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		OrderPropertyInfo prop = orderEn.getOrderPropertyInfo();
		prop.setVerified(verifyFlag);
		prop.setVerifiedBy(loggedInUser);
		prop.setModifiedBy(loggedInUser);
		prop.setModifiedTs(new Date());
		
		entityManager.merge(orderEn);
	}

	@Override
	public void verifyOrderDeedInfo(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		orderEn.getOrderDeedInfo().forEach(d -> {
			d.setVerified(verifyFlag);
			d.setVerifiedBy(loggedInUser);
			d.setModifiedBy(loggedInUser);
			d.setModifiedTs(new Date());
		});
		entityManager.merge(orderEn);
	}

	@Override
	public void verifyOrderMortgageInfo(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		orderEn.getOrderMortgageInfo().forEach(d -> {
			d.setVerified(verifyFlag);
			d.setVerifiedBy(loggedInUser);
			d.setModifiedBy(loggedInUser);
			d.setModifiedTs(new Date());
		});
		entityManager.merge(orderEn);
	}

	@Override
	public void verifyOrderChainOfTitle(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		orderEn.getOrderChainOfTitle().forEach(d -> {
			d.setVerified(verifyFlag);
			d.setVerifiedBy(loggedInUser);
			d.setModifiedBy(loggedInUser);
			d.setModifiedTs(new Date());
		});
		entityManager.merge(orderEn);
	}

	@Override
	public void verifyOrderJudgments(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		orderEn.getOrderJudgLiens().forEach(d -> {
			d.setVerified(verifyFlag);
			d.setVerifiedBy(loggedInUser);
			d.setModifiedBy(loggedInUser);
			d.setModifiedTs(new Date());
		});
		entityManager.merge(orderEn);
	}

	@Override
	public void verifyOrderCRs(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		orderEn.getOrderCRs().forEach(d -> {
			d.setVerified(verifyFlag);
			d.setVerifiedBy(loggedInUser);
			d.setModifiedBy(loggedInUser);
			d.setModifiedTs(new Date());
		});
		entityManager.merge(orderEn);
	}

	@Override
	public void verifyOrderAdditionalInfo(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		OrderAdditionalInfo addlInfo = orderEn.getOrderAddlInfo();
		addlInfo.setVerified(verifyFlag);
		addlInfo.setVerifiedBy(loggedInUser);
		addlInfo.setModifiedBy(loggedInUser);
		addlInfo.setModifiedTs(new Date());
		
		entityManager.merge(orderEn);
	}

	@Override
	public void verifyOrderTax(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		orderEn.getOrderTaxAssesments().forEach(d -> {
			d.setVerified(verifyFlag);
			d.setVerifiedBy(loggedInUser);
			d.setModifiedBy(loggedInUser);
			d.setModifiedTs(new Date());
		});
		entityManager.merge(orderEn);
	}

	@Override
	public void saveUserAction(int orderId, OrderUserActions userAction) {
		Order orderEn = entityManager.find(Order.class, orderId);
		orderEn.addUserAction(userAction);
		
		entityManager.merge(orderEn);
		logger.info("New user action with the status :: "+ userAction.getStatus());
	}

	@Override
	public List<Order> getUserWorkStatus(String user) {
		
		String hql = "FROM Order o WHERE o.id IN (" +
	             "SELECT DISTINCT ua.order.id FROM OrderUserActions ua WHERE ua.createdBy = :createdBy" +
	             ")";
		Session currentSession = sessionFactory.getCurrentSession();
		Query query = currentSession.createQuery(hql);
		query.setParameter("createdBy", user);
		List<Order> orders = query.getResultList();
		
		return orders;
	}

	@Override
	public void updateCEDtls(int orderId, OrderCEDtls ceDtls) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderCEDtls> ceEn = orderEn.getOrderCeDtls();
		if(ceEn.isEmpty() || ceDtls.getId()==0) {
			ceDtls.setCreatedBy(loggedInUser);
			ceDtls.setCreatedTs(timeNow);
			ceDtls.setModifiedBy(loggedInUser);
			ceDtls.setModifiedTs(timeNow);
			orderEn.addCEDtls(ceDtls);
		} else {
			ceEn.stream()
					  .filter(c -> c.getId()==ceDtls.getId())
					  .findFirst()
					  .ifPresent(c -> {
						  
//						  if(ceDtls.isDeleted()) {
//							   boolean deleted = orderEn.removeTaxAssessments(t);
//							   if(deleted) {
//								   logger.info("Deleted the Tax Assessment having the ID " +t.getId());
//							   }
//						  }
						  c.setAddr1(ceDtls.getAddr1());
						  c.setBorrowerName(ceDtls.getBorrowerName());
						  c.setBuyerName(ceDtls.getClientOrderType());
						  c.setClientOrderType(ceDtls.getClientOrderType());
						  c.setLaName(ceDtls.getLaName());
						  c.setLaOrderType(ceDtls.getLaOrderType());
						  c.setModifiedBy(loggedInUser);
						  c.setModifiedTs(timeNow);
						  c.setNeedDt(ceDtls.getNeedDt());
						  c.setNoAddr(ceDtls.isNoAddr());
						  c.setProductType(ceDtls.getProductType());
						  c.setQueryEmailId(ceDtls.getQueryEmailId());
						  c.setRush(ceDtls.isRush());
						  c.setSendTs(ceDtls.getSendTs());
						  c.setTownShip(ceDtls.getTownShip());
						  
					  });
		}
		entityManager.merge(orderEn);
	}

}
