<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In — ShopSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-wrapper">
    <div class="auth-card">
        <div class="text-center mb-4">
            <div class="brand-icon mx-auto mb-3" style="width:48px;height:48px;font-size:1.25rem;">
                <i class="fa-solid fa-bag-shopping"></i>
            </div>
            <h2 class="fw-bold mb-1">Welcome Back</h2>
            <p class="text-muted small mb-0">Sign in to continue shopping on ShopSphere</p>
        </div>

        <c:if test="${not empty msg}">
            <div class="alert alert-danger py-2 small rounded-3">
                <i class="fa-solid fa-circle-exclamation me-1"></i> ${msg}
            </div>
        </c:if>
        <c:if test="${not empty successMsg}">
            <div class="alert alert-success py-2 small rounded-3">
                <i class="fa-solid fa-circle-check me-1"></i> ${successMsg}
            </div>
        </c:if>

        <form action="/userloginvalidate" method="post">
            <div class="mb-3">
                <label for="username" class="form-label fw-semibold small">Username</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="fa-regular fa-user text-muted"></i></span>
                    <input type="text" name="username" id="username" class="form-control" placeholder="Enter your username" required>
                </div>
            </div>
            <div class="mb-4">
                <label for="password" class="form-label fw-semibold small">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="fa-solid fa-lock text-muted"></i></span>
                    <input type="password" name="password" id="password" class="form-control" placeholder="Enter your password" required>
                </div>
            </div>
            <button type="submit" class="btn btn-brand w-100 py-2 mb-3">Sign In</button>
        </form>

        <div class="text-center small text-muted">
            Don't have an account? <a href="/register" class="fw-semibold text-decoration-none">Create one</a>
            <div class="mt-2">
                <a href="/admin/login" class="text-muted text-decoration-none">Admin Portal &rarr;</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
