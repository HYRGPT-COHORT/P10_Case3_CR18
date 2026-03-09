package com.deloitte.service;

import java.time.LocalDate;
import java.util.List;

import com.deloitte.dao.BookingDao;
import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;
import com.deloitte.model.Ticket;


public interface BookingService {
	

    // Confirm booking with passenger details
    Long confirmBooking(Long flightId,
                        Long userId,
                        LocalDate journeyDate,
                        List<Passenger> passengers);

    // Get all bookings for a specific user
    List<Booking> getBookingsByUserId(Long userId);

    // Cancel a booking
    void cancelBooking(Long bookingId);
    
    //getting ticket
    List<Ticket> getTicketsForBooking(Long bookingId, Long userId);
    
    //canceling ticket for One Passenger
    void cancelOnePassenger(Long pnrNo, Long bookingId, Long userId);
    
    //canceling ticket
    void cancelBooking(Long bookingId, Long userId);
	
}

