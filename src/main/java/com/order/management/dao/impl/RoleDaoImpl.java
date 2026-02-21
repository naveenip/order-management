package com.order.management.dao.impl;

import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.order.management.dao.RoleDao;
import com.order.management.entity.Role;

@Repository
public class RoleDaoImpl implements RoleDao {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Optional<Role> findById(Long id) {
        Session session = sessionFactory.getCurrentSession();
        Role role = session.get(Role.class, id);
        return Optional.ofNullable(role);
    }

    @Override
    public List<Role> findAll() {
        Session session = sessionFactory.getCurrentSession();
        Query<Role> query = session.createQuery("FROM Role", Role.class);
        return query.list();
    }

    @Override
    public Set<Role> findByIds(Set<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            return new HashSet<>();
        }
        Session session = sessionFactory.getCurrentSession();
        Query<Role> query = session.createQuery(
            "FROM Role WHERE id IN :ids", Role.class);
        query.setParameterList("ids", ids);
        return new HashSet<>(query.list());
    }

    @Override
    public List<Role> getAllRoles() {
        return sessionFactory.getCurrentSession()
                .createQuery("from Role", Role.class)
                .getResultList();
    }
}
