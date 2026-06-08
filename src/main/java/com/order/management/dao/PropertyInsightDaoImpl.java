package com.order.management.dao;

import com.order.management.dao.PropertyInsightDao;
import com.order.management.entity.PropertyInsight;
import org.hibernate.Query;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class PropertyInsightDaoImpl implements PropertyInsightDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(PropertyInsight propertyInsight) {
        Session session = sessionFactory.getCurrentSession();
        session.save(propertyInsight);
    }

    @Override
    public void update(PropertyInsight propertyInsight) {
        Session session = sessionFactory.getCurrentSession();
        session.update(propertyInsight);
    }

    @Override
    public void delete(Long id) {
        Session session = sessionFactory.getCurrentSession();
        PropertyInsight propertyInsight = session.get(PropertyInsight.class, id);
        if (propertyInsight != null) {
            session.delete(propertyInsight);
        }
    }

    @Override
    public Optional<PropertyInsight> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        PropertyInsight propertyInsight = session.get(PropertyInsight.class, id);
        return Optional.ofNullable(propertyInsight);
    }

    @Override
    public List<PropertyInsight> findAll() {
        Session session = sessionFactory.getCurrentSession();
        Query<PropertyInsight> query = session.createQuery(
            "FROM PropertyInsight ORDER BY createdTs DESC", 
            PropertyInsight.class);
        return query.list();
    }

    @Override
    public List<PropertyInsight> findByFirstName(String firstName) {
        Session session = sessionFactory.getCurrentSession();
        Query<PropertyInsight> query = session.createQuery(
            "FROM PropertyInsight WHERE firstName LIKE :firstName ORDER BY createdTs DESC", 
            PropertyInsight.class);
        query.setParameter("firstName", "%" + firstName + "%");
        return query.list();
    }

    @Override
    public List<PropertyInsight> findByLastName(String lastName) {
        Session session = sessionFactory.getCurrentSession();
        Query<PropertyInsight> query = session.createQuery(
            "FROM PropertyInsight WHERE lastName LIKE :lastName ORDER BY createdTs DESC", 
            PropertyInsight.class);
        query.setParameter("lastName", "%" + lastName + "%");
        return query.list();
    }

    @Override
    public List<PropertyInsight> findByVerified(Boolean isVerified) {
        Session session = sessionFactory.getCurrentSession();
        Query<PropertyInsight> query = session.createQuery(
            "FROM PropertyInsight WHERE isVerified = :isVerified ORDER BY createdTs DESC", 
            PropertyInsight.class);
        query.setParameter("isVerified", isVerified);
        return query.list();
    }

    @Override
    public List<PropertyInsight> search(String searchTerm) {
        Session session = sessionFactory.getCurrentSession();
        Query<PropertyInsight> query = session.createQuery(
            "FROM PropertyInsight WHERE firstName LIKE :searchTerm " +
            "OR lastName LIKE :searchTerm " +
            "OR comments LIKE :searchTerm " +
            "ORDER BY createdTs DESC", 
            PropertyInsight.class);
        query.setParameter("searchTerm", "%" + searchTerm + "%");
        return query.list();
    }
}