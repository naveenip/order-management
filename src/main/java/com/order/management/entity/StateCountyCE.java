package com.order.management.entity;

import javax.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

@Entity
@Table(name = "state_county_ce",
    indexes = {
        @Index(name = "idx_state_county_ce", columnList = "state_id,county_id")
    }
)
public class StateCountyCE {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "state_id", nullable = false)
    private State state;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "county_id", nullable = false)
    private County county;
    
    @Column(name = "ce_name", nullable = false, length = 200)
    private String ceName;
    
    @Column(name = "email_id", length = 200)
    private String emailId;
    
    @Column(columnDefinition = "TEXT")
    private String address;
    
    @Column(name = "contact_no", length = 50)
    private String contactNo;
    
 // Cost Detail Fields
    @Column(name = "cost_current_owner", length = 50)
    private String costCurrentOwner;
    
    @Column(name = "cost_two_owner", length = 50)
    private String costTwoOwner;
    
    @Column(name = "cost_fc_report", length = 50)
    private String costFcReport;
    
    @Column(name = "cost_20_yrs", length = 50)
    private String cost20Yrs;
    
    @Column(name = "cost_30_yrs", length = 50)
    private String cost30Yrs;
    
    @Column(name = "cost_40_yrs_fs", length = 50)
    private String cost40YrsFs;
    
    @Column(name = "cost_50_yrs", length = 50)
    private String cost50Yrs;
    
    @Column(name = "cost_60_yrs", length = 50)
    private String cost60Yrs;
    
    @Column(name = "cost_full", length = 50)
    private String costFull;
    
    @Column(name = "cost_closing_update", length = 50)
    private String costClosingUpdate;
    
    @Column(name = "cost_taxes", length = 50)
    private String costTaxes;
    
    @Column(name = "cost_judgment_probate", length = 50)
    private String costJudgmentProbate;
    
    @Column(name = "cost_doc_retrieval", length = 50)
    private String costDocRetrieval;
    
    @Column(name = "cost_copy_cost", length = 50)
    private String costCopyCost;
    
    @Column(name = "eo_date")
    private LocalDate eoDate;
    
    @Column(name = "number_of_orders")
    private Integer numberOfOrders;
    
    @Column(length = 20)
    private String priority; // HIGH, MEDIUM, LOW
    
    // Audit Fields
    @Column(name = "created_by", nullable = false)
    private String createdBy;
    
    @Column(name = "created_date", nullable = false)
    private LocalDateTime createdDate;
    
    @Column(name = "modified_by")
    private String modifiedBy;
    
    @Column(name = "modified_date")
    private LocalDateTime modifiedDate;
    
    @Column(nullable = false)
    private Boolean active = true;

    // Constructors
    public StateCountyCE() {
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public State getState() {
        return state;
    }

    public void setState(State state) {
        this.state = state;
    }

    public County getCounty() {
        return county;
    }

    public void setCounty(County county) {
        this.county = county;
    }

    public String getCeName() {
        return ceName;
    }

    public void setCeName(String ceName) {
        this.ceName = ceName;
    }

    public String getEmailId() {
        return emailId;
    }

    public void setEmailId(String emailId) {
        this.emailId = emailId;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getContactNo() {
        return contactNo;
    }

    public void setContactNo(String contactNo) {
        this.contactNo = contactNo;
    }

    public String getCostCurrentOwner() {
        return costCurrentOwner;
    }

    public void setCostCurrentOwner(String costCurrentOwner) {
        this.costCurrentOwner = costCurrentOwner;
    }

    public String getCostTwoOwner() {
        return costTwoOwner;
    }

    public void setCostTwoOwner(String costTwoOwner) {
        this.costTwoOwner = costTwoOwner;
    }

    public String getCostFcReport() {
        return costFcReport;
    }

    public void setCostFcReport(String costFcReport) {
        this.costFcReport = costFcReport;
    }

    public String getCost20Yrs() {
        return cost20Yrs;
    }

    public void setCost20Yrs(String cost20Yrs) {
        this.cost20Yrs = cost20Yrs;
    }

    public String getCost30Yrs() {
        return cost30Yrs;
    }

    public void setCost30Yrs(String cost30Yrs) {
        this.cost30Yrs = cost30Yrs;
    }

    public String getCost40YrsFs() {
        return cost40YrsFs;
    }

    public void setCost40YrsFs(String cost40YrsFs) {
        this.cost40YrsFs = cost40YrsFs;
    }

    public String getCost50Yrs() {
        return cost50Yrs;
    }

    public void setCost50Yrs(String cost50Yrs) {
        this.cost50Yrs = cost50Yrs;
    }

    public String getCost60Yrs() {
        return cost60Yrs;
    }

    public void setCost60Yrs(String cost60Yrs) {
        this.cost60Yrs = cost60Yrs;
    }

    public String getCostFull() {
        return costFull;
    }

    public void setCostFull(String costFull) {
        this.costFull = costFull;
    }

    public String getCostClosingUpdate() {
        return costClosingUpdate;
    }

    public void setCostClosingUpdate(String costClosingUpdate) {
        this.costClosingUpdate = costClosingUpdate;
    }

    public String getCostTaxes() {
        return costTaxes;
    }

    public void setCostTaxes(String costTaxes) {
        this.costTaxes = costTaxes;
    }

    public String getCostJudgmentProbate() {
        return costJudgmentProbate;
    }

    public void setCostJudgmentProbate(String costJudgmentProbate) {
        this.costJudgmentProbate = costJudgmentProbate;
    }

    public String getCostDocRetrieval() {
        return costDocRetrieval;
    }

    public void setCostDocRetrieval(String costDocRetrieval) {
        this.costDocRetrieval = costDocRetrieval;
    }

    public String getCostCopyCost() {
        return costCopyCost;
    }

    public void setCostCopyCost(String costCopyCost) {
        this.costCopyCost = costCopyCost;
    }

    public LocalDate getEoDate() {
        return eoDate;
    }

    public void setEoDate(LocalDate eoDate) {
        this.eoDate = eoDate;
    }

    public Integer getNumberOfOrders() {
        return numberOfOrders;
    }

    public void setNumberOfOrders(Integer numberOfOrders) {
        this.numberOfOrders = numberOfOrders;
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    public String getCreatedBy() {
        return createdBy;
    }

    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }

    public LocalDateTime getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(LocalDateTime createdDate) {
        this.createdDate = createdDate;
    }

    public String getModifiedBy() {
        return modifiedBy;
    }

    public void setModifiedBy(String modifiedBy) {
        this.modifiedBy = modifiedBy;
    }

    public LocalDateTime getModifiedDate() {
        return modifiedDate;
    }

    public void setModifiedDate(LocalDateTime modifiedDate) {
        this.modifiedDate = modifiedDate;
    }

    public Boolean getActive() {
        return active;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    // Helper methods for date formatting
    public String getFormattedCreatedDateShort() {
        if (createdDate == null) return "";
        return createdDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
    }

    public String getFormattedModifiedDateShort() {
        if (modifiedDate == null) return "";
        return modifiedDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
    }
    
    public String getFormattedEoDate() {
        if (eoDate == null) return "";
        return eoDate.format(DateTimeFormatter.ofPattern("yyyy-MM-dd"));
    }
}