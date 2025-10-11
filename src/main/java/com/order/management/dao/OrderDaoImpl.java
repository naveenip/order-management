package com.order.management.dao;

import java.util.Date;
import java.util.List;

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
import com.order.management.entity.OrderGeneralChk;
import com.order.management.entity.OrderInvoice;
import com.order.management.entity.OrderJLChk;
import com.order.management.entity.OrderJudgLiens;
import com.order.management.entity.OrderLegalInfo;
import com.order.management.entity.OrderMortgageInfo;
import com.order.management.entity.OrderPIPDtls;
import com.order.management.entity.OrderPropertyInfo;
import com.order.management.entity.OrderQueryInvDtls;
import com.order.management.entity.OrderRequirements;
import com.order.management.entity.OrderRunSheet;
import com.order.management.entity.OrderSearchLinks;
import com.order.management.entity.OrderStatusHistory;
import com.order.management.entity.OrderTaskDtls;
import com.order.management.entity.OrderTaxAssesment;
import com.order.management.entity.OrderTaxChk;
import com.order.management.entity.OrderUserActions;
import com.order.management.entity.OrderWorkSheet;
import com.order.management.entity.SpecialRequirement;
import com.order.management.entity.States;
import com.order.management.entity.TaxDetails;

@Repository 
public class OrderDaoImpl implements OrderDAO {
	
	private static final Logger logger = Logger.getLogger(OrderDaoImpl.class);
	
	@Autowired
	SessionFactory sessionFactory;
	
	@PersistenceContext
	EntityManager entityManager;
	
	@SuppressWarnings("unchecked")
	@Override
	public List<States> featchAllStateCounty() {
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
		
		currentSession.merge(order);
		logger.info("New order saved successfully with the ID: "+ order.getId());
	}
	
