package com.deloitte.dto;

import java.util.ArrayList;
import java.util.List;

public class TicketForm {
	private List<PassengerRow> passengers = new ArrayList<>();

	public TicketForm() {
	}

	public TicketForm(int seats) {
		for (int i = 0; i < seats; i++)
			passengers.add(new PassengerRow());
	}

	public List<PassengerRow> getPassengers() {
		return passengers;
	}

	public void setPassengers(List<PassengerRow> passengers) {
		this.passengers = passengers;
	}
}
