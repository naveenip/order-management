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
import javax.persistence.Transient;

import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name="GN_ORDER_TAX_ASSESSMENT")
public class OrderTaxAssesment {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column (name="parcel_id")
	private String parcelId;
	
	@Column (name="taxes_found")
	private boolean taxesFound;
	
	@Column (name="assess_year")
	private int assessYear;
	
	@Column (name="land")
	private BigDecimal land;
	
	@Column (name="building")
	private BigDecimal building;
	
	@Column (name="assess_value")
	private BigDecimal assessVal;
	
	@Column (name="amount")
	private BigDecimal amount;
	
	@Column (name="exemption")
	private String exemption;
	
	@Column (name="water_sewer_chg")
	private String waterSewerChg;
	
	@Column (name="stroam_sewer_chg")
	private String stroamSewerChg;
	
	@Column (name="addl_tax_added")
	private boolean addlTaxAdded;
	
	@Column (name="comments")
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

	public String getParcelId() {
		return parcelId;
	}

	public boolean isTaxesFound() {
		return taxesFound;
	}

	public int getAssessYear() {
		return assessYear;
	}

	
	public BigDecimal getBuilding() {
		return building;
	}

	public BigDecimal getAssessVal() {
		return assessVal;
	}

	public BigDecimal getAmount() {
		return amount;
	}

	public String getExemption() {
		return exemption;
	}

	public String getWaterSewerChg() {
		return waterSewerChg;
	}

	public String getStroamSewerChg() {
		return stroamSewerChg;
	}

	public BigDecimal getLand() {
		return land;
	}

	public void setLand(BigDecimal land) {
		this.land = land;
	}

	public String getComments() {
		return comments;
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

	public void setParcelId(String parcelId) {
		this.parcelId = parcelId;
	}

	public void setTaxesFound(boolean taxesFound) {
		this.taxesFound = taxesFound;
	}

	public void setAssessYear(int assessYear) {
		this.assessYear = assessYear;
	}

	public void setBuilding(BigDecimal building) {
		this.building = building;
	}

	public void setAssessVal(BigDecimal assessVal) {
		this.assessVal = assessVal;
	}

	public void setAmount(BigDecimal amount) {
		this.amount = amount;
	}

	public void setExemption(String exemption) {
		this.exemption = exemption;
	}

	public void setWaterSewerChg(String waterSewerChg) {
		this.waterSewerChg = waterSewerChg;
	}

	public void setStroamSewerChg(String stroamSewerChg) {
		this.stroamSewerChg = stroamSewerChg;
	}

	public void setComments(String comments) {
		this.comments = comments;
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

	public boolean isAddlTaxAdded() {
		return addlTaxAdded;
	}

	public void setAddlTaxAdded(boolean addlTaxAdded) {
		this.addlTaxAdded = addlTaxAdded;
	}

	public boolean isDeleted() {
		return deleted;
	}

	public void setDeleted(boolean deleted) {
		this.deleted = deleted;
	}
	
}
