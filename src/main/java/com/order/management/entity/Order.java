package com.order.management.entity;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.OneToOne;
import javax.persistence.Table;
import javax.persistence.Transient;

import org.hibernate.annotations.LazyCollection;
import org.hibernate.annotations.LazyCollectionOption;
import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name = "GN_ORDER")
public class Order {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;

    @Column(name = "order_ref_no")
    private String orderRefNo;
    
    @Column(name = "client_id")
	private String clientId;
    
    @Column(name = "client_email")
   	private String clientEmailId;
    
//    @Column(name= "cust_id")
//    private String custId;
    
    @Column(name = "cust_ref_no")
    private String custRefNo;
    
    @Column(name = "order_type")
    private String orderType;
    
    @Column(name = "status")
    private String status;
    
    @Transient
    private String moveToStatus;
    
    @Column(name= "move_after_push_staus")
    private String moveAfterPushStatus;
    
    @Column(name = "borrower_name")
    private String borrowerName;
    
    @Column(name = "parcel_id")
    private String parcelId;
    
    @Column(name = "buyer_name")
    private String buyerName;
    
    @Column(name = "address")
    private String address;
    
    @Column(name = "property_type")
    private String propertyType;
    
    @Column(name = "received_mode")
    private String receivedMode;
    
    @Column(name = "sent_mode")
    private String sentMode;
    
    @Column(name = "county")
    private Long county;
    
    @Column(name = "state")
    private Long state;
    
    @Column(name = "city")
    private String city;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    @Column(name = "received_dt")
    private Date receivedDt;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    @Column(name = "sent_dt")
    private Date sentDt;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    @Column(name = "desired_eff_dt")
    private Date desiredEffDt;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    @Column(name = "due_dt")
    private Date dueDt;
    
    @Column(name= "zipcode")
    private int zipCode;
    
    @Column(name="spl_req")
    private String splReq;
    
    @Column(name= "notes")
    private String notes;
    
    @Column(name= "order_category")
    private String orderCategory;
    
    @Column(name= "file_path")
    private String filePath;
    
    @Column(name= "created_by")
    private String createdBy;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Column(name = "created_ts")
    private Date createdTs;
    
    @Column(name= "modified_by")
    private String modifiedBy;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Column(name = "modified_ts")
    private Date modifiedTs;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Transient
    private Date toDt;
    
    @Transient
    private String stateName;
    
    @Transient
    private String countyName;
    
    @Column(name= "pi_comments", columnDefinition = "TEXT")
    private String piComments;

    public Date getToDt() {
        return toDt;
    }

    public void setToDt(Date toDt) {
        this.toDt = toDt;
    }
    
    public String getPiComments() {
		return piComments;
	}

	public void setPiComments(String piComments) {
		this.piComments = piComments;
	}


	@OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderGeneralChk orderGeneralChecks;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderJLChk orderJLChecks;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderTaxChk orderTaxChecks;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderRequirements orderRequirements;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderWorkSheet orderWorkSheet;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderPropertyInfo orderPropertyInfo;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderInvoice orderInvoice;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderAdditionalInfo orderAddlInfo;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private OrderLegalInfo orderLegalInfo;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private ClosingUpdate closingUpdate;
    
    @OneToOne(mappedBy = "order", cascade = CascadeType.MERGE, fetch = FetchType.LAZY)
    private TaxDetails taxDtls;
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderAdditionalCosts> orderAddlCosts = new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderPIPDtls> orderPIPDtls = new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderQueryInvDtls> orderQueryInvDtls = new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderTaskDtls> orderTaskDtls =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderComments> orderComments =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderCEDtls> orderCeDtls =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderRunSheet> orderRunSheet =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderDeedInfo> orderDeedInfo =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderMortgageInfo> orderMortgageInfo =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderChainOfTitle> orderChainOfTitle =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderJudgLiens> orderJudgLiens =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderCRs> orderCRs =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderTaxAssesment> orderTaxAssesments =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderUserActions> orderUserActions =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderStatusHistory> orderStatusHistory =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderSearchLinks> orderSearchLinks =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SpecialRequirement> orderSplRequirements =  new ArrayList<>();
    
