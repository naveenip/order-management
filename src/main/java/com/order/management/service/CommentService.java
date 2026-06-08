package com.order.management.service;

import com.order.management.dto.CommentDto;
import com.order.management.entity.Comment;
import java.util.List;
import java.util.Map;

public interface CommentService {
    void createComment(CommentDto commentDto, String username);
    void updateComment(CommentDto commentDto, String username);
    void deleteComment(Long id);
    Comment getCommentById(Long id);
    List<Comment> getAllComments();
    List<Comment> getCommentsByCategory(String category);
    List<Comment> searchComments(String keyword);
    List<String> getAllCategories();
    Map<String, List<Comment>> getCommentsGroupedByCategory();
}