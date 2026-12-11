<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard — ShopSphere</title>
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
            <a class="nav-link text-light" href="/admin/categories">Categories</a>
            <a class="nav-link text-light" href="/admin/products">Products</a>
            <a class="nav-link text-light" href="/admin/customers">Customers</a>
            <a class="btn btn-outline-light btn-sm rounded-pill px-3" href="/admin/logout">
                <i class="fa-solid fa-right-from-bracket me-1"></i>Logout
            </a>
        </div>
    </div>
</nav>

<main class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-1">Welcome back, ${admin}</h2>
            <p class="text-muted mb-0">Monitor store inventory, categories, and registered customers.</p>
        </div>
        <a href="/admin/products/add" class="btn btn-brand px-4">
            <i class="fa-solid fa-plus me-2"></i>Add New Product
        </a>
    </div>

    <div class="row g-4 mb-5">
        <div class="col-sm-6 col-lg-3">
            <div class="kpi-card d-flex align-items-center gap-3">
                <div class="kpi-icon bg-primary-subtle text-primary">
                    <i class="fa-solid fa-boxes-stacked"></i>
                </div>
                <div>
                    <div class="text-muted small fw-semibold">Total Products</div>
                    <div class="h3 fw-bold mb-0">${productCount}</div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="kpi-card d-flex align-items-center gap-3">
                <div class="kpi-icon bg-info-subtle text-info">
                    <i class="fa-solid fa-tags"></i>
                </div>
                <div>
                    <div class="text-muted small fw-semibold">Categories</div>
                    <div class="h3 fw-bold mb-0">${categoryCount}</div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="kpi-card d-flex align-items-center gap-3">
                <div class="kpi-icon bg-success-subtle text-success">
                    <i class="fa-solid fa-users"></i>
                </div>
                <div>
                    <div class="text-muted small fw-semibold">Customers</div>
                    <div class="h3 fw-bold mb-0">${customerCount}</div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="kpi-card d-flex align-items-center gap-3">
                <div class="kpi-icon bg-warning-subtle text-warning">
                    <i class="fa-solid fa-triangle-exclamation"></i>
                </div>
                <div>
                    <div class="text-muted small fw-semibold">Low Stock (&le;10)</div>
                    <div class="h3 fw-bold mb-0">${lowStockCount}</div>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-4">
            <div class="surface-card h-100 d-flex flex-column">
                <div class="kpi-icon bg-info-subtle text-info mb-3"><i class="fa-solid fa-layer-group"></i></div>
                <h4 class="fw-bold">Categories</h4>
                <p class="text-muted flex-grow-1">Create, rename, or remove product categories to organize your storefront.</p>
                <a href="/admin/categories" class="btn btn-outline-primary w-100 fw-semibold">Manage Categories</a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="surface-card h-100 d-flex flex-column">
                <div class="kpi-icon bg-primary-subtle text-primary mb-3"><i class="fa-solid fa-box-open"></i></div>
                <h4 class="fw-bold">Products</h4>
                <p class="text-muted flex-grow-1">Add new products, update pricing and stock levels, or remove items.</p>
                <a href="/admin/products" class="btn btn-outline-primary w-100 fw-semibold">Manage Products</a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="surface-card h-100 d-flex flex-column">
                <div class="kpi-icon bg-success-subtle text-success mb-3"><i class="fa-solid fa-address-book"></i></div>
                <h4 class="fw-bold">Customers</h4>
                <p class="text-muted flex-grow-1">View registered customer accounts, roles, and delivery addresses.</p>
                <a href="/admin/customers" class="btn btn-outline-primary w-100 fw-semibold">View Customers</a>
            </div>
        </div>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
