<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test Natijalari</title>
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
                    <li class="nav-item"><a class="nav-link text-white active" href="#">Test Natijalari</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>"${quiz.title}" testi natijalari</h2>
                <a href="/teacher/quiz/manage?courseId=${quiz.course.id}" class="btn btn-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Testlarga qaytish
                </a>
            </div>

            <div class="card shadow mb-4">
                <div class="card-header bg-info text-white">
                    <h5 class="mb-0">Test ma'lumotlari</h5>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-4">
                            <strong>Test nomi:</strong> ${quiz.title}
                        </div>
                        <div class="col-md-4">
                            <strong>Savollar soni:</strong> ${quiz.questions.size()}
                        </div>
                        <div class="col-md-4">
                            <strong>Maksimal ball:</strong>
                            <c:set var="totalPoints" value="0" />
                            <c:forEach var="question" items="${quiz.questions}">
                                <c:set var="totalPoints" value="${totalPoints + question.points}" />
                            </c:forEach>
                            ${totalPoints}
                        </div>
                    </div>
                </div>
            </div>

            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Talabalar natijalari</h5>
                </div>
                <div class="card-body">
                    <c:if test="${not empty results}">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Talaba</th>
                                    <th>Ball</th>
                                    <th>To'g'ri javoblar</th>
                                    <th>Foiz</th>
                                    <th>Vaqt</th>
                                    <th>Topshirilgan sana</th>
                                    <th>Baholash</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="result" items="${results}" varStatus="status">
                                    <tr>
                                        <td>${status.index + 1}</td>
                                        <td>${result.student.firstName} ${result.student.lastName}</td>
                                        <td>
                                            <span class="badge bg-${result.score >= totalPoints * 0.8 ? 'success' : result.score >= totalPoints * 0.6 ? 'warning' : 'danger'}">
                                                ${result.score} / ${totalPoints}
                                            </span>
                                        </td>
                                        <td>${result.correctAnswers} / ${result.totalQuestions}</td>
                                        <td>
                                            <c:set var="percentage" value="${(result.score / totalPoints) * 100}" />
                                            <c:choose>
                                                <c:when test="${percentage >= 80}">
                                                    <span class="text-success fw-bold">${percentage}%</span>
                                                </c:when>
                                                <c:when test="${percentage >= 60}">
                                                    <span class="text-warning fw-bold">${percentage}%</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-danger fw-bold">${percentage}%</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>${result.timeSpent} soniya</td>
                                        <td>${result.completedAt}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${percentage >= 80}">
                                                    <span class="badge bg-success">A'lo</span>
                                                </c:when>
                                                <c:when test="${percentage >= 70}">
                                                    <span class="badge bg-primary">Yaxshi</span>
                                                </c:when>
                                                <c:when test="${percentage >= 60}">
                                                    <span class="badge bg-warning">Qoniqarli</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-danger">Qoniqarsiz</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty results}">
                        <div class="text-center py-4">
                            <i class="fas fa-chart-bar fa-3x text-muted mb-3"></i>
                            <h5>Hozircha test natijalari mavjud emas</h5>
                            <p>Talabalar testni topshirgandan so'ng natijalar shu yerda ko'rinadi</p>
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