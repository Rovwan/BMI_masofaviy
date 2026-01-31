<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mening Test Natijalarim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse" style="background: #36b9cc; min-height: 100vh;">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <h4><i class="fas fa-user-graduate me-2"></i>Talaba Panel</h4>
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item"><a class="nav-link text-white" href="/student/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/student/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white active" href="/student/quiz/results">Test Natijalarim</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Mening Test Natijalarim</h2>
            </div>

            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show">
                    <c:choose>
                        <c:when test="${param.success == 'submitted'}">Test muvaffaqiyatli topshirildi!</c:when>
                    </c:choose>
                    <c:if test="${not empty param.score}">
                        Sizning balingiz: <strong>${param.score}</strong>
                    </c:if>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:if test="${not empty results}">
                <div class="row">
                    <c:forEach var="result" items="${results}">
                        <div class="col-md-6 col-lg-4 mb-4">
                            <div class="card h-100">
                                <div class="card-header bg-primary text-white">
                                    <h6 class="mb-0">${result.quiz.title}</h6>
                                    <small>${result.quiz.course.title}</small>
                                </div>
                                <div class="card-body">
                                    <div class="text-center mb-3">
                                        <c:set var="percentage" value="${(result.score / result.totalQuestions) * 100}" />
                                        <div class="progress" style="height: 20px;">
                                            <div class="progress-bar
                                                <c:choose>
                                                    <c:when test="${percentage >= 80}">bg-success</c:when>
                                                    <c:when test="${percentage >= 60}">bg-warning</c:when>
                                                    <c:otherwise>bg-danger</c:otherwise>
                                                </c:choose>"
                                                 role="progressbar"
                                                 style="width: ${percentage}%"
                                                 aria-valuenow="${percentage}"
                                                 aria-valuemin="0"
                                                 aria-valuemax="100">
                                                    ${percentage}%
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row text-center">
                                        <div class="col-6">
                                            <small class="text-muted">Ball</small>
                                            <div class="fw-bold text-primary">${result.score}</div>
                                        </div>
                                        <div class="col-6">
                                            <small class="text-muted">To'g'ri javoblar</small>
                                            <div class="fw-bold text-success">${result.correctAnswers}/${result.totalQuestions}</div>
                                        </div>
                                    </div>

                                    <div class="mt-3">
                                        <div class="d-flex justify-content-between small text-muted">
                                            <span>Vaqt:</span>
                                            <span>${result.timeSpent} soniya</span>
                                        </div>
                                        <div class="d-flex justify-content-between small text-muted">
                                            <span>Sana:</span>
                                            <span>${result.completedAt}</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="card-footer">
                                    <c:choose>
                                        <c:when test="${percentage >= 80}">
                                            <span class="badge bg-success w-100">A'lo</span>
                                        </c:when>
                                        <c:when test="${percentage >= 70}">
                                            <span class="badge bg-primary w-100">Yaxshi</span>
                                        </c:when>
                                        <c:when test="${percentage >= 60}">
                                            <span class="badge bg-warning w-100">Qoniqarli</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger w-100">Qoniqarsiz</span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:if>

            <c:if test="${empty results}">
                <div class="text-center py-5">
                    <i class="fas fa-clipboard-list fa-3x text-muted mb-3"></i>
                    <h4>Hozircha test natijalaringiz mavjud emas</h4>
                    <p>Test topshirganingizdan so'ng natijalar shu yerda ko'rinadi</p>
                    <a href="/student/courses" class="btn btn-primary">Kurslarga O'tish</a>
                </div>
            </c:if>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>