package com.order.management.conroller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.order.management.dto.UserDto;
import com.order.management.entity.User;
import com.order.management.service.UserService;

@Controller
@RequestMapping("/admin")
public class UserController {

    @Autowired
    private UserService userService;

    //Show registration page
    @GetMapping("/registerUser")
    public String showRegister(Model model) {
        model.addAttribute("userDto", new UserDto());
        model.addAttribute("roles", userService.getAllRoles());
        return "userRegistration";
    }

    @PostMapping("/saveUser")
    public String registerUser(@ModelAttribute("userDto") UserDto userDto,
                              RedirectAttributes redirectAttributes) {
        try {
            userService.registerUser(userDto);
            redirectAttributes.addFlashAttribute("successMessage", "User registered successfully!");
            return "redirect:/admin/users"; // Redirect to users list page
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/admin/registerUser";
        }
    }
    
    @GetMapping("/users")
    public String listUsers(@RequestParam(value = "search", required = false) String search,
                           @RequestParam(value = "roleFilter", required = false) Long roleFilter,
                           @RequestParam(value = "statusFilter", required = false) String statusFilter,
                           Model model) {
        
        List<User> users;
        
        if (search != null && !search.trim().isEmpty()) {
            users = userService.searchUsers(search);
        } else if (roleFilter != null) {
            users = userService.getUsersByRole(roleFilter);
        } else if (statusFilter != null) {
            boolean enabled = "active".equalsIgnoreCase(statusFilter);
            users = userService.getUsersByStatus(enabled);
        } else {
            users = userService.getAllUsers();
        }
        
        model.addAttribute("users", users);
        model.addAttribute("roles", userService.getAllRoles());
        model.addAttribute("search", search);
        model.addAttribute("roleFilter", roleFilter);
        model.addAttribute("statusFilter", statusFilter);
        
        return "usersList";
    }
    
    // Show Edit Form
    @GetMapping("/users/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model, 
                              RedirectAttributes redirectAttributes) {
        try {
            User user = userService.getUserById(id);
            UserDto userDto = userService.convertToDto(user);
            
            model.addAttribute("userDto", userDto);
            model.addAttribute("roles", userService.getAllRoles());
            model.addAttribute("editMode", true);
            
            return "userUpdate";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/admin/users";
        }
    }
    

    // Update User
    @PostMapping("/users/update/{id}")
    public String updateUser(@PathVariable Long id,
                            @ModelAttribute("userDto") UserDto userDto,
                            RedirectAttributes redirectAttributes) {
        try {
            userDto.setId(id);
            userService.updateUser(userDto);
            redirectAttributes.addFlashAttribute("successMessage", 
                "User updated successfully!");
            return "redirect:/admin/users";
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/admin/users/edit/" + id;
        }
    }

    // Toggle User Status
    @PostMapping("/users/toggle-status/{id}")
    public String toggleUserStatus(@PathVariable Long id, 
                                   RedirectAttributes redirectAttributes) {
        try {
            userService.toggleUserStatus(id);
            redirectAttributes.addFlashAttribute("successMessage", 
                "User status updated successfully!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/admin/users";
    }

    // Delete User
    @PostMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable Long id, 
                            RedirectAttributes redirectAttributes) {
        try {
            userService.deleteUser(id);
            redirectAttributes.addFlashAttribute("successMessage", 
                "User deleted successfully!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/admin/users";
    }
}
