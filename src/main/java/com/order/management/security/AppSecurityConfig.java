package com.order.management.security;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.env.Environment;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.session.HttpSessionEventPublisher;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;
import org.springframework.transaction.annotation.EnableTransactionManagement;



@Configuration
@EnableWebSecurity
@EnableScheduling
@ComponentScan(basePackages = "com.order.management") 
@EnableTransactionManagement(proxyTargetClass = true) 
public class AppSecurityConfig extends WebSecurityConfigurerAdapter {
	

	@Autowired
	Environment env;
	
	@Autowired
	UserDetailsService customUserDtlsService;
	
 	@Autowired
    private CustomAuthSuccessHandler authSuccessHandler;

    @Autowired
    private CustomAuthFailureHandler authFailureHandler;

    @Autowired
    private CustomLogoutHandler logoutHandler;
    
    @Autowired
    private CustomLogoutSuccessHandler logoutSuccessHandler;
	
    @Override
    protected void configure(AuthenticationManagerBuilder auth) throws Exception {
        auth.userDetailsService(customUserDtlsService)
        	 .passwordEncoder(passwordEncoder());
    }
    
    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http
            .authorizeRequests(requests -> requests
                .antMatchers("/public/**").permitAll()
                .antMatchers("/admin/**").hasRole("ADMIN")
                .antMatchers("/manager/**").hasRole("MANAGER")
                .antMatchers("/super/**").hasRole("SUPER_ADMIN")
                .anyRequest().authenticated())
            .formLogin(login -> login
        		.loginPage("/login")
        	    .successHandler(authSuccessHandler)
        	    .failureHandler(authFailureHandler)
        	    .permitAll())
//            .logout(logout -> logout
//                .logoutUrl("/logout")
////                .logoutSuccessUrl("/login?logout")
//                .logoutSuccessHandler(logoutSuccessHandler)
//                .invalidateHttpSession(true)
//                .deleteCookies("JSESSIONID")
//                .permitAll())
//            .sessionManagement(session -> session
//                .invalidSessionUrl("/order-management/login"))
//            .exceptionHandling( ex -> ex
//                .accessDeniedPage("/error")); 
            .logout(logout -> logout
                    .logoutUrl("/logout")
                    .logoutRequestMatcher(new AntPathRequestMatcher("/logout")) // Accepts GET and POST
                    .addLogoutHandler(logoutHandler)
                    .logoutSuccessHandler(logoutSuccessHandler)
                    .invalidateHttpSession(true)
                    .deleteCookies("JSESSIONID")
                    .clearAuthentication(true)
                    .permitAll())
                .sessionManagement(session -> session
                    .invalidSessionUrl("/login")
                    .maximumSessions(1)
                    .expiredUrl("/login?expired"))
                .exceptionHandling(ex -> ex
                    .accessDeniedPage("/error"));
    }
    

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
    
    @Bean
    public HttpSessionEventPublisher httpSessionEventPublisher() {
        return new HttpSessionEventPublisher();
    }
    
    /**
     * Session timeout listener - sets timeout to 30 minutes
     */
    @Bean
    public HttpSessionListener httpSessionListener() {
        return new HttpSessionListener() {
            @Override
            public void sessionCreated(HttpSessionEvent se) {
                // Set session timeout to 30 minutes (1800 seconds)
                se.getSession().setMaxInactiveInterval(30 * 60);
                System.out.println("Session created with 30 minute timeout: " + se.getSession().getId());
            }

            @Override
            public void sessionDestroyed(HttpSessionEvent se) {
                System.out.println("Session destroyed: " + se.getSession().getId());
            }
        };
    }
    
}
