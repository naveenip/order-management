package com.order.management.dao.impl;

import com.order.management.dao.StateCountyDisclaimerDao;
import com.order.management.entity.StateCountyDisclaimer;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class StateCountyDisclaimerDaoImpl implements StateCountyDisclaimerDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(StateCountyDisclaimer disclaimer) {
        Session session = sessionFactory.getCurrentSession();
        session.save(disclaimer);
    }

    @Override
    public void update(StateCountyDisclaimer disclaimer) {
        Session session = sessionFactory.getCurrentSession();
        session.update(disclaimer);
    }

    @Override
    public void delete(StateCountyDisclaimer disclaimer) {
        Session session = sessionFactory.getCurrentSession();
        session.delete(disclaimer);
    }

    @Override
    public Optional<StateCountyDisclaimer> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        StateCountyDisclaimer disclaimer = session.get(StateCountyDisclaimer.class, id);
        return Optional.ofNullable(disclaimer);
    }

    @Override
    public List<StateCountyDisclaimer> findByStateAndCounty(Long stateId, Long countyId) {
        Session session = sessionFactory.getCurrentSession();
        Query<StateCountyDisclaimer> query = session.createQuery(
            "FROM StateCountyDisclaimer WHERE state.id = :stateId AND county.id = :countyId " +
            "AND active = true ORDER BY disclaimerType ASC", 
            StateCountyDisclaimer.class);
        query.setParameter("stateId", stateId);
        query.setParameter("countyId", countyId);
        return query.list();
    }

    @Override
    public Optional<StateCountyDisclaimer> findByStateCountyAndType(Long stateId, Long countyId, String type) {
        Session session = sessionFactory.getCurrentSession();
        Query<StateCountyDisclaimer> query = session.createQuery(
            "FROM StateCountyDisclaimer WHERE state.id = :stateId AND county.id = :countyId " +
            "AND disclaimerType = :type AND active = true", 
            StateCountyDisclaimer.class);
        query.setParameter("stateId", stateId);
        query.setParameter("countyId", countyId);
        query.setParameter("type", type);
        return query.uniqueResultOptional();
    }
}