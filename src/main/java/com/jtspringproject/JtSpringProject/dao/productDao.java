package com.jtspringproject.JtSpringProject.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.jtspringproject.JtSpringProject.models.Product;

@Repository
public class productDao {
	@Autowired
	private SessionFactory sessionFactory;

	public void setSessionFactory(SessionFactory sf) {
		this.sessionFactory = sf;
	}

	@Transactional
	public List<Product> getProducts() {
		return this.sessionFactory.getCurrentSession()
				.createQuery("from PRODUCT", Product.class)
				.getResultList();
	}

	@Transactional
	public List<Product> getProductsByCategory(int categoryId) {
		return this.sessionFactory.getCurrentSession()
				.createQuery("from PRODUCT p where p.category.id = :categoryId", Product.class)
				.setParameter("categoryId", categoryId)
				.getResultList();
	}

	@Transactional
	public List<Product> searchProducts(String keyword) {
		return this.sessionFactory.getCurrentSession()
				.createQuery("from PRODUCT p where lower(p.name) like :kw or lower(p.description) like :kw", Product.class)
				.setParameter("kw", "%" + keyword.toLowerCase() + "%")
				.getResultList();
	}

	@Transactional
	public Product addProduct(Product product) {
		this.sessionFactory.getCurrentSession().save(product);
		return product;
	}

	@Transactional
	public Product getProduct(int id) {
		return this.sessionFactory.getCurrentSession().get(Product.class, id);
	}

	@Transactional
	public Product updateProduct(Product product) {
		this.sessionFactory.getCurrentSession().update(product);
		return product;
	}

	@Transactional
	public Boolean deletProduct(int id) {
		Session session = this.sessionFactory.getCurrentSession();
		Product persistenceInstance = session.get(Product.class, id);
		if (persistenceInstance != null) {
			session.delete(persistenceInstance);
			return true;
		}
		return false;
	}
}
