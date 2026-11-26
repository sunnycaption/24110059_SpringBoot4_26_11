<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Spring Boot 4</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .register-card { max-width: 500px; margin: 40px auto; }
    </style>
</head>
<body>
<div class="container">
    <div class="register-card">
        <div class="card shadow-lg border-0 rounded-4">
            <div class="card-body p-5">
                <h3 class="text-center mb-4"><i class="bi bi-person-plus"></i> Đăng ký tài khoản</h3>

                <form:form action="${pageContext.request.contextPath}/register" method="post" modelAttribute="user">
                    <div class="mb-3">
                        <label class="form-label">Username</label>
                        <form:input path="username" cssClass="form-control" placeholder="Enter username" required="true"/>
                        <form:errors path="username" cssClass="text-danger small"/>
                        <c:if test="${not empty usernameError}">
                            <span class="text-danger small">${usernameError}</span>
                        </c:if>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Full Name</label>
                        <form:input path="fullname" cssClass="form-control" placeholder="Enter full name" required="true"/>
                        <form:errors path="fullname" cssClass="text-danger small"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <form:input path="email" cssClass="form-control" type="email" placeholder="Enter email" required="true"/>
                        <form:errors path="email" cssClass="text-danger small"/>
                        <c:if test="${not empty emailError}">
                            <span class="text-danger small">${emailError}</span>
                        </c:if>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Phone</label>
                        <form:input path="phone" cssClass="form-control" placeholder="Enter phone number"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <form:password path="password" cssClass="form-control" placeholder="Enter password" required="true"/>
                        <form:errors path="password" cssClass="text-danger small"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Confirm Password</label>
                        <input type="password" class="form-control" name="confirmPassword" placeholder="Confirm password" required>
                        <c:if test="${not empty confirmError}">
                            <span class="text-danger small">${confirmError}</span>
                        </c:if>
                    </div>
                    <button type="submit" class="btn btn-success w-100 py-2 mt-2">
                        <i class="bi bi-person-check"></i> Đăng ký
                    </button>
                </form:form>
                <hr>
                <p class="text-center mb-0">Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a></p>
            </div>
        </div>
        <p class="text-center text-white mt-3"><small>24110059 - Spring Boot 4 &copy; 2026</small></p>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
