package com.deloitte.controller;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;

@Controller
@RequestMapping("")
public class HomeController {

	private static final Logger logger = LoggerFactory.getLogger(HomeController.class);

	@Autowired
	private FlightService flightService;

	@RequestMapping("/")
	public String indexPageHandler() {
		return "index";
	}

	@GetMapping("/search")
	public String showSearchForm() {
		return "/user/userSearch";
	}

	@RequestMapping("/searchFlights")
	public String searchFlights(@RequestParam String source, @RequestParam String destination,
			@RequestParam("date") String date, Model model) {

		List<Flight> flights = flightService.serchFlights(source, destination);
		model.addAttribute("flights", flights);
		model.addAttribute("date", date);
		model.addAttribute("source", source);
		model.addAttribute("destination", destination);
		return "flight/userFlightList";
	}
}
