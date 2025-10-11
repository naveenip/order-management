package com.order.management.entity;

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
@Table(name = "GN_ORDER_CLOSING_UPDATE_INST_DTLS")
public class ClosingUpdateInstDtls {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@JsonIgnore
	@ManyToOne
	@JoinColumn(name="clud_id")
	private ClosingUpdate closingUpdate;
	
	@Column(name="INST_TYPE")
	private String instType;
	
	@Column(name="INST_NO")
	private String instNo;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column(name="REC_DT")
	private Date recDt;
	
	@Column(name="plaintiff")
	private String plaintiff;
	
	@Column(name="dependent")
	private String dependant;
	
	@Column (name="comments")
	private String comments;
	
	@Column (name="highlight")
	private boolean highlighted;
	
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

	public ClosingUpdate getClosingUpdate() {
		return closingUpdate;
	}

	public String getInstType() {
		return instType;
	}

	public String getInstNo() {
		return instNo;
	}

	public Date getRecDt() {
		return recDt;
	}

	public String getPlaintiff() {
		return plaintiff;
	}

	public String getDependant() {
		return dependant;
	}

	public String getComments() {
		return comments;
	}

	public boolean isHighlighted() {
		return highlighted;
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

	public boolean isDeleted() {
		return deleted;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setClosingUpdate(ClosingUpdate closingUpdate) {
		this.closingUpdate = closingUpdate;
	}

	public void setInstType(String instType) {
		this.instType = instType;
	}

	public void setInstNo(String instNo) {
		this.instNo = instNo;
	}

	public void setRecDt(Date recDt) {
		this.recDt = recDt;
	}

	public void setPlaintiff(String plaintiff) {
		this.plaintiff = plaintiff;
	}

	public void setDependant(String dependent) {
		this.dependant = dependent;
	}

	public void setComments(String comments) {
		this.comments = comments;
	}

	public void setHighlighted(boolean isHighlighted) {
		this.highlighted = isHighlighted;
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

	public void setDeleted(boolean deleted) {
		this.deleted = deleted;
	}

}
