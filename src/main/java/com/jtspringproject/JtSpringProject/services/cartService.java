package com.jtspringproject.JtSpringProject.services;

import com.jtspringproject.JtSpringProject.dao.cartDao;
import com.jtspringproject.JtSpringProject.dao.cartProductDao;
import com.jtspringproject.JtSpringProject.dao.productDao;
import com.jtspringproject.JtSpringProject.models.Cart;
import com.jtspringproject.JtSpringProject.models.CartProduct;
import com.jtspringproject.JtSpringProject.models.Product;
import com.jtspringproject.JtSpringProject.models.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class cartService {
    @Autowired
    private cartDao cartDao;

    @Autowired
    private cartProductDao cartProductDao;

    @Autowired
    private productDao productDao;

    public Cart addCart(Cart cart) {
        return cartDao.addCart(cart);
    }

    public List<Cart> getCarts() {
        return this.cartDao.getCarts();
    }

    public void updateCart(Cart cart) {
        cartDao.updateCart(cart);
    }

    public void deleteCart(Cart cart) {
        cartDao.deleteCart(cart);
    }

    public Cart getOrCreateCart(User user) {
        Cart cart = cartDao.getCartByCustomerId(user.getId());
        if (cart == null) {
            cart = new Cart();
            cart.setCustomer(user);
            cart = cartDao.addCart(cart);
        }
        return cart;
    }

    public List<CartProduct> getCartItems(User user) {
        Cart cart = getOrCreateCart(user);
        return cartProductDao.getCartProductsByCartId(cart.getId());
    }

    public int getCartItemCount(User user) {
        if (user == null) {
            return 0;
        }
        List<CartProduct> items = getCartItems(user);
        int count = 0;
        for (CartProduct item : items) {
            count += item.getQuantity();
        }
        return count;
    }

    public void addToCart(User user, int productId, int quantity) {
        Product product = productDao.getProduct(productId);
        if (product == null || product.getQuantity() <= 0) {
            return;
        }
        Cart cart = getOrCreateCart(user);
        CartProduct existing = cartProductDao.getCartProductByCartAndProduct(cart.getId(), productId);
        if (existing != null) {
            int newQty = Math.min(existing.getQuantity() + quantity, product.getQuantity());
            existing.setQuantity(newQty);
            cartProductDao.updateCartProduct(existing);
        } else {
            int safeQty = Math.min(Math.max(quantity, 1), product.getQuantity());
            cartProductDao.addCartProduct(new CartProduct(cart, product, safeQty));
        }
    }

    public void updateCartItemQuantity(User user, int cartProductId, int quantity) {
        Cart cart = getOrCreateCart(user);
        CartProduct item = cartProductDao.getCartProductById(cartProductId);
        if (item == null || item.getCart().getId() != cart.getId()) {
            return;
        }
        if (quantity <= 0) {
            cartProductDao.deleteCartProduct(item);
        } else {
            int maxQty = item.getProduct() != null ? item.getProduct().getQuantity() : quantity;
            item.setQuantity(Math.min(quantity, Math.max(maxQty, 1)));
            cartProductDao.updateCartProduct(item);
        }
    }

    public void removeFromCart(User user, int cartProductId) {
        Cart cart = getOrCreateCart(user);
        CartProduct item = cartProductDao.getCartProductById(cartProductId);
        if (item != null && item.getCart().getId() == cart.getId()) {
            cartProductDao.deleteCartProduct(item);
        }
    }

    public boolean checkout(User user) {
        Cart cart = getOrCreateCart(user);
        List<CartProduct> items = cartProductDao.getCartProductsByCartId(cart.getId());
        if (items.isEmpty()) {
            return false;
        }
        for (CartProduct item : items) {
            Product product = productDao.getProduct(item.getProduct().getId());
            if (product != null) {
                int remaining = Math.max(0, product.getQuantity() - item.getQuantity());
                product.setQuantity(remaining);
                productDao.updateProduct(product);
            }
        }
        cartProductDao.deleteAllByCartId(cart.getId());
        return true;
    }
}
