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
	
	@Column (name="tax_auth")
	private String taxAuthority;
	
	@Column (name="pay_acc")
	private String payAccNo;
	
	@Column (name="pay_Addr")
	private String payAddr;
	
	@Column (name="pay_to")
	private String payableTo;
	
	@Column (name="pay_ph")
	private String payPhoneNo;
	
	@Column (name="pay_zip")
	private String payZipCode;
	
	@Column (name="base_tax")
	private String baseTax;
	
	@Column (name="intrest")
	private String intrest;
	
	@Column (name="delinquent")
	private String delinquent;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="delinquent_dt")
	private Date delinquencyDt;
	
	@Column (name="1q")
	private String firstQuarter;
	
	@Column (name="1q_status")
	private String firstQuarterStatus;
	
	@Column (name="1q_amt")
	private BigDecimal firstQuarterAmt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="1q_dt")
	private Date firstQuarterDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="1q_due_dt")
	private Date firstQuarterDueDt;
	
	@Column (name="2q")
	private String secondQuarter;
	
	@Column (name="2q_status")
	private String secondQuarterStatus;
	
	@Column (name="2q_amt")
	private BigDecimal secondQuarterAmt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="2q_dt")
	private Date secondQuarterDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="2q_due_dt")
	private Date secondQuarterDueDt;
	
	@Column (name="3q")
	private String thirdQuarter;
	
	@Column (name="3q_status")
	private String thirdQuarterStatus;
	
	@Column (name="3q_amt")
	private BigDecimal thirdQuarterAmt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="3q_dt")
	private Date thirdQuarterDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="3q_due_dt")
	private Date thirdQuarterDueDt;
	
	@Column (name="4q")
	private String fourthQuarter;
	
	@Column (name="4q_status")
	private String fourthQuarterStatus;
	
	@Column (name="4q_amt")
	private BigDecimal fourthQuarterAmt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="4q_dt")
	private Date fourthQuarterDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="4q_due_dt")
	private Date fourthQuarterDueDt;
	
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

	public String getTaxAuthority() {
		return taxAuthority;
	}

	public String getPayAccNo() {
		return payAccNo;
	}

	public String getPayAddr() {
		return payAddr;
	}

	public String getPayableTo() {
		return payableTo;
	}

	public String getPayPhoneNo() {
		return payPhoneNo;
	}

	public String getPayZipCode() {
		return payZipCode;
	}

	public String getBaseTax() {
		return baseTax;
	}

	public String getIntrest() {
		return intrest;
	}

	public String getDelinquent() {
		return delinquent;
	}

	public Date getDelinquencyDt() {
		return delinquencyDt;
	}

	public String getFirstQuarter() {
		return firstQuarter;
	}

	public String getFirstQuarterStatus() {
		return firstQuarterStatus;
	}

	public BigDecimal getFirstQuarterAmt() {
		return firstQuarterAmt;
	}

	public Date getFirstQuarterDt() {
		return firstQuarterDt;
	}

	public Date getFirstQuarterDueDt() {
		return firstQuarterDueDt;
	}

	public String getSecondQuarter() {
		return secondQuarter;
	}

	public String getSecondQuarterStatus() {
		return secondQuarterStatus;
	}

	public BigDecimal getSecondQuarterAmt() {
		return secondQuarterAmt;
	}

	public Date getSecondQuarterDt() {
		return secondQuarterDt;
	}

	public Date getSecondQuarterDueDt() {
		return secondQuarterDueDt;
	}

	public String getThirdQuarter() {
		return thirdQuarter;
	}

	public String getThirdQuarterStatus() {
		return thirdQuarterStatus;
	}

	public BigDecimal getThirdQuarterAmt() {
		return thirdQuarterAmt;
	}

	public Date getThirdQuarterDt() {
		return thirdQuarterDt;
	}

	public Date getThirdQuarterDueDt() {
		return thirdQuarterDueDt;
	}

	public String getFourthQuarter() {
		return fourthQuarter;
	}

	public String getFourthQuarterStatus() {
		return fourthQuarterStatus;
	}

	public BigDecimal getFourthQuarterAmt() {
		return fourthQuarterAmt;
	}

	public Date getFourthQuarterDt() {
		return fourthQuarterDt;
	}

	public Date getFourthQuarterDueDt() {
		return fourthQuarterDueDt;
	}

	public void setTaxAuthority(String taxAuthority) {
		this.taxAuthority = taxAuthority;
	}

	public void setPayAccNo(String payAccNo) {
		this.payAccNo = payAccNo;
	}

	public void setPayAddr(String paymentAddr) {
		this.payAddr = paymentAddr;
	}

	public void setPayableTo(String payableTo) {
		this.payableTo = payableTo;
	}

	public void setPayPhoneNo(String payPhoneNo) {
		this.payPhoneNo = payPhoneNo;
	}

	public void setPayZipCode(String payZipCode) {
		this.payZipCode = payZipCode;
	}

	public void setBaseTax(String baseTax) {
		this.baseTax = baseTax;
	}

	public void setIntrest(String intrest) {
		this.intrest = intrest;
	}

	public void setDelinquent(String delinquent) {
		this.delinquent = delinquent;
	}

	public void setDelinquencyDt(Date delinquencyDt) {
		this.delinquencyDt = delinquencyDt;
	}

	public void setFirstQuarter(String firstQuarter) {
		this.firstQuarter = firstQuarter;
	}

	public void setFirstQuarterStatus(String firstQuarterStatus) {
		this.firstQuarterStatus = firstQuarterStatus;
	}

	public void setFirstQuarterAmt(BigDecimal firstQuarterAmt) {
		this.firstQuarterAmt = firstQuarterAmt;
	}

	public void setFirstQuarterDt(Date firstQuarterDt) {
		this.firstQuarterDt = firstQuarterDt;
	}

	public void setFirstQuarterDueDt(Date firstQuarterDueDt) {
		this.firstQuarterDueDt = firstQuarterDueDt;
	}

	public void setSecondQuarter(String secondQuarter) {
		this.secondQuarter = secondQuarter;
	}

	public void setSecondQuarterStatus(String secondQuarterStatus) {
		this.secondQuarterStatus = secondQuarterStatus;
	}

	public void setSecondQuarterAmt(BigDecimal secondQuarterAmt) {
		this.secondQuarterAmt = secondQuarterAmt;
	}

	public void setSecondQuarterDt(Date secondQuarterDt) {
		this.secondQuarterDt = secondQuarterDt;
	}

	public void setSecondQuarterDueDt(Date secondQuarterDueDt) {
		this.secondQuarterDueDt = secondQuarterDueDt;
	}

	public void setThirdQuarter(String thirdQuarter) {
		this.thirdQuarter = thirdQuarter;
	}

	public void setThirdQuarterStatus(String thirdQuarterStatus) {
		this.thirdQuarterStatus = thirdQuarterStatus;
	}

	public void setThirdQuarterAmt(BigDecimal thirdQuarterAmt) {
		this.thirdQuarterAmt = thirdQuarterAmt;
	}

	public void setThirdQuarterDt(Date thirdQuarterDt) {
		this.thirdQuarterDt = thirdQuarterDt;
	}

	public void setThirdQuarterDueDt(Date thirdQuarterDueDt) {
		this.thirdQuarterDueDt = thirdQuarterDueDt;
	}

	public void setFourthQuarter(String fourthQuarter) {
		this.fourthQuarter = fourthQuarter;
	}

	public void setFourthQuarterStatus(String fourthQuarterStatus) {
		this.fourthQuarterStatus = fourthQuarterStatus;
	}

	public void setFourthQuarterAmt(BigDecimal fourthQuarterAmt) {
		this.fourthQuarterAmt = fourthQuarterAmt;
	}

	public void setFourthQuarterDt(Date fourthQuarterDt) {
		this.fourthQuarterDt = fourthQuarterDt;
	}

	public void setFourthQuarterDueDt(Date fourthQuarterDueDt) {
		this.fourthQuarterDueDt = fourthQuarterDueDt;
	}
	
}
