package com.deloitte.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.model.User;

@Repository
public class UserDaoImpl implements UserDao {

	@Autowired
	JdbcTemplate jdbcTemplate;

	@Override
	public int createUser(User user) {
		String sql = "Insert into user (email,password) values (?,?)";
		return jdbcTemplate.update(sql, user.getEmail(), user.getPassword());
	}

	@Override
	public User loginUser(String email, String password) {
		String sql = "select * from user where email=? and password=?";
		return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(User.class), email, password);
	}

}
