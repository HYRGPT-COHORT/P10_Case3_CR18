package com.deloitte.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.model.Ticket;

@Repository
public class TicketDaoImpl implements TicketDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public List<Ticket> findTicketsByBookingAndUser(Long bookingId, Long userId) {
		String sql = "SELECT t.pnr_no AS pnrNo, t.passenger_name AS passengerName, t.gender AS gender,t.age AS age,t.journey_date AS journeyDate,t.seat_no  AS seatNo,t.status AS status,t.booking_id AS bookingId FROM ticket t  JOIN booking b ON b.booking_id = t.booking_id WHERE t.booking_id = ? AND b.user_id = ? ORDER BY t.pnr_no ASC";
		return jdbcTemplate.query(sql, new BeanPropertyRowMapper<>(Ticket.class), bookingId, userId);
	}

	@Override
	public void cancelOneTicketForUser(Long pnrNo, Long userId) {

		String sql = "UPDATE ticket t JOIN booking b ON b.booking_id = t.booking_id SET t.status = 'CANCELLED' WHERE t.pnr_no = ? AND b.user_id = ? AND (t.status IS NULL OR t.status <> 'CANCELLED')";

		jdbcTemplate.update(sql, pnrNo, userId);
	}

	@Override
	public int countActiveTickets(Long bookingId) {
		String sql = "SELECT COUNT(*) FROM ticket WHERE booking_id = ? AND (status IS NULL OR status <> 'CANCELLED')";
		Integer n = jdbcTemplate.queryForObject(sql, Integer.class, bookingId);
		return (n == null) ? 0 : n;
	}

	@Override
	public void cancelAllTicketsForBookingAndUser(Long bookingId, Long userId) {
		String sql = "UPDATE ticket t  JOIN booking b ON b.booking_id = t.booking_id SET t.status = 'CANCELLED' WHERE t.booking_id = ? AND b.user_id = ? AND (t.status IS NULL OR t.status <> 'CANCELLED')";

		jdbcTemplate.update(sql, bookingId, userId);
	}

}
