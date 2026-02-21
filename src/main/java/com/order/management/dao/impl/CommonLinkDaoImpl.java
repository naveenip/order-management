package com.order.management.dao.impl;

import com.order.management.dao.CommonLinkDao;
import com.order.management.entity.CommonLink;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public class CommonLinkDaoImpl implements CommonLinkDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void save(CommonLink commonLink) {
        Session session = sessionFactory.getCurrentSession();
        session.save(commonLink);
    }

    @Override
    public void update(CommonLink commonLink) {
        Session session = sessionFactory.getCurrentSession();
        session.update(commonLink);
    }

    @Override
    public void delete(CommonLink commonLink) {
        Session session = sessionFactory.getCurrentSession();
        session.delete(commonLink);
    }

    @Override
    public Optional<CommonLink> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        CommonLink commonLink = session.get(CommonLink.class, id);
        return Optional.ofNullable(commonLink);
    }

    @Override
    public List<CommonLink> findAllActive() {
        Session session = sessionFactory.getCurrentSession();
        Query<CommonLink> query = session.createQuery(
            "FROM CommonLink WHERE active = true ORDER BY displayOrder ASC", 
            CommonLink.class);
        return query.list();
    }

    @Override
    public Integer getMaxDisplayOrder() {
        Session session = sessionFactory.getCurrentSession();
        Query<Integer> query = session.createQuery(
            "SELECT COALESCE(MAX(displayOrder), 0) FROM CommonLink WHERE active = true", 
            Integer.class);
        return query.uniqueResult();
    }

    @Override
    public void updateDisplayOrder(Long id, Integer displayOrder) {
        Session session = sessionFactory.getCurrentSession();
        Query query = session.createQuery(
            "UPDATE CommonLink SET displayOrder = :displayOrder WHERE id = :id");
        query.setParameter("displayOrder", displayOrder);
        query.setParameter("id", id);
        query.executeUpdate();
    }
}