	@Override
	public void updateOrder(Order order) {
		Order orderEntity = entityManager.find(Order.class, order.getId());
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new  Date();
		
		orderEntity.setAddress(order.getAddress());
		orderEntity.setBorrowerName(order.getBorrowerName());
		orderEntity.setBuyerName(order.getBuyerName());
		orderEntity.setCity(order.getCity());
		orderEntity.setClientId(order.getClientId());
		orderEntity.setCounty(order.getCounty());
		orderEntity.setCustId(order.getCustId());
		orderEntity.setCustRefNo(order.getCustRefNo());
		orderEntity.setDesiredEffDt(order.getDesiredEffDt());
		orderEntity.setDueDt(order.getDueDt());
		orderEntity.setFilePath(order.getFilePath());
		orderEntity.setNotes(order.getNotes());
		orderEntity.setOrderCategory(order.getOrderCategory());
		orderEntity.setOrderRefNo(order.getOrderRefNo());
		orderEntity.setOrderType(order.getOrderType());
		orderEntity.setParcelId(order.getParcelId());
		orderEntity.setPropertyType(order.getPropertyType());
		orderEntity.setReceivedMode(order.getReceivedMode());
		orderEntity.setReceivedDt(order.getReceivedDt());
		orderEntity.setSentMode(order.getSentMode());
		orderEntity.setSentDt(order.getSentDt());
		orderEntity.setSplReq(order.getSplReq());
		orderEntity.setState(order.getState());
		orderEntity.setZipCode(order.getZipCode());
		orderEntity.setClientEmailId(order.getClientEmailId());
		orderEntity.setMoveAfterPushStatus(order.getMoveAfterPushStatus());
		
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
			genChkEntity.setEtaDelay(genChk.isEtaDelay());
			genChkEntity.setFinalStageCompletion(genChk.isFinalStageCompletion());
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
		
//		List<OrderAdditionalCosts> addlCosts = order.getOrderAddlCosts();
//		List<OrderAdditionalCosts> addlCostsEntity = orderEntity.getOrderAddlCosts();
//		if(addlCostsEntity.isEmpty()) {
//			for(OrderAdditionalCosts addlCost: addlCosts) {
//				orderEntity.addAdditionalCost(addlCost);
//			}
//		} else {
//			for(OrderAdditionalCosts addlCost: addlCosts) {
//				if(addlCost.getId() == 0) {
//					orderEntity.addAdditionalCost(addlCost);
//				} else {
//					addlCostsEntity.stream()
//								   .filter(addlCostEntity -> addlCostEntity.getId()== addlCost.getId())
//								   .findFirst()
//								   .ifPresent(addlCostEntity -> {
//									   addlCostEntity.setCostDesc(addlCost.getCostDesc());
//									   addlCostEntity.setCost(addlCost.getCost());
//									   addlCostEntity.setCopies(addlCost.getCopies());
//								   });
//				}
//			}
//		}
////		
////		List<OrderPIPDtls> pipDtls = order.getOrderPIPDtls();
////		List<OrderPIPDtls> pipDtlsEntity = orderEntity.getOrderPIPDtls();
////		if(pipDtlsEntity.isEmpty()) {
////			for(OrderPIPDtls pip : pipDtls) {
////				orderEntity.addPipDtls(pip);
////			}
////		} else {
////			for(OrderPIPDtls pip: pipDtls) {
////				if(pip.getId() == 0) {
////					orderEntity.addPipDtls(pip);
////				} else {
////					pipDtlsEntity.stream()
////								 .filter(pipEntity -> pipEntity.getId() == pip.getId())
////								 .findFirst()
////								 .ifPresent(pipEntity -> {
////									 pipEntity.setIssueType(pip.getIssueType());
////									 pipEntity.setStatus(pip.getStatus());
////									 pipEntity.setSubject(pip.getSubject());
////									 pipEntity.setModifiedBy(loggedInUser);
////									 pipEntity.setModifiedTs(pip.getModifiedTs());
////								 });
////				}
////			}
////		}
////		
////		List<OrderQueryInvDtls> queryInvDtls = order.getOrderQueryInvDtls();
////		List<OrderQueryInvDtls> queryInvDtlsEntity = orderEntity.getOrderQueryInvDtls();
////		if(queryInvDtlsEntity.isEmpty()) {
////			for(OrderQueryInvDtls query: queryInvDtls) {
////				orderEntity.addQueryInvDtls(query);
////			}
////		} else {
////			for(OrderQueryInvDtls query: queryInvDtls) {
////				if(query.getId()==0) {
////					orderEntity.addQueryInvDtls(query);
////				} else {
////					queryInvDtlsEntity.stream()
////									  .filter(queryEntity -> queryEntity.getId() == query.getId())
////									  .findFirst()
////									  .ifPresent(queryEntity -> {
////										  queryEntity.setQueryDesc(query.getQueryDesc());
////										  queryEntity.setQueryType(query.getQueryType());
////										  queryEntity.setModifiedBy(loggedInUser);
////										  queryEntity.setModifiedTs(query.getModifiedTs());
////									  });
////				}
////			}
////		}
////		
////		List<OrderTaskDtls> taskDtls = order.getOrderTaskDtls();
////		List<OrderTaskDtls> taskDtlsEntity = orderEntity.getOrderTaskDtls();
////		if(taskDtlsEntity.isEmpty()) {
////			for(OrderTaskDtls task: taskDtls) {
////				orderEntity.addTaskDtls(task);
////			}
////		} else {
////			for(OrderTaskDtls task: taskDtls) {
////				if(task.getId() == 0) {
////					orderEntity.addTaskDtls(task);
////				} else {
////					taskDtlsEntity.stream()
////								  .filter(taskEntity -> taskEntity.getId() == task.getId())
////								  .findFirst()
////								  .ifPresent(taskEntity -> {
////								  		taskEntity.setCategory(task.getCategory());
////								  		taskEntity.setStatus(task.getStatus());
////								  		taskEntity.setTaskDesc(task.getTaskDesc());
////								  		taskEntity.setCompletedBy(loggedInUser);
////								  		taskEntity.setCompletedTs(task.getCompletedTs());
////								  });
////				}
////			}
////		}
//		
//		List<OrderComments> comments = order.getOrderComments();
//		List<OrderComments> commentsEntity = orderEntity.getOrderComments();
//		if(commentsEntity.isEmpty()) {
//			comments.forEach(comment -> orderEntity.addComments(comment));
//		} else {
//			for(OrderComments comment: comments) {
//				if(comment.getId()==0) {
//					orderEntity.addComments(comment);
//				} else {
//					commentsEntity.stream()
//								  .filter(ce -> ce.getId() == comment.getId())
//								  .findFirst()
//								  .ifPresent(ce -> {
//									  ce.setComments(comment.getComments());
//								  });
//				}
//			}
//		}
//		
//		List<OrderCEDtls> ceDtls = order.getOrderCeDtls();
//		List<OrderCEDtls> ceDtlsEn = orderEntity.getOrderCeDtls();
//		if(ceDtlsEn.isEmpty()) {
//			ceDtls.forEach(ceDtl -> {
//				ceDtl.setCreatedTs(timeNow);
//				ceDtl.setCreatedBy(loggedInUser);
//				orderEntity.addCEDtls(ceDtl);
//			});
//		} else {
//			for(OrderCEDtls ce: ceDtls) {
//				if(ce.getId()==0) {
//					ce.setCreatedTs(timeNow);
//					ce.setCreatedBy(loggedInUser);
//					orderEntity.addCEDtls(ce);
//				} else {
//					ceDtlsEn.stream()
//							.filter(c -> c.getId()==ce.getId())
//							.findFirst()
//							.ifPresent(ceEn -> {
//								ceEn.setBorrowerName(ce.getBorrowerName());
//								ceEn.setBuyerName(ce.getBuyerName());
//								ceEn.setClientOrderType(ce.getClientOrderType());
//								ceEn.setCreatedTs(ce.getCreatedTs());
//								ceEn.setLaName(ce.getLaName());
//								ceEn.setLaOrderType(ce.getLaOrderType());
//								ceEn.setNeedDt(ce.getNeedDt());
//								ceEn.setNoAddr(ce.isNoAddr());
//								ceEn.setParcelId(ce.getParcelId());
//								ceEn.setQueryEmailId(ce.getQueryEmailId());
//								ceEn.setRush(ce.isRush());
//								ceEn.setSendTs(ce.getSendTs());
//								ceEn.setTownShip(ce.getTownShip());
//							});
//				}
//			}
//		}
//		
//		OrderInvoice invoice = order.getOrderInvoice();
//		OrderInvoice invoiceEn = orderEntity.getOrderInvoice();
//		if(null != invoice && !invoice.getInvoiceComments().isEmpty()) {
//			if(null != invoiceEn) {
//				List<InvoiceComments> invoiceComments =  invoice.getInvoiceComments();
//				List<InvoiceComments> invoiceCommentsEn =  invoiceEn.getInvoiceComments();
//				
//				if(invoiceCommentsEn.isEmpty()) {
//					invoiceComments.forEach(comment -> {
//						comment.setCreatedBy(loggedInUser);
//						comment.setCreatedTs(timeNow);
//						invoiceEn.addInvoiceComments(comment);
//					});
//				} else {
//					for(InvoiceComments invoiceComment: invoiceComments) {
//						if(invoiceComment.getId()==0) {
//							invoiceComment.setCreatedBy(loggedInUser);
//							invoiceComment.setCreatedTs(timeNow);
//							invoiceEn.addInvoiceComments(invoiceComment);
//						} else {
//							invoiceCommentsEn.stream()
//											 .filter(c -> c.getId() == invoiceComment.getId())
//											 .findFirst()
//											 .ifPresent(commmentEn -> {
//												 commmentEn.setComments(invoiceComment.getComments());
//												 commmentEn.setModifiedBy(loggedInUser);
//												 commmentEn.setModifiedTs(timeNow);
//											 });
//						}
//					}
//				}
//			}
//		}
		
		entityManager.merge(orderEntity);
	}
	
