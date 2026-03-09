package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.dto.LoginDto;
import com.deloitte.exception.EmailAlreadyExistsException;
import com.deloitte.model.User;
import com.deloitte.service.UserService;

@Controller
@RequestMapping("/user")
public class UserController {

	@Autowired
	UserService userService;

	@GetMapping("/signUp")
	public String signupPageHandler(Model model) {
		model.addAttribute("user", new User());
		return "user/signUp";
	}

	@PostMapping(path = "/signUp")
	public String signupHandler(@Valid @ModelAttribute("user") User user, BindingResult result, Model model) {
		if (result.hasErrors()) {
			return "user/signUp";
		}
		int rec = userService.userSignUpService(user);
		String msg = "";
		if (rec == -1)
			throw new EmailAlreadyExistsException("Email Already Exists....");
		else if (rec == 1)
			msg = "SignUp Done !";
		else
			msg = "SignUp failed. Please Try again...";

		model.addAttribute("SignUpMsg", msg);

		return "user/signUp";
	}

	@GetMapping("/login")
	public String loginPageHandler(Model model) {
		model.addAttribute("loginDto", new LoginDto());
		return "user/login";
	}

	/*
	 * @PostMapping("/login") public String loginHandler(@RequestParam String email,
	 * 
	 * @RequestParam String password, Model model, HttpSession session) {
	 * 
	 * User user = userService.userLoginService(email, password);
	 * 
	 * if (user == null) { model.addAttribute("LoginMsg", "Login Failed ...");
	 * return "user/login"; }
	 * 
	 * session.setAttribute("loggedInUser", user);
	 * 
	 * String redirectUrl = (String) session.getAttribute("redirectAfterLogin"); if
	 * (redirectUrl != null) { session.removeAttribute("redirectAfterLogin");
	 * 
	 * if (!redirectUrl.startsWith("/")) { redirectUrl = "/" + redirectUrl; } return
	 * "redirect:" + redirectUrl; }
	 * 
	 * if ("ADMIN".equalsIgnoreCase(user.getRole())) return "admin/dashBoard";
	 * return "user/dashBoard"; }
	 */

	// after adding Validation

	@PostMapping("/login")
	public String loginHandler(@Valid @ModelAttribute("loginDto") LoginDto loginDto, BindingResult result, Model model,
			HttpSession session) {
		if (result.hasErrors()) {
			return "user/login";
		}

		User user = userService.userLoginService(loginDto.getEmail(), loginDto.getPassword());
		if (user == null) {
			result.reject("login.invalid", "Invalid email or password");
			return "user/login";
		}

		session.setAttribute("loggedInUser", user);

		String redirectUrl = (String) session.getAttribute("redirectAfterLogin");
		if (redirectUrl != null) {
			session.removeAttribute("redirectAfterLogin");
			if (!redirectUrl.startsWith("/"))
				redirectUrl = "/" + redirectUrl;
			return "redirect:" + redirectUrl;
		}

		if ("ADMIN".equalsIgnoreCase(user.getRole()))
			return "admin/dashBoard";
		return "user/dashBoard";
	}

	@GetMapping("/dashBoard")
	public String dashboard() {
		return "user/dashBoard";
	}

	@GetMapping("/logout")
	public String logOutHandler(HttpSession session) {
		session.invalidate();
		return "redirect:login";
	}

}
