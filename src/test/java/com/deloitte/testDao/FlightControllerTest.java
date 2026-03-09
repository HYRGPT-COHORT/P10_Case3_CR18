
package com.deloitte.testDao;

import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

import javax.sql.DataSource;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.support.AbstractApplicationContext;
import org.springframework.jdbc.datasource.DriverManagerDataSource;

import com.deloitte.config.AppConfig;
import com.deloitte.dao.FlightDao;
import com.deloitte.model.Flight;

 
    
class FlightDaoTest {
	

    static ApplicationContext context;
    static FlightDao flightDao;

    @BeforeAll
    static void setUp() {
        context = new AnnotationConfigApplicationContext(AppConfig.class);
        flightDao = context.getBean(FlightDao.class);
    }

    @Test
    void testGetAllFlights() {
        List<Flight> flights = flightDao.getAllFlights();
        assertNotNull(flights);
        assertTrue(flights.size() > 1);
    }

    @Test
    void testSerchFlights() {
      
        List<Flight> flights = flightDao.serchFlights("Bangalore", "Delhi");
        assertNotNull(flights);
        assertTrue(flights.size() > 0);
    }

    @AfterAll
    static void setDown() {
        ((AbstractApplicationContext) context).close();
    }
}
