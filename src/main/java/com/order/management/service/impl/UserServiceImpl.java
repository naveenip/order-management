package com.order.management.service.impl;

import com.order.management.dao.RoleDao;
import com.order.management.dao.UserDao;
import com.order.management.dto.UserDto;
import com.order.management.entity.Role;
import com.order.management.entity.User;
import com.order.management.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDao userDao;

    @Autowired
    private RoleDao roleDao;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    @Transactional
    public void registerUser(UserDto userDto) {
        if (isUsernameExists(userDto.getUsername())) {
            throw new RuntimeException("Username already exists");
        }
        
        if (isEmailExists(userDto.getEmail())) {
            throw new RuntimeException("Email already exists");
        }

        if (userDto.getRoleIds() == null || userDto.getRoleIds().isEmpty()) {
            throw new RuntimeException("At least one role must be selected");
        }

        User user = new User();
        user.setUsername(userDto.getUsername());
        user.setEmail(userDto.getEmail());
        user.setPassword(passwordEncoder.encode(userDto.getPassword()));
        user.setEnabled(true);

        Set<Role> roles = roleDao.findByIds(userDto.getRoleIds());
        if (roles.isEmpty()) {
            throw new RuntimeException("Selected roles not found");
        }
        
        user.setRoles(roles);
        userDao.save(user);
    }

    @Override
    @Transactional
    public void updateUser(UserDto userDto) {
        User user = userDao.findById(userDto.getId())
            .orElseThrow(() -> new RuntimeException("User not found"));

        // Check username uniqueness (excluding current user)
        userDao.findByUsername(userDto.getUsername()).ifPresent(existingUser -> {
            if (!existingUser.getId().equals(userDto.getId())) {
                throw new RuntimeException("Username already exists");
            }
        });

        // Check email uniqueness (excluding current user)
        userDao.findByEmail(userDto.getEmail()).ifPresent(existingUser -> {
            if (!existingUser.getId().equals(userDto.getId())) {
                throw new RuntimeException("Email already exists");
            }
        });

        user.setUsername(userDto.getUsername());
        user.setEmail(userDto.getEmail());
        
        // Only update password if provided
        if (userDto.getPassword() != null && !userDto.getPassword().trim().isEmpty()) {
            user.setPassword(passwordEncoder.encode(userDto.getPassword()));
        }

        if (userDto.getRoleIds() != null && !userDto.getRoleIds().isEmpty()) {
            Set<Role> roles = roleDao.findByIds(userDto.getRoleIds());
            user.setRoles(roles);
        }

        userDao.save(user);
    }

    @Override
    @Transactional
    public void deleteUser(Long id) {
        User user = userDao.findById(id)
            .orElseThrow(() -> new RuntimeException("User not found"));
        userDao.delete(user);
    }

    @Override
    @Transactional
    public void toggleUserStatus(Long id) {
        User user = userDao.findById(id)
            .orElseThrow(() -> new RuntimeException("User not found"));
        user.setEnabled(!user.isEnabled());
        userDao.save(user);
    }

    @Override
    @Transactional(readOnly = true)
    public User getUserById(Long id) {
        return userDao.findById(id)
            .orElseThrow(() -> new RuntimeException("User not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<User> getAllUsers() {
        return userDao.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public List<User> searchUsers(String keyword) {
        return userDao.searchUsers(keyword);
    }

    @Override
    @Transactional(readOnly = true)
    public List<User> getUsersByRole(Long roleId) {
        return userDao.findByRole(roleId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<User> getUsersByStatus(boolean enabled) {
        return userDao.findByStatus(enabled);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Role> getAllRoles() {
        return roleDao.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public boolean isUsernameExists(String username) {
        return userDao.findByUsername(username).isPresent();
    }

    @Override
    @Transactional(readOnly = true)
    public boolean isEmailExists(String email) {
        return userDao.findByEmail(email).isPresent();
    }

    @Override
    public UserDto convertToDto(User user) {
        UserDto dto = new UserDto();
        dto.setId(user.getId());
        dto.setUsername(user.getUsername());
        dto.setEmail(user.getEmail());
        dto.setEnabled(user.isEnabled());
        
        Set<Long> roleIds = user.getRoles().stream()
            .map(Role::getId)
            .collect(Collectors.toSet());
        dto.setRoleIds(roleIds);
        
        return dto;
    }
}