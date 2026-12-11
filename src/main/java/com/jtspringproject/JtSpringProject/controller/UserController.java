package com.jtspringproject.JtSpringProject.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.jtspringproject.JtSpringProject.models.CartProduct;
import com.jtspringproject.JtSpringProject.models.Category;
import com.jtspringproject.JtSpringProject.models.Product;
import com.jtspringproject.JtSpringProject.models.User;
import com.jtspringproject.JtSpringProject.services.cartService;
import com.jtspringproject.JtSpringProject.services.categoryService;
import com.jtspringproject.JtSpringProject.services.productService;
import com.jtspringproject.JtSpringProject.services.userService;

@Controller
public class UserController {

	private final userService userService;
	private final productService productService;
	private final categoryService categoryService;
	private final cartService cartService;

	@Autowired
	public UserController(userService userService, productService productService,
						  categoryService categoryService, cartService cartService) {
		this.userService = userService;
		this.productService = productService;
		this.categoryService = categoryService;
		this.cartService = cartService;
	}

	private User getCurrentUser() {
		Authentication auth = SecurityContextHolder.getContext().getAuthentication();
		if (auth == null || !auth.isAuthenticated()) {
			return null;
		}
		return this.userService.getUserByUsername(auth.getName());
	}

	@GetMapping("/register")
	public String registerUser() {
		return "register";
	}

	@GetMapping("/login")
	public ModelAndView userlogin(@RequestParam(required = false) String error,
								  @RequestParam(required = false) String registered) {
		ModelAndView mv = new ModelAndView("userLogin");
		if ("true".equals(error)) {
			mv.addObject("msg", "Invalid username or password. Please try again.");
		}
		if ("true".equals(registered)) {
			mv.addObject("successMsg", "Account created successfully! Please sign in.");
		}
		return mv;
	}

	@GetMapping("/")
	public ModelAndView indexPage(@RequestParam(required = false) Integer categoryId,
								  @RequestParam(required = false) String search) {
		ModelAndView mView = new ModelAndView("index");
		User currentUser = getCurrentUser();
		String username = currentUser != null ? currentUser.getUsername()
				: SecurityContextHolder.getContext().getAuthentication().getName();
		mView.addObject("username", username);
		mView.addObject("cartCount", cartService.getCartItemCount(currentUser));

		List<Category> categories = this.categoryService.getCategories();
		mView.addObject("categories", categories);
		mView.addObject("selectedCategoryId", categoryId);
		mView.addObject("searchQuery", search);

		List<Product> products;
		if (search != null && !search.trim().isEmpty()) {
			products = this.productService.searchProducts(search.trim());
		} else if (categoryId != null && categoryId > 0) {
			products = this.productService.getProductsByCategory(categoryId);
		} else {
			products = this.productService.getProducts();
		}

		if (products.isEmpty()) {
			mView.addObject("msg", "No products found matching your criteria.");
		} else {
			mView.addObject("products", products);
		}
		return mView;
	}

	@GetMapping("/user/products")
	public ModelAndView getproduct(@RequestParam(required = false) Integer categoryId,
								   @RequestParam(required = false) String search) {
		ModelAndView mView = new ModelAndView("uproduct");
		User currentUser = getCurrentUser();
		mView.addObject("username", currentUser != null ? currentUser.getUsername() : "Guest");
		mView.addObject("cartCount", cartService.getCartItemCount(currentUser));
		mView.addObject("categories", this.categoryService.getCategories());
		mView.addObject("selectedCategoryId", categoryId);
		mView.addObject("searchQuery", search);

		List<Product> products;
		if (search != null && !search.trim().isEmpty()) {
			products = this.productService.searchProducts(search.trim());
		} else if (categoryId != null && categoryId > 0) {
			products = this.productService.getProductsByCategory(categoryId);
		} else {
			products = this.productService.getProducts();
		}

		if (products.isEmpty()) {
			mView.addObject("msg", "No products are available");
		} else {
			mView.addObject("products", products);
		}
		return mView;
	}

