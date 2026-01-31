<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${course.title} - Kurs Tafsilotlari</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4e73df;
            --secondary: #1cc88a;
            --accent: #36b9cc;
            --dark: #2e3a59;
            --light: #f8f9fc;
        }

        body {
            background-color: #f8f9fc;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .sidebar {
            background: linear-gradient(180deg, var(--primary) 0%, #224abe 100%);
            min-height: 100vh;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }

        .sidebar .nav-link {
            color: rgba(255,255,255,0.8);
            padding: 12px 20px;
            margin: 4px 0;
            border-radius: 8px;
            transition: all 0.3s;
        }

        .sidebar .nav-link:hover {
            color: white;
            background: rgba(255,255,255,0.1);
            transform: translateX(5px);
        }

        .sidebar .nav-link.active {
            color: white;
            background: rgba(255,255,255,0.2);
            font-weight: 600;
        }

        .sidebar-brand {
            padding: 1.5rem;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            transition: all 0.3s;
        }

        .card:hover {
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        .course-header {
            background: linear-gradient(135deg, var(--primary), #224abe);
            color: white;
            border-radius: 12px;
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .lesson-item {
            border: none;
            border-radius: 10px;
            margin-bottom: 10px;
            transition: all 0.3s;
            border-left: 4px solid var(--primary);
        }

        .lesson-item:hover {
            transform: translateX(5px);
            border-left-color: var(--secondary);
        }

        .quiz-card {
            border-left: 4px solid var(--accent);
        }

        .badge-custom {
            padding: 8px 12px;
            border-radius: 20px;
            font-weight: 500;
        }

        .progress {
            height: 8px;
            border-radius: 10px;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary), #224abe);
            border: none;
            border-radius: 8px;
            padding: 10px 20px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(78, 115, 223, 0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, var(--secondary), #13855c);
            border: none;
            border-radius: 8px;
            padding: 10px 20px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(28, 200, 138, 0.4);
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block sidebar">
            <div class="sidebar-brand text-center">
                <h4 class="text-white mb-0"><i class="fas fa-graduation-cap me-2"></i>Talaba Panel</h4>
                <small class="text-white-50">${currentUser.firstName} ${currentUser.lastName}</small>
            </div>
            <div class="position-sticky pt-3">
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/student/dashboard">
                            <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="${pageContext.request.contextPath}/student/courses">
                            <i class="fas fa-book me-2"></i>Kurslar
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/student/quiz-results">
                            <i class="fas fa-chart-bar me-2"></i>Test Natijalarim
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
            <!-- Xabarlar -->
            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show d-flex align-items-center" role="alert">
                    <i class="fas fa-check-circle me-2"></i>
                    <div>
                        <c:choose>
                            <c:when test="${param.success == 'enrolled'}">
                                <strong>Muvaffaqiyatli!</strong> Kursga yozildingiz!
                            </c:when>
                        </c:choose>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show d-flex align-items-center" role="alert">
                    <i class="fas fa-exclamation-circle me-2"></i>
                    <div>
                        <c:choose>
                            <c:when test="${param.error == 'already_enrolled'}">
                                <strong>Xatolik!</strong> Siz allaqachon ushbu kursga yozilgansiz!
                            </c:when>
                        </c:choose>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="h3 mb-1 text-gray-800">${course.title}</h2>
                    <nav aria-label="breadcrumb">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a></li>
                            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/student/courses">Kurslar</a></li>
                            <li class="breadcrumb-item active">${course.title}</li>
                        </ol>
                    </nav>
                </div>
                <a href="${pageContext.request.contextPath}/student/courses" class="btn btn-outline-primary">
                    <i class="fas fa-arrow-left me-2"></i>Ortga
                </a>
            </div>

            <!-- Kurs ma'lumotlari -->
            <div class="course-header">
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <h3 class="mb-2">${course.title}</h3>
                        <p class="mb-3">${course.description}</p>
                        <div class="d-flex flex-wrap gap-3">
                            <span class="badge bg-light text-dark badge-custom">
                                <i class="fas fa-tag me-1"></i>${course.category}
                            </span>
                            <span class="badge bg-light text-dark badge-custom">
                                <i class="fas fa-user-tie me-1"></i>${course.teacher.firstName} ${course.teacher.lastName}
                            </span>
                            <span class="badge bg-light text-dark badge-custom">
                                <i class="fas fa-dollar-sign me-1"></i>${course.price}
                            </span>
                        </div>
                    </div>
                    <div class="col-md-4 text-end">
                        <c:if test="${empty enrollment}">
                            <form action="${pageContext.request.contextPath}/student/courses" method="post" class="d-inline">
                                <input type="hidden" name="action" value="enroll">
                                <input type="hidden" name="courseId" value="${course.id}">
                                <button type="submit" class="btn btn-success btn-lg">
                                    <i class="fas fa-plus me-2"></i>Kursga Yozilish
                                </button>
                            </form>
                        </c:if>
                        <c:if test="${not empty enrollment}">
                            <div class="text-white">
                                <div class="d-flex align-items-center mb-2">
                                    <i class="fas fa-check-circle me-2"></i>
                                    <span class="fw-bold">Siz ushbu kursga yozilgansiz</span>
                                </div>
                                <div class="progress" style="height: 10px; width: 200px;">
                                    <div class="progress-bar bg-warning" style="width: ${enrollment.progress}%"></div>
                                </div>
                                <small>${enrollment.progress}% tamomlandi</small>
                            </div>
                        </c:if>
                    </div>
                </div>
            </div>

            <div class="row">
                <!-- Darslar -->
                <div class="col-lg-8">
                    <div class="card mb-4">
                        <div class="card-header bg-white py-3">
                            <h5 class="mb-0 text-primary">
                                <i class="fas fa-play-circle me-2"></i>Darslar Ro'yxati
                            </h5>
                        </div>
                        <div class="card-body p-0">
                            <c:if test="${not empty lessons}">
                                <div class="list-group list-group-flush">
                                    <c:forEach var="lesson" items="${lessons}">
                                        <div class="list-group-item lesson-item">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div class="flex-grow-1">
                                                    <div class="d-flex align-items-center mb-2">
                                                        <span class="badge bg-primary me-3">${lesson.orderNumber}</span>
                                                        <h6 class="mb-0">${lesson.title}</h6>
                                                    </div>
                                                    <p class="mb-2 text-muted small">
                                                            ${lesson.content.length() > 120 ? lesson.content.substring(0, 120) + '...' : lesson.content}
                                                    </p>
                                                    <div class="d-flex gap-3 small text-muted">
                                                        <span><i class="fas fa-clock me-1"></i>${lesson.duration} daqiqa</span>
                                                        <c:if test="${not empty lesson.videoUrl}">
                                                            <span><i class="fas fa-video me-1"></i>Video</span>
                                                        </c:if>
                                                        <c:if test="${not empty lesson.attachmentUrl}">
                                                            <span><i class="fas fa-file me-1"></i>Material</span>
                                                        </c:if>
                                                    </div>
                                                </div>
                                                <a href="${pageContext.request.contextPath}/student/lesson?id=${lesson.id}"
                                                   class="btn btn-outline-primary btn-sm">
                                                    <i class="fas fa-play me-1"></i>Ko'rish
                                                </a>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                            <c:if test="${empty lessons}">
                                <div class="text-center py-5">
                                    <i class="fas fa-video fa-3x text-muted mb-3"></i>
                                    <h5>Hozircha darslar mavjud emas</h5>
                                    <p class="text-muted">O'qituvchi dars qo'shgandan so'ng ular shu yerda ko'rinadi</p>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>

                <!-- Testlar -->
                <div class="col-lg-4">
                    <div class="card">
                        <div class="card-header bg-white py-3">
                            <h5 class="mb-0 text-warning">
                                <i class="fas fa-question-circle me-2"></i>Testlar
                            </h5>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty quizzes}">
                                <div class="row g-3">
                                    <c:forEach var="quiz" items="${quizzes}">
                                        <div class="col-12">
                                            <div class="card quiz-card">
                                                <div class="card-body">
                                                    <h6 class="card-title">${quiz.title}</h6>
                                                    <p class="card-text small text-muted mb-2">${quiz.description}</p>
                                                    <div class="d-flex justify-content-between align-items-center">
                                                        <div>
                                                            <span class="badge bg-primary me-1">${quiz.questions.size()} savol</span>
                                                            <span class="badge bg-info">${quiz.timeLimit} daqiqa</span>
                                                        </div>
                                                        <a href="${pageContext.request.contextPath}/student/quiz/take?quizId=${quiz.id}"
                                                           class="btn btn-success btn-sm">
                                                            <i class="fas fa-play me-1"></i>Boshlash
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                            <c:if test="${empty quizzes}">
                                <div class="text-center py-4">
                                    <i class="fas fa-question-circle fa-2x text-muted mb-3"></i>
                                    <h6>Hozircha testlar mavjud emas</h6>
                                    <p class="small text-muted">O'qituvchi test qo'shgandan so'ng ular shu yerda ko'rinadi</p>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>