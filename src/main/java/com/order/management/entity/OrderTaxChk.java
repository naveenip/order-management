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
@Table(name="GN_ORDER_TAX_CHK")
public class OrderTaxChk {

	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@Column(name="order_id", insertable=false, updatable=false)
	private int orderId;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column(name="tax_site_down")
	private boolean taxSiteDown;
	
	@Column(name="call_taxes")
	private boolean callTaxes;
	
	@Column(name="call_copies")
	private boolean callCopies;
	
	@Column(name="tax_certificate")
	private boolean taxCertificate;
	
	@Column(name="check_tac")
	private boolean download;
	
	@Column(name="tax_entered")
	private boolean taxEntered;
	
	@Column(name="email_sent")
	private boolean emailSent;
	
	@Column(name="partial_work")
	private boolean partialWork;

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

	public boolean isTaxSiteDown() {
		return taxSiteDown;
	}

	public void setTaxSiteDown(boolean taxSiteDown) {
		this.taxSiteDown = taxSiteDown;
	}

	public boolean isCallTaxes() {
		return callTaxes;
	}

	public void setCallTaxes(boolean callTaxes) {
		this.callTaxes = callTaxes;
	}

	public boolean isCallCopies() {
		return callCopies;
	}

	public void setCallCopies(boolean callCopies) {
		this.callCopies = callCopies;
	}

	public boolean isTaxCertificate() {
		return taxCertificate;
	}

	public void setTaxCertificate(boolean taxCertificate) {
		this.taxCertificate = taxCertificate;
	}

	public boolean isDownload() {
		return download;
	}

	public void setDownload(boolean download) {
		this.download = download;
	}

	public boolean isTaxEntered() {
		return taxEntered;
	}

	public void setTaxEntered(boolean taxEntered) {
		this.taxEntered = taxEntered;
	}

	public boolean isEmailSent() {
		return emailSent;
	}

	public void setEmailSent(boolean emailSent) {
		this.emailSent = emailSent;
	}

	public boolean isPartialWork() {
		return partialWork;
	}

	public void setPartialWork(boolean partialWork) {
		this.partialWork = partialWork;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}
	
}
