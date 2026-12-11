package com.jtspringproject.JtSpringProject.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import com.jtspringproject.JtSpringProject.dao.userDao;
import com.jtspringproject.JtSpringProject.models.User;

@Service
public class userService {

	private PasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

	@Autowired
	private userDao userDao;

	public List<User> getUsers() {
		return this.userDao.getAllUser();
	}

	public User addUser(User user) {
		user.setPassword(passwordEncoder.encode(user.getPassword()));
		try {
			return this.userDao.saveUser(user);
		} catch (DataIntegrityViolationException e) {
			// handle unique constraint violation, e.g., by throwing a custom exception
			throw new RuntimeException("Add user error");
		}
	}

	public User checkLogin(String username, String password) {
		return this.userDao.getUser(username, password);
	}

	public boolean checkUserExists(String username) {
		return this.userDao.userExists(username);
	}

	public User getUserByUsername(String username) {
		return userDao.getUserByUsername(username);
	}

	public User getUserById(int id) {
		return userDao.getUserById(id);
	}

	public User updateUserProfile(int id, String username, String email, String rawPassword, String address) {
		User existing = userDao.getUserById(id);
		if (existing == null) {
			return null;
		}
		existing.setUsername(username);
		existing.setEmail(email);
		existing.setAddress(address);
		if (rawPassword != null && !rawPassword.trim().isEmpty()) {
			existing.setPassword(passwordEncoder.encode(rawPassword));
		}
		return userDao.updateUser(existing);
	}
}
