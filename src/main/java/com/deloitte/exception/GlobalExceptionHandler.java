package com.deloitte.exception;

import javax.servlet.http.HttpServletRequest;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class GlobalExceptionHandler {

	@ExceptionHandler(NoSeatsAvailableException.class)
	public String handleNoSeats(NoSeatsAvailableException ex, Model model, HttpServletRequest request) {
		model.addAttribute("errorTitle", "Booking failed");
		model.addAttribute("errorMessage", ex.getMessage());
		model.addAttribute("path", request.getRequestURI());
		return "error/error";
	}
	
//	Handle all the Exception
	
//	@ExceptionHandler(Exception.class)
//	public String handleAny(Exception ex, Model model, HttpServletRequest request) {
//		model.addAttribute("errorTitle", "Something went wrong");
//		model.addAttribute("errorMessage", "Please try again later."); 
//		model.addAttribute("details", ex.getMessage());
//		model.addAttribute("path", request.getRequestURI());
//		return "error/error";
//	}

}
