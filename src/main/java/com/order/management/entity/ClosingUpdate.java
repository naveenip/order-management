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
import javax.persistence.OneToOne;
import javax.persistence.Table;
import javax.persistence.Transient;

import org.hibernate.annotations.LazyCollection;
import org.hibernate.annotations.LazyCollectionOption;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonIgnore;

@Entity
@Table(name="GN_ORDER_CLOSING_UPDATE")
public class ClosingUpdate {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@JsonIgnore
	@LazyCollection(LazyCollectionOption.FALSE)
    @OneToMany(mappedBy = "closingUpdate", cascade = CascadeType.ALL)
	private List<ClosingUpdateInstDtls> instrDtls;
	
	@Column (name="spl_req")
	private String splReq;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="search_dt")
	private Date searchDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="land_rec_eff_prior_dt")
	private Date landRecordEffPriorDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="land_rec_eff_curr_dt")
	private Date landRecordEffCurrDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="land_rec_eff_unver_dt")
	private Date landRecordEffUnverifiedDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="judg_lien_prior_dt")
	private Date judgLienPriorDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="judg_lien_curr_dt")
	private Date judgLienCurrDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="judg_lien_unver_dt")
	private Date judgLienUnverifiedDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="prob_prior_dt")
	private Date probatesPriorDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="prob_curr_dt")
	private Date probatesCurrDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="ucc_prior_dt")
	private Date uccPriorDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="ucc_curr_dt")
	private Date uccCurrDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="other_type")
	private String otherType;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="other_type_prior_dt")
	private Date otherTypePriorDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="other_type_curr_dt")
	private Date otherTypeCurrDt;
	
	@Column (name="genral_comments")
	private String generalComments;
	
	@Column (name="highlight")
	private boolean isHighlighted;
	
	@Column (name="incomplete")
	private boolean isIncomplete;
	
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
	
	public void addInstDtls(ClosingUpdateInstDtls inst) {
    	instrDtls.add(inst);
    	inst.setClosingUpdate(this);
    }
    
    public boolean removeInstDtls(ClosingUpdateInstDtls inst) {
    	boolean removed = instrDtls.remove(inst);
    	inst.setClosingUpdate(null);
    	return removed;
    }

	public int getId() {
		return id;
	}

	public Order getOrder() {
		return order;
	}

	public List<ClosingUpdateInstDtls> getInstrDtls() {
		return instrDtls;
	}

	public Date getLandRecordEffPriorDt() {
		return landRecordEffPriorDt;
	}

	public Date getLandRecordEffCurrDt() {
		return landRecordEffCurrDt;
	}

	public Date getLandRecordEffUnverifiedDt() {
		return landRecordEffUnverifiedDt;
	}

	public Date getJudgLienPriorDt() {
		return judgLienPriorDt;
	}

	public Date getJudgLienCurrDt() {
		return judgLienCurrDt;
	}

	public Date getJudgLienUnverifiedDt() {
		return judgLienUnverifiedDt;
	}

	public Date getProbatesPriorDt() {
		return probatesPriorDt;
	}

	public Date getProbatesCurrDt() {
		return probatesCurrDt;
	}

	public Date getUccPriorDt() {
		return uccPriorDt;
	}

	public Date getUccCurrDt() {
		return uccCurrDt;
	}

	public String getOtherType() {
		return otherType;
	}

	public Date getOtherTypePriorDt() {
		return otherTypePriorDt;
	}

	public Date getOtherTypeCurrDt() {
		return otherTypeCurrDt;
	}

	public String getGeneralComments() {
		return generalComments;
	}

	public boolean isHighlighted() {
		return isHighlighted;
	}

	public boolean isIncomplete() {
		return isIncomplete;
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

	public void setInstrDtls(List<ClosingUpdateInstDtls> instrDtls) {
		this.instrDtls = instrDtls;
	}

	public void setLandRecordEffPriorDt(Date landRecordEffPriorDt) {
		this.landRecordEffPriorDt = landRecordEffPriorDt;
	}

	public void setLandRecordEffCurrDt(Date landRecordEffCurrDt) {
		this.landRecordEffCurrDt = landRecordEffCurrDt;
	}

	public void setLandRecordEffUnverifiedDt(Date landRecordEffUnverifiedDt) {
		this.landRecordEffUnverifiedDt = landRecordEffUnverifiedDt;
	}

	public void setJudgLienPriorDt(Date judgLienPriorDt) {
		this.judgLienPriorDt = judgLienPriorDt;
	}

	public void setJudgLienCurrDt(Date judgLienCurrDt) {
		this.judgLienCurrDt = judgLienCurrDt;
	}

	public void setJudgLienUnverifiedDt(Date judgLienUnverifiedDt) {
		this.judgLienUnverifiedDt = judgLienUnverifiedDt;
	}

	public void setProbatesPriorDt(Date probatesPriorDt) {
		this.probatesPriorDt = probatesPriorDt;
	}

	public void setProbatesCurrDt(Date probatesCurrDt) {
		this.probatesCurrDt = probatesCurrDt;
	}

	public void setUccPriorDt(Date uccPriorDt) {
		this.uccPriorDt = uccPriorDt;
	}

	public void setUccCurrDt(Date uccCurrDt) {
		this.uccCurrDt = uccCurrDt;
	}

	public void setOtherType(String otherType) {
		this.otherType = otherType;
	}

	public void setOtherTypePriorDt(Date otherTypePriorDt) {
		this.otherTypePriorDt = otherTypePriorDt;
	}

	public void setOtherTypeCurrDt(Date otherTypeCurrDt) {
		this.otherTypeCurrDt = otherTypeCurrDt;
	}

	public void setGeneralComments(String generalComments) {
		this.generalComments = generalComments;
	}

	public void setHighlighted(boolean isHighlighted) {
		this.isHighlighted = isHighlighted;
	}

	public void setIncomplete(boolean isIncomplete) {
		this.isIncomplete = isIncomplete;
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

	public String getSplReq() {
		return splReq;
	}

	public Date getSearchDt() {
		return searchDt;
	}

	public void setSplReq(String splReq) {
		this.splReq = splReq;
	}

	public void setSearchDt(Date searchDt) {
		this.searchDt = searchDt;
	}

	
}
