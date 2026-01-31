<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yangi Foydalanuvchi Qo'shish</title>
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
                    <li class="nav-item"><a class="nav-link text-white" href="/admin/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link text-white active" href="/admin/users">Foydalanuvchilar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/admin/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Yangi Foydalanuvchi Qo'shish</h2>
                <a href="/admin/users" class="btn btn-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Ortga
                </a>
            </div>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <c:choose>
                        <c:when test="${param.error == 'email_exists'}">Bu email allaqachon mavjud!</c:when>
                        <c:when test="${param.error == 'add_failed'}">Foydalanuvchi qo'shishda xatolik!</c:when>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="card shadow">
                <div class="card-body">
                    <form action="/admin/users" method="post">
                        <input type="hidden" name="action" value="add-user">

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="firstName" class="form-label">Ism *</label>
                                <input type="text" class="form-control" id="firstName" name="firstName" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="lastName" class="form-label">Familiya *</label>
                                <input type="text" class="form-control" id="lastName" name="lastName" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label">Email *</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label">Parol *</label>
                            <input type="password" class="form-control" id="password" name="password" required minlength="6">
                        </div>

                        <div class="mb-3">
                            <label for="role" class="form-label">Rol *</label>
                            <select class="form-select" id="role" name="role" required>
                                <option value="">Tanlang...</option>
                                <option value="ADMIN">Admin</option>
                                <option value="TEACHER">O'qituvchi</option>
                                <option value="STUDENT">Talaba</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="phone" class="form-label">Telefon</label>
                            <input type="tel" class="form-control" id="phone" name="phone">
                        </div>

                        <div class="text-center">
                            <button type="submit" class="btn btn-success btn-lg">
                                <i class="fas fa-user-plus me-2"></i>Foydalanuvchi Qo'shish
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>