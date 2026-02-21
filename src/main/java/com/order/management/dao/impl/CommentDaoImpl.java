package com.order.management.dao.impl;

import com.order.management.dao.CommentDao;
import com.order.management.entity.Comment;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class CommentDaoImpl implements CommentDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(Comment comment) {
        Session session = sessionFactory.getCurrentSession();
        session.save(comment);
    }

    @Override
    public void update(Comment comment) {
        Session session = sessionFactory.getCurrentSession();
        session.update(comment);
    }

    @Override
    public void delete(Comment comment) {
        Session session = sessionFactory.getCurrentSession();
        session.delete(comment);
    }

    @Override
    public Optional<Comment> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        Comment comment = session.get(Comment.class, id);
        return Optional.ofNullable(comment);
    }

    @Override
    public List<Comment> findAll() {
        Session session = sessionFactory.getCurrentSession();
        Query<Comment> query = session.createQuery(
            "FROM Comment WHERE active = true ORDER BY createdDate DESC", Comment.class);
        return query.list();
    }

    @Override
    public List<Comment> findByCategory(String category) {
        Session session = sessionFactory.getCurrentSession();
        Query<Comment> query = session.createQuery(
            "FROM Comment WHERE category = :category ORDER BY createdDate DESC", Comment.class);
        query.setParameter("category", category);
        return query.list();
    }

    @Override
    public List<Comment> findActiveByCategory(String category) {
        Session session = sessionFactory.getCurrentSession();
        Query<Comment> query = session.createQuery(
            "FROM Comment WHERE category = :category AND active = true ORDER BY createdDate DESC", 
            Comment.class);
        query.setParameter("category", category);
        return query.list();
    }

    @Override
    public List<Comment> searchComments(String keyword) {
        Session session = sessionFactory.getCurrentSession();
        Query<Comment> query = session.createQuery(
            "FROM Comment WHERE active = true AND " +
            "(LOWER(title) LIKE :keyword OR LOWER(content) LIKE :keyword) " +
            "ORDER BY createdDate DESC", Comment.class);
        query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
        return query.list();
    }
}