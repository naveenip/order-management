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

import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name = "GN_ORDER_CE_DTLS")
public class OrderCEDtls {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@ManyToOne
	@JoinColumn(name="order_id")
	private Order order;
	
	@Column (name="la_name")
	private String laName;
	
	@Column (name="client_order_type")
	private String clientOrderType;
	
	@Column (name="borrower_name")
	private String borrowerName;
	
	@Column (name="parcel_id")
	private String parcelId;
	
	@Column (name="product_type")
	private String productType;
	
	@Column (name="buyer_name")
	private String buyerName;
	
	@Column (name="township")
	private String townShip;
	
	@Column (name="la_order_type")
	private String laOrderType;
	
	@Column (name="addr1")
	private String addr1;
	
	@Column (name="no_addr")
	private boolean noAddr;
	
	@Column (name="query_email_id")
	private String queryEmailId;
	
	@Column (name="rush")
	private boolean rush;
	
	@DateTimeFormat(pattern = "MM/dd/yyyy")
	@Column (name="need_date")
	private Date needDt;
	
	@DateTimeFormat(pattern = "MM/dd/yyyy HH:mm:ss")
	@Column (name="send_ts")
	private Date sendTs;
	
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

	public String getLaName() {
		return laName;
	}

	public String getClientOrderType() {
		return clientOrderType;
	}

	public String getBorrowerName() {
		return borrowerName;
	}

	public String getParcelId() {
		return parcelId;
	}

	public String getBuyerName() {
		return buyerName;
	}

	public String getTownShip() {
		return townShip;
	}

	public String getLaOrderType() {
		return laOrderType;
	}

	public boolean isNoAddr() {
		return noAddr;
	}

	public String getQueryEmailId() {
		return queryEmailId;
	}

	public boolean isRush() {
		return rush;
	}

	public Date getNeedDt() {
		return needDt;
	}

	public Date getSendTs() {
		return sendTs;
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

	public void setLaName(String laName) {
		this.laName = laName;
	}

	public void setClientOrderType(String clientOrderType) {
		this.clientOrderType = clientOrderType;
	}

	public void setBorrowerName(String borrowerName) {
		this.borrowerName = borrowerName;
	}

	public void setParcelId(String parcelId) {
		this.parcelId = parcelId;
	}

	public void setBuyerName(String buyerName) {
		this.buyerName = buyerName;
	}

	public void setTownShip(String townShip) {
		this.townShip = townShip;
	}

	public void setLaOrderType(String laOrderType) {
		this.laOrderType = laOrderType;
	}

	public void setNoAddr(boolean noAddr) {
		this.noAddr = noAddr;
	}

	public void setQueryEmailId(String queryEmailId) {
		this.queryEmailId = queryEmailId;
	}

	public void setRush(boolean rush) {
		this.rush = rush;
	}

	public void setNeedDt(Date needDt) {
		this.needDt = needDt;
	}

	public void setSendTs(Date sendTs) {
		this.sendTs = sendTs;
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

	public String getAddr1() {
		return addr1;
	}

	public void setAddr1(String addr1) {
		this.addr1 = addr1;
	}

	public String getProductType() {
		return productType;
	}

	public void setProductType(String productType) {
		this.productType = productType;
	}
	
	
}
