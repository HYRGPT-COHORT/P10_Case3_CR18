package com.deloitte.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;

@Controller
@RequestMapping("/flight")
public class FlightController {

	@Autowired
	private FlightService flightService;

	@GetMapping("/add")
	public String showAddFlightForm(Model model) {

		model.addAttribute("flight", new Flight());
		return "flight/addFlight";
	}

	@PostMapping("/save")
	public String saveFlight(@ModelAttribute Flight flight) {

		flightService.addFlight(flight);
		return "redirect:/flight/all";
	}

	@GetMapping("/all")
	public String getAllFlights(Model model) {

		List<Flight> flights = flightService.getAllFlights();
		model.addAttribute("flights", flights);

		return "flight/viewFlight";
	}

	@GetMapping("/edit/id/{id}")
	public String editFlight(@PathVariable long id, Model model) {

		Flight flight = flightService.getFlightByFlightId(id);
		model.addAttribute("flight", flight);

		return "flight/editFlight";
	}

	@GetMapping("/edit/number/{flightNumber}")
	public String getFlightByFlightNumber(@PathVariable String flightNumber, Model model) {
		Flight flight = flightService.getFlightByFlightNumber(flightNumber);
		model.addAttribute("flight", flight);

		return "flight/editFlight";
	}

	@PostMapping("/update")
	public String updateFlight(@ModelAttribute Flight flight) {

		flightService.updateFlight(flight);
		return "redirect:/flight/all";
	}

	@GetMapping("/delete/{id}")
	public String deleteFlight(@PathVariable long id) {

		flightService.deleteFlight(id);
		return "redirect:/flight/all";
	}
}
