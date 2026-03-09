package com.deloitte.service;

import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.BookingDao;
import com.deloitte.dao.TicketDao;
import com.deloitte.exception.NoSeatsAvailableException;
import com.deloitte.model.Booking;
import com.deloitte.model.Flight;
import com.deloitte.model.Passenger;
import com.deloitte.model.Ticket;

@Service
public class BookingServiceImpl implements BookingService {

	@Autowired
	BookingDao bookingDao;
	
	@Autowired
	FlightService flightService;
	
	@Autowired
	TicketDao ticketDao;

	@Override
	public Long confirmBooking(Long flightId, Long userId, LocalDate journeyDate, List<Passenger> passengers) {
		
        Booking booking = new Booking();
        booking.setFlightId(flightId);
        booking.setUserId(userId);
        booking.setJourneyDate(java.sql.Date.valueOf(journeyDate));
        booking.setBookingDate(new java.util.Date());
        booking.setSeats(passengers.size());
        booking.setStatus("CONFIRMED");

        Long bookingId = bookingDao.saveBookingAndReturnId(booking);


        for (Passenger p : passengers) {
            p.setBookingId(bookingId);
            p.setJourneyDate(Date.valueOf(journeyDate));
            p.setStatus("BOOKED");
            bookingDao.savePassenger(p);
        }
        
        Flight flight = flightService.getFlightByFlightId(flightId);
        
        if(flight.getCapacity() < passengers.size())
        {
//        	throw new RuntimeException("No seats Available");
        	
        	throw new NoSeatsAvailableException("No Seats Available for this Flights...");
        }
        
        flightService.reduceSeats(flightId, passengers.size());
        
        return bookingId;
	}

	@Override
	public List<Booking> getBookingsByUserId(Long userId) {
		
		return bookingDao.findBookingsByUser(userId);
	}

	@Override
	public void cancelBooking(Long bookingId) {
		
		bookingDao.cancelBooking(bookingId);

	}

	@Override
	public List<Ticket> getTicketsForBooking(Long bookingId, Long userId) {
		
		return ticketDao.findTicketsByBookingAndUser(bookingId, userId);
	}

	@Override
	public void cancelOnePassenger(Long pnrNo, Long bookingId, Long userId) {
		
		ticketDao.cancelOneTicketForUser(pnrNo, userId);

        int active = ticketDao.countActiveTickets(bookingId);
        if (active == 0) bookingDao.updateBookingStatus(bookingId, "CANCELLED");
        else bookingDao.updateBookingStatus(bookingId, "PARTIALLY_CANCELLED");
		
	}

	@Override
	public void cancelBooking(Long bookingId, Long userId) {
		
		ticketDao.cancelAllTicketsForBookingAndUser(bookingId, userId);
        bookingDao.updateBookingStatus(bookingId, "CANCELLED");
		
	}

}
