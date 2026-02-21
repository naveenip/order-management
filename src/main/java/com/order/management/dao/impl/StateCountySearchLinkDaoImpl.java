package com.order.management.dao.impl;

import com.order.management.dao.StateCountySearchLinkDao;
import com.order.management.entity.StateCountySearchLink;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class StateCountySearchLinkDaoImpl implements StateCountySearchLinkDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(StateCountySearchLink link) {
        Session session = sessionFactory.getCurrentSession();
        session.save(link);
    }

    @Override
    public void update(StateCountySearchLink link) {
        Session session = sessionFactory.getCurrentSession();
        session.update(link);
    }

    @Override
    public void delete(StateCountySearchLink link) {
        Session session = sessionFactory.getCurrentSession();
        session.delete(link);
    }

    @Override
    public Optional<StateCountySearchLink> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        StateCountySearchLink link = session.get(StateCountySearchLink.class, id);
        return Optional.ofNullable(link);
    }

    @Override
    public List<StateCountySearchLink> findByStateAndCounty(Long stateId, Long countyId) {
        Session session = sessionFactory.getCurrentSession();
        Query<StateCountySearchLink> query = session.createQuery(
            "FROM StateCountySearchLink WHERE state.id = :stateId AND county.id = :countyId " +
            "AND active = true ORDER BY displayOrder ASC", 
            StateCountySearchLink.class);
        query.setParameter("stateId", stateId);
        query.setParameter("countyId", countyId);
        return query.list();
    }

    @Override
    public Integer getMaxDisplayOrder(Long stateId, Long countyId) {
        Session session = sessionFactory.getCurrentSession();
        Query<Integer> query = session.createQuery(
            "SELECT COALESCE(MAX(displayOrder), 0) FROM StateCountySearchLink " +
            "WHERE state.id = :stateId AND county.id = :countyId AND active = true", 
            Integer.class);
        query.setParameter("stateId", stateId);
        query.setParameter("countyId", countyId);
        return query.uniqueResult();
    }

    @Override
    public void updateDisplayOrder(Long id, Integer displayOrder) {
        Session session = sessionFactory.getCurrentSession();
        Query query = session.createQuery(
            "UPDATE StateCountySearchLink SET displayOrder = :displayOrder WHERE id = :id");
        query.setParameter("displayOrder", displayOrder);
        query.setParameter("id", id);
        query.executeUpdate();
    }
}