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
@Table(name="GN_ORDER_PROPERTY_INFO")
public class OrderPropertyInfo {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column (name="section1")
	private String section;
	
	@Column (name="unit_no")
	private String unitNo;
	
	@Column (name="other_units")
	private String otherUnits;
	
	@Column (name="block")
	private String block;
	
	@Column (name="lot")
	private String lot;
	
	@Column (name="primary_res")
	private boolean primaryRes;
	
	@Column (name="municipality")
	private String municipality;
	
	@Column (name="acres")
	private String acres;
	
	@Column (name="plat")
	private String plat;
	
	@Column (name="sub_div")
	private String subDiv;
	
	@Column (name="pu_hoa")
	private String puHoa;
	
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
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="certified_dt")
	private Date certifiedDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="judg_certified_dt")
	private Date judgCertifiedDt;
	
	public Date getJudgCertifiedDt() {
		return judgCertifiedDt;
	}

	public void setJudgCertifiedDt(Date judgCertifiedDt) {
		this.judgCertifiedDt = judgCertifiedDt;
	}

	public Date getCertifiedDt() {
		return certifiedDt;
	}

	public void setCertifiedDt(Date certifiedDt) {
		this.certifiedDt = certifiedDt;
	}

	public int getId() {
		return id;
	}

	public Order getOrder() {
		return order;
	}

	public String getSection() {
		return section;
	}

	public String getUnitNo() {
		return unitNo;
	}

	public String getOtherUnits() {
		return otherUnits;
	}

	public String getBlock() {
		return block;
	}

	public boolean isPrimaryRes() {
		return primaryRes;
	}

	public String getMunicipality() {
		return municipality;
	}

	public String getPlat() {
		return plat;
	}

	public String getSubDiv() {
		return subDiv;
	}

	public String getPuHoa() {
		return puHoa;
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

	public void setSection(String section) {
		this.section = section;
	}

	public void setUnitNo(String unitNo) {
		this.unitNo = unitNo;
	}

	public void setOtherUnits(String otherUnits) {
		this.otherUnits = otherUnits;
	}

	public void setBlock(String block) {
		this.block = block;
	}

	public void setPrimaryRes(boolean primaryRes) {
		this.primaryRes = primaryRes;
	}

	public void setMunicipality(String municipality) {
		this.municipality = municipality;
	}

	public void setPlat(String plat) {
		this.plat = plat;
	}

	public void setSubDiv(String subDiv) {
		this.subDiv = subDiv;
	}

	public void setPuHoa(String puHoa) {
		this.puHoa = puHoa;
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

	public String getLot() {
		return lot;
	}

	public String getAcres() {
		return acres;
	}

	public void setLot(String lot) {
		this.lot = lot;
	}

	public void setAcres(String acres) {
		this.acres = acres;
	}
	
	
}
