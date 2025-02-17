package com.order.management.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="om_states")
public class States {

	@Id
	@Column(name="id")
	private int id;
	
	@Column(name="state")
	private String state;
	
	@Column(name="county")
	private String county;

	public int getId() {
		return id;
	}

	public String getState() {
		return state;
	}

	public String getCounty() {
		return county;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setState(String state) {
		this.state = state;
	}

	public void setCounty(String county) {
		this.county = county;
	}
}
