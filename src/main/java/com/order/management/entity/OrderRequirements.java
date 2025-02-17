package com.order.management.entity;

import java.io.Serializable;
import java.time.LocalDateTime;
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
@Table(name="GN_ORDER_REQUIREMENTS")
public class OrderRequirements implements Serializable {

	private static final long serialVersionUID = 1L;

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column (name="deed_24_month_cot")
	private String deed24MonthCot;
	
	@Column (name="mortgage_assoc_docs")
	private String mortgageAssocDocs;
	
	@Column (name="judgments")
	private String judgments;
	
	@Column (name="estate_search")
	private String estateSearch;
	
	@Column (name="taxes")
	private String taxes;
	
	@Column (name="plat_map")
	private String platMap;
	
	@Column (name="cr_row")
	private String crRow;
	
	@Column (name="pud_hoa")
	private String pudHoa;
	
	@Column (name="bankruptcy")
	private String bankruptcy;
	
	@Column (name="patriot")
	private String patriot;
	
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

	public String getDeed24MonthCot() {
		return deed24MonthCot;
	}

	public String getMortgageAssocDocs() {
		return mortgageAssocDocs;
	}

	public String getJudgments() {
		return judgments;
	}

	public String getEstateSearch() {
		return estateSearch;
	}

	public String getTaxes() {
		return taxes;
	}

	public String getPlatMap() {
		return platMap;
	}

	public String getCrRow() {
		return crRow;
	}

	public String getPudHoa() {
		return pudHoa;
	}

	public String getBankruptcy() {
		return bankruptcy;
	}

	public String getPatriot() {
		return patriot;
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

	public void setDeed24MonthCot(String deed24MonthCot) {
		this.deed24MonthCot = deed24MonthCot;
	}

	public void setMortgageAssocDocs(String mortgageAssocDocs) {
		this.mortgageAssocDocs = mortgageAssocDocs;
	}

	public void setJudgments(String judgments) {
		this.judgments = judgments;
	}

	public void setEstateSearch(String estateSearch) {
		this.estateSearch = estateSearch;
	}

	public void setTaxes(String taxes) {
		this.taxes = taxes;
	}

	public void setPlatMap(String platMap) {
		this.platMap = platMap;
	}

	public void setCrRow(String crRow) {
		this.crRow = crRow;
	}

	public void setPudHoa(String pudHoa) {
		this.pudHoa = pudHoa;
	}

	public void setBankruptcy(String bankruptcy) {
		this.bankruptcy = bankruptcy;
	}

	public void setPatriot(String patriot) {
		this.patriot = patriot;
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
