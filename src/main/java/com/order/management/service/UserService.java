package com.order.management.service;

import java.util.List;

import com.order.management.dto.UserDto;
import com.order.management.entity.Role;
import com.order.management.entity.User;

public interface UserService {
	
	void registerUser(UserDto userDto);
    void updateUser(UserDto userDto);
    void deleteUser(Long id);
    void toggleUserStatus(Long id);
    
    User getUserById(Long id);
    List<User> getAllUsers();
    List<User> searchUsers(String keyword);
    List<User> getUsersByRole(Long roleId);
    List<User> getUsersByStatus(boolean enabled);
    
    List<Role> getAllRoles();
    boolean isUsernameExists(String username);
    boolean isEmailExists(String email);
    
    UserDto convertToDto(User user);
}
