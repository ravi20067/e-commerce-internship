package com.jtspringproject.JtSpringProject.services;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.jtspringproject.JtSpringProject.dao.productDao;
import com.jtspringproject.JtSpringProject.models.Product;

@Service
public class productService {
	@Autowired
	private productDao productDao;

	public List<Product> getProducts() {
		return this.productDao.getProducts();
	}

	public List<Product> getProductsByCategory(int categoryId) {
		return this.productDao.getProductsByCategory(categoryId);
	}

	public List<Product> searchProducts(String keyword) {
		return this.productDao.searchProducts(keyword);
	}

	public Product addProduct(Product product) {
		return this.productDao.addProduct(product);
	}

	public Product getProduct(int id) {
		return this.productDao.getProduct(id);
	}

	public Product updateProduct(int id, Product product) {
		product.setId(id);
		return this.productDao.updateProduct(product);
	}

	public boolean deleteProduct(int id) {
		return this.productDao.deletProduct(id);
	}
}
