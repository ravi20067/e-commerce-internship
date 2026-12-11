package com.jtspringproject.JtSpringProject.dao;

import com.jtspringproject.JtSpringProject.models.CartProduct;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
public class cartProductDao {
    @Autowired
    private SessionFactory sessionFactory;

    public void setSessionFactory(SessionFactory sf) {
        this.sessionFactory = sf;
    }

    @Transactional
    public CartProduct addCartProduct(CartProduct cartProduct) {
        this.sessionFactory.getCurrentSession().save(cartProduct);
        return cartProduct;
    }

    @Transactional
    public List<CartProduct> getCartProducts() {
        return this.sessionFactory.getCurrentSession()
                .createQuery("from CART_PRODUCT", CartProduct.class)
                .getResultList();
    }

    @Transactional
    public List<CartProduct> getCartProductsByCartId(int cartId) {
        return this.sessionFactory.getCurrentSession()
                .createQuery("from CART_PRODUCT cp where cp.cart.id = :cartId", CartProduct.class)
                .setParameter("cartId", cartId)
                .getResultList();
    }

    @Transactional
    public CartProduct getCartProductById(int id) {
        return this.sessionFactory.getCurrentSession().get(CartProduct.class, id);
    }

    @Transactional
    public CartProduct getCartProductByCartAndProduct(int cartId, int productId) {
        List<CartProduct> items = this.sessionFactory.getCurrentSession()
                .createQuery("from CART_PRODUCT cp where cp.cart.id = :cartId and cp.product.id = :productId", CartProduct.class)
                .setParameter("cartId", cartId)
                .setParameter("productId", productId)
                .getResultList();
        return items.isEmpty() ? null : items.get(0);
    }

    @Transactional
    public void updateCartProduct(CartProduct cartProduct) {
        this.sessionFactory.getCurrentSession().update(cartProduct);
    }

    @Transactional
    public void deleteCartProduct(CartProduct cartProduct) {
        this.sessionFactory.getCurrentSession().delete(cartProduct);
    }

    @Transactional
    public void deleteAllByCartId(int cartId) {
        this.sessionFactory.getCurrentSession()
                .createQuery("delete from CART_PRODUCT cp where cp.cart.id = :cartId")
                .setParameter("cartId", cartId)
                .executeUpdate();
    }
}
