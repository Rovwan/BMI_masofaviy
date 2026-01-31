<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mening Sertifikatlarim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .certificate-card {
            border: 2px solid #4e73df;
            border-radius: 15px;
            background: linear-gradient(135deg, #f8f9fc 0%, #e9ecef 100%);
            transition: all 0.3s ease;
        }
        .certificate-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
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
                        <a class="nav-link text-white active" href="${pageContext.request.contextPath}/certificate/my-certificates">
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
                    <h2 class="h3 mb-1 text-gray-800">Mening Sertifikatlarim</h2>
                    <p class="text-muted">O'zingiz tamomlagan kurslar sertifikatlari</p>
                </div>
            </div>

            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="fas fa-check-circle me-2"></i>
                    <c:choose>
                        <c:when test="${param.success == 'generated'}">
                            Sertifikat muvaffaqiyatli yaratildi!
                        </c:when>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <i class="fas fa-exclamation-circle me-2"></i>
                    <c:choose>
                        <c:when test="${param.error == 'course_not_completed'}">
                            Kursni tamomlamaganingiz uchun sertifikat olishingiz mumkin emas!
                        </c:when>
                        <c:when test="${param.error == 'certificate_exists'}">
                            Siz ushbu kurs uchun sertifikat olgansiz!
                        </c:when>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row">
                <c:if test="${not empty certificates}">
                    <c:forEach var="certificate" items="${certificates}">
                        <div class="col-lg-6 col-xl-4 mb-4">
                            <div class="card certificate-card h-100">
                                <div class="card-body text-center">
                                    <div class="mb-3">
                                        <i class="fas fa-award fa-3x text-primary"></i>
                                    </div>
                                    <h5 class="card-title">${certificate.course.title}</h5>
                                    <p class="card-text text-muted">
                                            ${certificate.course.teacher.firstName} ${certificate.course.teacher.lastName}
                                    </p>
                                    <div class="mb-3">
                                        <small class="text-muted">Berilgan sana: ${certificate.issuedAt}</small>
                                    </div>
                                    <div class="certificate-id mb-3">
                                        <code class="bg-light p-2 rounded">${certificate.certificateId}</code>
                                    </div>
                                    <button class="btn btn-primary w-100" onclick="downloadCertificate('${certificate.id}')">
                                        <i class="fas fa-download me-2"></i>Yuklab olish
                                    </button>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:if>

                <c:if test="${empty certificates}">
                    <div class="col-12">
                        <div class="text-center py-5">
                            <i class="fas fa-award fa-4x text-muted mb-3"></i>
                            <h4>Hozircha sertifikatlar mavjud emas</h4>
                            <p class="text-muted">Kurslarni tamomlaganingizdan so'ng sertifikatlar shu yerda ko'rinadi</p>
                            <a href="${pageContext.request.contextPath}/student/courses" class="btn btn-primary">
                                Kurslarga O'tish
                            </a>
                        </div>
                    </div>
                </c:if>
            </div>
        </main>
    </div>
</div>

<script>
    function toggleSidebar() {
        const sidebar = document.getElementById('sidebar');
        sidebar.classList.toggle('show');
    }

    function downloadCertificate(certificateId) {
        // Simulate certificate download
        alert('Sertifikat yuklab olinmoqda...');
        // In real implementation, this would generate and download PDF
        window.open('${pageContext.request.contextPath}/certificate/view?id=' + certificateId, '_blank');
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