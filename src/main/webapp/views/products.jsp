<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Products — ShopSphere Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-admin sticky-top">
    <div class="container">
        <a class="brand-logo" href="/admin/Dashboard">
            <span class="brand-icon"><i class="fa-solid fa-shield-halved"></i></span>
            <span>ShopSphere Admin</span>
        </a>
        <div class="ms-auto d-flex align-items-center gap-3">
            <a class="nav-link text-light" href="/admin/Dashboard">Dashboard</a>
            <a class="nav-link text-light" href="/admin/categories">Categories</a>
            <a class="nav-link text-light" href="/admin/customers">Customers</a>
            <a class="btn btn-outline-light btn-sm rounded-pill px-3" href="/admin/logout">Logout</a>
        </div>
    </div>
</nav>

<main class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">Products Inventory</h2>
            <p class="text-muted mb-0">Add, edit, and monitor all store products</p>
        </div>
        <a href="/admin/products/add" class="btn btn-brand px-4">
            <i class="fa-solid fa-plus me-2"></i>Add Product
        </a>
    </div>

    <div class="surface-card">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Product</th>
                        <th>Category</th>
                        <th>Stock</th>
                        <th>Price</th>
                        <th>Weight</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="product" items="${products}">
                        <tr>
                            <td class="text-muted fw-semibold">#${product.id}</td>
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
                            <td>
                                <span class="badge ${product.quantity > 10 ? 'bg-success-subtle text-success' : (product.quantity > 0 ? 'bg-warning-subtle text-warning' : 'bg-danger-subtle text-danger')} rounded-pill">
                                    ${product.quantity} units
                                </span>
                            </td>
                            <td class="fw-bold">$${product.price}</td>
                            <td>${product.weight}g</td>
                            <td class="text-end">
                                <a href="/admin/products/update/${product.id}" class="btn btn-outline-warning btn-sm me-1">
                                    <i class="fa-solid fa-pen-to-square"></i> Edit
                                </a>
                                <a href="/admin/products/delete?id=${product.id}" class="btn btn-outline-danger btn-sm"
                                   onclick="return confirm('Delete this product?');">
                                    <i class="fa-solid fa-trash"></i>
                                </a>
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
