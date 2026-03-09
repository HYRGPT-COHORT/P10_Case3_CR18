package com.deloitte.dao;

import java.util.List;

import com.deloitte.model.Ticket;

public interface TicketDao {

	List<Ticket> findTicketsByBookingAndUser(Long bookingId, Long userId);

	void cancelOneTicketForUser(Long pnrNo, Long userId);

	int countActiveTickets(Long bookingId);

	void cancelAllTicketsForBookingAndUser(Long bookingId, Long userId);
}
