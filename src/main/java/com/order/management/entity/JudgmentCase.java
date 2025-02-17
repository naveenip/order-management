package com.order.management.entity;

import java.math.BigDecimal;
import java.util.Date;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonIgnore;

@Entity
@Table(name = "GN_ORDER_JUDG_CASES")
public class JudgmentCase {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@JsonIgnore
	@ManyToOne
	@JoinColumn(name="judg_id")
	private OrderJudgLiens judgLien;
	
	@Column(name="CASE_TYPE")
	private String caseType;
	
	@Column(name="CASE_NO")
	private String caseNo;
	
	@DateTimeFormat(pattern = "MM/dd/yyyy")
	@Column(name="RECORDED_DT")
	private Date recordedDt;
	
	@Column(name="pg_bk_inst_no")
	private String pgBkInstNo;
	
	@Column(name="amount")
	private BigDecimal amount;
	
	@Column(name="plaintiff")
	private String plaintiff;
	
	@Column(name="dependent")
	private String dependent;
	
	@Column (name="comments")
	private String comments;
	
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

	public int getId() {
		return id;
	}

	public OrderJudgLiens getJudgLien() {
		return judgLien;
	}

	public String getCaseType() {
		return caseType;
	}

	public String getCaseNo() {
		return caseNo;
	}

	public Date getRecordedDt() {
		return recordedDt;
	}

	public String getPgBkInstNo() {
		return pgBkInstNo;
	}

	public BigDecimal getAmount() {
		return amount;
	}

	public String getPlaintiff() {
		return plaintiff;
	}

	public String getDependent() {
		return dependent;
	}

	public String getComments() {
		return comments;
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

	public void setJudgLien(OrderJudgLiens judgLien) {
		this.judgLien = judgLien;
	}

	public void setCaseType(String caseType) {
		this.caseType = caseType;
	}

	public void setCaseNo(String caseNo) {
		this.caseNo = caseNo;
	}

	public void setRecordedDt(Date recordedDt) {
		this.recordedDt = recordedDt;
	}

	public void setPgBkInstNo(String pgBkInstNo) {
		this.pgBkInstNo = pgBkInstNo;
	}

	public void setAmount(BigDecimal amount) {
		this.amount = amount;
	}

	public void setPlaintiff(String plaintiff) {
		this.plaintiff = plaintiff;
	}

	public void setDependent(String dependent) {
		this.dependent = dependent;
	}

	public void setComments(String comments) {
		this.comments = comments;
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

	
}
