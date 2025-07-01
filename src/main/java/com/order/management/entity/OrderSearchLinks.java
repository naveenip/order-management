package com.order.management.entity;

import java.util.Date;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;

import org.springframework.format.annotation.DateTimeFormat;

@Entity
@Table(name="GN_ORDER_SEARCH_LINKS")
public class OrderSearchLinks {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name="order_id")
	private Order order;
	
	@Column (name="url")
	private String url;
	
	@Column (name="options")
	private String options;
	
	@Column (name="notes")
	private String notes;
	
	@Column (name="username")
	private String username;
	
	@Column (name="password")
	private String password;
	
	@Column (name="category")
	private String category;
	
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

	public String getUrl() {
		return url;
	}

	public String getOptions() {
		return options;
	}

	public String getNotes() {
		return notes;
	}

	public String getUsername() {
		return username;
	}

	public String getPassword() {
		return password;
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

	public void setUrl(String url) {
		this.url = url;
	}

	public void setOptions(String options) {
		this.options = options;
	}

	public void setNotes(String notes) {
		this.notes = notes;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public void setPassword(String password) {
		this.password = password;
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

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

}
