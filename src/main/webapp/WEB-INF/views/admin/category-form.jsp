<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - ${category.id != null ? 'Edit' : 'Create'} Category</title>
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
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/categories">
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
                        <i class="bi bi-${category.id != null ? 'pencil-square' : 'plus-circle'}"></i>
                        ${category.id != null ? 'Edit' : 'Create'} Category
                    </h4>

                    <c:set var="actionUrl" value="${pageContext.request.contextPath}/admin/categories/${category.id != null ? 'edit/'.concat(category.id) : 'create'}"/>
                    <form:form action="${actionUrl}" method="post" modelAttribute="category">

                        <div class="mb-3">
                            <label class="form-label">Category Name <span class="text-danger">*</span></label>
                            <form:input path="categoryName" cssClass="form-control" placeholder="Enter category name" required="true"/>
                            <form:errors path="categoryName" cssClass="text-danger small"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Code</label>
                            <form:input path="code" cssClass="form-control" placeholder="Enter code"/>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Images</label>
                            <form:input path="images" cssClass="form-control" placeholder="Enter image URL"/>
                        </div>

                        <div class="mb-3 form-check">
                            <form:checkbox path="status" cssClass="form-check-input" id="statusCheck"/>
                            <label class="form-check-label" for="statusCheck">Active</label>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-check-circle"></i> ${category.id != null ? 'Update' : 'Create'}
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary">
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
