package com.deloitte.dao;

import java.util.List;

import com.deloitte.model.Flight;

public interface FlightDao 
{
	List<Flight> serchFlights(String source,String destination);

	void addFlight(Flight flight);

	List<Flight> getAllFlights();

	Flight getFlightByFlightId(long id);
	
	Flight getFlightByFlightNumber(String flightNumber);

	void updateFlight(Flight flight);

	void deleteFlight(long id);
	
	void reduceSeats(Long flightId,int seats);
	
}
