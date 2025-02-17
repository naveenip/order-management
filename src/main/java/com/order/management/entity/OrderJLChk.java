package com.order.management.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.OneToOne;
import javax.persistence.Table;

@Entity
@Table(name="GN_ORDER_JL_CHK")
public class OrderJLChk {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@Column (name="order_id", insertable=false, updatable=false)
	private int orderId;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column(name="fcl")
	private boolean fcl;
	
	@Column(name="copies")
	private boolean copies;
	
	@Column(name="judge_site_down")
	private boolean judgeSiteDown;
	
	@Column(name="ftl")
	private boolean ftl;
	
	@Column(name="jl_review")
	private boolean jlReview;
	
	@Column(name="order_judgement")
	private boolean orderJudgement;
	
	@Column(name="pi_cj_sc")
	private boolean piCjSc;
	
	@Column(name="tideland")
	private boolean tideland;
	
	@Column(name="jud_fl")
	private boolean judDl;
	
	@Column(name="jud_chkd")
	private boolean judChkd;

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public Order getOrder() {
		return order;
	}

	public void setOrder(Order order) {
		this.order = order;
	}

	public boolean isFcl() {
		return fcl;
	}

	public void setFcl(boolean fcl) {
		this.fcl = fcl;
	}

	public boolean isCopies() {
		return copies;
	}

	public void setCopies(boolean copies) {
		this.copies = copies;
	}

	public boolean isJudgeSiteDown() {
		return judgeSiteDown;
	}

	public void setJudgeSiteDown(boolean judgeSiteDown) {
		this.judgeSiteDown = judgeSiteDown;
	}

	public boolean isFtl() {
		return ftl;
	}

	public void setFtl(boolean ftl) {
		this.ftl = ftl;
	}

	public boolean isJlReview() {
		return jlReview;
	}

	public void setJlReview(boolean jlReview) {
		this.jlReview = jlReview;
	}

	public boolean isOrderJudgement() {
		return orderJudgement;
	}

	public void setOrderJudgement(boolean orderJudgement) {
		this.orderJudgement = orderJudgement;
	}

	public boolean isPiCjSc() {
		return piCjSc;
	}

	public void setPiCjSc(boolean piCjSc) {
		this.piCjSc = piCjSc;
	}

	public boolean isTideland() {
		return tideland;
	}

	public void setTideland(boolean tideland) {
		this.tideland = tideland;
	}

	public boolean isJudDl() {
		return judDl;
	}

	public void setJudDl(boolean judDl) {
		this.judDl = judDl;
	}

	public boolean isJudChkd() {
		return judChkd;
	}

	public void setJudChkd(boolean judChkd) {
		this.judChkd = judChkd;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}
	
}
