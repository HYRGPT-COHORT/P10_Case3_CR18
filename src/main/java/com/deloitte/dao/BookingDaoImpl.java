package com.deloitte.dao;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;

@Repository
public class BookingDaoImpl implements BookingDao {

	@Autowired
	JdbcTemplate jdbcTemplate;

	
	@Override
	public Long saveBookingAndReturnId(Booking booking) {
		String sql = "INSERT INTO booking (booking_date, journey_date, seats, status, flight_id, user_id) VALUES (?, ?, ?, ?, ?, ?)";
		
//		retrieve the auto-generated primary key
		
        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setDate(1, new java.sql.Date(booking.getBookingDate().getTime()));
            ps.setDate(2, new java.sql.Date(booking.getJourneyDate().getTime()));
            ps.setInt(3, booking.getSeats());
            ps.setString(4, booking.getStatus());
            ps.setLong(5, booking.getFlightId());
            ps.setLong(6, booking.getUserId());
            return ps;
        }, keyHolder);

        return keyHolder.getKey().longValue();
	}

	@Override
	public void savePassenger(Passenger passenger) {
		String sql = "insert into ticket (passenger_name, gender, age, journey_date,seat_no,status, booking_id) VALUES (?, ?, ?, ?,?,?,?)";

        jdbcTemplate.update(sql,
                passenger.getName(),
                passenger.getGender(),
                passenger.getAge(),
                passenger.getJourneyDate(),
                passenger.getSeatNo(),
                passenger.getStatus(),
                passenger.getBookingId());

	}

	@Override
	public List<Booking> findBookingsByUser(Long userId) {
		String sql = "SELECT * FROM booking WHERE user_id=?";

        return jdbcTemplate.query(sql,
                new BeanPropertyRowMapper<>(Booking.class),
                userId);
	}

	@Override
	public void cancelBooking(Long bookingId) {
		String sql = "UPDATE booking SET status='CANCELLED' WHERE booking_id=?";

        jdbcTemplate.update(sql, bookingId);

	}

	@Override
	public void updateBookingStatus(Long bookingId, String status) {
		
		String sql = "UPDATE booking SET status=? WHERE booking_id=?";
		
	    jdbcTemplate.update(sql, status, bookingId);
		
	}

}
