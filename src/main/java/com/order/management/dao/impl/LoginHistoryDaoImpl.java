package com.order.management.dao.impl;

import com.order.management.dao.LoginHistoryDao;
import com.order.management.entity.LoginHistory;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public class LoginHistoryDaoImpl implements LoginHistoryDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(LoginHistory loginHistory) {
        Session session = sessionFactory.getCurrentSession();
        session.save(loginHistory);
    }

    @Override
    public void update(LoginHistory loginHistory) {
        Session session = sessionFactory.getCurrentSession();
        session.update(loginHistory);
    }

    @Override
    public Optional<LoginHistory> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        LoginHistory loginHistory = session.get(LoginHistory.class, id);
        return Optional.ofNullable(loginHistory);
    }

    @Override
    public Optional<LoginHistory> findBySessionId(String sessionId) {
        Session session = sessionFactory.getCurrentSession();
        Query<LoginHistory> query = session.createQuery(
            "FROM LoginHistory WHERE sessionId = :sessionId AND status = 'ACTIVE'", 
            LoginHistory.class);
        query.setParameter("sessionId", sessionId);
        return query.uniqueResultOptional();
    }

    @Override
    public List<LoginHistory> findAll(int page, int size) {
        Session session = sessionFactory.getCurrentSession();
        Query<LoginHistory> query = session.createQuery(
            "FROM LoginHistory ORDER BY loginTime DESC", LoginHistory.class);
        query.setFirstResult(page * size);
        query.setMaxResults(size);
        return query.list();
    }

    @Override
    public List<LoginHistory> findByUsername(String username, int page, int size) {
        Session session = sessionFactory.getCurrentSession();
        Query<LoginHistory> query = session.createQuery(
            "FROM LoginHistory WHERE username = :username ORDER BY loginTime DESC", 
            LoginHistory.class);
        query.setParameter("username", username);
        query.setFirstResult(page * size);
        query.setMaxResults(size);
        return query.list();
    }

    @Override
    public List<LoginHistory> findByDateRange(LocalDateTime startDate, LocalDateTime endDate, 
                                              int page, int size) {
        Session session = sessionFactory.getCurrentSession();
        Query<LoginHistory> query = session.createQuery(
            "FROM LoginHistory WHERE loginTime BETWEEN :startDate AND :endDate " +
            "ORDER BY loginTime DESC", LoginHistory.class);
        query.setParameter("startDate", startDate);
        query.setParameter("endDate", endDate);
        query.setFirstResult(page * size);
        query.setMaxResults(size);
        return query.list();
    }

    @Override
    public List<LoginHistory> findRecentLogins(int days) {
        Session session = sessionFactory.getCurrentSession();
        LocalDateTime cutoffDate = LocalDateTime.now().minusDays(days);
        Query<LoginHistory> query = session.createQuery(
            "FROM LoginHistory WHERE loginTime >= :cutoffDate ORDER BY loginTime DESC", 
            LoginHistory.class);
        query.setParameter("cutoffDate", cutoffDate);
        return query.list();
    }

    @Override
    public long countAll() {
        Session session = sessionFactory.getCurrentSession();
        Query<Long> query = session.createQuery("SELECT COUNT(l) FROM LoginHistory l", Long.class);
        return query.uniqueResult();
    }

    @Override
    public long countByUsername(String username) {
        Session session = sessionFactory.getCurrentSession();
        Query<Long> query = session.createQuery(
            "SELECT COUNT(l) FROM LoginHistory l WHERE l.username = :username", Long.class);
        query.setParameter("username", username);
        return query.uniqueResult();
    }

    @Override
    public long countByDateRange(LocalDateTime startDate, LocalDateTime endDate) {
        Session session = sessionFactory.getCurrentSession();
        Query<Long> query = session.createQuery(
            "SELECT COUNT(l) FROM LoginHistory l WHERE l.loginTime BETWEEN :startDate AND :endDate", 
            Long.class);
        query.setParameter("startDate", startDate);
        query.setParameter("endDate", endDate);
        return query.uniqueResult();
    }

    @Override
    public List<LoginHistory> findActiveSessionsByUsername(String username) {
        Session session = sessionFactory.getCurrentSession();
        Query<LoginHistory> query = session.createQuery(
            "FROM LoginHistory WHERE username = :username AND status = 'ACTIVE' " +
            "ORDER BY loginTime DESC", LoginHistory.class);
        query.setParameter("username", username);
        return query.list();
    }
    
    @Override
    public List<LoginHistory> findByStatus(String status) {
        Session session = sessionFactory.getCurrentSession();
        Query<LoginHistory> query = session.createQuery(
            "FROM LoginHistory WHERE status = :status", LoginHistory.class);
        query.setParameter("status", status);
        return query.list();
    }
}