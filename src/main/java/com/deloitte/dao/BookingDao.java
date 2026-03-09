package com.deloitte.dao;

import java.util.List;


import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;


public interface BookingDao {
	

    Long saveBookingAndReturnId(Booking booking);

    void savePassenger(Passenger passenger);

    List<Booking> findBookingsByUser(Long userId);

    void cancelBooking(Long bookingId);
    
    void updateBookingStatus(Long bookingId, String status);
}
