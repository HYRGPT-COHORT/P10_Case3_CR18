package com.deloitte.dto;

import javax.validation.constraints.Email;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

/*
 * public class LoginDto {
 * 
 * private String email; private String password; public String getEmail() {
 * return email; } public void setEmail(String email) { this.email = email; }
 * public String getPassword() { return password; } public void
 * setPassword(String password) { this.password = password; }
 * 
 * 
 * }
 */

// After adding the Validation


public class LoginDto {

	@NotBlank(message = "Email is required")
	@Email(message = "Invalid email format")
	private String email;

	@NotBlank(message = "Password is required")
	@Size(min = 4, max = 50, message = "Password must be 4-50 characters")
	private String password;

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}
}
