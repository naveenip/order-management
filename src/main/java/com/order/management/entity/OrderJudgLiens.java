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
	private int jud;
	
	@Column (name="ftl")
	private int ftl = 0;
	
	@Column (name="stl")
	private int stl = 0;
	
	@Column (name="liens")
	private int liens = 0;
	
	@Column (name="lis")
	private int lis = 0;
	
	@Column (name="ucc")
	private int ucc = 0;
	
	@Column (name="other")
	private int other = 0;
	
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
	private int judgTemp;
	@Transient
	private int ftlTemp;
	@Transient
	private int stlTemp;
	@Transient
	private int lisTemp;
	@Transient
	private int lienTemp;
	@Transient
	private int uccTemp;
	@Transient
	private int otherTemp;
	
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

	public int getJud() {
		return jud;
	}

	public int getFtl() {
		return ftl;
	}

	public int getStl() {
		return stl;
	}

	public int getLiens() {
		return liens;
	}

	public int getLis() {
		return lis;
	}

	public int getUcc() {
		return ucc;
	}

	public int getOther() {
		return other;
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

	public void setJud(int jud) {
		this.jud = jud;
	}

	public void setFtl(int ftl) {
		this.ftl = ftl;
	}

	public void setStl(int stl) {
		this.stl = stl;
	}

	public void setLiens(int liens) {
		this.liens = liens;
	}

	public void setLis(int lis) {
		this.lis = lis;
	}

	public void setUcc(int ucc) {
		this.ucc = ucc;
	}

	public void setOther(int other) {
		this.other = other;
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

	public int getJudgTemp() {
		return judgTemp;
	}

	public int getFtlTemp() {
		return ftlTemp;
	}

	public int getStlTemp() {
		return stlTemp;
	}

	public int getLisTemp() {
		return lisTemp;
	}

	public int getLienTemp() {
		return lienTemp;
	}

	public int getUccTemp() {
		return uccTemp;
	}

	public int getOtherTemp() {
		return otherTemp;
	}

	public void setJudgTemp(int judgTemp) {
		this.judgTemp = judgTemp;
	}

	public void setFtlTemp(int ftlTemp) {
		this.ftlTemp = ftlTemp;
	}

	public void setStlTemp(int stlTemp) {
		this.stlTemp = stlTemp;
	}

	public void setLisTemp(int lisTemp) {
		this.lisTemp = lisTemp;
	}

	public void setLienTemp(int lienTemp) {
		this.lienTemp = lienTemp;
	}

	public void setUccTemp(int uccTemp) {
		this.uccTemp = uccTemp;
	}

	public void setOtherTemp(int otherTemp) {
		this.otherTemp = otherTemp;
	}
	
}
