package com.order.management.dao.impl;

import com.order.management.dao.CountyDao;
import com.order.management.entity.County;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class CountyDaoImpl implements CountyDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Optional<County> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        County county = session.get(County.class, id);
        return Optional.ofNullable(county);
    }

    @Override
    public List<County> findByStateId(Long stateId) {
        Session session = sessionFactory.getCurrentSession();
        Query<County> query = session.createQuery(
            "FROM County WHERE state.id = :stateId ORDER BY name ASC", County.class);
        query.setParameter("stateId", stateId);
        return query.list();
    }

    @Override
    public List<County> findAll() {
        Session session = sessionFactory.getCurrentSession();
        Query<County> query = session.createQuery(
            "FROM County ORDER BY name ASC", County.class);
        return query.list();
    }

    @Override
    public void save(County county) {
        Session session = sessionFactory.getCurrentSession();
        session.saveOrUpdate(county);
    }
}