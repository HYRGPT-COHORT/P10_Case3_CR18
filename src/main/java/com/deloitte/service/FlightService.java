package com.deloitte.service;

import java.util.List;

import com.deloitte.model.Flight;

public interface FlightService {
	
	void addFlight(Flight flight);
	
	List<Flight> getAllFlights();
	
	Flight getFlightByFlightId(long id);
	
	Flight getFlightByFlightNumber(String flightNumber);
	
	void updateFlight(Flight flight);
	
	void deleteFlight(long id);
	
	List<Flight> serchFlights(String source,String destination);
	
	void reduceSeats(long flightId,int seats);
}
