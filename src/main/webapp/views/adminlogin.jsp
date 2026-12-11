<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Portal — ShopSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>
<div class="auth-wrapper auth-wrapper-dark">
    <div class="auth-card">
        <div class="text-center mb-4">
            <div class="brand-icon mx-auto mb-3" style="width:48px;height:48px;font-size:1.25rem;background:linear-gradient(135deg,#0f172a,#334155);">
                <i class="fa-solid fa-shield-halved"></i>
            </div>
            <h2 class="fw-bold mb-1">Admin Portal</h2>
            <p class="text-muted small mb-0">Sign in to manage ShopSphere inventory &amp; users</p>
        </div>

        <c:if test="${not empty msg}">
            <div class="alert alert-danger py-2 small rounded-3">
                <i class="fa-solid fa-circle-exclamation me-1"></i> ${msg}
            </div>
        </c:if>

        <form action="/admin/loginvalidate" method="post">
            <div class="mb-3">
                <label for="username" class="form-label fw-semibold small">Admin Username</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="fa-solid fa-user-shield text-muted"></i></span>
                    <input type="text" name="username" id="username" class="form-control" placeholder="Admin username" required>
                </div>
            </div>
            <div class="mb-4">
                <label for="password" class="form-label fw-semibold small">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-light"><i class="fa-solid fa-lock text-muted"></i></span>
                    <input type="password" name="password" id="password" class="form-control" placeholder="Password" required>
                </div>
            </div>
            <button type="submit" class="btn btn-dark w-100 py-2 mb-3 fw-semibold">Sign In to Dashboard</button>
        </form>

        <div class="text-center small">
            <a href="/login" class="text-muted text-decoration-none">&larr; Back to Customer Login</a>
        </div>
    </div>
</div>
</body>
</html>
