package com.deloitte.config;

import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

public class WebAppInitilizer extends AbstractAnnotationConfigDispatcherServletInitializer

/*
 * By extending that Spring class, you don’t have to manually:
 * 
 * create a DispatcherServlet map it to create the Spring container
 * (ApplicationContext)
 */

{

	@Override
	protected Class<?>[] getRootConfigClasses() {
		

//		getRootConfigClasses() → optional “root” config (you returned null)

//		(optionally) creates a Root application context if getRootConfigClasses() is non-null 
//		(yours is null, so you only have the servlet context)

		return null;
	}

	@Override
	protected Class<?>[] getServletConfigClasses() {
		

//		getServletConfigClasses() → which config class to load (AppConfig)

//		creates the Servlet application context using getServletConfigClasses()

		return new Class<?>[] { AppConfig.class };
	}

	@Override
	protected String[] getServletMappings() {
		

//		getServletMappings() → which URLs go to DispatcherServlet ("/") what if ("/servlet") will work?

//		registers a DispatcherServlet with mapping from getServletMappings() → "/"

		return new String[] { "/" }; // / is the url pattern to hit the DispatcherServlet
	}

}
