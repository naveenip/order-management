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
import javax.persistence.Transient;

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
	
	@Column(name="DOCKET_NO")
	private String docketNo;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column(name="RECORDED_DT")
	private Date recordedDt;
	
	@Column(name="doc_type")
	private String caseDocType;
	
	@Column(name="doc_id")
	private String docId;
	
	@Column(name="pg_no")
	private String casePgNo;
	
	@Column(name="bk_no")
	private String caseBkNo;
	
	@Column(name="amount")
	private BigDecimal caseAmt;
	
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
	
	@Transient
	private int slNo;
	
	@Transient
	private boolean deleted;
	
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

	public String getDocketNo() {
		return docketNo;
	}

	public Date getRecordedDt() {
		return recordedDt;
	}

	public String getDocId() {
		return docId;
	}

	public String getCasePgNo() {
		return casePgNo;
	}

	public String getCaseBkNo() {
		return caseBkNo;
	}

	public BigDecimal getCaseAmt() {
		return caseAmt;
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

	public void setDocketNo(String docketNo) {
		this.docketNo = docketNo;
	}

	public void setRecordedDt(Date recordedDt) {
		this.recordedDt = recordedDt;
	}

	public void setDocId(String docId) {
		this.docId = docId;
	}

	public void setCasePgNo(String casePgNo) {
		this.casePgNo = casePgNo;
	}

	public void setCaseBkNo(String caseBkNo) {
		this.caseBkNo = caseBkNo;
	}

	public void setCaseAmt(BigDecimal caseAmt) {
		this.caseAmt = caseAmt;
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

	public boolean isDeleted() {
		return deleted;
	}

	public void setDeleted(boolean deleted) {
		this.deleted = deleted;
	}

	public String getCaseDocType() {
		return caseDocType;
	}

	public void setCaseDocType(String caseDocType) {
		this.caseDocType = caseDocType;
	}

	public int getSlNo() {
		return slNo;
	}

	public void setSlNo(int slNo) {
		this.slNo = slNo;
	}


}
