package com.deloitte.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.FlightDao;
import com.deloitte.model.Flight;

@Service
public class FlightServiceImpl implements FlightService {
	
	@Autowired
    private FlightDao flightDao;

    @Override
    public void addFlight(Flight flight) {
        flightDao.addFlight(flight);
    }

    @Override
    public List<Flight> getAllFlights() {
        return flightDao.getAllFlights();
    }

    @Override
    public Flight getFlightByFlightId(long id) {
        return flightDao.getFlightByFlightId(id);
    }
    
    @Override
    public Flight getFlightByFlightNumber(String flightName) {
        return flightDao.getFlightByFlightNumber(flightName);
    }

    @Override
    public void updateFlight(Flight flight) {
        flightDao.updateFlight(flight);
    }

    @Override
    public void deleteFlight(long id) {
        flightDao.deleteFlight(id);
    }

	@Override
	public List<Flight> serchFlights(String source, String destination) {
		List<Flight> flights = flightDao.serchFlights(source, destination);
		return flights;
	}

	@Override
	public void reduceSeats(long flightId, int seats) {
		flightDao.reduceSeats(flightId, seats);
	}
	

}
