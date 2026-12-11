package com.jtspringproject.JtSpringProject;

import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.orm.jpa.HibernateJpaAutoConfiguration;
import org.springframework.context.annotation.Bean;

import com.jtspringproject.JtSpringProject.models.User;
import com.jtspringproject.JtSpringProject.services.userService;

@SpringBootApplication(exclude = HibernateJpaAutoConfiguration.class)
public class JtSpringProjectApplication {

	public static void main(String[] args) {
		SpringApplication.run(JtSpringProjectApplication.class, args);
	}

	@Bean
	CommandLineRunner seedDefaultUsers(userService userService) {
		return args -> {
			ensureSeedUser(userService, "admin", "admin@shopsphere.com", "ROLE_ADMIN", "123 Admin HQ");
			ensureSeedUser(userService, "lisa", "lisa@gmail.com", "ROLE_NORMAL", "765 5th Avenue");
		};
	}

	private void ensureSeedUser(userService userService, String username, String email, String role, String address) {
		User existing = userService.getUserByUsername(username);
		if (existing == null) {
			User user = new User();
			user.setUsername(username);
			user.setPassword("123456");
			user.setEmail(email);
			user.setRole(role);
			user.setAddress(address);
			userService.addUser(user);
		} else if (existing.getPassword() == null || !existing.getPassword().startsWith("$2")) {
			userService.updateUserProfile(existing.getId(), existing.getUsername(), existing.getEmail(), "123456", existing.getAddress());
		}
	}
}
