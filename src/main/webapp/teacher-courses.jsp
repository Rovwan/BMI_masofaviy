<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mening Kurslarim</title>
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
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item"><a class="nav-link text-white" href="/teacher/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link text-white active" href="/teacher/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/teacher/create-course">Yangi Kurs</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Mening Kurslarim</h2>
                <a href="/teacher/create-course" class="btn btn-success">
                    <i class="fas fa-plus me-2"></i>Yangi Kurs
                </a>
            </div>

            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show">
                    <c:choose>
                        <c:when test="${param.success == 'created'}">Kurs muvaffaqiyatli yaratildi!</c:when>
                        <c:when test="${param.success == 'lesson_added'}">Dars muvaffaqiyatli qo'shildi!</c:when>
                    </c:choose>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row">
                <c:forEach var="course" items="${courses}">
                    <div class="col-lg-4 col-md-6 mb-4">
                        <div class="card h-100 shadow">
                            <c:if test="${not empty course.thumbnail}">
                                <img src="/uploads/thumbnails/${course.thumbnail}" class="card-img-top" alt="${course.title}" style="height: 200px; object-fit: cover;">
                            </c:if>
                            <div class="card-body">
                                <h5 class="card-title">${course.title}</h5>
                                <p class="card-text text-muted small">
                                        ${course.description.length() > 100 ? course.description.substring(0, 100) + '...' : course.description}
                                </p>
                                <div class="mb-2">
                                    <span class="badge bg-primary">${course.category}</span>
                                    <span class="badge bg-${course.status == 'APPROVED' ? 'success' : course.status == 'PENDING' ? 'warning' : 'danger'} float-end">
                                            ${course.status}
                                    </span>
                                </div>
                                <div class="d-flex justify-content-between text-muted small">
                                    <span><i class="fas fa-users me-1"></i> ${course.enrollments.size()} talaba</span>
                                    <span><i class="fas fa-dollar-sign me-1"></i> ${course.price}</span>
                                </div>
                            </div>
                            <div class="card-footer">
                                <div class="btn-group w-100">
                                    <a href="/teacher/add-lesson?courseId=${course.id}" class="btn btn-outline-primary btn-sm">
                                        <i class="fas fa-plus me-1"></i>Dars
                                    </a>
                                    <a href="/teacher/quiz/create?courseId=${course.id}" class="btn btn-outline-info btn-sm">
                                        <i class="fas fa-question me-1"></i>Test
                                    </a>
                                    <a href="/teacher/quiz/manage?courseId=${course.id}" class="btn btn-outline-warning btn-sm">
                                        <i class="fas fa-list me-1"></i>Testlar
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <c:if test="${empty courses}">
                <div class="text-center py-5">
                    <i class="fas fa-book fa-3x text-muted mb-3"></i>
                    <h4>Hozircha kurslar mavjud emas</h4>
                    <p>Birinchi kursingizni yarating va talabalaringizni qabul qila boshlang</p>
                    <a href="/teacher/create-course" class="btn btn-success btn-lg">Yangi Kurs Yaratish</a>
                </div>
            </c:if>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>