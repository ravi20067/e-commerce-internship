<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Catalog — ShopSphere</title>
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
            <a class="nav-link fw-semibold" href="/">Storefront</a>
            <a class="btn btn-outline-primary rounded-pill px-3" href="/cart">
                <i class="fa-solid fa-cart-shopping me-1"></i> Cart
                <c:if test="${cartCount > 0}">
                    <span class="badge bg-danger rounded-pill ms-1">${cartCount}</span>
                </c:if>
            </a>
            <a class="nav-link text-danger fw-semibold" href="/logout">Logout</a>
        </div>
    </div>
</nav>

<main class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
        <div>
            <h2 class="fw-bold mb-1">Full Product Catalog</h2>
            <p class="text-muted mb-0">Browse all available items and add them directly to your cart.</p>
        </div>
        <form class="d-flex" action="/user/products" method="get">
            <div class="input-group">
                <input type="text" class="form-control" name="search" value="${searchQuery}" placeholder="Search products...">
                <button class="btn btn-brand" type="submit"><i class="fa-solid fa-search"></i></button>
            </div>
        </form>
    </div>

    <div class="surface-card">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Category</th>
                        <th>Weight</th>
                        <th>Stock</th>
                        <th>Price</th>
                        <th class="text-end">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-3">
                                    <img src="${product.image}" alt="${product.name}"
                                         style="width:52px;height:52px;object-fit:contain;background:#f1f5f9;border-radius:10px;padding:4px;"
                                         onerror="this.src='https://via.placeholder.com/52?text=Img'">
                                    <div>
                                        <div class="fw-bold">${product.name}</div>
                                        <small class="text-muted">${product.description}</small>
                                    </div>
                                </div>
                            </td>
                            <td><span class="badge bg-primary-subtle text-primary rounded-pill">${product.category != null ? product.category.name : 'General'}</span></td>
                            <td>${product.weight}g</td>
                            <td>
                                <span class="badge ${product.quantity > 0 ? 'bg-success-subtle text-success' : 'bg-danger-subtle text-danger'} rounded-pill">
                                    ${product.quantity} available
                                </span>
                            </td>
                            <td class="fw-bold">$${product.price}</td>
                            <td class="text-end">
                                <form action="/cart/add" method="post" class="d-inline">
                                    <input type="hidden" name="productId" value="${product.id}">
                                    <input type="hidden" name="redirect" value="/user/products">
                                    <button type="submit" class="btn btn-brand btn-sm px-3" ${product.quantity <= 0 ? 'disabled' : ''}>
                                        <i class="fa-solid fa-cart-plus me-1"></i>Add to Cart
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
