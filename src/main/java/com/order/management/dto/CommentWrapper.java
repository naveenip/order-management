package com.order.management.dto;

import java.util.Date;

public class CommentWrapper implements Comparable<CommentWrapper> {
    private int id;
    private String content;
    private String createdBy;
    private Date createdTs;
    private String type; // "PIP_CLIENT", "PIP_CLOSING", "ORDER_COMMENT"
    private String actionType; // For order comments
    
    public CommentWrapper() {
    }

    public CommentWrapper(int id, String content, String createdBy, Date createdTs, String type) {
        this.id = id;
        this.content = content;
        this.createdBy = createdBy;
        this.createdTs = createdTs;
        this.type = type;
    }

    public CommentWrapper(int id, String content, String createdBy, Date createdTs, String type, String actionType) {
        this.id = id;
        this.content = content;
        this.createdBy = createdBy;
        this.createdTs = createdTs;
        this.type = type;
        this.actionType = actionType;
    }

    @Override
    public int compareTo(CommentWrapper other) {
        // Sort by date - oldest first (ascending order)
        if (this.createdTs == null && other.createdTs == null) return 0;
        if (this.createdTs == null) return 1;
        if (other.createdTs == null) return -1;
        return this.createdTs.compareTo(other.createdTs);
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getCreatedBy() {
        return createdBy;
    }

    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }

    public Date getCreatedTs() {
        return createdTs;
    }

    public void setCreatedTs(Date createdTs) {
        this.createdTs = createdTs;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getActionType() {
        return actionType;
    }

    public void setActionType(String actionType) {
        this.actionType = actionType;
    }
    
    public boolean isPipComment() {
        return "PIP_CLIENT".equals(type) || "PIP_CLOSING".equals(type);
    }
    
    public boolean isOrderComment() {
        return "ORDER_COMMENT".equals(type);
    }
    
    public boolean isClientMessage() {
        return "PIP_CLIENT".equals(type);
    }
    
    public boolean isClosingComment() {
        return "PIP_CLOSING".equals(type);
    }
}