<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>To'lov Qilish</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .payment-card {
            border: 2px solid #1cc88a;
            border-radius: 15px;
        }
        @media (max-width: 768px) {
            .sidebar {
                position: fixed;
                left: -100%;
                transition: left 0.3s;
            }
            .sidebar.show {
                left: 0;
            }
            .mobile-menu-btn {
                display: block;
            }
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Mobile Menu Button -->
        <button class="btn btn-primary mobile-menu-btn d-md-none position-fixed"
                style="top: 15px; left: 15px; z-index: 1000;"
                onclick="toggleSidebar()">
            <i class="fas fa-bars"></i>
        </button>

        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block sidebar" id="sidebar">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <h4 class="mb-0"><i class="fas fa-graduation-cap me-2"></i>Talaba Panel</h4>
                    <small class="text-white-50">${currentUser.firstName} ${currentUser.lastName}</small>
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/student/dashboard">
                            <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/student/courses">
                            <i class="fas fa-book me-2"></i>Kurslar
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/student/quiz-results">
                            <i class="fas fa-chart-bar me-2"></i>Test Natijalarim
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/certificate/my-certificates">
                            <i class="fas fa-award me-2"></i>Sertifikatlarim
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/payment/history">
                            <i class="fas fa-receipt me-2"></i>To'lov Tarixi
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/login?action=logout">
                            <i class="fas fa-sign-out-alt me-2"></i>Chiqish
                        </a>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="h3 mb-1 text-gray-800">To'lov Qilish</h2>
                    <p class="text-muted">Kurs uchun to'lovni amalga oshiring</p>
                </div>
                <a href="${pageContext.request.contextPath}/student/courses" class="btn btn-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Ortga
                </a>
            </div>

            <div class="row">
                <div class="col-lg-8">
                    <div class="card payment-card shadow">
                        <div class="card-header bg-success text-white">
                            <h5 class="mb-0">To'lov Ma'lumotlari</h5>
                        </div>
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/payment/process" method="post">
                                <input type="hidden" name="courseId" value="${course.id}">

                                <div class="row mb-4">
                                    <div class="col-md-6">
                                        <div class="card bg-light">
                                            <div class="card-body">
                                                <h6>Kurs Ma'lumotlari</h6>
                                                <p class="mb-1"><strong>Kurs nomi:</strong> ${course.title}</p>
                                                <p class="mb-1"><strong>O'qituvchi:</strong> ${course.teacher.firstName} ${course.teacher.lastName}</p>
                                                <p class="mb-1"><strong>Kategoriya:</strong> ${course.category}</p>
                                                <h4 class="text-success mt-3">Narx: $${course.price}</h4>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="card bg-light">
                                            <div class="card-body">
                                                <h6>Talaba Ma'lumotlari</h6>
                                                <p class="mb-1"><strong>Ism:</strong> ${currentUser.firstName}</p>
                                                <p class="mb-1"><strong>Familiya:</strong> ${currentUser.lastName}</p>
                                                <p class="mb-1"><strong>Email:</strong> ${currentUser.email}</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <h6>To'lov Usulini Tanlang</h6>
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="paymentMethod" id="payme" value="Payme" checked>
                                        <label class="form-check-label" for="payme">
                                            <i class="fas fa-mobile-alt me-2"></i>Payme
                                        </label>
                                    </div>
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="paymentMethod" id="click" value="Click">
                                        <label class="form-check-label" for="click">
                                            <i class="fas fa-credit-card me-2"></i>Click
                                        </label>
                                    </div>
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="paymentMethod" id="uzcard" value="Uzcard">
                                        <label class="form-check-label" for="uzcard">
                                            <i class="fas fa-credit-card me-2"></i>Uzcard
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="paymentMethod" id="humo" value="Humo">
                                        <label class="form-check-label" for="humo">
                                            <i class="fas fa-credit-card me-2"></i>Humo
                                        </label>
                                    </div>
                                </div>

                                <div class="alert alert-info">
                                    <i class="fas fa-info-circle me-2"></i>
                                    To'lovni amalga oshirgach, siz avtomatik ravishda kursga yozilasiz.
                                </div>

                                <div class="text-center mt-4">
                                    <button type="submit" class="btn btn-success btn-lg">
                                        <i class="fas fa-lock me-2"></i>To'lovni Amalga Oshirish
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card">
                        <div class="card-header bg-primary text-white">
                            <h6 class="mb-0">To'lov Xavfsizligi</h6>
                        </div>
                        <div class="card-body">
                            <div class="text-center mb-3">
                                <i class="fas fa-shield-alt fa-3x text-primary"></i>
                            </div>
                            <ul class="list-unstyled small">
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Xavfsiz to'lov tizimi</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Shaxsiy ma'lumotlaringiz himoyalangan</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>Tez va ishonchli</li>
                                <li class="mb-2"><i class="fas fa-check text-success me-2"></i>24/7 qo'llab-quvvatlash</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script>
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        sidebar.classList.toggle('show');
    }

    // Close sidebar when clicking outside on mobile
    document.addEventListener('click', function(event) {
        const sidebar = document.getElementById('sidebar');
        const mobileBtn = document.querySelector('.mobile-menu-btn');
        if (window.innerWidth < 768 && !sidebar.contains(event.target) && !mobileBtn.contains(event.target)) {
            sidebar.classList.remove('show');
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>