<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Masofaviy Ta'lim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .sidebar {
            min-height: 100vh;
            background: #4e73df;
            background: linear-gradient(180deg, #4e73df 10%, #224abe 100%);
        }
        .sidebar .nav-link {
            color: rgba(255, 255, 255, 0.8);
            padding: 1rem;
        }
        .sidebar .nav-link:hover {
            color: #fff;
        }
        .sidebar .nav-link.active {
            color: #fff;
            background: rgba(255, 255, 255, 0.1);
        }
        .stat-card {
            border-left: 4px solid #4e73df;
        }
    </style>
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse">
            <div class="position-sticky pt-3">
                <div class="text-center text-white mb-4">
                    <h4><i class="fas fa-graduation-cap me-2"></i>Masofaviy Ta'lim</h4>
                    <small>Admin Panel</small>
                </div>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/admin/dashboard">
                            <i class="fas fa-tachometer-alt me-2"></i>Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/users">
                            <i class="fas fa-users me-2"></i>Foydalanuvchilar
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/courses">
                            <i class="fas fa-book me-2"></i>Kurslar
                            <c:if test="${pendingCourses > 0}">
                                <span class="badge bg-danger ms-2">${pendingCourses}</span>
                            </c:if>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/statistics">
                            <i class="fas fa-chart-bar me-2"></i>Statistika
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/login?action=logout">
                            <i class="fas fa-sign-out-alt me-2"></i>Chiqish
                        </a>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Main content -->
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                <h1 class="h2">Dashboard</h1>
                <div class="btn-toolbar mb-2 mb-md-0">
                    <span class="text-muted">Salom, ${currentUser.firstName}!</span>
                </div>
            </div>

            <!-- Stats Cards -->
            <div class="row">
                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card border-left-primary shadow h-100 py-2">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                        Jami Foydalanuvchilar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${totalUsers}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-users fa-2x text-gray-300"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card border-left-success shadow h-100 py-2">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                        O'qituvchilar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${totalTeachers}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-chalkboard-teacher fa-2x text-gray-300"></i>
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
                                        Talabalar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${totalStudents}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-user-graduate fa-2x text-gray-300"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-xl-3 col-md-6 mb-4">
                    <div class="card border-left-warning shadow h-100 py-2">
                        <div class="card-body">
                            <div class="row no-gutters align-items-center">
                                <div class="col mr-2">
                                    <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">
                                        Kutayotgan Kurslar</div>
                                    <div class="h5 mb-0 font-weight-bold text-gray-800">${pendingCourses}</div>
                                </div>
                                <div class="col-auto">
                                    <i class="fas fa-clock fa-2x text-gray-300"></i>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="row">
                <div class="col-12">
                    <div class="card shadow mb-4">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">Tezkor Harakatlar</h6>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <a href="${pageContext.request.contextPath}/admin/users" class="btn btn-primary btn-block">
                                        <i class="fas fa-users me-2"></i>Foydalanuvchilarni Boshqarish
                                    </a>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <a href="${pageContext.request.contextPath}/admin/courses" class="btn btn-warning btn-block">
                                        <i class="fas fa-book me-2"></i>Kurslarni Tasdiqlash
                                        <c:if test="${pendingCourses > 0}">
                                            <span class="badge bg-danger ms-1">${pendingCourses}</span>
                                        </c:if>
                                    </a>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <a href="${pageContext.request.contextPath}/admin/statistics" class="btn btn-info btn-block">
                                        <i class="fas fa-chart-bar me-2"></i>Statistika
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Talabalar reytingi - Dashboardga qo'shish -->
            <div class="row mt-4">
                <div class="col-12">
                    <div class="card shadow">
                        <div class="card-header bg-info text-white d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">Top Talabalar Reytingi</h5>
                            <a href="${pageContext.request.contextPath}/admin/statistics" class="btn btn-light btn-sm">
                                Barchasini Ko'rish
                            </a>
                        </div>
                        <div class="card-body">
                            <c:if test="${not empty studentStats}">
                                <div class="table-responsive">
                                    <table class="table table-sm">
                                        <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Talaba</th>
                                            <th>Testlar</th>
                                            <th>To'g'ri Javoblar</th>
                                            <th>O'rtacha Ball</th>
                                            <th>Reyting</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="stats" items="${studentStats}" end="5" varStatus="status">
                                            <tr>
                                                <td>${status.index + 1}</td>
                                                <td>${stats.student.firstName} ${stats.student.lastName}</td>
                                                <td>${stats.totalTests}</td>
                                                <td>${stats.totalCorrectAnswers}/${stats.totalQuestions}</td>
                                                <td><fmt:formatNumber value="${stats.averageScore}" pattern="#.##"/></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${status.index == 0}">
                                                            <span class="badge bg-warning">1-o'rin</span>
                                                        </c:when>
                                                        <c:when test="${status.index == 1}">
                                                            <span class="badge bg-secondary">2-o'rin</span>
                                                        </c:when>
                                                        <c:when test="${status.index == 2}">
                                                            <span class="badge bg-danger">3-o'rin</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-primary">${status.index + 1}-o'rin</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </c:if>
                            <c:if test="${empty studentStats}">
                                <div class="text-center py-4">
                                    <i class="fas fa-chart-bar fa-3x text-muted mb-3"></i>
                                    <h5>Hozircha statistika mavjud emas</h5>
                                    <p>Talabalar test topshirgandan so'ng reyting shu yerda ko'rinadi</p>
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