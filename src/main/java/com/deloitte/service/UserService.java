package com.deloitte.service;

import com.deloitte.model.User;

public interface UserService {

	int userSignUpService(User user);

	User userLoginService(String email, String password);
}
