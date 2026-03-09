package com.deloitte.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.UserDao;
import com.deloitte.model.User;

@Service
public class UserServiceImpl implements UserService {

	@Autowired
	UserDao userDao;

	@Override
	public int userSignUpService(User user) {
		return userDao.createUser(user);
	}

	@Override
	public User userLoginService(String email, String password) {

		return userDao.loginUser(email, password);

	}

}
