package com.order.management.dao.impl;

import com.order.management.dao.UserDao;
import com.order.management.entity.User;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class UserDaoImpl implements UserDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(User user) {
        Session session = sessionFactory.getCurrentSession();
        session.saveOrUpdate(user);
    }

    @Override
    public void delete(User user) {
        Session session = sessionFactory.getCurrentSession();
        session.delete(user);
    }

    @Override
    public Optional<User> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        User user = session.get(User.class, id);
        return Optional.ofNullable(user);
    }

    @Override
    public Optional<User> findByUsername(String username) {
        Session session = sessionFactory.getCurrentSession();
        Query<User> query = session.createQuery(
            "FROM User WHERE username = :username", User.class);
        query.setParameter("username", username);
        return query.uniqueResultOptional();
    }

    @Override
    public Optional<User> findByEmail(String email) {
        Session session = sessionFactory.getCurrentSession();
        Query<User> query = session.createQuery(
            "FROM User WHERE email = :email", User.class);
        query.setParameter("email", email);
        return query.uniqueResultOptional();
    }

    @Override
    public List<User> findAll() {
        Session session = sessionFactory.getCurrentSession();
        Query<User> query = session.createQuery(
            "FROM User ORDER BY id DESC", User.class);
        return query.list();
    }

    @Override
    public List<User> searchUsers(String keyword) {
        Session session = sessionFactory.getCurrentSession();
        Query<User> query = session.createQuery(
            "FROM User WHERE LOWER(username) LIKE :keyword " +
            "OR LOWER(email) LIKE :keyword ORDER BY id DESC", User.class);
        query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");
        return query.list();
    }

    @Override
    public List<User> findByRole(Long roleId) {
        Session session = sessionFactory.getCurrentSession();
        Query<User> query = session.createQuery(
            "SELECT DISTINCT u FROM User u JOIN u.roles r " +
            "WHERE r.id = :roleId ORDER BY u.id DESC", User.class);
        query.setParameter("roleId", roleId);
        return query.list();
    }

    @Override
    public List<User> findByStatus(boolean enabled) {
        Session session = sessionFactory.getCurrentSession();
        Query<User> query = session.createQuery(
            "FROM User WHERE enabled = :enabled ORDER BY id DESC", User.class);
        query.setParameter("enabled", enabled);
        return query.list();
    }
}