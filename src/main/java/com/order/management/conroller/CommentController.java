package com.order.management.conroller;

import com.order.management.dto.CommentDto;
import com.order.management.entity.Comment;
import com.order.management.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;
import java.util.List;

@Controller
@RequestMapping("/comments")
public class CommentController {

    @Autowired
    private CommentService commentService;

    // Main page - List all comments
    @GetMapping
    public String listComments(
            @RequestParam(value = "category", required = false) String category,
            @RequestParam(value = "search", required = false) String search,
            Model model) {
        
        List<Comment> comments;
        
        if (search != null && !search.trim().isEmpty()) {
            comments = commentService.searchComments(search);
        } else if (category != null && !category.trim().isEmpty()) {
            comments = commentService.getCommentsByCategory(category);
        } else {
            comments = commentService.getAllComments();
        }
        
        model.addAttribute("comments", comments);
        model.addAttribute("categories", commentService.getAllCategories());
        model.addAttribute("selectedCategory", category);
        model.addAttribute("searchKeyword", search);
        model.addAttribute("commentDto", new CommentDto());
        
        return "comments";
    }

    // Save (Create or Update)
    @PostMapping("/save")
    public String saveComment(@ModelAttribute CommentDto commentDto,
                             Principal principal,
                             RedirectAttributes redirectAttributes) {
        try {
            String username = principal.getName();
            
            if (commentDto.getId() != null && commentDto.getId() > 0) {
                // Update
                commentService.updateComment(commentDto, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Comment updated successfully!");
            } else {
                // Create
                commentService.createComment(commentDto, username);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Comment created successfully!");
            }
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/comments";
    }

    // Delete
    @PostMapping("/delete")
    public String deleteComment(@ModelAttribute CommentDto commentDto,
                               RedirectAttributes redirectAttributes) {
        try {
            commentService.deleteComment(commentDto.getId());
            redirectAttributes.addFlashAttribute("successMessage", 
                "Comment deleted successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/comments";
    }
}