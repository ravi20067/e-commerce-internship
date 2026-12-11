<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Categories — ShopSphere Admin</title>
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
            <a class="nav-link text-light" href="/admin/products">Products</a>
            <a class="nav-link text-light" href="/admin/customers">Customers</a>
            <a class="btn btn-outline-light btn-sm rounded-pill px-3" href="/admin/logout">Logout</a>
        </div>
    </div>
</nav>

<main class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">Categories</h2>
            <p class="text-muted mb-0">Organize your catalog into clear product categories</p>
        </div>
        <button type="button" class="btn btn-brand px-4" data-bs-toggle="modal" data-bs-target="#addCategoryModal">
            <i class="fa-solid fa-plus me-2"></i>Add Category
        </button>
    </div>

    <div class="surface-card">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Category Name</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="category" items="${categories}">
                        <tr>
                            <td class="text-muted fw-semibold">#${category.id}</td>
                            <td class="fw-bold">${category.name}</td>
                            <td class="text-end">
                                <button type="button" class="btn btn-outline-warning btn-sm me-1"
                                        data-bs-toggle="modal" data-bs-target="#editCategoryModal"
                                        onclick="document.getElementById('editCatId').value='${category.id}'; document.getElementById('editCatName').value='${category.name}';">
                                    <i class="fa-solid fa-pen-to-square"></i> Edit
                                </button>
                                <a href="/admin/categories/delete?id=${category.id}" class="btn btn-outline-danger btn-sm"
                                   onclick="return confirm('Delete this category?');">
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

<!-- Add Category Modal -->
<div class="modal fade" id="addCategoryModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <form action="/admin/categories" method="post">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Add New Category</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <label class="form-label fw-semibold">Category Name</label>
                    <input type="text" name="categoryname" class="form-control" required placeholder="e.g., Organic Produce">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-brand">Save Category</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Edit Category Modal -->
<div class="modal fade" id="editCategoryModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <form action="/admin/categories/update" method="get">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">Rename Category</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="categoryid" id="editCatId">
                    <label class="form-label fw-semibold">Category Name</label>
                    <input type="text" name="categoryname" id="editCatName" class="form-control" required>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-brand">Update Category</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