    @LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<PropertyInsight> propertyInsight =  new ArrayList<>();
    
    public void addPropertyInsight(PropertyInsight pi) {
    	propertyInsight.add(pi);
        pi.setOrder(this);
    }

    public boolean removePropertyInsight(PropertyInsight pi) {
    	boolean b = propertyInsight.remove(pi);
        pi.setOrder(null);
        return b;
    }
    
    public void addSplRequirement(SpecialRequirement req) {
    	orderSplRequirements.add(req);
        req.setOrder(this);
    }

    public boolean removeSplRequirement(SpecialRequirement req) {
    	boolean b = orderSplRequirements.remove(req);
        req.setOrder(null);
        return b;
    }
    
    public void addSearchLinks(OrderSearchLinks link) {
    	orderSearchLinks.add(link);
        link.setOrder(this);
    }

    public boolean removeSearchLinks(OrderSearchLinks link) {
    	boolean b = orderSearchLinks.remove(link);
        link.setOrder(null);
        return b;
    }
    
    public void addAdditionalCost(OrderAdditionalCosts cost) {
    	orderAddlCosts.add(cost);
        cost.setOrder(this);
    }

    public boolean removeAdditionalCost(OrderAdditionalCosts cost) {
    	boolean b = orderAddlCosts.remove(cost);
        cost.setOrder(null);
        return b;
    }
    
    public void addPipDtls(OrderPIPDtls pipDtls) {
    	orderPIPDtls.add(pipDtls);
    	pipDtls.setOrder(this);
    }
    
    public boolean removePipDtls(OrderPIPDtls pipDtls) {
    	boolean b = orderPIPDtls.remove(pipDtls);
    	pipDtls.setOrder(null);
    	return b;
    }
    
    public void addQueryInvDtls(OrderQueryInvDtls queryInvDtls) {
    	orderQueryInvDtls.add(queryInvDtls);
    	queryInvDtls.setOrder(this);
    }
    
    public boolean removeQueryInvDtls(OrderQueryInvDtls queryInvDtls) {
    	boolean b = orderQueryInvDtls.remove(queryInvDtls);
    	queryInvDtls.setOrder(null);
    	return b;
    }
    
    public void addTaskDtls(OrderTaskDtls task) {
    	orderTaskDtls.add(task);
    	task.setOrder(this);
    }
    
    public boolean removeTaskDtls(OrderTaskDtls task) {
    	boolean b = orderTaskDtls.remove(task);
    	task.setOrder(null);
    	return b;
    }
    
    public void addComments(OrderComments comment) {
    	orderComments.add(comment);
    	comment.setOrder(this);
    }
    
    public boolean removeComments(OrderComments comment) {
    	boolean b = orderComments.remove(comment);
    	comment.setOrder(null);
    	return b;
    }
    
    public void addCEDtls(OrderCEDtls ceDtls) {
    	orderCeDtls.add(ceDtls);
    	ceDtls.setOrder(this);
    }
    
    public boolean removeCEDtls(OrderCEDtls ceDtls) {
    	boolean b = orderCeDtls.remove(ceDtls);
    	ceDtls.setOrder(null);
    	return b;
    }
    
    public void addRunSheet(OrderRunSheet runSheet) {
    	orderRunSheet.add(runSheet);
    	runSheet.setOrder(this);
    }
    
    public boolean removeRunSheet(OrderRunSheet runSheet) {
    	boolean removed = orderRunSheet.remove(runSheet);
//    	runSheet.setOrder(null);
    	return removed;
    }
    
    public void addDeedInfo(OrderDeedInfo deedInfo) {
    	orderDeedInfo.add(deedInfo);
    	deedInfo.setOrder(this);
    }
    
