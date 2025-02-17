package com.order.management.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.order.management.entity.User;

@Repository
public class UserDaoImpl implements UserDAO {
	
	@Autowired
	SessionFactory sessionFactory;

	@Override
	public User getUser(String username) {
		Session currentSession = sessionFactory.getCurrentSession();

		User user = currentSession.createQuery("FROM User WHERE username = :username", User.class)
                .setParameter("username", username)
                .uniqueResult();

		return user;
	}
	

}