	@Override
	public void updateOrderComments(int orderId, OrderComments orderComments) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderComments> commentsEn = orderEn.getOrderComments();
		if(commentsEn.isEmpty() || orderComments.getId()==0) {
			orderComments.setCreatedBy(loggedInUser);
			orderComments.setCreatedTs(timeNow);
			orderEn.addComments(orderComments);
		} else {
			commentsEn.stream()
					  .filter(p -> p.getId()==orderComments.getId())
					  .findFirst()
					  .ifPresent(entity -> {
						  entity.setComments(orderComments.getComments());
					  });
		}
		entityManager.merge(orderEn);
		logger.info("Order Comments Dtls with the ID:"+ orderComments.getId() +" updated successfully");
	}

	@Override
	public void updateOrderInvoiceComments(int orderId, InvoiceComments invoiceComments) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		OrderInvoice invoiceEn = orderEn.getOrderInvoice();
		if(null != invoiceEn) {
			List<InvoiceComments> invoiceCommentsEn =  invoiceEn.getInvoiceComments();

			if(invoiceCommentsEn.isEmpty() || invoiceComments.getId()==0) {
				invoiceComments.setCreatedBy(loggedInUser);
				invoiceComments.setCreatedTs(timeNow);
				invoiceComments.setModifiedBy(loggedInUser);
				invoiceComments.setModifiedTs(timeNow);
				invoiceEn.addInvoiceComments(invoiceComments);
			} else {
				invoiceCommentsEn.stream()
					.filter(c -> c.getId() == invoiceComments.getId())
					.findFirst()
					.ifPresent(commmentEn -> {
						commmentEn.setComments(invoiceComments.getComments());
						commmentEn.setModifiedBy(loggedInUser);
						commmentEn.setModifiedTs(timeNow);
				});
			}
		}
		
		entityManager.merge(orderEn);
		logger.info("Invoice Comments Dtls with the ID:"+ invoiceComments.getId() +" updated successfully");
	}
	
	@Override
	public void updateOrderInvoice(int orderId, OrderInvoice invoice) {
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

	


	@Override
	public void updateRunSheet(int orderId, boolean isAddrChanged, OrderRunSheet orderRunSheet) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderRunSheet> runSheetsEn = orderEn.getOrderRunSheet();
//		if(orderRunSheet.isVerified()) {
//			runSheetsEn.forEach(runSheetEn -> {
//				runSheetEn.setVerified(true);
//				runSheetEn.setVerifiedBy(loggedInUser);
//				runSheetEn.setModifiedBy(loggedInUser);
//				runSheetEn.setModifiedTs(timeNow);
//			});
//			
//		}
		if(runSheetsEn.isEmpty() || orderRunSheet.getId()==0) {
			orderRunSheet.setCreatedBy(loggedInUser);
			orderRunSheet.setCreatedTs(timeNow);
			orderRunSheet.setModifiedBy(loggedInUser);
			orderRunSheet.setModifiedTs(timeNow);
			orderEn.addRunSheet(orderRunSheet);
			logger.info("new run sheet added for the order "+orderId);
		} else {
			runSheetsEn.stream()
			   .filter(runSheetEn -> runSheetEn.getId()== orderRunSheet.getId())
			   .findFirst()
			   .ifPresent(runSheetEn -> {
				   if(isAddrChanged) {
					   runSheetEn.setAddrChanged(orderRunSheet.isAddrChanged());
					   logger.info("Addr Change flag updated for the order "+orderId);
				   } else {
					   runSheetEn.setFirstName(orderRunSheet.getFirstName());
					   runSheetEn.setMiddleName(orderRunSheet.getMiddleName());
					   runSheetEn.setLastName(orderRunSheet.getLastName());
					   runSheetEn.setJudg(orderRunSheet.isJudg());
					   runSheetEn.setYear(orderRunSheet.getYear());
					   runSheetEn.setEstate(orderRunSheet.getEstate());
					   runSheetEn.setPi(orderRunSheet.isPi());
					   logger.info("Run sheet details are updated for the order "+orderId);
				   }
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
		logger.info("Worksheet details are updated successfully for order with the ID :: "+ order.getId());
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
			propInfoEn.setCertifiedDt(propInfo.getCertifiedDt());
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
			propInfoEn.setJudgCertifiedDt(propInfo.getJudgCertifiedDt());
			if(propInfo.isVerified()) {
				propInfoEn.setVerified(true);
				propInfoEn.setVerifiedBy(loggedInUser);
			}
		}
		
		entityManager.merge(orderEn);
		logger.info("Property info details are updated successfully for order with the ID :: "+ order.getId());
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
					   deedEn.setDeedSubType(deedInfo.getDeedSubType());
					   deedEn.setDocId(deedInfo.getDocId());
					   deedEn.setDocType(deedInfo.getDocType());
					   deedEn.setDueDt(deedInfo.getDueDt());
					   deedEn.setDt(deedInfo.getDt());
					   deedEn.setGrantee(deedInfo.getGrantee());
					   deedEn.setGrantor(deedInfo.getGrantor());
					   deedEn.setGroundRent(deedInfo.getGroundRent());
					   deedEn.setModifiedBy(loggedInUser);
					   deedEn.setModifiedTs(timeNow);
					   deedEn.setNotArmsLength(deedInfo.isNotArmsLength());
					   deedEn.setOthersType(deedInfo.getOthersType());
					   deedEn.setOutSale(deedInfo.isOutSale());
					   deedEn.setPg(deedInfo.getPg());
					   deedEn.setRec(deedInfo.getRec());
					   deedEn.setVestee(deedInfo.getVestee());
				   }
				   
				   
			   });
		}
		
		entityManager.merge(orderEn);
		logger.info("Deed info details are updated successfully for order with the ID :: "+ orderId);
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
								   logger.info("Deleted the Deed/Mortgage having the ID " +m.getId());
							   }
						   } else {
							   	  m.setAmount(mortgage.getAmount());
								  m.setBk(mortgage.getBk());
								  m.setBlank(mortgage.isBlank());
								  m.setClose(mortgage.isClose());
								  m.setComments(mortgage.getComments());
								  m.setDocId(mortgage.getDocId());
								  m.setDocType(mortgage.getDocType());
								  m.setDt(mortgage.getDt());
								  m.setMaturityDt(mortgage.getMaturityDt());
								  m.setModifiedBy(loggedInUser);
								  m.setModifiedTs(timeNow);
								  m.setMortagagor(mortgage.getMortagagor());
								  m.setMortagee(mortgage.getMortagee());
								  m.setMortgageType(mortgage.getMortgageType());
								  m.setOpen(mortgage.isOpen());
								  m.setOthersType(mortgage.getOthersType());
								  m.setPg(mortgage.getPg());
								  m.setRec(mortgage.getRec());
								  m.setTrustee(mortgage.getTrustee());
								  m.setLender(mortgage.getLender());
						   }
					  });
		}
		
		entityManager.merge(orderEn);
		logger.info("Mortgage details are updated successfully for order with the ID :: "+ orderId);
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
							  t.setDocType(title.getDocType());
							  t.setDt(title.getDt());
							  t.setGrantee(title.getGrantee());
							  t.setGrantor(title.getGrantor());
							  t.setModifiedBy(loggedInUser);
							  t.setModifiedTs(timeNow);
							  t.setNotArmsLength(title.isNotArmsLength());
							  t.setPg(title.getPg());
							  t.setRec(title.getRec());
							  t.setTitleDeedOthersType(title.getTitleDeedOthersType());
						  }
						 
					  });
		}
		
		entityManager.merge(orderEn);
		logger.info("Chain of details are updated successfully for order with the ID :: "+ orderId);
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
						  logger.info("Found the judgment object to update");
						  
						  if(judgment.isDeleted()) {
							  boolean isJudgDel = orderEn.removeJudgLiens(j);  
							  if(isJudgDel) logger.info("Deleted the judgment with the id "+ judgment.getId());
						  }
						  else if(judgment.getComments() != null  || judgment.getPiCjScComments() != null || judgment.getBlockLot() != null) {
							  logger.info("UPdating the Judgment Generic/PICJSC/BlockLot Comments");
							  j.setComments(judgment.getComments());
							  j.setBlockLot(judgment.getBlockLot());
							  j.setPiCjScComments(judgment.getPiCjScComments());
						  } else {
							  j.setBankruptcy(judgment.getBankruptcy());
							  j.setBankruptcyRes(judgment.getBankruptcyRes());
							  j.setBlockLot(judgment.getBlockLot());
							  j.setCaseNos(judgment.getCaseNos());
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
						  }
						  
