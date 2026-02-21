package com.order.management.dao.impl;

import com.order.management.dao.StateCountyCEDao;
import com.order.management.entity.StateCountyCE;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class StateCountyCEDaoImpl implements StateCountyCEDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(StateCountyCE ce) {
        Session session = sessionFactory.getCurrentSession();
        session.save(ce);
    }

    @Override
    public void update(StateCountyCE ce) {
        Session session = sessionFactory.getCurrentSession();
        session.update(ce);
    }

    @Override
    public void delete(StateCountyCE ce) {
        Session session = sessionFactory.getCurrentSession();
        session.delete(ce);
    }

    @Override
    public Optional<StateCountyCE> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        StateCountyCE ce = session.get(StateCountyCE.class, id);
        return Optional.ofNullable(ce);
    }

    @Override
    public List<StateCountyCE> findByStateAndCounty(Long stateId, Long countyId) {
        Session session = sessionFactory.getCurrentSession();
        Query<StateCountyCE> query = session.createQuery(
            "FROM StateCountyCE WHERE state.id = :stateId AND county.id = :countyId " +
            "AND active = true ORDER BY ceName ASC", 
            StateCountyCE.class);
        query.setParameter("stateId", stateId);
        query.setParameter("countyId", countyId);
        return query.list();
    }
}