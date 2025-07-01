//package com.order.management.entity;
//
//import java.util.Date;
//
//import javax.persistence.Column;
//import javax.persistence.Entity;
//import javax.persistence.GeneratedValue;
//import javax.persistence.GenerationType;
//import javax.persistence.Id;
//import javax.persistence.JoinColumn;
//import javax.persistence.ManyToOne;
//import javax.persistence.Table;
//
//import org.springframework.format.annotation.DateTimeFormat;
//
//@Entity
//@Table(name="om_states")
//public class CountyLinks {
//	
//	@Id
//    @GeneratedValue(strategy = GenerationType.IDENTITY)
//    @Column(name = "id")
//	private int id;
//	
//	@ManyToOne
//	@JoinColumn(name="county_id")
//	private Order county;
//	
//	@Column(name="url")
//	private String url;
//	
//	@Column(name="user_name")
//	private String userName;
//	
//	@Column(name="password")
//	private String password;
//	
//	@Column (name="created_by")
//	private String createdBy;
//	
//	@DateTimeFormat(pattern = "MM/dd/yyyy HH:mm:ss")
//	@Column (name="created_ts")
//	private Date createdTs;
//	
//	@Column(name="created_comments")
//	private String createdComments;
//	
//	@Column (name="modified_by")
//	private String modifiedBy;
//	
//	@DateTimeFormat(pattern = "MM/dd/yyyy HH:mm:ss")
//	@Column (name="modified_ts")
//	private Date modifiedTs;
//	
//	@Column(name="modified_comments")
//	private String modifiedComments;
//
//	public int getId() {
//		return id;
//	}
//
//	public Order getCounty() {
//		return county;
//	}
//
//	public String getUrl() {
//		return url;
//	}
//
//	public String getUserName() {
//		return userName;
//	}
//
//	public String getPassword() {
//		return password;
//	}
//
//	public String getCreatedBy() {
//		return createdBy;
//	}
//
//	public Date getCreatedTs() {
//		return createdTs;
//	}
//
//	public String getCreatedComments() {
//		return createdComments;
//	}
//
//	public String getModifiedBy() {
//		return modifiedBy;
//	}
//
//	public Date getModifiedTs() {
//		return modifiedTs;
//	}
//
//	public String getModifiedComments() {
//		return modifiedComments;
//	}
//
//	public void setId(int id) {
//		this.id = id;
//	}
//
//	public void setCounty(Order county) {
//		this.county = county;
//	}
//
//	public void setUrl(String url) {
//		this.url = url;
//	}
//
//	public void setUserName(String userName) {
//		this.userName = userName;
//	}
//
//	public void setPassword(String password) {
//		this.password = password;
//	}
//
//	public void setCreatedBy(String createdBy) {
//		this.createdBy = createdBy;
//	}
//
//	public void setCreatedTs(Date createdTs) {
//		this.createdTs = createdTs;
//	}
//
//	public void setCreatedComments(String createdComments) {
//		this.createdComments = createdComments;
//	}
//
//	public void setModifiedBy(String modifiedBy) {
//		this.modifiedBy = modifiedBy;
//	}
//
//	public void setModifiedTs(Date modifiedTs) {
//		this.modifiedTs = modifiedTs;
//	}
//
//	public void setModifiedComments(String modifiedComments) {
//		this.modifiedComments = modifiedComments;
//	}
//	
//}
