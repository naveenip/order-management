package com.order.management;
import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.env.Environment;
import org.springframework.security.config.annotation.authentication.builders.AuthenticationManagerBuilder;
import org.springframework.security.config.annotation.authentication.configurers.userdetails.DaoAuthenticationConfigurer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityConfigurerAdapter;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.transaction.annotation.EnableTransactionManagement;

import com.order.management.config.AppContext;
import com.order.management.service.CustomUserDetailsService;



@Configuration
@EnableWebSecurity
@ComponentScan(basePackages = "com.order.management") 
@EnableTransactionManagement(proxyTargetClass = true) 
public class AppSecurityConfig extends WebSecurityConfigurerAdapter {
	
	private static final Logger logger = Logger.getLogger(AppContext.class);

	@Autowired
	Environment env;
	
	@Autowired
	UserDetailsService customUserDtlsService;
	
    @Override
    protected void configure(AuthenticationManagerBuilder auth) throws Exception {
        auth.userDetailsService(customUserDtlsService)
        	 .passwordEncoder(passwordEncoder());
    	
//    	UserBuilder userBuilder = null;
//    	String profile = System.getProperty("spring.profiles.active", "dev");
//    	logger.info("Activated profile in security config:: "+ profile);
//    	if("dev".equalsIgnoreCase(profile)) {
//    		userBuilder = User.withDefaultPasswordEncoder();
//        	auth.inMemoryAuthentication()
//        				.withUser(userBuilder.username("naveen")
//        									 .password("naveen#2025")
//        									 .roles("ADMIN", "MANAGER", "USER"))
//    			    	.withUser(userBuilder.username("naveen1")
//    						                 .password("naveen1#2025")
//    						                 .roles("USER"));
//    	} else {
//    		userBuilder = User.withDefaultPasswordEncoder();
//        	auth.inMemoryAuthentication()
//        				.withUser(userBuilder.username("Malatesh.G")
//        									 .password("Malateshg#2025")
//        									 .roles("ADMIN", "MANAGER", "USER"))
//    			    	.withUser(userBuilder.username("Yashwant.B")
//    						                 .password("Yashwant#2025")
//    						                 .roles("MANAGER","USER"))
//    			        .withUser(userBuilder.username("TestUser1")
//    						                 .password("TestUser1#2025")
//    						                 .roles("USER"))
//    			    	.withUser(userBuilder.username("TestUser2")
//    						                 .password("TestUser2#2025")
//    						                 .roles("USER"));
//    	}
    }

//	@Override
//	protected void configure(HttpSecurity http) throws Exception {
//        http
//                .authorizeRequests(requests -> requests
//                        .antMatchers("/admin/**").hasRole("ADMIN")  
//                        .antMatchers("/**").hasRole("USER")  
//                        .antMatchers("/public/**").permitAll()      // Publicly accessible URLs
//                        .anyRequest().authenticated())
//                .formLogin(login -> login
//                        .loginPage("/login")   // Custom login page
//                        .defaultSuccessUrl("/orders/dashboard", true)
//                        .permitAll())
//                .logout(logout -> logout
//                        .logoutUrl("/logout")
//                        .logoutSuccessUrl("/login?logout")
//                        .invalidateHttpSession(true)  
//                        .deleteCookies("JSESSIONID") 
//                        .permitAll())
//                .sessionManagement(session -> session
//                		.invalidSessionUrl("/order-management/login"))
//                .exceptionHandling(handling -> handling
//                        .accessDeniedPage("/error"));
//	}
    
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
                .defaultSuccessUrl("/orders/dashboard", true)
                .permitAll())
            .logout(logout -> logout
                .logoutUrl("/logout")
                .logoutSuccessUrl("/login?logout")
                .invalidateHttpSession(true)
                .deleteCookies("JSESSIONID")
                .permitAll())
            .sessionManagement(session -> session
                .invalidSessionUrl("/order-management/login"))
            .exceptionHandling( ex -> ex
                .accessDeniedPage("/error")); 
    }
    

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
    
//    @Bean
//    public UserDetailsService customUserDetailsService() {
//        return new CustomUserDetailsService();
//    }
}