	@PostMapping("/newuserregister")
	public ModelAndView newUseRegister(@ModelAttribute User user) {
		boolean exists = this.userService.checkUserExists(user.getUsername());

		if (!exists) {
			user.setRole("ROLE_NORMAL");
			this.userService.addUser(user);
			return new ModelAndView("redirect:/login?registered=true");
		} else {
			ModelAndView mView = new ModelAndView("register");
			mView.addObject("msg", user.getUsername() + " is already taken. Please choose a different username.");
			return mView;
		}
	}

	@GetMapping("/cart")
	public ModelAndView viewCart(@RequestParam(required = false) String checkout) {
		ModelAndView mv = new ModelAndView("cartproduct");
		User currentUser = getCurrentUser();
		if (currentUser != null) {
			List<CartProduct> cartItems = cartService.getCartItems(currentUser);
			int total = 0;
			int itemCount = 0;
			for (CartProduct item : cartItems) {
				if (item.getProduct() != null) {
					total += item.getProduct().getPrice() * item.getQuantity();
					itemCount += item.getQuantity();
				}
			}
			mv.addObject("cartItems", cartItems);
			mv.addObject("cartTotal", total);
			mv.addObject("cartCount", itemCount);
			mv.addObject("username", currentUser.getUsername());
		}
		if ("success".equals(checkout)) {
			mv.addObject("checkoutSuccess", "Thank you for your order! Your items are being prepared for delivery.");
		}
		return mv;
	}

	@PostMapping("/cart/add")
	public String addToCart(@RequestParam("productId") int productId,
							@RequestParam(value = "quantity", defaultValue = "1") int quantity,
							@RequestParam(value = "redirect", defaultValue = "/") String redirect,
							RedirectAttributes redirectAttributes) {
		User currentUser = getCurrentUser();
		if (currentUser != null) {
			cartService.addToCart(currentUser, productId, quantity);
			redirectAttributes.addFlashAttribute("cartMsg", "Item added to your cart!");
		}
		return "redirect:" + redirect;
	}

	@PostMapping("/cart/update")
	public String updateCartItem(@RequestParam("cartProductId") int cartProductId,
								 @RequestParam("quantity") int quantity) {
		User currentUser = getCurrentUser();
		if (currentUser != null) {
			cartService.updateCartItemQuantity(currentUser, cartProductId, quantity);
		}
		return "redirect:/cart";
	}

	@GetMapping("/cart/delete")
	public String removeFromCart(@RequestParam("id") int cartProductId) {
		User currentUser = getCurrentUser();
		if (currentUser != null) {
			cartService.removeFromCart(currentUser, cartProductId);
		}
		return "redirect:/cart";
	}

	@PostMapping("/cart/checkout")
	public String checkoutCart() {
		User currentUser = getCurrentUser();
		if (currentUser != null && cartService.checkout(currentUser)) {
			return "redirect:/cart?checkout=success";
		}
		return "redirect:/cart";
	}

	@GetMapping("/profileDisplay")
	public String profileDisplay(Model model) {
		User user = getCurrentUser();
		if (user != null) {
			model.addAttribute("userid", user.getId());
			model.addAttribute("username", user.getUsername());
			model.addAttribute("email", user.getEmail());
			model.addAttribute("address", user.getAddress());
			model.addAttribute("cartCount", cartService.getCartItemCount(user));
		} else {
			model.addAttribute("msg", "User not found");
		}
		return "updateProfile";
	}

	@PostMapping("/updateuser")
	public String updateProfile(@RequestParam("userid") int userid,
								@RequestParam("username") String username,
								@RequestParam("email") String email,
								@RequestParam(value = "password", required = false) String password,
								@RequestParam("address") String address,
								RedirectAttributes redirectAttributes) {
		User updated = userService.updateUserProfile(userid, username, email, password, address);
		if (updated != null) {
			Authentication currentAuth = SecurityContextHolder.getContext().getAuthentication();
			Authentication newAuth = new UsernamePasswordAuthenticationToken(
					updated.getUsername(),
					updated.getPassword(),
					currentAuth.getAuthorities());
			SecurityContextHolder.getContext().setAuthentication(newAuth);
			redirectAttributes.addFlashAttribute("successMsg", "Profile updated successfully!");
		}
		return "redirect:/profileDisplay";
	}
}
