package com.order.management.service.impl;

import com.order.management.dao.CommentDao;
import com.order.management.dto.CommentDto;
import com.order.management.entity.Comment;
import com.order.management.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class CommentServiceImpl implements CommentService {

    @Autowired
    private CommentDao commentDao;

    @Override
    @Transactional
    public void createComment(CommentDto commentDto, String username) {
        Comment comment = new Comment();
        comment.setCategory(commentDto.getCategory());
//        comment.setTitle(commentDto.getTitle());
        comment.setContent(commentDto.getContent());
        comment.setCreatedBy(username);
        comment.setCreatedDate(LocalDateTime.now());
        comment.setActive(true);
        
        commentDao.save(comment);
    }

    @Override
    @Transactional
    public void updateComment(CommentDto commentDto, String username) {
        Comment comment = commentDao.findById(commentDto.getId())
            .orElseThrow(() -> new RuntimeException("Comment not found"));
        
        comment.setContent(commentDto.getContent());
        comment.setCategory(commentDto.getCategory());
        comment.setModifiedBy(username);
        comment.setModifiedDate(LocalDateTime.now());
        
        commentDao.update(comment);
    }

    @Override
    @Transactional
    public void deleteComment(Long id) {
        Comment comment = commentDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Comment not found"));
        
        // Soft delete
        comment.setActive(false);
        commentDao.update(comment);
        
        // Or hard delete
        // commentDao.delete(comment);
    }

    @Override
    @Transactional(readOnly = true)
    public Comment getCommentById(Long id) {
        return commentDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Comment not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<Comment> getAllComments() {
        return commentDao.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public List<Comment> getCommentsByCategory(String category) {
        return commentDao.findActiveByCategory(category);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Comment> searchComments(String keyword) {
        return commentDao.searchComments(keyword);
    }

    @Override
    public List<String> getAllCategories() {
        return Arrays.asList(
            "TAXES",
            "SEARCH",
            "JUDGMENT_LIEN",
            "ABSTRACT",
            "CRS_ADDITIONAL",
            "PI_CJ_SC",
            "GENERAL"
        );
    }
    
    @Override
    @Transactional(readOnly = true)
    public Map<String, List<Comment>> getCommentsGroupedByCategory() {
        List<Comment> allComments = commentDao.findAll();
        
        // Group comments by category
        Map<String, List<Comment>> groupedComments = allComments.stream()
            .collect(Collectors.groupingBy(Comment::getCategory));
        
        // Ensure all categories exist in the map (even if empty)
        List<String> categories = getAllCategories();
        
        for (String category : categories) {
            groupedComments.putIfAbsent(category, new ArrayList<>());
        }
        
        return groupedComments;
    }
}