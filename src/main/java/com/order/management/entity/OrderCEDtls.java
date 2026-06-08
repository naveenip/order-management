package com.order.management.entity;

import java.math.BigDecimal;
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
	private String laName; //CEName
	
	@Column (name="la_order_type")
	private String laOrderType;
	
	@Column (name="client_order_type")
	private String clientOrderType;
	
	@Column (name="product_type")
	private String productType; //query
	
	@Column (name="township")
	private String townShip;
	
	@Column (name="no_addr")
	private boolean noAddr;
	
	@Column (name="query_email_id")
	private String queryEmailId;
	
	@Column (name="status")
	private String status;
	
	@Column (name="rush")
	private boolean rush;
	
	@Column (name="spl_requirement")
	private String splRequirement;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="need_date")
	private Date needDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="send_dt")
	private Date sendDt;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd")
	@Column (name="rcv_dt")
	private Date rcvDt;
	
	@Column (name="amt")
	private BigDecimal amt;
	
	@Column (name="created_by")
	private String createdBy;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
	@Column (name="created_ts")
	private Date createdTs;
	
	@Column (name="modified_by")
	private String modifiedBy;
	
	@DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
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

	public String getLaOrderType() {
		return laOrderType;
	}

	public String getClientOrderType() {
		return clientOrderType;
	}

	public String getProductType() {
		return productType;
	}

	public String getTownShip() {
		return townShip;
	}

	public boolean isNoAddr() {
		return noAddr;
	}

	public String getQueryEmailId() {
		return queryEmailId;
	}

	public String getStatus() {
		return status;
	}

	public boolean isRush() {
		return rush;
	}

	public String getSplRequirement() {
		return splRequirement;
	}

	public Date getNeedDt() {
		return needDt;
	}

	public Date getSendDt() {
		return sendDt;
	}

	public Date getRcvDt() {
		return rcvDt;
	}

	public BigDecimal getAmt() {
		return amt;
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

	public void setLaOrderType(String laOrderType) {
		this.laOrderType = laOrderType;
	}

	public void setClientOrderType(String clientOrderType) {
		this.clientOrderType = clientOrderType;
	}

	public void setProductType(String productType) {
		this.productType = productType;
	}

	public void setTownShip(String townShip) {
		this.townShip = townShip;
	}

	public void setNoAddr(boolean noAddr) {
		this.noAddr = noAddr;
	}

	public void setQueryEmailId(String queryEmailId) {
		this.queryEmailId = queryEmailId;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public void setRush(boolean rush) {
		this.rush = rush;
	}

	public void setSplRequirement(String splRequirement) {
		this.splRequirement = splRequirement;
	}

	public void setNeedDt(Date needDt) {
		this.needDt = needDt;
	}

	public void setSendDt(Date sendDt) {
		this.sendDt = sendDt;
	}

	public void setRcvDt(Date rcvDt) {
		this.rcvDt = rcvDt;
	}

	public void setAmt(BigDecimal amt) {
		this.amt = amt;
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
