package com.order.management.config;

import java.util.Properties;

import javax.sql.DataSource;

import org.apache.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.PropertySource;
import org.springframework.core.env.Environment;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.springframework.orm.hibernate5.HibernateTransactionManager;
import org.springframework.orm.hibernate5.LocalSessionFactoryBean;
import org.springframework.transaction.annotation.EnableTransactionManagement;

@Configuration
@PropertySource({"classpath:database-${spring.profiles.active:default}.properties", "classpath:application-${spring.profiles.active:default}.properties"})
@EnableTransactionManagement
public class AppContext {

	private static final Logger logger = Logger.getLogger(AppContext.class);
	
    @Autowired
    private Environment environment;
    
//    @Bean
//    public static PropertySourcesPlaceholderConfigurer propertyConfig(ConfigurableEnvironment env) throws IOException {
//    	PropertySourcesPlaceholderConfigurer configurer = new PropertySourcesPlaceholderConfigurer();
//
//    	String profile = System.getProperty("spring.profiles.active", "dev");
//    	logger.info("Active profile:: "+ profile);
//    	String[] propertyFiles = { "database-" + profile + ".properties",
//    			"application-" + profile + ".properties"
//    	};
//    	Resource[] resources = new Resource[propertyFiles.length];
//
//    	for (int i = 0; i < propertyFiles.length; i++) {
//    		logger.info("Loaded resources:: "+ propertyFiles[i]);
//    		resources[i] = new ClassPathResource(propertyFiles[i]);
//    	}
//    	configurer.setLocations(resources);
//
//    	return configurer;
//    }

    @Bean
    public LocalSessionFactoryBean sessionFactory() {
        LocalSessionFactoryBean sessionFactory = new LocalSessionFactoryBean();
        sessionFactory.setDataSource(dataSource());
        sessionFactory.setPackagesToScan(new String[] {
            "com.order.management.entity"
        });
        sessionFactory.setHibernateProperties(hibernateProperties());
        return sessionFactory;
    }

    @Bean
    public DataSource dataSource() {
    	String profile = System.getProperty("spring.profiles.active", "dev");
    	logger.info("Active profile:: "+ profile);
    	
        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName(environment.getRequiredProperty("jdbc.driverClassName"));
        dataSource.setUrl(environment.getRequiredProperty("jdbc.url"));
        dataSource.setUsername(environment.getRequiredProperty("jdbc.username"));
        dataSource.setPassword(environment.getRequiredProperty("jdbc.password"));
        return dataSource;
    }

    private Properties hibernateProperties() {
        Properties properties = new Properties();
        properties.put("hibernate.dialect", environment.getRequiredProperty("hibernate.dialect"));
        properties.put("hibernate.show_sql", environment.getRequiredProperty("hibernate.show_sql"));
        properties.put("hibernate.format_sql", environment.getRequiredProperty("hibernate.format_sql"));
        properties.put("hibernate.hbm2ddl.auto", environment.getRequiredProperty("hibernate.hbm2ddl.auto"));
        return properties;
    }

    @Bean
    public HibernateTransactionManager getTransactionManager() {
        HibernateTransactionManager transactionManager = new HibernateTransactionManager();
        transactionManager.setSessionFactory(sessionFactory().getObject());
        return transactionManager;
    }
}