<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ro'yxatdan o'tish - Masofaviy Ta'lim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .register-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 600px;
        }
        .logo {
            color: #4e73df;
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
<div class="register-card p-4">
    <div class="text-center mb-4">
        <div class="logo">
            <i class="fas fa-graduation-cap"></i>
        </div>
        <h3>Yangi hisob yaratish</h3>
        <p class="text-muted">Masofaviy Ta'lim Tizimiga xush kelibsiz</p>
    </div>

    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <c:choose>
                <c:when test="${param.error == 'password'}">Parollar mos kelmadi</c:when>
                <c:when test="${param.error == 'email'}">Bu email allaqachon ro'yxatdan o'tgan</c:when>
                <c:otherwise>Ro'yxatdan o'tishda xatolik yuz berdi</c:otherwise>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <form action="/register" method="post">
        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="firstName" class="form-label">Ism</label>
                <input type="text" class="form-control" id="firstName" name="firstName" required>
            </div>
            <div class="col-md-6 mb-3">
                <label for="lastName" class="form-label">Familiya</label>
                <input type="text" class="form-control" id="lastName" name="lastName" required>
            </div>
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Email manzil</label>
            <input type="email" class="form-control" id="email" name="email" required>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label for="password" class="form-label">Parol</label>
                <input type="password" class="form-control" id="password" name="password" required minlength="6">
            </div>
            <div class="col-md-6 mb-3">
                <label for="confirmPassword" class="form-label">Parolni tasdiqlash</label>
                <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required minlength="6">
            </div>
        </div>

        <div class="mb-3">
            <label for="role" class="form-label">Hisob turi</label>
            <select class="form-select" id="role" name="role" required>
                <option value="">Tanlang...</option>
                <option value="STUDENT">Talaba</option>
                <option value="TEACHER">O'qituvchi</option>
            </select>
        </div>

        <div class="mb-3">
            <label for="phone" class="form-label">Telefon raqam</label>
            <input type="tel" class="form-control" id="phone" name="phone">
        </div>

        <button type="submit" class="btn btn-primary w-100 mb-3">
            <i class="fas fa-user-plus me-2"></i>Ro'yxatdan o'tish
        </button>

        <div class="text-center">
            <p>Allaqachon hisobingiz bormi? <a href="/login">Tizimga kirish</a></p>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.querySelector('form').addEventListener('submit', function(e) {
        const password = document.getElementById('password');
        const confirmPassword = document.getElementById('confirmPassword');

        if (password.value !== confirmPassword.value) {
            e.preventDefault();
            alert('Parollar mos kelmadi!');
            confirmPassword.focus();
        }
    });
</script>
</body>
</html>