    public boolean removeDeedInfo(OrderDeedInfo deedInfo) {
    	boolean removed = orderDeedInfo.remove(deedInfo);
    	deedInfo.setOrder(null);
    	return removed;
    }
    
    public void addMortgageInfo(OrderMortgageInfo mortgageInfo) {
    	orderMortgageInfo.add(mortgageInfo);
    	mortgageInfo.setOrder(this);
    }

    public boolean removeMortgageInfo(OrderMortgageInfo mortgageInfo) {
    	boolean removed = orderMortgageInfo.remove(mortgageInfo);
    	mortgageInfo.setOrder(null);
    	return removed;
    }
    
    public void addChainOfTitle(OrderChainOfTitle chainOfTitle) {
    	orderChainOfTitle.add(chainOfTitle);
    	chainOfTitle.setOrder(this);
    }
    
    public boolean removeChainOfTitle(OrderChainOfTitle chainOfTitle) {
    	boolean removed = orderChainOfTitle.remove(chainOfTitle);
    	chainOfTitle.setOrder(null);
    	return removed;
    }
    
    public void addCRs(OrderCRs crs) {
    	orderCRs.add(crs);
    	crs.setOrder(this);
    }
    
    public boolean removeCRs(OrderCRs crs) {
    	boolean removed = orderCRs.remove(crs);
    	crs.setOrder(null);
    	return removed;
    }
    
    public void addJudgLiens(OrderJudgLiens judgLien) {
    	orderJudgLiens.add(judgLien);
    	judgLien.setOrder(this);
    }
    
    public boolean removeJudgLiens(OrderJudgLiens judgLien) {
    	boolean removed = orderJudgLiens.remove(judgLien);
    	judgLien.setOrder(null);
    	return removed;
    }
    
    public void addTaxAssessments(OrderTaxAssesment taxAssessment) {
    	orderTaxAssesments.add(taxAssessment);
    	taxAssessment.setOrder(this);
    }
    
    public boolean removeTaxAssessments(OrderTaxAssesment taxAssessment) {
    	boolean removed = orderTaxAssesments.remove(taxAssessment);
    	taxAssessment.setOrder(null);
    	return removed;
    }
    
    public void addUserAction(OrderUserActions userAction) {
    	orderUserActions.add(userAction);
    	userAction.setOrder(this);
    }
    
    public boolean removeUserAction(OrderUserActions userAction) {
    	boolean removed = orderUserActions.remove(userAction);
    	userAction.setOrder(null);
    	return removed;
    }
    
    public void addStatusHistory(OrderStatusHistory statusHistory) {
    	orderStatusHistory.add(statusHistory);
    	statusHistory.setOrder(this);
    }
    
    public void removeStatusHistory(OrderStatusHistory statusHistory) {
    	orderStatusHistory.remove(statusHistory);
    	statusHistory.setOrder(null);
    }
    
    
	public int getId() {
		return id;
	}

	public String getOrderRefNo() {
		return orderRefNo;
	}

	public String getClientId() {
		return clientId;
	}

	public String getCustRefNo() {
		return custRefNo;
	}

	public String getOrderType() {
		return orderType;
	}

	public String getStatus() {
		return status;
	}

	public String getBorrowerName() {
		return borrowerName;
	}

	public String getParcelId() {
		return parcelId;
	}

	public String getBuyerName() {
		return buyerName;
	}

	public String getAddress() {
		return address;
	}

	public String getPropertyType() {
		return propertyType;
	}

	public String getReceivedMode() {
		return receivedMode;
	}

	public String getSentMode() {
		return sentMode;
	}

	public Long getCounty() {
		return county;
	}

	public Long getState() {
		return state;
	}

	public String getCity() {
		return city;
	}

	public Date getReceivedDt() {
		return receivedDt;
	}

	public Date getSentDt() {
		return sentDt;
	}

	public Date getDesiredEffDt() {
		return desiredEffDt;
	}

