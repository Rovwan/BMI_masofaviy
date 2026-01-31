<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Testlarni Boshqarish</title>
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
                    <li class="nav-item"><a class="nav-link text-white" href="/teacher/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/teacher/create-course">Yangi Kurs</a></li>
                    <li class="nav-item"><a class="nav-link text-white active" href="#">Testlar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>"${course.title}" kursi testlari</h2>
                <div>
                    <a href="/teacher/quiz/create?courseId=${course.id}" class="btn btn-success">
                        <i class="fas fa-plus me-2"></i>Yangi Test
                    </a>
                    <a href="/teacher/courses" class="btn btn-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Kurslarga qaytish
                    </a>
                </div>
            </div>

            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show">
                    Test muvaffaqiyatli yaratildi!
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="card shadow">
                <div class="card-body">
                    <c:if test="${not empty quizzes}">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                <tr>
                                    <th>Test Nomi</th>
                                    <th>Tavsif</th>
                                    <th>Vaqt Cheklovi</th>
                                    <th>Urinishlar</th>
                                    <th>Savollar</th>
                                    <th>Yaratilgan sana</th>
                                    <th>Harakatlar</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="quiz" items="${quizzes}">
                                    <tr>
                                        <td>${quiz.title}</td>
                                        <td>${quiz.description}</td>
                                        <td>${quiz.timeLimit} daqiqa</td>
                                        <td>${quiz.maxAttempts}</td>
                                        <td>${quiz.questions.size()}</td>
                                        <td>${quiz.createdAt}</td>
                                        <td>
                                            <a href="/teacher/quiz/results?quizId=${quiz.id}" class="btn btn-info btn-sm">
                                                <i class="fas fa-chart-bar me-1"></i>Natijalar
                                            </a>
                                            <a href="#" class="btn btn-warning btn-sm">
                                                <i class="fas fa-edit me-1"></i>Tahrir
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty quizzes}">
                        <div class="text-center py-5">
                            <i class="fas fa-question-circle fa-3x text-muted mb-3"></i>
                            <h4>Hozircha testlar mavjud emas</h4>
                            <p>Birinchi testingizni yarating</p>
                            <a href="/teacher/quiz/create?courseId=${course.id}" class="btn btn-success">Yangi Test Yaratish</a>
                        </div>
                    </c:if>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>