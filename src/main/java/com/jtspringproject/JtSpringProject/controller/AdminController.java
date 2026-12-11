package com.jtspringproject.JtSpringProject.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.jtspringproject.JtSpringProject.models.Category;
import com.jtspringproject.JtSpringProject.models.Product;
import com.jtspringproject.JtSpringProject.models.User;
import com.jtspringproject.JtSpringProject.services.categoryService;
import com.jtspringproject.JtSpringProject.services.productService;
import com.jtspringproject.JtSpringProject.services.userService;

@Controller
@RequestMapping("/admin")
public class AdminController {

	private final userService userService;
	private final categoryService categoryService;
	private final productService productService;

	@Autowired
	public AdminController(userService userService, categoryService categoryService, productService productService) {
		this.userService = userService;
		this.categoryService = categoryService;
		this.productService = productService;
	}

	@GetMapping("/index")
	public String index(Model model) {
		return "redirect:/admin/Dashboard";
	}

	@GetMapping("login")
	public ModelAndView adminlogin(@RequestParam(required = false) String error) {
		ModelAndView mv = new ModelAndView("adminlogin");
		if ("true".equals(error)) {
			mv.addObject("msg", "Invalid username or password. Please try again.");
		}
		return mv;
	}

	@GetMapping(value = {"/", "Dashboard"})
	public ModelAndView adminHome() {
		Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
		ModelAndView mv = new ModelAndView("adminHome");
		List<Product> products = this.productService.getProducts();
		List<Category> categories = this.categoryService.getCategories();
		List<User> customers = this.userService.getUsers();
		long lowStockCount = products.stream().filter(p -> p.getQuantity() <= 10).count();

		mv.addObject("admin", authentication.getName());
		mv.addObject("productCount", products.size());
		mv.addObject("categoryCount", categories.size());
		mv.addObject("customerCount", customers.size());
		mv.addObject("lowStockCount", lowStockCount);
		return mv;
	}

	@GetMapping("categories")
	public ModelAndView getcategory() {
		ModelAndView mView = new ModelAndView("categories");
		List<Category> categories = this.categoryService.getCategories();
		mView.addObject("categories", categories);
		return mView;
	}

	@PostMapping("/categories")
	public String addCategory(@RequestParam("categoryname") String categoryName) {
		if (categoryName != null && !categoryName.trim().isEmpty()) {
			this.categoryService.addCategory(categoryName.trim());
		}
		return "redirect:/admin/categories";
	}

	@GetMapping("categories/delete")
	public String removeCategoryDb(@RequestParam("id") int id) {
		this.categoryService.deleteCategory(id);
		return "redirect:/admin/categories";
	}

	@GetMapping("categories/update")
	public String updateCategory(@RequestParam("categoryid") int id, @RequestParam("categoryname") String categoryname) {
		this.categoryService.updateCategory(id, categoryname);
		return "redirect:/admin/categories";
	}

	@GetMapping("products")
	public ModelAndView getproduct() {
		ModelAndView mView = new ModelAndView("products");
		List<Product> products = this.productService.getProducts();
		if (products.isEmpty()) {
			mView.addObject("msg", "No products are available");
		} else {
			mView.addObject("products", products);
		}
		return mView;
	}

	@GetMapping("products/add")
	public ModelAndView addProduct() {
		ModelAndView mView = new ModelAndView("productsAdd");
		List<Category> categories = this.categoryService.getCategories();
		mView.addObject("categories", categories);
		return mView;
	}

	@RequestMapping(value = "products/add", method = RequestMethod.POST)
	public String addProduct(@RequestParam("name") String name,
							 @RequestParam("categoryid") int categoryId,
							 @RequestParam("price") int price,
							 @RequestParam("weight") int weight,
							 @RequestParam("quantity") int quantity,
							 @RequestParam("description") String description,
							 @RequestParam("productImage") String productImage) {
		Category category = this.categoryService.getCategory(categoryId);
		Product product = new Product();
		product.setName(name);
		product.setCategory(category);
		product.setDescription(description);
		product.setPrice(price);
		product.setImage(productImage);
		product.setWeight(weight);
		product.setQuantity(quantity);
		this.productService.addProduct(product);
		return "redirect:/admin/products";
	}

	@GetMapping("products/update/{id}")
	public ModelAndView updateproduct(@PathVariable("id") int id) {
		ModelAndView mView = new ModelAndView("productsUpdate");
		Product product = this.productService.getProduct(id);
		List<Category> categories = this.categoryService.getCategories();
		mView.addObject("categories", categories);
		mView.addObject("product", product);
		return mView;
	}

	@RequestMapping(value = "products/update/{id}", method = RequestMethod.POST)
	public String updateProduct(@PathVariable("id") int id,
								@RequestParam("name") String name,
								@RequestParam("categoryid") int categoryId,
								@RequestParam("price") int price,
								@RequestParam("weight") int weight,
								@RequestParam("quantity") int quantity,
								@RequestParam("description") String description,
								@RequestParam(value = "productImage", required = false) String productImage) {
		Product existing = this.productService.getProduct(id);
		if (existing != null) {
			Category category = this.categoryService.getCategory(categoryId);
			existing.setName(name);
			if (category != null) {
				existing.setCategory(category);
			}
			existing.setPrice(price);
			existing.setWeight(weight);
			existing.setQuantity(quantity);
			existing.setDescription(description);
			if (productImage != null && !productImage.trim().isEmpty()) {
				existing.setImage(productImage.trim());
			}
			this.productService.updateProduct(id, existing);
		}
		return "redirect:/admin/products";
	}

	@GetMapping("products/delete")
	public String removeProduct(@RequestParam("id") int id) {
		this.productService.deleteProduct(id);
		return "redirect:/admin/products";
	}

	@PostMapping("products")
	public String postproduct() {
		return "redirect:/admin/categories";
	}

	@GetMapping("customers")
	public ModelAndView getCustomerDetail() {
		ModelAndView mView = new ModelAndView("displayCustomers");
		List<User> users = this.userService.getUsers();
		mView.addObject("customers", users);
		return mView;
	}

	@GetMapping("profileDisplay")
	public String profileDisplay(Model model) {
		String username = SecurityContextHolder.getContext().getAuthentication().getName();
		User user = this.userService.getUserByUsername(username);
		if (user != null) {
			model.addAttribute("userid", user.getId());
			model.addAttribute("username", user.getUsername());
			model.addAttribute("email", user.getEmail());
			model.addAttribute("address", user.getAddress());
		}
		return "updateProfile";
	}

	@RequestMapping(value = "updateuser", method = RequestMethod.POST)
	public String updateUserProfile(@RequestParam("userid") int userid,
									@RequestParam("username") String username,
									@RequestParam("email") String email,
									@RequestParam(value = "password", required = false) String password,
									@RequestParam("address") String address) {
		User updated = this.userService.updateUserProfile(userid, username, email, password, address);
		if (updated != null) {
			Authentication newAuthentication = new UsernamePasswordAuthenticationToken(
					updated.getUsername(),
					updated.getPassword(),
					SecurityContextHolder.getContext().getAuthentication().getAuthorities());
			SecurityContextHolder.getContext().setAuthentication(newAuthentication);
		}
		return "redirect:/admin/Dashboard";
	}
}