//						  List<JudgmentCase> judgCaseEn = j.getJudgCases();
//						  List<JudgmentCase> judgCases =  judgment.getJudgCases()==null? new ArrayList<JudgmentCase>() : judgment.getJudgCases();
//						  if(!judgCases.isEmpty()) {
//							  if(judgCaseEn.isEmpty()) {
//								 judgCases.forEach(c -> {
//									c.setCreatedBy(loggedInUser);
//									c.setCreatedTs(timeNow);
//									c.setModifiedBy(loggedInUser);
//									c.setModifiedTs(timeNow);
//									j.addJudgCase(c);
//								 });
//							  } else {
//								  Map<Integer, JudgmentCase> judgMap = judgCaseEn.stream()
//										  										 .collect(Collectors.toMap(JudgmentCase::getId, judg -> judg));
//								  judgCases.forEach(c -> {
//									  
//									  if(c.getId() == 0) {
//										  c.setCreatedBy(loggedInUser);
//										  c.setCreatedTs(timeNow);
//										  c.setModifiedBy(loggedInUser);
//										  c.setModifiedTs(timeNow);
//										  j.addJudgCase(c);
//									  } else {
//										  JudgmentCase caseEn = judgMap.get(c.getId());
//										  caseEn.setCaseAmt(c.getCaseAmt());
//										  caseEn.setCaseNo(c.getCaseNo());
//										  caseEn.setCaseType(c.getCaseType());
//										  caseEn.setComments(c.getComments());
//										  caseEn.setDependent(c.getDependent());
//										  caseEn.setModifiedBy(loggedInUser);
//										  caseEn.setModifiedTs(timeNow);
//										  caseEn.setPgBkInstNo(c.getPgBkInstNo());
//										  caseEn.setPlaintiff(c.getPlaintiff());
//										  caseEn.setRecordedDt(c.getRecordedDt());
//									  }
//								  });
//							  }
//						  }
						  
					  });
		}
		
		entityManager.merge(orderEn);
		logger.info("Judgment name details are updated successfully for order with the ID :: "+ orderId);
	}
	
	@Override
	public void updateOrderJudgCaseDtls(int orderId, int judgId, JudgmentCase judgCaseDtls) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();

		List<OrderJudgLiens> judgmentEn = orderEn.getOrderJudgLiens();
		judgmentEn.stream()
		.filter(j -> j.getId()==judgId)
		.findFirst()
		.ifPresent(j -> {
			List<JudgmentCase> judgCaseListEn = j.getJudgCases();
			if(judgCaseDtls.getId()==0) {
				logger.info("Adding the new case to judgment");
				judgCaseDtls.setCreatedBy(loggedInUser);
				judgCaseDtls.setCreatedTs(timeNow);
				judgCaseDtls.setModifiedBy(loggedInUser);
				judgCaseDtls.setModifiedTs(timeNow);
				j.addJudgCase(judgCaseDtls);
			} else {
				judgCaseListEn.stream()
				.filter(judgCase -> judgCase.getId()==judgCaseDtls.getId())
				.findFirst()
				.ifPresent(caseEn -> {
					logger.info("Case details found to update the details");
					if(judgCaseDtls.isDeleted()) {
						boolean deleted = j.removeJudgCase(caseEn);
						if(deleted) {
							logger.info("Deleted the judgment case details having the ID " +judgCaseDtls.getId());
						}
					} else {
						caseEn.setCaseType(judgCaseDtls.getCaseType());
						caseEn.setCaseNo(judgCaseDtls.getCaseNo());
						caseEn.setRecordedDt(judgCaseDtls.getRecordedDt());
						caseEn.setCasePgNo(judgCaseDtls.getCasePgNo());
						caseEn.setCaseBkNo(judgCaseDtls.getCaseBkNo());
						caseEn.setCaseDocType(judgCaseDtls.getCaseDocType());
						caseEn.setDocId(judgCaseDtls.getDocId());
						caseEn.setCaseAmt(judgCaseDtls.getCaseAmt());
						caseEn.setPlaintiff(judgCaseDtls.getPlaintiff());
						caseEn.setDependent(judgCaseDtls.getDependent());
						caseEn.setComments(judgCaseDtls.getComments());
						caseEn.setModifiedBy(loggedInUser);
						caseEn.setModifiedTs(timeNow);
					}
				});
			}
		});

		entityManager.merge(orderEn);
		logger.info("Judgment case details are updated successfully for order with the ID :: "+ orderId + " and Judgment id :: "+ judgId);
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
		logger.info("CR details are updated successfully for order with the ID :: "+ orderId);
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
		logger.info("Additional info details are updated successfully for order with the ID :: "+ orderId);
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
		logger.info("Tax details updated successfully for order with the ID :: "+ orderId);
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
		logger.info("Runsheet verified successfully for order with the ID :: "+ orderId);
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
		logger.info("Property Info verified successfully for order with the ID :: "+ orderId);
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
		logger.info("Deed Info verified successfully for order with the ID :: "+ orderId);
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
		logger.info("Mortgage Info verified successfully for order with the ID :: "+ orderId);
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
		logger.info("Chain of Title verified successfully for order with the ID :: "+ orderId);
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
		logger.info("Judg verified successfully for order with the ID :: "+ orderId);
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
		logger.info("CR verified successfully for order with the ID :: "+ orderId);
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
		logger.info("Additional info verified successfully for order with the ID :: "+ orderId);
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
		logger.info("Tax verified successfully for order with the ID :: "+ orderId);
	}

	@Override
	public void saveUserAction(int orderId, OrderUserActions userAction) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		userAction.setCreatedBy(loggedInUser);
		userAction.setCreatedTs(new Date());
		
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

	

	@Override
	public void updateOrderSearchLink(int orderId, OrderSearchLinks link) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderSearchLinks> linkEn = orderEn.getOrderSearchLinks();
		if(linkEn.isEmpty() || link.getId()==0) {
			link.setCreatedBy(loggedInUser);
			link.setCreatedTs(timeNow);
			link.setModifiedBy(loggedInUser);
			link.setModifiedTs(timeNow);
			orderEn.addSearchLinks(link);
		} else {
			linkEn.stream()
					  .filter(l -> l.getId()==link.getId())
					  .findFirst()
					  .ifPresent(l -> {
						  
							 l.setModifiedBy(loggedInUser);
							 l.setModifiedTs(timeNow);
							 l.setNotes(link.getNotes());
							 l.setOptions(link.getOptions());
							 l.setPassword(link.getPassword());
							 l.setUrl(link.getUrl());
							 l.setUsername(link.getUsername());
					  });
		}
		entityManager.merge(orderEn);
	}
	
	@Override
	public void deleteOrderSearchLink(int orderId, OrderSearchLinks link) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderSearchLinks searchLink = entityManager.find(OrderSearchLinks.class, link.getId());
		if(searchLink != null) {
			boolean removed = orderEn.removeSearchLinks(searchLink);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Search link with the ID:"+ link.getId() +" deleted successfully");
			}
		}
	}

	@Override
	public void updateSplRequirements(int orderId, SpecialRequirement req) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<SpecialRequirement> splReqEn = orderEn.getOrderSplRequirements();
		if(splReqEn.isEmpty() || req.getId()==0) {
			req.setCreatedBy(loggedInUser);
			req.setCreatedTs(timeNow);
			req.setModifiedBy(loggedInUser);
			req.setModifiedTs(timeNow);
			orderEn.addSplRequirement(req);
		} else {
			splReqEn.stream()
					  .filter(r -> r.getId()==req.getId())
					  .findFirst()
					  .ifPresent(reqEn -> {
						  
						  reqEn.setModifiedBy(loggedInUser);
						  reqEn.setModifiedTs(timeNow);
						  reqEn.setContent(req.getContent());
					  });
		}
		entityManager.merge(orderEn);
	}

	@Override
	public void deleteSplRequirement(int orderId, SpecialRequirement req) {
		Order orderEn = entityManager.find(Order.class, orderId);
		SpecialRequirement splReqEn = entityManager.find(SpecialRequirement.class, req.getId());
		if(splReqEn != null) {
			boolean removed = orderEn.removeSplRequirement(splReqEn);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Special requirement with the ID:"+ req.getId() +" deleted successfully");
			}
		}
		
	}

	@Override
	public void updatePipDtls(int orderId, OrderPIPDtls pip) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderPIPDtls> pipEn = orderEn.getOrderPIPDtls();
		if(pipEn.isEmpty() || pip.getId()==0) {
			pip.setCreatedBy(loggedInUser);
			pip.setCreatedTs(timeNow);
			pip.setModifiedBy(loggedInUser);
			pip.setModifiedTs(timeNow);
			orderEn.addPipDtls(pip);
		} else {
			pipEn.stream()
					  .filter(p -> p.getId()==pip.getId())
					  .findFirst()
					  .ifPresent(entity -> {
						  
						  entity.setModifiedBy(loggedInUser);
						  entity.setModifiedTs(timeNow);
						  entity.setIssueType(pip.getIssueType());
						  entity.setStatus(pip.getStatus());
						  entity.setSubject(pip.getSubject());
						  entity.setMsgFromClient(pip.getMsgFromClient());
						  entity.setClosingComments(pip.getClosingComments());
					  });
		}
		entityManager.merge(orderEn);
		logger.info("PIP Dtls with the ID:"+ pip.getId() +" updated successfully");
		
	}

	@Override
	public void deletePipDtls(int orderId, OrderPIPDtls pip) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderPIPDtls pipEn = entityManager.find(OrderPIPDtls.class, pip.getId());
		if(pipEn != null) {
			boolean removed = orderEn.removePipDtls(pipEn);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("PIP Dtls with the ID:"+ pip.getId() +" deleted successfully");
			}
		}
		
	}

	@Override
	public void updateTaskDtls(int orderId, OrderTaskDtls task) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderTaskDtls> splReqEn = orderEn.getOrderTaskDtls();
		if(splReqEn.isEmpty() || task.getId()==0) {
			task.setCreatedBy(loggedInUser);
			task.setCreatedTs(timeNow);
			orderEn.addTaskDtls(task);
		} else {
			splReqEn.stream()
					  .filter(t -> t.getId()==task.getId())
					  .findFirst()
					  .ifPresent(taskEn -> {
						  
						  taskEn.setCategory(task.getCategory());
						  taskEn.setStatus(task.getStatus());
						  taskEn.setTaskDesc(task.getTaskDesc());
						  if("CLOSE".equalsIgnoreCase(task.getStatus())) {
							  taskEn.setCompletedBy(loggedInUser);
							  taskEn.setCompletedTs(timeNow);
						  }
						  taskEn.setCompletedDesc(task.getCompletedDesc());
					  });
		}
		entityManager.merge(orderEn);
		logger.info("Task Dtls with the ID:"+ task.getId() +" updated successfully");
	}

	@Override
	public void deleteTaskDtls(int orderId, OrderTaskDtls task) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderTaskDtls entity = entityManager.find(OrderTaskDtls.class, task.getId());
		if(entity != null) {
			boolean removed = orderEn.removeTaskDtls(entity);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Task Dtls with the ID:"+ task.getId() +" deleted successfully");
			}
		}
	}

	@Override
	public void updateQueryInvDtls(int orderId, OrderQueryInvDtls query) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderQueryInvDtls> queryEn = orderEn.getOrderQueryInvDtls();
		if(queryEn.isEmpty() || query.getId()==0) {
			query.setCreatedBy(loggedInUser);
			query.setCreatedTs(timeNow);
			query.setModifiedBy(loggedInUser);
			query.setModifiedTs(timeNow);
			orderEn.addQueryInvDtls(query);
		} else {
			queryEn.stream()
					  .filter(p -> p.getId()==query.getId())
					  .findFirst()
					  .ifPresent(entity -> {
						  
						  entity.setModifiedBy(loggedInUser);
						  entity.setModifiedTs(timeNow);
						  entity.setQueryType(query.getQueryType());
						  entity.setQueryDesc(query.getQueryDesc());
					  });
		}
		entityManager.merge(orderEn);
		logger.info("Query Involvement Dtls with the ID:"+ query.getId() +" updated successfully");
	}

	@Override
	public void deleteQueryInvDtls(int orderId, OrderQueryInvDtls query) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderQueryInvDtls entity = entityManager.find(OrderQueryInvDtls.class, query.getId());
		if(entity != null) {
			boolean removed = orderEn.removeQueryInvDtls(entity);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Query Involvement details with the ID:"+ query.getId() +" deleted successfully");
			}
		}
	}

	@Override
	public void updateAddlCostDtls(int orderId, OrderAdditionalCosts addlCost) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		List<OrderAdditionalCosts> entityEn = orderEn.getOrderAddlCosts();
		if(entityEn.isEmpty() || addlCost.getId()==0) {
			addlCost.setCreatedBy(loggedInUser);
			addlCost.setCreatedTs(timeNow);
			addlCost.setModifiedBy(loggedInUser);
			addlCost.setModifiedTs(timeNow);
			orderEn.addAdditionalCost(addlCost);
		} else {
			entityEn.stream()
					  .filter(p -> p.getId()==addlCost.getId())
					  .findFirst()
					  .ifPresent(entity -> {
						  
						  entity.setModifiedBy(loggedInUser);
						  entity.setModifiedTs(timeNow);
						  entity.setCopies(addlCost.getCopies());
						  entity.setCost(addlCost.getCost());
						  entity.setCostDesc(addlCost.getCostDesc());
					  });
		}
		entityManager.merge(orderEn);
		logger.info("Additional cost Dtls with the ID:"+ addlCost.getId() +" updated successfully");
	}

	@Override
	public void deleteAddlCostDtls(int orderId, OrderAdditionalCosts addlCost) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderAdditionalCosts entity = entityManager.find(OrderAdditionalCosts.class, addlCost.getId());
		if(entity != null) {
			boolean removed = orderEn.removeAdditionalCost(entity);;
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Additional cost with the ID:"+ addlCost.getId() +" deleted successfully");
			}
		}
	}

	@Override
	public void verifyOrderInvoice(Order order) {
		Order orderEn = entityManager.find(Order.class, order.getId());
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		OrderInvoice entity = orderEn.getOrderInvoice();
		entity.setVerified(order.getOrderInvoice().isVerified());
		entity.setVerifiedBy(loggedInUser);
		entity.setModifiedBy(loggedInUser); 
		entity.setModifiedTs(new Date());
		
		entityManager.merge(orderEn);
		logger.info("Invoice verified successfully for order with the ID :: "+ order.getId());
	}

	@Override
	public void deleteOrderInvoiceComments(int orderId, InvoiceComments invoiceComments) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderInvoice invoiceEn = orderEn.getOrderInvoice();
		InvoiceComments entity = entityManager.find(InvoiceComments.class, invoiceComments.getId());
		if(null != entity && null != invoiceEn) {
			boolean removed = invoiceEn.removeInvoiceComments(entity);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Invoice comments with the ID:"+ invoiceComments.getId() +" deleted successfully");
			}
		}
	}

	@Override
	public void deleteOrderComments(int orderId, OrderComments orderComments) {
		Order orderEn = entityManager.find(Order.class, orderId);
		OrderComments entity = entityManager.find(OrderComments.class, orderComments.getId());
		if(entity != null) {
			boolean removed = orderEn.removeComments(entity);
			entityManager.merge(orderEn);
			if(removed) {
				logger.info("Order comments with the ID:"+ orderComments.getId() +" deleted successfully");
			}
		}
	}

	@Override
	public void updateOrderLegalInfo(int orderId, OrderLegalInfo legalInfo) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		OrderLegalInfo legalInfoEn = orderEn.getOrderLegalInfo();
		if(legalInfoEn==null) {
			legalInfo.setCreatedBy(loggedInUser);
			legalInfo.setCreatedTs(timeNow);
			legalInfo.setModifiedBy(loggedInUser);
			legalInfo.setModifiedTs(timeNow);
			orderEn.setOrderLegalInfo(legalInfo);
		} else {
			legalInfoEn.setModifiedBy(loggedInUser);
			legalInfoEn.setModifiedTs(timeNow);
			if(legalInfo.isVerified()) {
				legalInfoEn.setVerified(true);
				legalInfoEn.setVerifiedBy(loggedInUser);
				logger.info("Legal Info verified successfully for order with the ID :: "+ orderId);
			} else {
				legalInfoEn.setLegalInfo(legalInfo.getLegalInfo());
			}
		}
		
		entityManager.merge(orderEn);
		logger.info("Legal info details are updated successfully for order with the ID :: "+ orderId);
	}

	@Override
	public void verifyOrderLegalInfo(int orderId, boolean verifyFlag) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		OrderLegalInfo legalInfo = orderEn.getOrderLegalInfo();
		legalInfo.setVerified(verifyFlag);
		legalInfo.setVerifiedBy(loggedInUser);
		legalInfo.setModifiedBy(loggedInUser);
		legalInfo.setModifiedTs(new Date());
		
		entityManager.merge(orderEn);
		logger.info("Legal info verified successfully for order with the ID :: "+ orderId);
	}

	@Override
	public void updateOrderClosingUpdate(int orderId, ClosingUpdate clud,
			boolean isSplReq, boolean isComments, boolean isVerifictaion) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		ClosingUpdate cludEn = orderEn.getClosingUpdate();
		if(cludEn==null) {
			clud.setCreatedBy(loggedInUser);
			clud.setCreatedTs(timeNow);
			clud.setModifiedBy(loggedInUser);
			clud.setModifiedTs(timeNow);
			orderEn.setClosingUpdate(clud);
			logger.info("New closing updated entry added");
		} else {
			if(isSplReq) {
				cludEn.setSplReq(clud.getSplReq());;
				logger.info("Special requirement of closing update with the ID "+ clud.getId() + " updated.");
			}
			else if (isComments) {
				cludEn.setGeneralComments(clud.getGeneralComments());
				logger.info("General comments of closing update with the ID "+ clud.getId() + " updated.");
			} else if (isVerifictaion) {
				cludEn.setVerified(clud.isVerified());
				cludEn.setVerifiedBy(loggedInUser);
				logger.info("CLUD details are verified/unverfied successfully for closing update with the ID :: "+ clud.getId());
			} else {
				cludEn.setSearchDt(clud.getSearchDt());
				cludEn.setHighlighted(clud.isHighlighted());
				cludEn.setIncomplete(clud.isIncomplete());
				cludEn.setLandRecordEffCurrDt(clud.getLandRecordEffCurrDt());
				cludEn.setLandRecordEffPriorDt(clud.getLandRecordEffPriorDt());
				cludEn.setLandRecordEffUnverifiedDt(clud.getLandRecordEffUnverifiedDt());
				cludEn.setJudgLienCurrDt(clud.getJudgLienCurrDt());
				cludEn.setJudgLienPriorDt(clud.getJudgLienPriorDt());
				cludEn.setJudgLienUnverifiedDt(clud.getJudgLienUnverifiedDt());
				cludEn.setProbatesCurrDt(clud.getProbatesCurrDt());
				cludEn.setProbatesPriorDt(clud.getProbatesPriorDt());
				cludEn.setUccCurrDt(clud.getUccCurrDt());
				cludEn.setUccPriorDt(clud.getUccPriorDt());
				cludEn.setOtherType(clud.getOtherType());
				cludEn.setOtherTypeCurrDt(clud.getOtherTypeCurrDt());
				cludEn.setOtherTypePriorDt(clud.getOtherTypePriorDt());
				logger.info("closing update date details updated having the ID :: "+ clud.getId());
			}
			cludEn.setModifiedTs(timeNow);
			cludEn.setModifiedBy(loggedInUser);
		}
		
		entityManager.merge(orderEn);
		logger.info("CLUD details are updated successfully for order with the ID :: "+ orderId);
	}

	@Override
	public void updateOrderClosingUpdateInstDtls(int orderId, int cludId, ClosingUpdateInstDtls cludInstDtls) {
		logger.info("updateOrderClosingUpdateInstDtls DAO layer");
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();

		ClosingUpdate cludEn = orderEn.getClosingUpdate();
		List<ClosingUpdateInstDtls> instDtlsListEn = cludEn.getInstrDtls();
		if(instDtlsListEn.isEmpty() || cludInstDtls.getId()==0) {
			cludInstDtls.setCreatedBy(loggedInUser);
			cludInstDtls.setCreatedTs(timeNow);
			cludInstDtls.setModifiedBy(loggedInUser);
			cludInstDtls.setModifiedTs(timeNow);
			cludEn.addInstDtls(cludInstDtls);
		} else {
			instDtlsListEn.stream()
					  .filter(i -> i.getId()==cludInstDtls.getId())
					  .findFirst()
					  .ifPresent(i -> {
						  
						  if(cludInstDtls.isDeleted()) {
							   boolean deleted = cludEn.removeInstDtls(i);
							   if(deleted) {
								   logger.info("Deleted the instruments having the ID " + i.getId());
							   }
						  }
						  else {
							  i.setComments(cludInstDtls.getComments());
							  i.setDependant(cludInstDtls.getDependant());
							  i.setHighlighted(cludInstDtls.isHighlighted());
							  i.setInstNo(cludInstDtls.getInstNo());
							  i.setInstType(cludInstDtls.getInstType());
							  i.setPlaintiff(cludInstDtls.getPlaintiff());
							  i.setRecDt(cludInstDtls.getRecDt());
							  i.setModifiedBy(loggedInUser);
							  i.setModifiedTs(timeNow);
						  }
						 
					  });
		}
		
		entityManager.merge(orderEn);
		logger.info("Instruments details are updated successfully for closing update with the ID:: "+ cludId);
	}


	@Override
	public void updateOrderTaxDetials(int orderId, TaxDetails taxDtls, boolean isSplReq, boolean isVerification) {
		Order orderEn = entityManager.find(Order.class, orderId);
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		String loggedInUser = authentication.getName();
		Date timeNow = new Date();
		
		TaxDetails taxDtlsEn = orderEn.getTaxDtls();
		if(taxDtlsEn==null) {
			taxDtls.setCreatedBy(loggedInUser);
			taxDtls.setCreatedTs(timeNow);
			taxDtls.setModifiedBy(loggedInUser);
			taxDtls.setModifiedTs(timeNow);
			orderEn.setTaxDtls(taxDtls);
		} else {
			if(isSplReq) {
				taxDtlsEn.setSplReq(taxDtls.getSplReq());
				logger.info("Sepcial requirements are updated successfully for tax details with the ID :: "+ taxDtls.getId());
			}
			else if(isVerification) {
				taxDtlsEn.setVerified(taxDtls.isVerified());
				taxDtlsEn.setVerifiedBy(loggedInUser);
				logger.info("CLUD TAX details are verified successfully for tax details with the ID :: "+ taxDtls.getId());
			} 
			else {
				taxDtlsEn.setTotTaxDue(taxDtls.getTotTaxDue());
				taxDtlsEn.setTotTaxPaid(taxDtls.getTotTaxPaid());
			}
			taxDtlsEn.setModifiedBy(loggedInUser);
			taxDtlsEn.setModifiedTs(timeNow);
		}
		
		entityManager.merge(orderEn);
		logger.info("CLUD TAX details are updated successfully for order with the ID :: "+ orderId);
	}

}
