package com.order.management.entity;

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
@Table(name="GN_ORDER_WORK_SHEET")
public class OrderWorkSheet {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column (name="prev_fileno")
	private String prevFileNo;
	
	@Column (name="prev_done")
	private boolean prevDone;
	
	@Column (name="deed_of_record")
	private boolean deedOfRecord;
	
	@Column (name="lien_release")
	private boolean lienRelease;
	
	@Column (name="mortgage_found")
	private boolean mortgageFound;
	
	@Column (name="full_val")
	private boolean fullVal;
	
	@Column (name="merged_copies")
	private boolean mergedCopies;
	
	@Column (name="plat_map")
	private boolean platMap;
	
	@Column (name="legal_desc")
	private boolean legalDesc;
	
	@Column (name="search_by_processor")
	private boolean searchByProcessor;
	
	@Column (name="search_verified")
	private boolean searchVerified;
	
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

	public Order getOrder() {
		return order;
	}

	public String getPrevFileNo() {
		return prevFileNo;
	}

	public boolean isPrevDone() {
		return prevDone;
	}

	public boolean isDeedOfRecord() {
		return deedOfRecord;
	}

	public boolean isLienRelease() {
		return lienRelease;
	}

	public boolean isMortgageFound() {
		return mortgageFound;
	}

	public boolean isFullVal() {
		return fullVal;
	}

	public boolean isMergedCopies() {
		return mergedCopies;
	}

	public boolean isPlatMap() {
		return platMap;
	}

	public boolean isLegalDesc() {
		return legalDesc;
	}

	public boolean isSearchByProcessor() {
		return searchByProcessor;
	}

	public boolean isSearchVerified() {
		return searchVerified;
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

	public void setPrevFileNo(String prevFileNo) {
		this.prevFileNo = prevFileNo;
	}

	public void setPrevDone(boolean prevDone) {
		this.prevDone = prevDone;
	}

	public void setDeedOfRecord(boolean deedOfRecord) {
		this.deedOfRecord = deedOfRecord;
	}

	public void setLienRelease(boolean lienRelease) {
		this.lienRelease = lienRelease;
	}

	public void setMortgageFound(boolean mortgageFound) {
		this.mortgageFound = mortgageFound;
	}

	public void setFullVal(boolean fullVal) {
		this.fullVal = fullVal;
	}

	public void setMergedCopies(boolean mergedCopies) {
		this.mergedCopies = mergedCopies;
	}

	public void setPlatMap(boolean platMap) {
		this.platMap = platMap;
	}

	public void setLegalDesc(boolean legalDesc) {
		this.legalDesc = legalDesc;
	}

	public void setSearchByProcessor(boolean searchByProcessor) {
		this.searchByProcessor = searchByProcessor;
	}

	public void setSearchVerified(boolean searchVerified) {
		this.searchVerified = searchVerified;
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
