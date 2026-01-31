<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Statistika - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse" style="background: #4e73df; min-height: 100vh;">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <h4><i class="fas fa-graduation-cap me-2"></i>Admin Panel</h4>
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/users">Foydalanuvchilar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/admin/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white active" href="${pageContext.request.contextPath}/admin/statistics">Statistika</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Talabalar Statistikasi</h2>
                <div class="btn-group">
                    <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Dashboard
                    </a>
                </div>
            </div>

            <!-- Umumiy statistika -->
            <div class="row mb-4">
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card border-left-primary shadow h-100 py-2">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                        Jami Talabalar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${totalStudents}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-users fa-2x text-gray-300"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Talabalar reytingi -->
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Talabalar Reytingi</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped">
                            <thead>
                            <tr>
                                <th>#</th>
                                <th>Talaba</th>
                                <th>Testlar Soni</th>
                                <th>To'g'ri Javoblar</th>
                                <th>Umumiy Savollar</th>
                                <th>O'rtacha Ball</th>
                                <th>Muvaffaqiyat Foizi</th>
                                <th>Reyting</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="stats" items="${studentStats}" varStatus="status">
                                <tr>
                                    <td>${status.index + 1}</td>
                                    <td>
                                        <strong>${stats.student.firstName} ${stats.student.lastName}</strong><br>
                                        <small class="text-muted">${stats.student.email}</small>
                                    </td>
                                    <td>
                                        <span class="badge bg-info">${stats.totalTests}</span>
                                    </td>
                                    <td>
                                        <span class="badge bg-success">${stats.totalCorrectAnswers}</span>
                                    </td>
                                    <td>
                                        <span class="badge bg-secondary">${stats.totalQuestions}</span>
                                    </td>
                                    <td>
                                        <span class="fw-bold text-primary">
                                            <fmt:formatNumber value="${stats.averageScore}" pattern="#.##"/>
                                        </span>
                                    </td>
                                    <td>
                                        <div class="progress" style="height: 20px;">
                                            <div class="progress-bar
                                                <c:choose>
                                                    <c:when test="${stats.successRate >= 80}">bg-success</c:when>
                                                    <c:when test="${stats.successRate >= 60}">bg-warning</c:when>
                                                    <c:otherwise>bg-danger</c:otherwise>
                                                </c:choose>"
                                                 role="progressbar"
                                                 style="width: ${stats.successRate}%"
                                                 aria-valuenow="${stats.successRate}"
                                                 aria-valuemin="0"
                                                 aria-valuemax="100">
                                                <fmt:formatNumber value="${stats.successRate}" pattern="#.##"/>%
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${status.index == 0}">
                                                <span class="badge bg-warning"><i class="fas fa-trophy me-1"></i>1-o'rin</span>
                                            </c:when>
                                            <c:when test="${status.index == 1}">
                                                <span class="badge bg-secondary"><i class="fas fa-medal me-1"></i>2-o'rin</span>
                                            </c:when>
                                            <c:when test="${status.index == 2}">
                                                <span class="badge bg-danger"><i class="fas fa-award me-1"></i>3-o'rin</span>
                                            </c:when>
                                            <c:when test="${status.index < 10}">
                                                <span class="badge bg-primary">${status.index + 1}-o'rin</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-light text-dark">${status.index + 1}-o'rin</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>