package com.order.management.entity;

import java.util.Date;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Transient;

import org.hibernate.annotations.LazyCollection;
import org.hibernate.annotations.LazyCollectionOption;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonIgnore;

@Entity
@Table(name="GN_ORDER_JUDG_LIENS")
public class OrderJudgLiens {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@JsonIgnore
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name="order_id")
	private Order order;
	
	@JsonIgnore
	@LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "judgLien", cascade = CascadeType.ALL)
	private List<JudgmentCase> judgCases;
	
	@Column (name="names_run")
	private String namesRun;
	
	@Column (name="names_comments")
	private String namesComments;
	
	@Column (name="bankruptcy_res")
	private String bankruptcyRes;
	
	@Column (name="bankruptcy")
	private String bankruptcy;
	
	@Column (name="estate_found")
	private boolean estateFound;
	
	@Column (name="estate_res")
	private String estateRes;
	
	@Column (name="estate_comments")
	private String estateComments;
	
	@Column (name="judg")
	private String jud;
	
	@Column (name="ftl")
	private String ftl;
	
	@Column (name="stl")
	private String stl;
	
	@Column (name="liens")
	private String liens;
	
	@Column (name="lis")
	private String lis;
	
	@Column (name="ucc")
	private String ucc ;
	
	@Column (name="other")
	private String other;
	
	@Column(name="case_nos")
	private String caseNos;
	
	@Column(name="block_lot")
	private String blockLot;
	
	@Column(name="pi_cj_sc_comments")
	private String piCjScComments;
	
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
	
	@Transient
	private String judTemp;
	@Transient
	private String ftlTemp;
	@Transient
	private String stlTemp;
	@Transient
	private String lisTemp;
	@Transient
	private String lienTemp;
	@Transient
	private String uccTemp;
	@Transient
	private String otherTemp;
	
	public void addJudgCase(JudgmentCase judgCase) {
		judgCases.add(judgCase);
    	judgCase.setJudgLien(this);
    }
    
	public boolean removeJudgCase(JudgmentCase judgCase) {
		boolean b = judgCases.remove(judgCase);
    	judgCase.setJudgLien(null);
    	return b;
    }

	public int getId() {
		return id;
	}

	public Order getOrder() {
		return order;
	}

	public List<JudgmentCase> getJudgCases() {
		return judgCases;
	}

	public String getNamesRun() {
		return namesRun;
	}

	public String getNamesComments() {
		return namesComments;
	}

	public String getBankruptcyRes() {
		return bankruptcyRes;
	}

	public String getBankruptcy() {
		return bankruptcy;
	}

	public boolean isEstateFound() {
		return estateFound;
	}

	public String getEstateRes() {
		return estateRes;
	}

	public String getEstateComments() {
		return estateComments;
	}

	public String getCaseNos() {
		return caseNos;
	}

	public String getBlockLot() {
		return blockLot;
	}

	public String getPiCjScComments() {
		return piCjScComments;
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

	public boolean isDeleted() {
		return deleted;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setOrder(Order order) {
		this.order = order;
	}

	public void setJudgCases(List<JudgmentCase> judgCases) {
		this.judgCases = judgCases;
	}

	public void setNamesRun(String namesRun) {
		this.namesRun = namesRun;
	}

	public void setNamesComments(String namesComments) {
		this.namesComments = namesComments;
	}

	public void setBankruptcyRes(String bankruptcyRes) {
		this.bankruptcyRes = bankruptcyRes;
	}

	public void setBankruptcy(String bankruptcy) {
		this.bankruptcy = bankruptcy;
	}

	public void setEstateFound(boolean estateFound) {
		this.estateFound = estateFound;
	}

	public void setEstateRes(String estateRes) {
		this.estateRes = estateRes;
	}

	public void setEstateComments(String estateComments) {
		this.estateComments = estateComments;
	}


	public void setCaseNos(String caseNos) {
		this.caseNos = caseNos;
	}

	public void setBlockLot(String blockLot) {
		this.blockLot = blockLot;
	}

	public void setPiCjScComments(String piCjScComments) {
		this.piCjScComments = piCjScComments;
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

	public void setDeleted(boolean deleted) {
		this.deleted = deleted;
	}

	

	public String getJudTemp() {
		return judTemp;
	}

	public String getFtlTemp() {
		return ftlTemp;
	}

	public String getStlTemp() {
		return stlTemp;
	}

	public String getLisTemp() {
		return lisTemp;
	}

	public String getLienTemp() {
		return lienTemp;
	}

	public String getUccTemp() {
		return uccTemp;
	}

	public String getOtherTemp() {
		return otherTemp;
	}

	public void setJudTemp(String judTemp) {
		this.judTemp = judTemp;
	}

	public void setFtlTemp(String ftlTemp) {
		this.ftlTemp = ftlTemp;
	}

	public void setStlTemp(String stlTemp) {
		this.stlTemp = stlTemp;
	}

	public void setLisTemp(String lisTemp) {
		this.lisTemp = lisTemp;
	}

	public void setLienTemp(String lienTemp) {
		this.lienTemp = lienTemp;
	}

	public void setUccTemp(String uccTemp) {
		this.uccTemp = uccTemp;
	}

	public void setOtherTemp(String otherTemp) {
		this.otherTemp = otherTemp;
	}

	public String getJud() {
		return jud;
	}

	public String getFtl() {
		return ftl;
	}

	public String getStl() {
		return stl;
	}

	public String getLiens() {
		return liens;
	}

	public String getLis() {
		return lis;
	}

	public String getUcc() {
		return ucc;
	}

	public String getOther() {
		return other;
	}

	public void setJud(String jud) {
		this.jud = jud;
	}

	public void setFtl(String ftl) {
		this.ftl = ftl;
	}

	public void setStl(String stl) {
		this.stl = stl;
	}

	public void setLiens(String liens) {
		this.liens = liens;
	}

	public void setLis(String lis) {
		this.lis = lis;
	}

	public void setUcc(String ucc) {
		this.ucc = ucc;
	}

	public void setOther(String other) {
		this.other = other;
	}
	
}
