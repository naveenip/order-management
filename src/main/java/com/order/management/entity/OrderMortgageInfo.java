package com.order.management.entity;

import java.math.BigDecimal;
import java.util.Date;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import javax.persistence.Transient;

import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name="GN_ORDER_MORTGAGE")
public class OrderMortgageInfo {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name="order_id")
	private Order order;
	
	@Column (name="mortgage_type")
	private String mortgageType;
	
	@Column (name="mortagagor")
	private String mortagagor;
	
	@Column (name="trustee")
	private String trustee;
	
	@Column (name="lender")
	private String lender;
	
	@Column (name="mortagee")
	private String mortagee;
	
	@Column (name="blank")
	private boolean blank;
	
	@Column (name="amount")
	private BigDecimal amount;
	
	@Column (name="op")
	private boolean open;
	
	@Column (name="cl")
	private boolean close;
	
	@Column (name="book")
	private String bk;
	
	@Column (name="page")
	private String pg;
	
	@Column (name="doc_type")
	private String docType;
	
	@Column (name="doc_id")
	private String docId;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="date_dt")
	private Date dt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="rec_dt")
	private Date rec;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="maturity_dt")
	private Date maturityDt;
	
	@Column(name="comments")
	private String comments;
	
	@Column (name="verified")
	private boolean verified;
	
	@Column (name="verified_by")
	private String verifiedBy;
	
	@Column (name="created_by")
	private String createdBy;
	
	@DateTimeFormat(pattern = "MM/dd/yyyy HH:mm:ss")
	@Column (name="created_ts")
	private Date createdTs;
	
	@Column (name="modified_by")
	private String modifiedBy;
	
	@DateTimeFormat(pattern = "MM/dd/yyyy HH:mm:ss")
	@Column (name="modified_ts")
	private Date modifiedTs;
	
	@Transient
	private boolean deleted;
	
	@Column (name="others_type")
	private String othersType;

	public int getId() {
		return id;
	}

	public Order getOrder() {
		return order;
	}

	public String getMortgageType() {
		return mortgageType;
	}

	public String getMortagagor() {
		return mortagagor;
	}

	public String getLender() {
		return lender;
	}

	public void setLender(String lender) {
		this.lender = lender;
	}

	public String getTrustee() {
		return trustee;
	}

	public String getMortagee() {
		return mortagee;
	}

	public boolean isBlank() {
		return blank;
	}

	public BigDecimal getAmount() {
		return amount;
	}

	public boolean isOpen() {
		return open;
	}

	public boolean isClose() {
		return close;
	}

	public String getBk() {
		return bk;
	}

	public String getPg() {
		return pg;
	}

	public Date getDt() {
		return dt;
	}

	public Date getRec() {
		return rec;
	}

	public boolean isVerified() {
		return verified;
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

	public void setMortgageType(String mortgageType) {
		this.mortgageType = mortgageType;
	}

	public void setMortagagor(String mortagagor) {
		this.mortagagor = mortagagor;
	}

	public void setTrustee(String trustee) {
		this.trustee = trustee;
	}

	public void setMortagee(String mortagee) {
		this.mortagee = mortagee;
	}

	public void setBlank(boolean blank) {
		this.blank = blank;
	}

	public void setAmount(BigDecimal amount) {
		this.amount = amount;
	}

	public void setOpen(boolean open) {
		this.open = open;
	}

	public void setClose(boolean close) {
		this.close = close;
	}

	public void setBk(String bk) {
		this.bk = bk;
	}

	public void setPg(String pg) {
		this.pg = pg;
	}

	public void setDt(Date dt) {
		this.dt = dt;
	}

	public void setRec(Date rec) {
		this.rec = rec;
	}

	public void setVerified(boolean verified) {
		this.verified = verified;
	}

	public String getVerifiedBy() {
		return verifiedBy;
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

	public Date getMaturityDt() {
		return maturityDt;
	}

	public String getComments() {
		return comments;
	}

	public void setMaturityDt(Date maturityDt) {
		this.maturityDt = maturityDt;
	}

	public void setComments(String comments) {
		this.comments = comments;
	}

	public boolean isDeleted() {
		return deleted;
	}

	public void setDeleted(boolean deleted) {
		this.deleted = deleted;
	}

	public String getDocId() {
		return docId;
	}

	public void setDocId(String docId) {
		this.docId = docId;
	}
	
	public String getDocType() {
		return docType;
	}

	public void setDocType(String docType) {
		this.docType = docType;
	}

	public String getOthersType() {
		return othersType;
	}

	public void setOthersType(String othersType) {
		this.othersType = othersType;
	}
	
}
