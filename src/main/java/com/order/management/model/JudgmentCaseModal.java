package com.order.management.model;

import java.math.BigDecimal;
import java.util.Date;

import org.springframework.format.annotation.DateTimeFormat;

public class JudgmentCaseModal {
	
	private int id;
	private int judgLienId;
	private String caseType;
	private String caseNo;
	private String recordedDt;
	private String pgBkInstNo;
	private BigDecimal amount;
	private String plaintiff;
	private String dependent;
	private String comments;
	public int getId() {
		return id;
	}
	public String getCaseType() {
		return caseType;
	}
	public String getCaseNo() {
		return caseNo;
	}
	public String getRecordedDt() {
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
	public void setId(int id) {
		this.id = id;
	}
	public void setCaseType(String caseType) {
		this.caseType = caseType;
	}
	public void setCaseNo(String caseNo) {
		this.caseNo = caseNo;
	}
	public void setRecordedDt(String recordedDt) {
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
	public int getJudgLienId() {
		return judgLienId;
	}
	public void setJudgLienId(int judgLienId) {
		this.judgLienId = judgLienId;
	}
	
}
