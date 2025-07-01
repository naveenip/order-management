package com.order.management.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.OneToOne;
import javax.persistence.Table;

import org.hibernate.annotations.Cascade;
import org.hibernate.annotations.CascadeType;

@Entity
@Table(name="GN_ORDER_GEN_CHK")
public class OrderGeneralChk {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
	private int id;
	
	@OneToOne
	@JoinColumn(name = "order_id")
	private Order order;
	
	@Column(name="order_id", insertable=false, updatable=false)
	private int orderId;
	
	@Column(name="addl_info")
	private boolean addlInfo;
	
	@Column(name="buy_images_inhouse")
	private boolean buyImgInhouse;
	
	@Column(name="paid_insite")
	private boolean paidInsite;
	
	@Column(name="subscription")
	private boolean subscription;
	
	@Column(name="title_policy")
	private boolean titlePolicy;
	
	@Column(name="problematic_file")
	private boolean problematicFile;
	
	@Column(name="date_trace")
	private boolean dateTrace;
	
	@Column(name="prev_searched")
	private boolean prevSearched;
	
	@Column(name="title_point")
	private boolean titlePoint;
	
	@Column(name="pending")
	private boolean pending;
	
	@Column(name="book_search")
	private boolean bookSearch;
	
	@Column(name="continuation")
	private boolean continuation;
	
	@Column(name="dev_search")
	private boolean devSearch;
	
	@Column(name="no_open_mortgage")
	private boolean noOpenMortgage;
	
	@Column(name="copies_download")
	private boolean copiesDownload;
	
	@Column(name="re_process")
	private boolean reProcess;
	
	@Column(name="site_down")
	private boolean siteDown;
	
	@Column(name="trouble_to_complete_inhouse")
	private boolean troubleToCompleteInhouse;
	
	@Column(name="password_busy")
	private boolean passwordBusy;
	
	@Column(name="borrower_not_in_title")
	private boolean borrowerNotInTitle;
	
	@Column(name="eta_delay")
	private boolean etaDelay;
	
	@Column(name="final_stage_completion")
	private boolean finalStageCompletion;
	
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getOrderId() {
		return orderId;
	}

	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}

	public boolean isAddlInfo() {
		return addlInfo;
	}

	public void setAddlInfo(boolean addlInfo) {
		this.addlInfo = addlInfo;
	}

	public boolean isBuyImgInhouse() {
		return buyImgInhouse;
	}

	public void setBuyImgInhouse(boolean buyImgInhouse) {
		this.buyImgInhouse = buyImgInhouse;
	}

	public boolean isPaidInsite() {
		return paidInsite;
	}

	public void setPaidInsite(boolean paidInsite) {
		this.paidInsite = paidInsite;
	}

	public boolean isSubscription() {
		return subscription;
	}

	public void setSubscription(boolean subscription) {
		this.subscription = subscription;
	}

	public boolean isTitlePolicy() {
		return titlePolicy;
	}

	public void setTitlePolicy(boolean titlePolicy) {
		this.titlePolicy = titlePolicy;
	}

	public boolean isProblematicFile() {
		return problematicFile;
	}

	public void setProblematicFile(boolean problematicFile) {
		this.problematicFile = problematicFile;
	}

	public boolean isDateTrace() {
		return dateTrace;
	}

	public void setDateTrace(boolean dateTrace) {
		this.dateTrace = dateTrace;
	}

	public boolean isPrevSearched() {
		return prevSearched;
	}

	public void setPrevSearched(boolean prevSearched) {
		this.prevSearched = prevSearched;
	}

	public boolean isTitlePoint() {
		return titlePoint;
	}

	public void setTitlePoint(boolean titlePoint) {
		this.titlePoint = titlePoint;
	}

	public boolean isPending() {
		return pending;
	}

	public void setPending(boolean pending) {
		this.pending = pending;
	}

	public boolean isBookSearch() {
		return bookSearch;
	}

	public void setBookSearch(boolean bookSearch) {
		this.bookSearch = bookSearch;
	}

	public boolean isContinuation() {
		return continuation;
	}

	public void setContinuation(boolean continuation) {
		this.continuation = continuation;
	}

	public boolean isDevSearch() {
		return devSearch;
	}

	public void setDevSearch(boolean devSearch) {
		this.devSearch = devSearch;
	}

	public boolean isNoOpenMortgage() {
		return noOpenMortgage;
	}

	public void setNoOpenMortgage(boolean noOpenMortgage) {
		this.noOpenMortgage = noOpenMortgage;
	}

	public boolean isCopiesDownload() {
		return copiesDownload;
	}

	public void setCopiesDownload(boolean copiesDownload) {
		this.copiesDownload = copiesDownload;
	}

	public boolean isReProcess() {
		return reProcess;
	}

	public void setReProcess(boolean reProcess) {
		this.reProcess = reProcess;
	}

	public boolean isSiteDown() {
		return siteDown;
	}

	public void setSiteDown(boolean siteDown) {
		this.siteDown = siteDown;
	}

	public boolean isTroubleToCompleteInhouse() {
		return troubleToCompleteInhouse;
	}

	public void setTroubleToCompleteInhouse(boolean troubleToCompleteInhouse) {
		this.troubleToCompleteInhouse = troubleToCompleteInhouse;
	}

	public boolean isPasswordBusy() {
		return passwordBusy;
	}

	public void setPasswordBusy(boolean passwordBusy) {
		this.passwordBusy = passwordBusy;
	}

	public boolean isBorrowerNotInTitle() {
		return borrowerNotInTitle;
	}

	public void setBorrowerNotInTitle(boolean borrowerNotInTitle) {
		this.borrowerNotInTitle = borrowerNotInTitle;
	}

	public Order getOrder() {
		return order;
	}

	public void setOrder(Order order) {
		this.order = order;
	}

	public boolean isEtaDelay() {
		return etaDelay;
	}

	public boolean isFinalStageCompletion() {
		return finalStageCompletion;
	}

	public void setEtaDelay(boolean etaDelay) {
		this.etaDelay = etaDelay;
	}

	public void setFinalStageCompletion(boolean finalStageCompletion) {
		this.finalStageCompletion = finalStageCompletion;
	}

}
