<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - ${user.id != null ? 'Edit' : 'Create'} User</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/categories">
            <i class="bi bi-gear"></i> Admin Panel
        </a>
        <div class="navbar-nav ms-auto">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                <i class="bi bi-arrow-left"></i> Back to List
            </a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow border-0 rounded-4">
                <div class="card-body p-4">
                    <h4 class="mb-4">
                        <i class="bi bi-${user.id != null ? 'pencil-square' : 'person-plus'}"></i>
                        ${user.id != null ? 'Edit' : 'Create'} User
                    </h4>

                    <c:set var="actionUrl" value="${pageContext.request.contextPath}/admin/users/${user.id != null ? 'edit/'.concat(user.id) : 'create'}"/>
                    <form:form action="${actionUrl}" method="post" modelAttribute="user">

                        <div class="mb-3">
                            <label class="form-label">Username <span class="text-danger">*</span></label>
                            <c:choose>
                                <c:when test="${user.id != null}">
                                    <form:input path="username" cssClass="form-control" readonly="true"/>
                                </c:when>
                                <c:otherwise>
                                    <form:input path="username" cssClass="form-control" placeholder="Enter username" required="true"/>
                                </c:otherwise>
                            </c:choose>
                            <form:errors path="username" cssClass="text-danger small"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Full Name <span class="text-danger">*</span></label>
                            <form:input path="fullname" cssClass="form-control" placeholder="Enter full name" required="true"/>
                            <form:errors path="fullname" cssClass="text-danger small"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Email <span class="text-danger">*</span></label>
                            <form:input path="email" cssClass="form-control" type="email" placeholder="Enter email" required="true"/>
                            <form:errors path="email" cssClass="text-danger small"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Phone</label>
                            <form:input path="phone" cssClass="form-control" placeholder="Enter phone number"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Password ${user.id != null ? '(leave empty to keep current)' : ''} <c:if test="${user.id == null}"><span class="text-danger">*</span></c:if></label>
                            <input type="password" class="form-control" name="password" placeholder="Enter password" ${user.id == null ? 'required' : ''}>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Role</label>
                            <form:select path="role" cssClass="form-select">
                                <form:option value="USER">USER</form:option>
                                <form:option value="ADMIN">ADMIN</form:option>
                            </form:select>
                        </div>

                        <div class="mb-3 form-check">
                            <form:checkbox path="active" cssClass="form-check-input" id="activeCheck"/>
                            <label class="form-check-label" for="activeCheck">Active</label>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-circle"></i> ${user.id != null ? 'Update' : 'Create'}
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-outline-secondary">
                                <i class="bi bi-x-circle"></i> Cancel
                            </a>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
