<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile — ShopSphere</title>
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
            <a class="nav-link fw-semibold" href="/cart">Cart</a>
            <a class="nav-link text-danger fw-semibold" href="/logout">Logout</a>
        </div>
    </div>
</nav>

<main class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-7 col-lg-6">
            <div class="surface-card p-4">
                <div class="d-flex align-items-center gap-3 mb-4">
                    <div class="kpi-icon bg-primary-subtle text-primary">
                        <i class="fa-solid fa-user-gear"></i>
                    </div>
                    <div>
                        <h3 class="fw-bold mb-0">Account Profile</h3>
                        <p class="text-muted small mb-0">Keep your contact and delivery details up to date</p>
                    </div>
                </div>

                <c:if test="${not empty successMsg}">
                    <div class="alert alert-success rounded-3">
                        <i class="fa-solid fa-circle-check me-2"></i>${successMsg}
                    </div>
                </c:if>

                <form action="updateuser" method="post">
                    <input type="hidden" name="userid" value="${userid}">
                    <div class="mb-3">
                        <label for="username" class="form-label fw-semibold">Username</label>
                        <input type="text" class="form-control" id="username" name="username" required value="${username}">
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label fw-semibold">Email Address</label>
                        <input type="email" class="form-control" id="email" name="email" required value="${email}">
                    </div>
                    <div class="mb-3">
                        <label for="password" class="form-label fw-semibold">New Password <span class="text-muted fw-normal">(leave blank to keep current)</span></label>
                        <input type="password" class="form-control" id="password" name="password" placeholder="Enter new password">
                    </div>
                    <div class="mb-4">
                        <label for="address" class="form-label fw-semibold">Delivery Address</label>
                        <textarea class="form-control" id="address" name="address" rows="3">${address}</textarea>
                    </div>
                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-brand px-4">Save Changes</button>
                        <a href="/" class="btn btn-outline-secondary px-4">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
