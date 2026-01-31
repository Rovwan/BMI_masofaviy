<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Foydalanuvchilar - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse" style="background: #4e73df; min-height: 100vh;">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <h4><i class="fas fa-graduation-cap me-2"></i>Admin Panel</h4>
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link text-white active" href="${pageContext.request.contextPath}/admin/users">Foydalanuvchilar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <!-- QO'SHIMCHA: Yangi foydalanuvchi qo'shish tugmasi -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Barcha Foydalanuvchilar</h2>
                <a href="${pageContext.request.contextPath}/admin/add-user" class="btn btn-success">
                    <i class="fas fa-user-plus me-2"></i>Yangi Foydalanuvchi
                </a>
            </div>

            <!-- QO'SHIMCHA: Xabarlarni ko'rsatish -->
            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show">
                    <c:choose>
                        <c:when test="${param.success == 'user_added'}">Foydalanuvchi muvaffaqiyatli qo'shildi!</c:when>
                        <c:when test="${param.success == 'deleted'}">Foydalanuvchi muvaffaqiyatli o'chirildi!</c:when>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <c:choose>
                        <c:when test="${param.error == 'delete_failed'}">Foydalanuvchini o'chirishda xatolik!</c:when>
                        <c:when test="${param.error == 'email_exists'}">Bu email allaqachon mavjud!</c:when>
                        <c:when test="${param.error == 'add_failed'}">Foydalanuvchi qo'shishda xatolik!</c:when>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="card shadow">
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>Ism</th>
                                <th>Email</th>
                                <th>Rol</th>
                                <th>Telefon</th>
                                <th>Qo'shilgan sana</th>
                                <th>Harakatlar</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="user" items="${users}">
                                <tr>
                                    <td>${user.id}</td>
                                    <td>${user.firstName} ${user.lastName}</td>
                                    <td>${user.email}</td>
                                    <td>
                                            <span class="badge bg-${user.role == 'ADMIN' ? 'danger' : user.role == 'TEACHER' ? 'success' : 'info'}">
                                                    ${user.role}
                                            </span>
                                    </td>
                                    <td>${user.phone}</td>
                                    <td>${user.createdAt}</td>
                                    <td>
                                        <!-- QO'SHIMCHA: Tahrirlash tugmasi -->
                                        <a href="${pageContext.request.contextPath}/admin/edit-user?id=${user.id}"
                                           class="btn btn-warning btn-sm">
                                            <i class="fas fa-edit"></i>
                                        </a>
                                        <form action="${pageContext.request.contextPath}/admin/users" method="post" style="display: inline;">
                                            <input type="hidden" name="action" value="delete-user">
                                            <input type="hidden" name="userId" value="${user.id}">
                                            <button type="submit" class="btn btn-danger btn-sm"
                                                    onclick="return confirm('Haqiqatan ham bu foydalanuvchini o\'chirmoqchimisiz?')">
                                                <i class="fas fa-trash"></i>
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>