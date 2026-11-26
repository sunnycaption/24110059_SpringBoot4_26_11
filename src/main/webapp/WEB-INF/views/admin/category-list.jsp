<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Category Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/categories">
            <i class="bi bi-gear"></i> Admin Panel
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/admin/categories">
                        <i class="bi bi-tags"></i> Categories
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                        <i class="bi bi-people"></i> Users
                    </a>
                </li>
            </ul>
            <div class="navbar-nav">
                <span class="nav-link text-white">
                    <i class="bi bi-person-circle"></i> ${sessionScope.loggedUser.fullname}
                </span>
                <a class="nav-link" href="${pageContext.request.contextPath}/logout">
                    <i class="bi bi-box-arrow-right"></i> Logout
                </a>
            </div>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3><i class="bi bi-tags"></i> Category Management</h3>
        <a href="${pageContext.request.contextPath}/admin/categories/create" class="btn btn-success">
            <i class="bi bi-plus-circle"></i> Add New
        </a>
    </div>

    <!-- Alert Messages -->
    <c:if test="${not empty success}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            ${success}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Search Form -->
    <form action="${pageContext.request.contextPath}/admin/categories" method="get" class="mb-3">
        <div class="input-group" style="max-width: 400px;">
            <input type="text" class="form-control" name="keyword" value="${keyword}" placeholder="Search by category name...">
            <button class="btn btn-outline-primary" type="submit"><i class="bi bi-search"></i> Search</button>
            <c:if test="${not empty keyword}">
                <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary">
                    <i class="bi bi-x-circle"></i> Clear
                </a>
            </c:if>
        </div>
    </form>

    <!-- Data Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover table-striped align-middle">
            <thead class="table-dark">
                <tr>
                    <th width="60">ID</th>
                    <th>Category Name</th>
                    <th>Code</th>
                    <th>Images</th>
                    <th width="80">Status</th>
                    <th width="150">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${categories.content}" var="cat">
                    <tr>
                        <td>${cat.id}</td>
                        <td>${cat.categoryName}</td>
                        <td>${cat.code}</td>
                        <td>${cat.images}</td>
                        <td>
                            <span class="badge bg-${cat.status ? 'success' : 'secondary'}">
                                ${cat.status ? 'Active' : 'Inactive'}
                            </span>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/categories/edit/${cat.id}" class="btn btn-sm btn-warning">
                                <i class="bi bi-pencil"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/categories/delete/${cat.id}"
                               class="btn btn-sm btn-danger"
                               onclick="return confirm('Are you sure you want to delete this category?')">
                                <i class="bi bi-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${categories.totalElements == 0}">
                    <tr>
                        <td colspan="6" class="text-center text-muted py-4">No categories found.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <!-- Pagination -->
    <c:if test="${categories.totalPages > 1}">
        <nav>
            <ul class="pagination justify-content-center">
                <li class="page-item ${categories.first ? 'disabled' : ''}">
                    <c:url var="prevUrl" value="/admin/categories">
                        <c:param name="page" value="${currentPage - 1}"/>
                        <c:param name="keyword" value="${keyword}"/>
                    </c:url>
                    <a class="page-link" href="${prevUrl}">&laquo; Previous</a>
                </li>
                <c:forEach begin="0" end="${categories.totalPages - 1}" var="i">
                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                        <c:url var="pageUrl" value="/admin/categories">
                            <c:param name="page" value="${i}"/>
                            <c:param name="keyword" value="${keyword}"/>
                        </c:url>
                        <a class="page-link" href="${pageUrl}">${i + 1}</a>
                    </li>
                </c:forEach>
                <li class="page-item ${categories.last ? 'disabled' : ''}">
                    <c:url var="nextUrl" value="/admin/categories">
                        <c:param name="page" value="${currentPage + 1}"/>
                        <c:param name="keyword" value="${keyword}"/>
                    </c:url>
                    <a class="page-link" href="${nextUrl}">Next &raquo;</a>
                </li>
            </ul>
        </nav>
    </c:if>

    <p class="text-muted text-center">
        Showing page ${currentPage + 1} of ${categories.totalPages == 0 ? 1 : categories.totalPages} (Total: ${categories.totalElements} records)
    </p>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
