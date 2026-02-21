package com.order.management.dao.impl;

import com.order.management.dao.StateDao;
import com.order.management.entity.State;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class StateDaoImpl implements StateDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Optional<State> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        State state = session.get(State.class, id);
        return Optional.ofNullable(state);
    }

    @Override
    public Optional<State> findByCode(String code) {
        Session session = sessionFactory.getCurrentSession();
        Query<State> query = session.createQuery(
            "FROM State WHERE code = :code", State.class);
        query.setParameter("code", code);
        return query.uniqueResultOptional();
    }

    @Override
    public List<State> findAll() {
        Session session = sessionFactory.getCurrentSession();
        Query<State> query = session.createQuery(
            "FROM State ORDER BY name ASC", State.class);
        return query.list();
    }

    @Override
    public void save(State state) {
        Session session = sessionFactory.getCurrentSession();
        session.saveOrUpdate(state);
    }
}