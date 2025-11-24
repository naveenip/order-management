package com.order.management.entity;

import java.math.BigDecimal;
import java.util.Date;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.OneToOne;
import javax.persistence.Table;

import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name="GN_ORDER_TAX_DTLS")
public class TaxDetails {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column (name="spl_req")
	private String splReq;
	
	@Column (name="tot_tax_due")
	private BigDecimal totTaxDue;
	
	@Column (name="tot_tax_paid")
	private BigDecimal totTaxPaid;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="search_dt")
	private Date searchDt;
	
	@Column (name="verified")
	private boolean verified;
	
	@Column (name="verified_by")
	private String verifiedBy;
	
	@Column (name="created_by")
	private String createdBy;
	
	@Column (name="comments")
	private String genComments;
	
	@DateTimeFormat(pattern = "MM/dd/yyyy HH:mm:ss")
	@Column (name="created_ts")
	private Date createdTs;
	
	@Column (name="modified_by")
	private String modifiedBy;
	
	@DateTimeFormat(pattern = "MM/dd/yyyy HH:mm:ss")
	@Column (name="modified_ts")
	private Date modifiedTs;

	public int getId() {
		return id;
	}

	public Order getOrder() {
		return order;
	}

	public BigDecimal getTotTaxDue() {
		return totTaxDue;
	}

	public BigDecimal getTotTaxPaid() {
		return totTaxPaid;
	}

	public boolean isVerified() {
		return verified;
	}

	public String getVerifiedBy() {
		return verifiedBy;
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

	public void setId(int id) {
		this.id = id;
	}

	public void setOrder(Order order) {
		this.order = order;
	}

	public void setTotTaxDue(BigDecimal totTaxDue) {
		this.totTaxDue = totTaxDue;
	}

	public void setTotTaxPaid(BigDecimal totTaxPaid) {
		this.totTaxPaid = totTaxPaid;
	}

	public void setVerified(boolean verified) {
		this.verified = verified;
	}

	public void setVerifiedBy(String verifiedBy) {
		this.verifiedBy = verifiedBy;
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

	public String getSplReq() {
		return splReq;
	}

	public void setSplReq(String splReq) {
		this.splReq = splReq;
	}

	public String getGenComments() {
		return genComments;
	}

	public void setGenComments(String genComments) {
		this.genComments = genComments;
	}

	public Date getSearchDt() {
		return searchDt;
	}

	public void setSearchDt(Date searchDt) {
		this.searchDt = searchDt;
	}
	
}
