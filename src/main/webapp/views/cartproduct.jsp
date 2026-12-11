<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart — ShopSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-shopsphere sticky-top">
    <div class="container">
        <a class="brand-logo" href="/">
            <span class="brand-icon"><i class="fa-solid fa-bag-shopping"></i></span>
            <span>ShopSphere</span>
        </a>
        <div class="ms-auto d-flex align-items-center gap-3">
            <a class="nav-link fw-semibold" href="/"><i class="fa-solid fa-arrow-left me-1"></i>Continue Shopping</a>
            <a class="nav-link fw-semibold" href="/profileDisplay">Profile</a>
            <a class="nav-link text-danger fw-semibold" href="/logout">Logout</a>
        </div>
    </div>
</nav>

<main class="container py-4">
    <h2 class="fw-bold mb-4"><i class="fa-solid fa-cart-shopping text-primary me-2"></i>Your Shopping Cart</h2>

    <c:if test="${not empty checkoutSuccess}">
        <div class="alert alert-success rounded-4 shadow-sm p-4 mb-4">
            <h4 class="alert-heading fw-bold"><i class="fa-solid fa-circle-check me-2"></i>Order Placed!</h4>
            <p class="mb-2">${checkoutSuccess}</p>
            <a href="/" class="btn btn-success btn-sm rounded-pill px-3">Browse More Products</a>
        </div>
    </c:if>

    <c:choose>
        <c:when test="${empty cartItems}">
            <div class="surface-card text-center py-5">
                <i class="fa-solid fa-basket-shopping fa-3x text-muted mb-3"></i>
                <h4 class="fw-bold">Your cart is empty</h4>
                <p class="text-muted mb-4">Looks like you haven't added any items to your cart yet.</p>
                <a href="/" class="btn btn-brand px-4 py-2">Start Shopping</a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row g-4">
                <div class="col-lg-8">
                    <div class="surface-card">
                        <div class="table-responsive">
                            <table class="table align-middle mb-0">
                                <thead>
                                    <tr>
                                        <th>Product</th>
                                        <th>Price</th>
                                        <th style="width: 150px;">Quantity</th>
                                        <th>Subtotal</th>
                                        <th class="text-end">Remove</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="item" items="${cartItems}">
                                        <tr>
                                            <td>
                                                <div class="d-flex align-items-center gap-3">
                                                    <img src="${item.product.image}" alt="${item.product.name}"
                                                         style="width:56px;height:56px;object-fit:contain;background:#f1f5f9;border-radius:10px;padding:4px;"
                                                         onerror="this.src='https://via.placeholder.com/56?text=Img'">
                                                    <div>
                                                        <div class="fw-bold">${item.product.name}</div>
                                                        <small class="text-muted">${item.product.category != null ? item.product.category.name : ''}</small>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>$${item.product.price}</td>
                                            <td>
                                                <form action="/cart/update" method="post" class="d-flex align-items-center gap-1">
                                                    <input type="hidden" name="cartProductId" value="${item.id}">
                                                    <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.quantity}"
                                                           class="form-control form-control-sm text-center" style="width: 65px;">
                                                    <button type="submit" class="btn btn-outline-secondary btn-sm" title="Update">
                                                        <i class="fa-solid fa-check"></i>
                                                    </button>
                                                </form>
                                            </td>
                                            <td class="fw-bold">$${item.product.price * item.quantity}</td>
                                            <td class="text-end">
                                                <a href="/cart/delete?id=${item.id}" class="btn btn-outline-danger btn-sm">
                                                    <i class="fa-solid fa-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="surface-card">
                        <h5 class="fw-bold mb-3">Order Summary</h5>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Items (${cartCount})</span>
                            <span class="fw-semibold">$${cartTotal}</span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Shipping</span>
                            <span class="text-success fw-semibold">Free</span>
                        </div>
                        <hr>
                        <div class="d-flex justify-content-between mb-4">
                            <span class="h5 fw-bold mb-0">Total</span>
                            <span class="h5 fw-bold text-primary mb-0">$${cartTotal}</span>
                        </div>
                        <form action="/cart/checkout" method="post">
                            <button type="submit" class="btn btn-brand w-100 py-2">
                                <i class="fa-solid fa-lock me-2"></i>Place Order
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
