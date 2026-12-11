<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShopSphere — Fresh &amp; Everyday Essentials</title>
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

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNav">
            <form class="d-flex mx-auto my-2 my-lg-0 w-50" action="/" method="get">
                <div class="input-group">
                    <input type="text" class="form-control" name="search" value="${searchQuery}"
                           placeholder="Search fresh produce, pantry, drinks...">
                    <button class="btn btn-brand px-3" type="submit">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </button>
                </div>
            </form>

            <ul class="navbar-nav ms-auto align-items-lg-center gap-2">
                <li class="nav-item">
                    <a class="nav-link fw-semibold" href="/user/products">Catalog</a>
                </li>
                <li class="nav-item">
                    <a class="btn btn-outline-primary position-relative rounded-pill px-3" href="/cart">
                        <i class="fa-solid fa-cart-shopping me-1"></i> Cart
                        <c:if test="${cartCount > 0}">
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                ${cartCount}
                            </span>
                        </c:if>
                    </a>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle fw-semibold" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fa-regular fa-circle-user me-1"></i> ${username}
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow-sm border-0">
                        <li><a class="dropdown-item" href="/profileDisplay"><i class="fa-solid fa-user-pen me-2 text-primary"></i>My Profile</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger" href="/logout"><i class="fa-solid fa-right-from-bracket me-2"></i>Logout</a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<main class="container py-4">
    <c:if test="${not empty cartMsg}">
        <div class="alert alert-success alert-dismissible fade show rounded-3 shadow-sm" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i>${cartMsg}
            <a href="/cart" class="alert-link ms-2">View Cart &rarr;</a>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="hero-banner mb-4">
        <div class="row align-items-center">
            <div class="col-lg-8">
                <span class="badge bg-white text-primary fw-bold px-3 py-2 rounded-pill mb-3">
                    <i class="fa-solid fa-bolt me-1"></i> Fresh Daily Arrivals
                </span>
                <h1 class="display-5 fw-bold mb-2">Shop Smarter with ShopSphere</h1>
                <p class="lead mb-0 opacity-75">Discover hand-picked groceries, organic produce, and everyday essentials delivered straight to your doorstep.</p>
            </div>
        </div>
    </div>

    <div class="d-flex flex-wrap align-items-center justify-content-between gap-3 mb-4">
        <div class="category-pills">
            <a href="/" class="category-pill ${empty selectedCategoryId ? 'active' : ''}">All Products</a>
            <c:forEach var="cat" items="${categories}">
                <a href="/?categoryId=${cat.id}"
                   class="category-pill ${selectedCategoryId == cat.id ? 'active' : ''}">
                    ${cat.name}
                </a>
            </c:forEach>
        </div>
        <c:if test="${not empty searchQuery || not empty selectedCategoryId}">
            <a href="/" class="btn btn-sm btn-outline-secondary rounded-pill">
                <i class="fa-solid fa-xmark me-1"></i>Clear Filters
            </a>
        </c:if>
    </div>

    <c:if test="${not empty msg}">
        <div class="surface-card text-center py-5">
            <i class="fa-solid fa-box-open fa-3x text-muted mb-3"></i>
            <h4 class="fw-bold">${msg}</h4>
            <p class="text-muted mb-3">Try clearing your search or selecting another category.</p>
            <a href="/" class="btn btn-brand px-4">Browse All Products</a>
        </div>
    </c:if>

    <div class="row g-4">
        <c:forEach var="product" items="${products}">
            <div class="col-sm-6 col-md-4 col-lg-3">
                <div class="product-card">
                    <div class="product-img-wrap">
                        <span class="product-badge">${product.category != null ? product.category.name : 'General'}</span>
                        <img src="${product.image}" alt="${product.name}"
                             onerror="this.src='https://via.placeholder.com/200x160?text=No+Image'">
                    </div>
                    <div class="p-3 d-flex flex-column flex-grow-1">
                        <div class="d-flex justify-content-between align-items-start mb-1">
                            <h5 class="fw-bold mb-0 text-truncate" title="${product.name}">${product.name}</h5>
                            <span class="badge ${product.quantity > 0 ? 'bg-success-subtle text-success' : 'bg-danger-subtle text-danger'} rounded-pill">
                                ${product.quantity > 0 ? 'In Stock' : 'Out of Stock'}
                            </span>
                        </div>
                        <small class="text-muted mb-2">${product.weight}g &bull; ${product.quantity} left</small>
                        <p class="text-muted small flex-grow-1 mb-3">${product.description}</p>

                        <div class="d-flex align-items-center justify-content-between mt-auto pt-2 border-top">
                            <span class="product-price">$${product.price}</span>
                            <form action="/cart/add" method="post" class="m-0">
                                <input type="hidden" name="productId" value="${product.id}">
                                <input type="hidden" name="redirect" value="/">
                                <button type="submit" class="btn btn-brand btn-sm px-3"
                                        ${product.quantity <= 0 ? 'disabled' : ''}>
                                    <i class="fa-solid fa-cart-plus me-1"></i>Add
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</main>

<footer class="site-footer">
    <div class="container d-flex flex-wrap justify-content-between align-items-center">
        <span>&copy; 2026 ShopSphere. Built with Spring Boot &amp; Hibernate.</span>
        <span><a href="/admin/login" class="text-decoration-none text-muted">Admin Portal</a></span>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
