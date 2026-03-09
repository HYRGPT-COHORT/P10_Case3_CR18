package com.deloitte.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.dto.PassengerRow;
import com.deloitte.dto.TicketForm;
import com.deloitte.model.Flight;
import com.deloitte.model.Passenger;
import com.deloitte.model.User;
import com.deloitte.service.BookingService;
import com.deloitte.service.FlightService;

@Controller
@RequestMapping("/booking")
public class BookingController {

	@Autowired
	BookingService bookingService;

	@Autowired
	FlightService flightService;

	@GetMapping("/bookFlight/{flightId}/{date}")
	public String bookFlight(@PathVariable("flightId") Long flightId, @PathVariable("date") String date,
			HttpServletRequest request, HttpSession session, Model model) {

		LocalDate travelDate = java.time.LocalDate.parse(date);

		User loggedInUser = (User) session.getAttribute("loggedInUser");
//		System.out.println("===================================================="+loggedInUser);
		if (loggedInUser == null) {
			String returnTo = request.getRequestURI().substring(request.getContextPath().length());
			session.setAttribute("redirectAfterLogin", returnTo);
			model.addAttribute("error", "Please login");
			return "user/login";
		}
		model.addAttribute("flightId", flightId);
		model.addAttribute("travelDate", travelDate);
		return "user/booking-form";
	}

	@PostMapping("/bookFlight/{flightId}/{date}")
	public String continueBooking(@PathVariable Long flightId,
	                              @PathVariable String date,
	                              @RequestParam("seats") int seats,
	                              HttpSession session,
	                              Model model) {

	    User user = (User) session.getAttribute("loggedInUser");
	    if (user == null) return "redirect:/user/login";

	    model.addAttribute("flightId", flightId);
	    model.addAttribute("date", date);
	    model.addAttribute("journeyDate", java.time.LocalDate.parse(date));
	    model.addAttribute("seats", seats);
	    model.addAttribute("ticketForm", new TicketForm(seats));
	    return "user/passengerDetails";
	}

	@PostMapping("/confirmBooking/{flightId}/{date}")
	public String confirmBooking(@PathVariable Long flightId, @PathVariable String date,
			@RequestParam("seats") int seats, @ModelAttribute TicketForm ticketForm, HttpSession session, Model model) {

		User user = (User) session.getAttribute("loggedInUser");
		

		List<Passenger> passengers = new ArrayList<Passenger>();
		for (PassengerRow row : ticketForm.getPassengers()) {
			Passenger p = new Passenger();
			p.setName(row.getPassengerName());
			p.setGender(row.getGender());
			p.setAge(row.getAge());
			p.setSeatNo(row.getSeatNo());

			passengers.add(p);
		}

		Long bookingId = bookingService.confirmBooking(flightId, user.getUserId(), LocalDate.parse(date), passengers);

		model.addAttribute("bookingId", bookingId);
		model.addAttribute("seats", seats);
		model.addAttribute("message", "Booking successful!");

		return "user/confirmBooking";
	}

	@GetMapping("/searchFlights")
	public String searchFlights(@RequestParam String source, @RequestParam String destination,
			@RequestParam("date") String date, Model model) {
		List<Flight> flights = flightService.serchFlights(source, destination);
		model.addAttribute("flights", flights);
		model.addAttribute("date", date);
		model.addAttribute("source", source);
		model.addAttribute("destination", destination);
		return "flight/userFlightList";
	}

	@GetMapping("/searchFlight")
	public String searchForm() {
		return "user/userSearch";
	}

	@GetMapping("/myBooking")
	public String myBookings(HttpSession session, Model model) {

		User user = (User) session.getAttribute("loggedInUser");

		System.out.println(user);

		if (user == null)
			return "redirect:/user/login";

		model.addAttribute("bookings", bookingService.getBookingsByUserId(user.getUserId()));

		return "user/myBookings";
	}

	@GetMapping("/ticket/{bookingId}")
	public String viewTicket(@PathVariable Long bookingId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("loggedInUser");
		if (user == null)
			return "redirect:/user/login";

		model.addAttribute("tickets", bookingService.getTicketsForBooking(bookingId, user.getUserId()));
		model.addAttribute("bookingId", bookingId);
		return "user/ticket";
	}

	@PostMapping("/cancel/{bookingId}")
	public String cancelBooking(@PathVariable Long bookingId, HttpSession session) {
		User user = (User) session.getAttribute("loggedInUser");
		if (user == null)
			return "redirect:/user/login";

		bookingService.cancelBooking(bookingId, user.getUserId());
		return "redirect:/booking/myBooking";
	}

	@PostMapping("/cancelPassenger")
	public String cancelOnePassenger(@RequestParam Long pnrNo, @RequestParam Long bookingId, HttpSession session) {
		User user = (User) session.getAttribute("loggedInUser");
		if (user == null)
			return "redirect:/user/login";

		bookingService.cancelOnePassenger(pnrNo, bookingId, user.getUserId());
		return "redirect:/booking/ticket/" + bookingId;
	}

}
