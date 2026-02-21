package com.order.management.dao.impl;

import com.order.management.dao.StateCountyRequirementDao;
import com.order.management.entity.StateCountyRequirement;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class StateCountyRequirementDaoImpl implements StateCountyRequirementDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(StateCountyRequirement requirement) {
        Session session = sessionFactory.getCurrentSession();
        session.save(requirement);
    }

    @Override
    public void update(StateCountyRequirement requirement) {
        Session session = sessionFactory.getCurrentSession();
        session.update(requirement);
    }

    @Override
    public void delete(StateCountyRequirement requirement) {
        Session session = sessionFactory.getCurrentSession();
        session.delete(requirement);
    }

    @Override
    public Optional<StateCountyRequirement> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        StateCountyRequirement requirement = session.get(StateCountyRequirement.class, id);
        return Optional.ofNullable(requirement);
    }

    @Override
    public List<StateCountyRequirement> findByStateAndCounty(Long stateId, Long countyId) {
        Session session = sessionFactory.getCurrentSession();
        Query<StateCountyRequirement> query = session.createQuery(
            "FROM StateCountyRequirement WHERE state.id = :stateId AND county.id = :countyId " +
            "AND active = true ORDER BY requirementType ASC", 
            StateCountyRequirement.class);
        query.setParameter("stateId", stateId);
        query.setParameter("countyId", countyId);
        return query.list();
    }

    @Override
    public Optional<StateCountyRequirement> findByStateCountyAndType(Long stateId, Long countyId, String type) {
        Session session = sessionFactory.getCurrentSession();
        Query<StateCountyRequirement> query = session.createQuery(
            "FROM StateCountyRequirement WHERE state.id = :stateId AND county.id = :countyId " +
            "AND requirementType = :type AND active = true", 
            StateCountyRequirement.class);
        query.setParameter("stateId", stateId);
        query.setParameter("countyId", countyId);
        query.setParameter("type", type);
        return query.uniqueResultOptional();
    }
}