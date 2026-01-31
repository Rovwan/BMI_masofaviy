<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>O'qituvchi Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse" style="background: #1cc88a; min-height: 100vh;">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <h4><i class="fas fa-chalkboard-teacher me-2"></i>O'qituvchi Panel</h4>
                    <small>${currentUser.firstName} ${currentUser.lastName}</small>
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link active text-white" href="${pageContext.request.contextPath}/teacher/dashboard">
                            <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/teacher/courses">
                            <i class="fas fa-book me-2"></i>Mening Kurslarim
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/teacher/create-course">
                            <i class="fas fa-plus-circle me-2"></i>Yangi Kurs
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

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">Dashboard</h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <a href="${pageContext.request.contextPath}/teacher/create-course" class="btn btn-success">
                        <i class="fas fa-plus me-2"></i>Yangi Kurs
                    </a>
                </div>
            </div>

            <!-- Stats -->
            <div class="row">
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card border-left-success shadow h-100 py-2">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                        Jami Kurslar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${courses.size()}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-book fa-2x text-gray-300"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card border-left-info shadow h-100 py-2">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-info text-uppercase mb-1">
                                        Jami Talabalar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${totalStudents}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-user-graduate fa-2x text-gray-300"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Courses -->
            <div class="row">
                <div class="col-12">
                    <div class="card shadow mb-4">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">Mening Kurslarim</h6>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty courses}">
                                <div class="row">
                                    <c:forEach var="course" items="${courses}" end="3">
                                        <div class="col-md-6 col-lg-4 mb-4">
                                            <div class="card h-100">
                                                <c:if test="${not empty course.thumbnail}">
                                                    <img src="${pageContext.request.contextPath}/uploads/thumbnails/${course.thumbnail}"
                                                         class="card-img-top" alt="${course.title}"
                                                         style="height: 160px; object-fit: cover;">
                                                </c:if>
                                                <div class="card-body">
                                                    <h6 class="card-title">${course.title}</h6>
                                                    <p class="card-text small text-muted">
                                                            ${course.description.length() > 80 ? course.description.substring(0, 80) + '...' : course.description}
                                                    </p>
                                                    <div class="d-flex justify-content-between align-items-center">
                                                        <span class="badge bg-${course.status == 'APPROVED' ? 'success' : course.status == 'PENDING' ? 'warning' : 'danger'}">
                                                                ${course.status}
                                                        </span>
                                                        <small class="text-muted">
                                                            <c:choose>
                                                                <c:when test="${course.enrollments != null}">
                                                                    ${course.enrollments.size()} talaba
                                                                </c:when>
                                                                <c:otherwise>
                                                                    0 talaba
                                                                </c:otherwise>
                                                            </c:choose>
                                                        </small>
                                                    </div>
                                                </div>
                                                <div class="card-footer">
                                                    <a href="${pageContext.request.contextPath}/teacher/courses"
                                                       class="btn btn-sm btn-outline-primary w-100">
                                                        Batafsil
                                                    </a>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                                <div class="text-center mt-3">
                                    <a href="${pageContext.request.contextPath}/teacher/courses" class="btn btn-primary">Barcha Kurslarni Ko'rish</a>
                                </div>
                            </c:if>
                            <c:if test="${empty courses}">
                                <div class="text-center py-4">
                                    <i class="fas fa-book fa-3x text-muted mb-3"></i>
                                    <h5>Hozircha kurslar mavjud emas</h5>
                                    <p>Birinchi kursingizni yarating</p>
                                    <a href="${pageContext.request.contextPath}/teacher/create-course" class="btn btn-success">Yangi Kurs Yaratish</a>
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