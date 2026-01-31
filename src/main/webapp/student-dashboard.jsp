<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Talaba Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4e73df;
            --secondary: #1cc88a;
            --accent: #36b9cc;
            --warning: #f6c23e;
            --dark: #2e3a59;
            --light: #f8f9fc;
        }

        body {
            background-color: var(--light);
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

        .stat-card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            transition: all 0.3s;
            border-left: 4px solid;
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        .stat-card.courses { border-left-color: var(--primary); }
        .stat-card.completed { border-left-color: var(--secondary); }
        .stat-card.quizzes { border-left-color: var(--warning); }

        .card {
            border: none;
            border-radius: 12px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            transition: all 0.3s;
        }

        .card:hover {
            box-shadow: 0 8px 25px rgba(0,0,0,0.1);
        }

        .progress {
            height: 8px;
            border-radius: 10px;
        }

        .course-card {
            transition: all 0.3s;
        }

        .course-card:hover {
            transform: translateY(-5px);
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary), #224abe);
            border: none;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(78, 115, 223, 0.4);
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
                        <a class="nav-link text-white active" href="${pageContext.request.contextPath}/student/dashboard">
                            <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/student/courses">
                            <i class="fas fa-book me-2"></i>Mening Kurslarim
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
            <!-- Header -->
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h1 class="h3 mb-1 text-gray-800">Dashboard</h1>
                    <p class="text-muted">Xush kelibsiz, ${currentUser.firstName}! Bugun nima o'rganmoqchisiz?</p>
                </div>
                <div class="btn-toolbar">
                    <span class="badge bg-primary fs-6">Talaba</span>
                </div>
            </div>

            <!-- Stats Cards -->
            <div class="row mb-4">
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card courses h-100">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                        Faol Kurslar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${enrollments.size()}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-book fa-2x text-primary"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card completed h-100">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                        Tamomlangan</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">
                                        <c:set var="completed" value="0" />
                                        <c:forEach var="enrollment" items="${enrollments}">
                                            <c:if test="${enrollment.progress == 100}">
                                                <c:set var="completed" value="${completed + 1}" />
                                            </c:if>
                                        </c:forEach>
                                        ${completed}
                                    </div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-check-circle fa-2x text-success"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card quizzes h-100">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">
                                        Topshirilgan Testlar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">
                                        ${quizResults.size()}
                                    </div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-question-circle fa-2x text-warning"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card stat-card h-100" style="border-left-color: var(--accent);">
                        <div class="card-body">
                            <div class="row align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-info text-uppercase mb-1">
                                        O'rtacha Reyting</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">
                                        <c:choose>
                                            <c:when test="${not empty quizResults && quizResults.size() > 0}">
                                                <c:set var="totalScore" value="0" />
                                                <c:forEach var="result" items="${quizResults}">
                                                    <c:set var="totalScore" value="${totalScore + (result.score / result.totalQuestions * 100)}" />
                                                </c:forEach>
                                                ${(totalScore / quizResults.size())}%
                                            </c:when>
                                            <c:otherwise>0%</c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-star fa-2x text-info"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                <!-- Mening Kurslarim -->
                <div class="col-lg-8">
                    <div class="card shadow mb-4">
                        <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                            <h6 class="m-0 font-weight-bold text-primary">
                                <i class="fas fa-book me-2"></i>Mening Kurslarim
                            </h6>
                            <a href="${pageContext.request.contextPath}/student/courses" class="btn btn-sm btn-primary">
                                Barchasini Ko'rish
                            </a>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty enrollments}">
                                <div class="row">
                                    <c:forEach var="enrollment" items="${enrollments}" end="2">
                                        <div class="col-md-6 col-lg-4 mb-4">
                                            <div class="card course-card h-100">
                                                <c:if test="${not empty enrollment.course.thumbnail}">
                                                    <img src="${pageContext.request.contextPath}/uploads/thumbnails/${enrollment.course.thumbnail}"
                                                         class="card-img-top" alt="${enrollment.course.title}"
                                                         style="height: 140px; object-fit: cover;">
                                                </c:if>
                                                <div class="card-body">
                                                    <h6 class="card-title">${enrollment.course.title}</h6>
                                                    <p class="card-text small text-muted">
                                                            ${enrollment.course.teacher.firstName} ${enrollment.course.teacher.lastName}
                                                    </p>
                                                    <div class="progress mb-2">
                                                        <div class="progress-bar bg-success"
                                                             role="progressbar"
                                                             style="width: ${enrollment.progress}%"
                                                             aria-valuenow="${enrollment.progress}"
                                                             aria-valuemin="0"
                                                             aria-valuemax="100">
                                                        </div>
                                                    </div>
                                                    <div class="d-flex justify-content-between small text-muted mb-3">
                                                        <span>${enrollment.progress}% tamomlandi</span>
                                                        <span>${enrollment.enrolledAt}</span>
                                                    </div>
                                                    <a href="${pageContext.request.contextPath}/student/course-detail?id=${enrollment.course.id}"
                                                       class="btn btn-outline-primary btn-sm w-100">
                                                        Davom etish
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:if>
                            <c:if test="${empty enrollments}">
                                <div class="text-center py-5">
                                    <i class="fas fa-book-open fa-3x text-muted mb-3"></i>
                                    <h5>Hozircha kurslar mavjud emas</h5>
                                    <p class="text-muted">Birinchi kursingizga yoziling va o'rganishni boshlang</p>
                                    <a href="#available-courses" class="btn btn-primary">Mavjud Kurslarni Ko'rish</a>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>

                <!-- So'nggi Test Natijalari -->
                <div class="col-lg-4">
                    <div class="card shadow">
                        <div class="card-header bg-white py-3">
                            <h6 class="m-0 font-weight-bold text-warning">
                                <i class="fas fa-chart-bar me-2"></i>So'nggi Test Natijalari
                            </h6>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty quizResults}">
                                <div class="list-group list-group-flush">
                                    <c:forEach var="result" items="${quizResults}" end="3">
                                        <div class="list-group-item px-0">
                                            <div class="d-flex justify-content-between align-items-center">
                                                <div>
                                                    <h6 class="mb-1 small">${result.quiz.title}</h6>
                                                    <small class="text-muted">${result.quiz.course.title}</small>
                                                </div>
                                                <span class="badge
                                                    <c:choose>
                                                        <c:when test="${(result.score / result.totalQuestions) >= 0.8}">bg-success</c:when>
                                                        <c:when test="${(result.score / result.totalQuestions) >= 0.6}">bg-warning</c:when>
                                                        <c:otherwise>bg-danger</c:otherwise>
                                                    </c:choose>">
                                                    ${result.score}/${result.totalQuestions}
                                                </span>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                                <div class="text-center mt-3">
                                    <a href="${pageContext.request.contextPath}/student/quiz-results" class="btn btn-outline-warning btn-sm">
                                        Barcha Natijalarni Ko'rish
                                    </a>
                                </div>
                            </c:if>
                            <c:if test="${empty quizResults}">
                                <div class="text-center py-4">
                                    <i class="fas fa-chart-bar fa-2x text-muted mb-3"></i>
                                    <p class="text-muted small">Hozircha test natijalari mavjud emas</p>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Mavjud Kurslar -->
            <div id="available-courses" class="row mt-4">
                <div class="col-12">
                    <div class="card shadow">
                        <div class="card-header bg-white py-3">
                            <h6 class="m-0 font-weight-bold text-primary">
                                <i class="fas fa-rocket me-2"></i>Mavjud Kurslar
                            </h6>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <c:forEach var="course" items="${availableCourses}" end="4">
                                    <div class="col-md-6 col-lg-3 mb-4">
                                        <div class="card course-card h-100">
                                            <c:if test="${not empty course.thumbnail}">
                                                <img src="${pageContext.request.contextPath}/uploads/thumbnails/${course.thumbnail}"
                                                     class="card-img-top" alt="${course.title}"
                                                     style="height: 140px; object-fit: cover;">
                                            </c:if>
                                            <div class="card-body">
                                                <h6 class="card-title">${course.title}</h6>
                                                <p class="card-text small text-muted">
                                                        ${course.teacher.firstName} ${course.teacher.lastName}
                                                </p>
                                                <div class="d-flex justify-content-between align-items-center mb-3">
                                                    <span class="badge bg-primary">${course.category}</span>
                                                    <strong class="text-success">$${course.price}</strong>
                                                </div>
                                                <form action="${pageContext.request.contextPath}/student/courses" method="post" class="d-inline w-100">
                                                    <input type="hidden" name="action" value="enroll">
                                                    <input type="hidden" name="courseId" value="${course.id}">
                                                    <button type="submit" class="btn btn-success btn-sm w-100">
                                                        <i class="fas fa-plus me-1"></i>Yozilish
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                            <div class="text-center mt-3">
                                <a href="#" class="btn btn-outline-primary">Barcha Kurslarni Ko'rish</a>
                            </div>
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