package com.order.management.entity;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.OneToMany;
import javax.persistence.OneToOne;
import javax.persistence.Table;

import org.hibernate.annotations.LazyCollection;
import org.hibernate.annotations.LazyCollectionOption;
import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name="GN_ORDER_INVOICE")
public class OrderInvoice {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column(name="inv_no")
	private String invNo;
	
	@Column (name="inv_attached")
	private boolean invAttached;
	
	@Column (name="exemptions")
	private boolean exemptions;
	
	@Column (name="pay_status")
	private String payStatus;
	
	@Column (name="tot_addl_cost")
	private BigDecimal totAddlCost;
	
	@Column (name="fee_approval")
	private BigDecimal feeApproval;
	
	@Column (name="search_cost")
	private BigDecimal searchCost;
	
	@Column (name="other_cost")
	private BigDecimal otherCost;
	
	@Column (name="tot_chg")
	private BigDecimal totChg;
	
	@Column (name="verified")
	private boolean verified;
	
	@Column (name="verified_by")
	private String verifiedBy;
	
	@Column (name="created_by")
	private String createBy;
	
	@DateTimeFormat(pattern = "MM/DD/YYYY HH:mm:ss")
	@Column (name="created_ts")
	private Date createdTs;
	
	@Column (name="modified_by")
	private String modifiedBy;
	
	@DateTimeFormat(pattern = "MM/DD/YYYY HH:mm:ss")
	@Column (name="modified_ts")
	private Date modifiedTs;
	
	@LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "invoice", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<InvoiceComments> invoiceComments =  new ArrayList<>();
	
	public void addInvoiceComments(InvoiceComments comment) {
		invoiceComments.add(comment);
		comment.setInvoice(this);
	}
	
	public boolean removeInvoiceComments(InvoiceComments comment) {
		boolean b = invoiceComments.remove(comment);
		comment.setInvoice(null);
		return b;
	}

	public int getId() {
		return id;
	}

	public Order getOrder() {
		return order;
	}

	public boolean isInvAttached() {
		return invAttached;
	}

	public boolean isExemptions() {
		return exemptions;
	}

	public String getPayStatus() {
		return payStatus;
	}

	public BigDecimal getTotAddlCost() {
		return totAddlCost;
	}

	public BigDecimal getFeeApproval() {
		return feeApproval;
	}

	public BigDecimal getSearchCost() {
		return searchCost;
	}

	public BigDecimal getOtherCost() {
		return otherCost;
	}

	public BigDecimal getTotChg() {
		return totChg;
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

	public void setId(int id) {
		this.id = id;
	}

	public void setOrder(Order order) {
		this.order = order;
	}

	public void setInvAttached(boolean invAttached) {
		this.invAttached = invAttached;
	}

	public void setExemptions(boolean exemptions) {
		this.exemptions = exemptions;
	}

	public void setPayStatus(String payStatus) {
		this.payStatus = payStatus;
	}

	public void setTotAddlCost(BigDecimal totAddlCost) {
		this.totAddlCost = totAddlCost;
	}

	public void setFeeApproval(BigDecimal feeApproval) {
		this.feeApproval = feeApproval;
	}

	public void setSearchCost(BigDecimal searchCost) {
		this.searchCost = searchCost;
	}

	public void setOtherCost(BigDecimal otherCost) {
		this.otherCost = otherCost;
	}

	public void setTotChg(BigDecimal totChg) {
		this.totChg = totChg;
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

	public List<InvoiceComments> getInvoiceComments() {
		return invoiceComments;
	}

	public void setInvoiceComments(List<InvoiceComments> invoiceComments) {
		this.invoiceComments = invoiceComments;
	}

	public String getCreateBy() {
		return createBy;
	}

	public void setCreateBy(String createBy) {
		this.createBy = createBy;
	}

	public boolean isVerified() {
		return verified;
	}

	public String getVerifiedBy() {
		return verifiedBy;
	}

	public void setVerified(boolean verified) {
		this.verified = verified;
	}

	public void setVerifiedBy(String verifiedBy) {
		this.verifiedBy = verifiedBy;
	}

	public String getInvNo() {
		return invNo;
	}

	public void setInvNo(String invNo) {
		this.invNo = invNo;
	}
	
	
}
