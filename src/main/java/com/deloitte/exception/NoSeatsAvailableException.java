package com.deloitte.exception;

public class NoSeatsAvailableException extends RuntimeException {

	

	public NoSeatsAvailableException(String message) {
		super(message);
	}
// throwing at booking/BookingServiceImpl/confirmBooking
}
