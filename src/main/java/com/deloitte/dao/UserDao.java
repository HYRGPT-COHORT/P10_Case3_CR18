package com.deloitte.dao;

import com.deloitte.model.User;

public interface UserDao {

	int createUser(User user);

	User loginUser(String email, String password);
}
