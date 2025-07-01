package com.order.management.entity;

import java.util.ArrayList;
import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.Table;

import org.hibernate.annotations.LazyCollection;
import org.hibernate.annotations.LazyCollectionOption;

@Entity
@Table(name="om_states")
public class States {

	@Id
	@Column(name="id")
	private int id;
	
//	@LazyCollection(LazyCollectionOption.FALSE)
//    @OneToMany(mappedBy = "county", cascade = CascadeType.ALL)
//    private List<OrderAdditionalCosts> countyLinks = new ArrayList<>();
	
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
	
//	public void addLink(CountyLinks link) {
//    	countyLinks.add(link);
//    	countyLinks.setOrder(this);
//    }
//
//    public void removeAdditionalCost(OrderAdditionalCosts cost) {
//    	orderAddlCosts.remove(cost);
//        cost.setOrder(null);
//    }
}
