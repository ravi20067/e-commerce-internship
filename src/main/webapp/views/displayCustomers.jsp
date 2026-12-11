<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customers — ShopSphere Admin</title>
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
            <a class="nav-link text-light" href="/admin/products">Products</a>
            <a class="btn btn-outline-light btn-sm rounded-pill px-3" href="/admin/logout">Logout</a>
        </div>
    </div>
</nav>

<main class="container py-4">
    <div class="mb-4">
        <h2 class="fw-bold mb-1">Registered Users</h2>
        <p class="text-muted mb-0">Directory of all customer and administrator accounts</p>
    </div>

    <div class="surface-card">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Username</th>
                        <th>Email</th>
                        <th>Role</th>
                        <th>Address</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="customer" items="${customers}">
                        <tr>
                            <td class="text-muted fw-semibold">#${customer.id}</td>
                            <td class="fw-bold">${customer.username}</td>
                            <td>${customer.email}</td>
                            <td>
                                <span class="badge ${customer.role == 'ROLE_ADMIN' ? 'bg-dark text-white' : 'bg-info-subtle text-info'} rounded-pill">
                                    ${customer.role}
                                </span>
                            </td>
                            <td class="text-muted">${customer.address}</td>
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
