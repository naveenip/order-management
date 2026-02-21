package com.order.management.dao;

import com.order.management.entity.Comment;
import java.util.List;
import java.util.Optional;

public interface CommentDao {
    void save(Comment comment);
    void update(Comment comment);
    void delete(Comment comment);
    Optional<Comment> findById(Long id);
    List<Comment> findAll();
    List<Comment> findByCategory(String category);
    List<Comment> findActiveByCategory(String category);
    List<Comment> searchComments(String keyword);
}