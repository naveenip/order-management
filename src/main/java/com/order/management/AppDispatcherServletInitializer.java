package com.order.management;

import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

import com.order.management.config.AppContext;
import com.order.management.config.WebMvcConfig;
import com.order.management.security.AppSecurityConfig;


public class AppDispatcherServletInitializer extends AbstractAnnotationConfigDispatcherServletInitializer {

	@Override
    protected Class < ? > [] getRootConfigClasses() {
		return new Class[] { AppSecurityConfig.class , AppContext.class };
    }

	@Override
    protected Class < ? > [] getServletConfigClasses() {
        return new Class[] { WebMvcConfig.class };
    }

	@Override
	protected String[] getServletMappings() {
		return new String[] { "/" };
	}

	//Register DelegatingFilterProxy for Spring Security
//	@Override
//	protected Filter[] getServletFilters() {
//		 return new Filter[] { new DelegatingFilterProxy("springSecurityFilterChain") };
//	}
	
	
	
}