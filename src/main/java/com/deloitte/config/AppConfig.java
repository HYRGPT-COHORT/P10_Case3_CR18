package com.deloitte.config;

import javax.sql.DataSource;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;
import org.springframework.web.servlet.ViewResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@Configuration
@ComponentScan(basePackages = "com.deloitte")
//@EnableWebMvc -> when i enable it my junit not working....
public class AppConfig {

	@Bean
	public ViewResolver viewResolver() // Interface
	{
		InternalResourceViewResolver resolver = new InternalResourceViewResolver(); // class which implements ViewResolver
		resolver.setPrefix("/WEB-INF/views/");
		resolver.setSuffix(".jsp");
		return resolver;
	}
	
	@Bean
    DataSource getDataSource() {
        DriverManagerDataSource ds = new DriverManagerDataSource();
        ds.setDriverClassName("com.mysql.cj.jdbc.Driver");
        ds.setUrl("jdbc:mysql://localhost:3306/flight_reservation_system");
        ds.setUsername("root");
        ds.setPassword("Newuser123");
        return ds;
    }
	
	@Bean
	DataSource dataSource()
	{
		DriverManagerDataSource dataSource = new DriverManagerDataSource();
		dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
		dataSource.setUrl("jdbc:mysql://localhost:3306/flight_reservation_system");
		dataSource.setUsername("root");
		dataSource.setPassword("Abhu@123");
		return dataSource;
	}
	@Bean
	JdbcTemplate jdbcTemplate()
	{
		return new JdbcTemplate(dataSource());
	}
}