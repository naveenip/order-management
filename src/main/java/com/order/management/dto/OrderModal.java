package com.order.management.dto;

import java.util.Date;

import javax.persistence.Column;

import org.springframework.format.annotation.DateTimeFormat;

public class OrderModal {

	private int id;

    private String orderRefNo;
    
	private String clientId;
    
   	private String clientEmailId;
    
    private String custId;
    
    private String custRefNo;
    
    private String orderType;
    
    private String status;
    
    private String moveToStatus;
    
    private String moveAfterPushStatus;
    
    private String borrowerName;
    
    private String parcelId;
    
    private String buyerName;
    
    private String address;
    
    private String propertyType;
    
    private String receivedMode;
    
    private String sentMode;
    
    private Long county;
    
    private Long state;
    
    private String stateName;
    
    private String countyName;
    
    private String city;
    
    private Date receivedDt;
    
    private Date sentDt;
    
    private Date desiredEffDt;
    
    private Date dueDt;
    
    private int zipCode;
    
    private String splReq;
    
    private String notes;
    
    private String orderCategory;
    
    private String filePath;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date createdTs;
    
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date toDt;

	public int getId() {
		return id;
	}

	public String getOrderRefNo() {
		return orderRefNo;
	}

	public String getClientId() {
		return clientId;
	}

	public String getClientEmailId() {
		return clientEmailId;
	}

	public String getCustId() {
		return custId;
	}

	public String getCustRefNo() {
		return custRefNo;
	}

	public String getOrderType() {
		return orderType;
	}

	public String getStatus() {
		return status;
	}

	public String getMoveToStatus() {
		return moveToStatus;
	}

	public String getMoveAfterPushStatus() {
		return moveAfterPushStatus;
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

	public String getAddress() {
		return address;
	}

	public String getPropertyType() {
		return propertyType;
	}

	public String getReceivedMode() {
		return receivedMode;
	}

	public String getSentMode() {
		return sentMode;
	}

	public Long getCounty() {
		return county;
	}

	public Long getState() {
		return state;
	}

	public String getCity() {
		return city;
	}

	public Date getReceivedDt() {
		return receivedDt;
	}

	public Date getSentDt() {
		return sentDt;
	}

	public Date getDesiredEffDt() {
		return desiredEffDt;
	}

	public Date getDueDt() {
		return dueDt;
	}

	public int getZipCode() {
		return zipCode;
	}

	public String getSplReq() {
		return splReq;
	}

	public String getNotes() {
		return notes;
	}

	public String getOrderCategory() {
		return orderCategory;
	}

	public String getFilePath() {
		return filePath;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setOrderRefNo(String orderRefNo) {
		this.orderRefNo = orderRefNo;
	}

	public void setClientId(String clientId) {
		this.clientId = clientId;
	}

	public void setClientEmailId(String clientEmailId) {
		this.clientEmailId = clientEmailId;
	}

	public void setCustId(String custId) {
		this.custId = custId;
	}

	public void setCustRefNo(String custRefNo) {
		this.custRefNo = custRefNo;
	}

	public void setOrderType(String orderType) {
		this.orderType = orderType;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public void setMoveToStatus(String moveToStatus) {
		this.moveToStatus = moveToStatus;
	}

	public void setMoveAfterPushStatus(String moveAfterPushStatus) {
		this.moveAfterPushStatus = moveAfterPushStatus;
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

	public void setAddress(String address) {
		this.address = address;
	}

	public void setPropertyType(String propertyType) {
		this.propertyType = propertyType;
	}

	public void setReceivedMode(String receivedMode) {
		this.receivedMode = receivedMode;
	}

	public void setSentMode(String sentMode) {
		this.sentMode = sentMode;
	}

	public void setCounty(Long county) {
		this.county = county;
	}

	public void setState(Long state) {
		this.state = state;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public void setReceivedDt(Date receivedDt) {
		this.receivedDt = receivedDt;
	}

	public void setSentDt(Date sentDt) {
		this.sentDt = sentDt;
	}

	public void setDesiredEffDt(Date desiredEffDt) {
		this.desiredEffDt = desiredEffDt;
	}

	public void setDueDt(Date dueDt) {
		this.dueDt = dueDt;
	}

	public void setZipCode(int zipCode) {
		this.zipCode = zipCode;
	}

	public void setSplReq(String splReq) {
		this.splReq = splReq;
	}

	public void setNotes(String notes) {
		this.notes = notes;
	}

	public void setOrderCategory(String orderCategory) {
		this.orderCategory = orderCategory;
	}

	public void setFilePath(String filePath) {
		this.filePath = filePath;
	}

	public Date getCreatedTs() {
		return createdTs;
	}

	public Date getToDt() {
		return toDt;
	}

	public void setCreatedTs(Date createdTs) {
		this.createdTs = createdTs;
	}

	public void setToDt(Date toDt) {
		this.toDt = toDt;
	}

	public String getStateName() {
		return stateName;
	}

	public String getCountyName() {
		return countyName;
	}

	public void setStateName(String stateName) {
		this.stateName = stateName;
	}

	public void setCountyName(String countyName) {
		this.countyName = countyName;
	}
    
}
