<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - Spring Boot 4</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            <i class="bi bi-house-door"></i> Spring Boot 4
        </a>
        <div class="navbar-nav ms-auto">
            <span class="nav-link text-white">
                <i class="bi bi-person-circle"></i> Hello, ${sessionScope.loggedUser.fullname}
                <span class="badge bg-info">${sessionScope.loggedUser.role}</span>
            </span>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout">
                <i class="bi bi-box-arrow-right"></i> Logout
            </a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow border-0 rounded-4">
                <div class="card-body text-center p-5">
                    <h2 class="mb-3"><i class="bi bi-emoji-smile text-primary"></i></h2>
                    <h3>Chào mừng, ${user.fullname}!</h3>
                    <p class="text-muted mt-3">Bạn đã đăng nhập thành công vào hệ thống.</p>
                    <hr>
                    <div class="row mt-4">
                        <div class="col-md-6 mb-3">
                            <div class="card bg-light">
                                <div class="card-body">
                                    <p class="mb-1"><strong>Username:</strong></p>
                                    <p class="text-muted">${user.username}</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="card bg-light">
                                <div class="card-body">
                                    <p class="mb-1"><strong>Email:</strong></p>
                                    <p class="text-muted">${user.email}</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="card bg-light">
                                <div class="card-body">
                                    <p class="mb-1"><strong>Phone:</strong></p>
                                    <p class="text-muted">${user.phone}</p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <div class="card bg-light">
                                <div class="card-body">
                                    <p class="mb-1"><strong>Role:</strong></p>
                                    <p><span class="badge bg-${user.role == 'ADMIN' ? 'danger' : 'primary'}">${user.role}</span></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
