<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Product — ShopSphere Admin</title>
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
            <a class="nav-link text-light" href="/admin/products">&larr; Back to Products</a>
            <a class="btn btn-outline-light btn-sm rounded-pill px-3" href="/admin/logout">Logout</a>
        </div>
    </div>
</nav>

<main class="container py-4">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="surface-card p-4">
                <h3 class="fw-bold mb-1">Update Product #${product.id}</h3>
                <p class="text-muted mb-4">Modify product information, pricing, or stock levels.</p>

                <form action="/admin/products/update/${product.id}" method="post">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Product Name</label>
                            <input type="text" class="form-control" name="name" required value="${product.name}">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Category</label>
                            <select class="form-select" name="categoryid" required>
                                <c:forEach var="category" items="${categories}">
                                    <option value="${category.id}" ${product.category != null && product.category.id == category.id ? 'selected' : ''}>
                                        ${category.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Price ($)</label>
                            <input type="number" class="form-control" name="price" min="1" required value="${product.price}">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Weight (grams)</label>
                            <input type="number" class="form-control" name="weight" min="1" required value="${product.weight}">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Available Quantity</label>
                            <input type="number" class="form-control" name="quantity" min="0" required value="${product.quantity}">
                        </div>
                        <div class="col-12">
                            <label class="form-label fw-semibold">Product Description</label>
                            <textarea class="form-control" rows="3" name="description" required>${product.description}</textarea>
                        </div>
                        <div class="col-md-8">
                            <label class="form-label fw-semibold">Image URL</label>
                            <input type="text" class="form-control" id="productImage" name="productImage" value="${product.image}"
                                   oninput="document.getElementById('imgPreview').src = this.value;">
                        </div>
                        <div class="col-md-4 d-flex align-items-end">
                            <img id="imgPreview" src="${product.image}" alt="Preview"
                                 style="height:76px;width:76px;object-fit:contain;background:#f1f5f9;border-radius:10px;padding:4px;"
                                 onerror="this.src='https://via.placeholder.com/76?text=Img'">
                        </div>
                        <div class="col-12 pt-3 d-flex gap-2">
                            <button type="submit" class="btn btn-brand px-4">Update Product</button>
                            <a href="/admin/products" class="btn btn-outline-secondary px-4">Cancel</a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
