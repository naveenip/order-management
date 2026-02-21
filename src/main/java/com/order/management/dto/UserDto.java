package com.order.management.dto;

import java.util.Set;

public class UserDto {
	private Long id;
	private String username;
    private String password;
    private String email;
    private boolean enabled;
    private Set<Long> roleIds;
    
    public UserDto() {
        this.enabled = true; // Default to enabled
    }
    
	public Long getId() {
		return id;
	}
	public String getUsername() {
		return username;
	}
	public String getPassword() {
		return password;
	}
	public String getEmail() {
		return email;
	}
	public boolean isEnabled() {
		return enabled;
	}
	public Set<Long> getRoleIds() {
		return roleIds;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public void setEnabled(boolean enabled) {
		this.enabled = enabled;
	}
	public void setRoleIds(Set<Long> roleIds) {
		this.roleIds = roleIds;
	}
    
	
    
}
