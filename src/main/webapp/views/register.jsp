<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account — ShopSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="text-center mb-4">
            <div class="brand-icon mx-auto mb-3" style="width:48px;height:48px;font-size:1.25rem;">
                <i class="fa-solid fa-user-plus"></i>
            </div>
            <h2 class="fw-bold mb-1">Create Account</h2>
            <p class="text-muted small mb-0">Join ShopSphere for fresh essentials</p>
        </div>

        <c:if test="${not empty msg}">
            <div class="alert alert-danger py-2 small rounded-3">
                <i class="fa-solid fa-circle-exclamation me-1"></i> ${msg}
            </div>
        </c:if>

        <form action="/newuserregister" method="post">
            <div class="mb-3">
                <label for="username" class="form-label fw-semibold small">Username</label>
                <input type="text" name="username" id="username" class="form-control" placeholder="Choose a username" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label fw-semibold small">Email Address</label>
                <input type="email" name="email" id="email" class="form-control" placeholder="you@example.com" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label fw-semibold small">Password</label>
                <input type="password" name="password" id="password" class="form-control" placeholder="Create a strong password" required>
            </div>
            <div class="mb-4">
                <label for="address" class="form-label fw-semibold small">Delivery Address</label>
                <textarea name="address" id="address" rows="2" class="form-control" placeholder="Street, City, Postal Code" required></textarea>
            </div>
            <button type="submit" class="btn btn-brand w-100 py-2 mb-3">Create Account</button>
        </form>

        <div class="text-center small text-muted">
            Already have an account? <a href="/login" class="fw-semibold text-decoration-none">Sign in</a>
        </div>
    </div>
</div>
</body>
</html>