	public Date getDueDt() {
		return dueDt;
	}

	public int getZipCode() {
		return zipCode;
	}

	public String getSplReq() {
		return splReq;
	}

	public String getNotes() {
		return notes;
	}

	public String getOrderCategory() {
		return orderCategory;
	}

	public String getFilePath() {
		return filePath;
	}

	public String getCreatedBy() {
		return createdBy;
	}

	public Date getCreatedTs() {
		return createdTs;
	}

	public String getModifiedBy() {
		return modifiedBy;
	}

	public Date getModifiedTs() {
		return modifiedTs;
	}


	public OrderJLChk getOrderJLChecks() {
		return orderJLChecks;
	}

	public OrderTaxChk getOrderTaxChecks() {
		return orderTaxChecks;
	}

	public List<OrderAdditionalCosts> getOrderAddlCosts() {
		return orderAddlCosts;
	}

	public OrderRequirements getOrderRequirements() {
		return orderRequirements;
	}

	public List<OrderPIPDtls> getOrderPIPDtls() {
		return orderPIPDtls;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setOrderRefNo(String orderRefNo) {
		this.orderRefNo = orderRefNo;
	}

	public void setClientId(String clientId) {
		this.clientId = clientId;
	}

	public void setCustRefNo(String custRefNo) {
		this.custRefNo = custRefNo;
	}

	public void setOrderType(String orderType) {
		this.orderType = orderType;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public void setBorrowerName(String borrowerName) {
		this.borrowerName = borrowerName;
	}

	public void setParcelId(String parcelId) {
		this.parcelId = parcelId;
	}

	public void setBuyerName(String buyerName) {
		this.buyerName = buyerName;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public void setPropertyType(String propertyType) {
		this.propertyType = propertyType;
	}

	public void setReceivedMode(String receivedMode) {
		this.receivedMode = receivedMode;
	}

	public void setSentMode(String sentMode) {
		this.sentMode = sentMode;
	}

	public void setCounty(Long county) {
		this.county = county;
	}

	public void setState(Long state) {
		this.state = state;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public void setReceivedDt(Date receivedDt) {
		this.receivedDt = receivedDt;
	}

	public void setSentDt(Date sentDt) {
		this.sentDt = sentDt;
	}

	public void setDesiredEffDt(Date desiredEffDt) {
		this.desiredEffDt = desiredEffDt;
	}

	public void setDueDt(Date dueDt) {
		this.dueDt = dueDt;
	}

	public void setZipCode(int zipCode) {
		this.zipCode = zipCode;
	}

	public void setSplReq(String splReq) {
		this.splReq = splReq;
	}

	public void setNotes(String notes) {
		this.notes = notes;
	}

	public void setOrderCategory(String orderCategory) {
		this.orderCategory = orderCategory;
	}

	public void setFilePath(String filePath) {
		this.filePath = filePath;
	}

	public void setCreatedBy(String createdBy) {
		this.createdBy = createdBy;
	}

	public void setCreatedTs(Date createdTs) {
		this.createdTs = createdTs;
	}

	public void setModifiedBy(String modifiedBy) {
		this.modifiedBy = modifiedBy;
	}

	public void setModifiedTs(Date modifiedTs) {
		this.modifiedTs = modifiedTs;
	}

	public OrderGeneralChk getOrderGeneralChecks() {
		return orderGeneralChecks;
	}

	public void setOrderGeneralChecks(OrderGeneralChk orderGeneralChecks) {
		this.orderGeneralChecks = orderGeneralChecks;
		if(orderGeneralChecks!=null) {
			orderGeneralChecks.setOrder(this);
		}
	}

	public void setOrderJLChecks(OrderJLChk orderJLChecks) {
		this.orderJLChecks = orderJLChecks;
		if(orderJLChecks != null) {
			orderJLChecks.setOrder(this);
		}
	}

	public void setOrderTaxChecks(OrderTaxChk orderTaxChecks) {
		this.orderTaxChecks = orderTaxChecks;
		if(orderTaxChecks != null) {
			orderTaxChecks.setOrder(this);
		}
	}

	public void setOrderRequirements(OrderRequirements orderRequirements) {
		this.orderRequirements = orderRequirements;
		if(orderRequirements != null) {
			orderRequirements.setOrder(this);
		}
	}
	
	public void setOrderWorkSheet(OrderWorkSheet orderWorkSheet) {
		this.orderWorkSheet = orderWorkSheet;
		if(orderWorkSheet!=null) {
			orderWorkSheet.setOrder(this);
		}
	}
	
	public void setOrderPropertyInfo(OrderPropertyInfo orderPropertyInfo) {
		this.orderPropertyInfo = orderPropertyInfo;
		if(orderPropertyInfo!=null) {
			orderPropertyInfo.setOrder(this);
		}
	}

	public void setOrderAddlInfo(OrderAdditionalInfo orderAddlInfo) {
		this.orderAddlInfo = orderAddlInfo;
		if(orderAddlInfo!=null) {
			orderAddlInfo.setOrder(this);
		}
	}
	
	public void setOrderLegalInfo(OrderLegalInfo orderLegalInfo) {
		this.orderLegalInfo = orderLegalInfo;
		if(orderLegalInfo != null) {
			orderLegalInfo.setOrder(this);
		}
	}

	public void setOrderInvoice(OrderInvoice orderInvoice) {
		this.orderInvoice = orderInvoice;
		if(orderInvoice!=null) {
			orderInvoice.setOrder(this);
		}
	}
	
	public void setOrderAddlCosts(List<OrderAdditionalCosts> orderAddlCosts) {
		this.orderAddlCosts = orderAddlCosts;
	}
	
	public void setOrderPIPDtls(List<OrderPIPDtls> orderPIPDtls) {
		this.orderPIPDtls = orderPIPDtls;
	}

	public List<OrderQueryInvDtls> getOrderQueryInvDtls() {
		return orderQueryInvDtls;
	}

	public void setOrderQueryInvDtls(List<OrderQueryInvDtls> orderQueryInvDtls) {
		this.orderQueryInvDtls = orderQueryInvDtls;
	}

	public List<OrderTaskDtls> getOrderTaskDtls() {
		return orderTaskDtls;
	}

	public void setOrderTaskDtls(List<OrderTaskDtls> orderTaskDtls) {
		this.orderTaskDtls = orderTaskDtls;
	}

	public List<OrderComments> getOrderComments() {
		return orderComments;
	}

	public void setOrderComments(List<OrderComments> orderComments) {
		this.orderComments = orderComments;
	}

	public List<OrderCEDtls> getOrderCeDtls() {
		return orderCeDtls;
	}

	public void setOrderCeDtls(List<OrderCEDtls> orderCeDtls) {
		this.orderCeDtls = orderCeDtls;
	}

	public List<OrderRunSheet> getOrderRunSheet() {
		return orderRunSheet;
	}

	public void setOrderRunSheet(List<OrderRunSheet> orderRunSheet) {
		this.orderRunSheet = orderRunSheet;
	}

	public OrderWorkSheet getOrderWorkSheet() {
		return orderWorkSheet;
	}

	public OrderPropertyInfo getOrderPropertyInfo() {
		return orderPropertyInfo;
	}

	public OrderInvoice getOrderInvoice() {
		return orderInvoice;
	}
	
	public OrderAdditionalInfo getOrderAddlInfo() {
		return orderAddlInfo;
	}
	
	public OrderLegalInfo getOrderLegalInfo() {
		return orderLegalInfo;
	}

	public List<OrderDeedInfo> getOrderDeedInfo() {
		return orderDeedInfo;
	}

	public void setOrderDeedInfo(List<OrderDeedInfo> orderDeedInfo) {
		this.orderDeedInfo = orderDeedInfo;
	}

	public List<OrderMortgageInfo> getOrderMortgageInfo() {
		return orderMortgageInfo;
	}

	public void setOrderMortgageInfo(List<OrderMortgageInfo> orderMortgageInfo) {
		this.orderMortgageInfo = orderMortgageInfo;
	}

	public List<OrderChainOfTitle> getOrderChainOfTitle() {
		return orderChainOfTitle;
	}

	public List<OrderJudgLiens> getOrderJudgLiens() {
		return orderJudgLiens;
	}

	public List<OrderCRs> getOrderCRs() {
		return orderCRs;
	}

	public List<OrderTaxAssesment> getOrderTaxAssesments() {
		return orderTaxAssesments;
	}

	public void setOrderChainOfTitle(List<OrderChainOfTitle> orderChainOfTitle) {
		this.orderChainOfTitle = orderChainOfTitle;
	}

	public void setOrderJudgLiens(List<OrderJudgLiens> orderJudgLiens) {
		this.orderJudgLiens = orderJudgLiens;
	}

	public void setOrderCRs(List<OrderCRs> orderCRs) {
		this.orderCRs = orderCRs;
	}

	public void setOrderTaxAssesments(List<OrderTaxAssesment> orderTaxAssesments) {
		this.orderTaxAssesments = orderTaxAssesments;
	}

	public List<OrderUserActions> getOrderUserActions() {
		return orderUserActions;
	}

	public void setOrderUserActions(List<OrderUserActions> orderUserActions) {
		this.orderUserActions = orderUserActions;
	}

	public List<OrderStatusHistory> getOrderStatusHistory() {
		return orderStatusHistory;
	}

	public void setOrderStatusHistory(List<OrderStatusHistory> orderStatusHistory) {
		this.orderStatusHistory = orderStatusHistory;
	}

	public List<OrderSearchLinks> getOrderSearchLinks() {
		return orderSearchLinks;
	}

	public void setOrderSearchLinks(List<OrderSearchLinks> orderSearchLinks) {
		this.orderSearchLinks = orderSearchLinks;
	}

	public String getMoveToStatus() {
		return moveToStatus;
	}

	public String getMoveAfterPushStatus() {
		return moveAfterPushStatus;
	}

	public List<SpecialRequirement> getOrderSplRequirements() {
		return orderSplRequirements;
	}

	public void setMoveToStatus(String moveToStatus) {
		this.moveToStatus = moveToStatus;
	}

	public void setMoveAfterPushStatus(String moveAfterPushStatus) {
		this.moveAfterPushStatus = moveAfterPushStatus;
	}

	public void setOrderSplRequirements(List<SpecialRequirement> orderSplRequirements) {
		this.orderSplRequirements = orderSplRequirements;
	}

	public String getClientEmailId() {
		return clientEmailId;
	}

	public void setClientEmailId(String clientEmailId) {
		this.clientEmailId = clientEmailId;
	}

	public ClosingUpdate getClosingUpdate() {
		return closingUpdate;
	}

	public TaxDetails getTaxDtls() {
		return taxDtls;
	}
	
	public String getStateName() {
		return stateName;
	}

	public String getCountyName() {
		return countyName;
	}

	public void setStateName(String stateName) {
		this.stateName = stateName;
	}

	public void setCountyName(String countyName) {
		this.countyName = countyName;
	}

	
	public List<PropertyInsight> getPropertyInsight() {
		return propertyInsight;
	}

	public void setPropertyInsight(List<PropertyInsight> propertyInsight) {
		this.propertyInsight = propertyInsight;
	}

	public void setClosingUpdate(ClosingUpdate closingUpdate) {
		this.closingUpdate = closingUpdate;
		if(closingUpdate!=null) {
			closingUpdate.setOrder(this);
		}
	}

	public void setTaxDtls(TaxDetails taxDtls) {
		this.taxDtls = taxDtls;
		if(taxDtls!=null) {
			taxDtls.setOrder(this);
		}
	}
	
	
	
}
