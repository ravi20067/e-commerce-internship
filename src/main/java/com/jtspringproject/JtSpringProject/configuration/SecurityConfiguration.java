package com.jtspringproject.JtSpringProject.configuration;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.web.SecurityFilterChain;

import com.jtspringproject.JtSpringProject.models.User;
import com.jtspringproject.JtSpringProject.services.userService;

@Configuration
public class SecurityConfiguration {


	userService UserService;

	public SecurityConfiguration(userService UserService) {
		this.UserService = UserService;
	}

	@Configuration
	@Order(1)
	public static class AdminConfigurationAdapter {

		@Bean
		SecurityFilterChain adminFilterChain(HttpSecurity http) throws Exception {

			http
					.antMatcher("/admin/**")

					.authorizeRequests()
					.antMatchers(
							"/admin/login",
							"/admin/loginvalidate")
					.permitAll()
					.antMatchers("/admin/**").hasRole("ADMIN")
					.and()

					.formLogin()
					.loginPage("/admin/login")
					.loginProcessingUrl("/admin/loginvalidate")
					.successHandler((request, response, authentication) -> {
						response.sendRedirect("/admin/");
					})
					.failureHandler((request, response, exception) -> {
						response.sendRedirect("/admin/login?error=true");
					})
					.and()

					.logout()
					.logoutUrl("/admin/logout")
					.logoutSuccessUrl("/admin/login")
					.deleteCookies("JSESSIONID")
					.and()

					.exceptionHandling()
					.accessDeniedPage("/403")
					.and()

					.csrf()
					.disable();

			return http.build();
		}
	}

	@Configuration
	@Order(2)
	public static class UserConfigurationAdapter {

		@Bean
		SecurityFilterChain userFilterChain(HttpSecurity http) throws Exception {

			http
					.authorizeRequests()
					.antMatchers(
							"/login",
							"/register",
							"/newuserregister",
							"/test",
							"/test2",
							"/css/**",
							"/js/**",
							"/images/**")
					.permitAll()

					.antMatchers("/**").hasRole("USER")
					.and()

					.formLogin()
					.loginPage("/login")
					.loginProcessingUrl("/userloginvalidate")
					.successHandler((request, response, authentication) -> {
						response.sendRedirect("/");
					})
					.failureHandler((request, response, exception) -> {
						response.sendRedirect("/login?error=true");
					})
					.and()

					.logout()
					.logoutUrl("/logout")
					.logoutSuccessUrl("/login")
					.deleteCookies("JSESSIONID")
					.and()

					.exceptionHandling()
					.accessDeniedPage("/403")
					.and()

					.csrf()
					.disable();

			return http.build();
		}
	}

	@Bean
	UserDetailsService userDetailsService() {

		return username -> {

			User user = UserService.getUserByUsername(username);

			if (user == null) {
				throw new UsernameNotFoundException(
						"User with username " + username + " not found.");
			}

			String role;

			if ("ROLE_ADMIN".equals(user.getRole())) {
				role = "ADMIN";
			} else {
				role = "USER";
			}

			return org.springframework.security.core.userdetails.User
					.withUsername(user.getUsername())
					.password(user.getPassword())
					.roles(role)
					.build();
		};
	}
}
