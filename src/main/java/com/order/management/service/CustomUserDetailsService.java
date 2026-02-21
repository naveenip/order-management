package com.order.management.service;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import javax.transaction.Transactional;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Primary;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.order.management.dao.UserDao;
import com.order.management.entity.User;

@Transactional
@Service
@Primary
public class CustomUserDetailsService implements UserDetailsService {
	
	private Logger logger = Logger.getLogger(CustomUserDetailsService.class);

	@Autowired
	private UserDao userDao;
	
	@Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
		logger.info("Attempting to load user: " + username);
	    
		User user = userDao.findByUsername(username)
						   .orElseThrow(() -> new RuntimeException("User not found"));
	    if (user == null) {
	        logger.error("User not found: " + username);
	        throw new UsernameNotFoundException("User not found: " + username);
	    }
	    logger.info("User found: " + user.getUsername() + ", Roles: " + user.getRoles());
	    
	    List<GrantedAuthority> authorities = user.getRoles().stream()
                .map(role -> new SimpleGrantedAuthority("ROLE_" + role.getRoleName()))
                .collect(Collectors.toList());
	    
	    return new org.springframework.security.core.userdetails.User(
                user.getUsername(),
                user.getPassword(),
                authorities
        );
    }
}
