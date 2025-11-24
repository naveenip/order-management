package com.order.management.entity;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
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
@Table(name="GN_ORDER_CURR_DEED")
public class OrderDeedInfo {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name="order_id")
	private Order order;
	
	@Column (name="out_sale")
	private boolean outSale;
	
	@Column (name="deed_type")
	private String deedType;
	
	@Column (name="deed_sub_type")
	private String deedSubType;
	
	@Column (name="others_type")
	private String othersType;
	
	@Column (name="grantee")
	private String grantee;
	
	@Column (name="grantor")
	private String grantor;
	
	@Column (name="vestee")
	private String vestee;
	
	@Column (name="blank")
	private boolean blank;
	
	@Column (name="deed_attached")
	private boolean deedAttached;
	
	@Column (name="consideration")
	private BigDecimal consideration;
	
	@Column (name="arms_len")
	private boolean armsLength;
	
	@Column (name="not_arms_len")
	private boolean notArmsLength;
	
	@Column (name="book")
	private String bk;
	
	@Column (name="page")
	private String pg;
	
	@Column (name="doc_id")
	private String docId;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="date_dt")
	private Date dt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="rec_dt")
	private Date rec;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="due_dt")
	private Date dueDt;
	
	@Column (name="ground_rent")
	private String groundRent;

	@Column (name="doc_type")
	private String docType;
	
	@Column (name="fee_type")
	private String feeType;
	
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

	public int getId() {
		return id;
	}

	public Order getOrder() {
		return order;
	}

	public boolean isOutSale() {
		return outSale;
	}

	public String getDeedType() {
		return deedType;
	}

	public String getGrantee() {
		return grantee;
	}

	public String getGrantor() {
		return grantor;
	}

	public String getVestee() {
		return vestee;
	}

	public boolean isBlank() {
		return blank;
	}
	
	public boolean isDeedAttached() {
		return deedAttached;
	}

	public void setDeedAttached(boolean deedAttached) {
		this.deedAttached = deedAttached;
	}

	public BigDecimal getConsideration() {
		return consideration;
	}

	public boolean isArmsLength() {
		return armsLength;
	}

	public boolean isNotArmsLength() {
		return notArmsLength;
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

	public void setOutSale(boolean outSale) {
		this.outSale = outSale;
	}

	public void setDeedType(String deedType) {
		this.deedType = deedType;
	}

	public void setGrantee(String grantee) {
		this.grantee = grantee;
	}

	public void setGrantor(String grantor) {
		this.grantor = grantor;
	}

	public void setVestee(String vestee) {
		this.vestee = vestee;
	}

	public void setBlank(boolean blank) {
		this.blank = blank;
	}

	public void setConsideration(BigDecimal cosideration) {
		this.consideration = cosideration;
	}

	public void setArmsLength(boolean armsLength) {
		this.armsLength = armsLength;
	}

	public void setNotArmsLength(boolean notArmsLength) {
		this.notArmsLength = notArmsLength;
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

	public String getComments() {
		return comments;
	}

	public void setComments(String comments) {
		this.comments = comments;
	}

	public boolean isDeleted() {
		return deleted;
	}

	public void setDeleted(boolean delete) {
		this.deleted = delete;
	}

	public String getDocId() {
		return docId;
	}

	public void setDocId(String docId) {
		this.docId = docId;
	}

	public Date getDueDt() {
		return dueDt;
	}

	public String getGroundRent() {
		return groundRent;
	}

	public void setDueDt(Date dueDt) {
		this.dueDt = dueDt;
	}

	public void setGroundRent(String groundRent) {
		this.groundRent = groundRent;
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

	public String getDeedSubType() {
		return deedSubType;
	}

	public void setDeedSubType(String deedSubType) {
		this.deedSubType = deedSubType;
	}

	public String getFeeType() {
		return feeType;
	}

	public void setFeeType(String feeType) {
		this.feeType = feeType;
	}
	
}
