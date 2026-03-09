package com.deloitte.dao;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.model.Flight;

@Repository
public class FlightDaoImpl implements FlightDao {

	private static final Logger logger = LoggerFactory.getLogger(FlightDaoImpl.class);
	
	
	@Autowired
	JdbcTemplate jdbcTemplate;

	@Override
	public List<Flight> serchFlights(String source, String destination) {
		
		logger.info("Entering serchFlights(source={}, destination={})", source, destination);
		
		String sql = "select * from flight where source=? and destination=?";

		/*
		 * jdbcTemplate.query() --> generally used for SELECT statements.... & returns
		 * List of data jdbcTemplate.update() --> generally used for return list of data
		 * INSERT,UPDATE,DELETE statements.... & returns number no.of rows affected
		 */
		List<Flight> flights = jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(Flight.class),
                source, destination
        );
		
		logger.info("serchFlights returned {} flights", (flights == null ? 0 : flights.size()));
        logger.debug("serchFlights flights={}", flights);
		/*
		 * return jdbcTemplate.query ( sql, // new Object[] {source,destination}, new
		 * BeanPropertyRowMapper<>(Flight.class), // Java & feature Diamond Operator ...
		 * source,destination // treated as varargs --> Variable Argument );
		 */
		/*
		 * new Object[] {source,destination} -- > Pass the Value to ? in sql & old way 
		   new BeanPropertyRowMapper<>(Flight.class) --> BeanPropertyRowMapper -> create flight obj -> match column by setter
		   -> Set values -> add rowObject to List -> return List<Flight>
		*/
        return flights;
	}

	@Override
	public void addFlight(Flight flight) {
		
		String sql = "insert into flight (flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat) values (?,?,?,?,?,?,?)";

        jdbcTemplate.update(
                sql,
                flight.getFlightNumber(),
                flight.getSource(),
                flight.getDestination(),
                flight.getDepartureTime(),
                flight.getArrivalTime(),
                flight.getCapacity(),
                flight.getPricePerSeat()
        );
		
	}

	@Override
	public List<Flight> getAllFlights() {
		String sql = "select * from flight";

        return jdbcTemplate.query
        (
                sql,
                new BeanPropertyRowMapper<>(Flight.class)
        );
	}

	@Override
	public Flight getFlightByFlightId(long id) {
		String sql = "select * from flight where flight_id=?";

        return jdbcTemplate.queryForObject
        (
                sql,
                new BeanPropertyRowMapper<>(Flight.class),
                id
        );
	}
	
	@Override
	public Flight getFlightByFlightNumber(String flightNumber) {
		String sql = "select * from flight where flight_number=?";

        return jdbcTemplate.queryForObject
        (
                sql,
                new BeanPropertyRowMapper<>(Flight.class),
                flightNumber
        );
	}

	@Override
	public void updateFlight(Flight flight) {
		String sql = "update flight set flight_number=?, source=?, destination=?, departure_time=?, arrival_time=?, capacity=?, price_per_seat=? where flight_id=?";

        jdbcTemplate.update(
                sql,
                flight.getFlightNumber(),
                flight.getSource(),
                flight.getDestination(),
                flight.getDepartureTime(),
                flight.getArrivalTime(),
                flight.getCapacity(),
                flight.getPricePerSeat(),
                flight.getFlightId()
        );
		
	}

	@Override
	public void deleteFlight(long id) {
		String sql = "delete from flight where flight_id=?";

        jdbcTemplate.update(sql, id);
	}

	@Override
	public void reduceSeats(Long flightId, int seats) {
		
		String sql = "update flight set capacity = capacity -  ? where flight_id = ?";
		jdbcTemplate.update(sql,seats,flightId);
	}


}
