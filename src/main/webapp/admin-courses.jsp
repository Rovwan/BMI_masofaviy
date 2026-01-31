<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kurslar - Admin</title>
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
                    <li class="nav-item"><a class="nav-link text-white active" href="${pageContext.request.contextPath}/admin/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Kurslarni Boshqarish</h2>
            </div>

            <!-- Kutayotgan kurslar -->
            <div class="card shadow mb-4">
                <div class="card-header bg-warning text-dark">
                    <h5 class="mb-0">Kutayotgan Kurslar (${pendingCourses.size()})</h5>
                </div>
                <div class="card-body">
                    <c:if test="${not empty pendingCourses}">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                <tr>
                                    <th>Kurs Nomi</th>
                                    <th>O'qituvchi</th>
                                    <th>Kategoriya</th>
                                    <th>Narx</th>
                                    <th>Harakatlar</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="course" items="${pendingCourses}">
                                    <tr>
                                        <td>${course.title}</td>
                                        <td>${course.teacher.firstName} ${course.teacher.lastName}</td>
                                        <td>${course.category}</td>
                                        <td>$${course.price}</td>
                                        <td>
                                            <form action="${pageContext.request.contextPath}/admin/courses" method="post" style="display: inline;">
                                                <input type="hidden" name="action" value="approve-course">
                                                <input type="hidden" name="courseId" value="${course.id}">
                                                <button type="submit" class="btn btn-success btn-sm">Tasdiqlash</button>
                                            </form>
                                            <form action="${pageContext.request.contextPath}/admin/courses" method="post" style="display: inline;">
                                                <input type="hidden" name="action" value="reject-course">
                                                <input type="hidden" name="courseId" value="${course.id}">
                                                <button type="submit" class="btn btn-danger btn-sm">Rad etish</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                    <c:if test="${empty pendingCourses}">
                        <p class="text-muted">Hozircha kutayotgan kurslar yo'q.</p>
                    </c:if>
                </div>
            </div>

            <!-- Barcha kurslar -->
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h5 class="mb-0">Barcha Kurslar</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped">
                            <thead>
                            <tr>
                                <th>Kurs Nomi</th>
                                <th>O'qituvchi</th>
                                <th>Kategoriya</th>
                                <th>Narx</th>
                                <th>Status</th>
                                <th>Qo'shilgan sana</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:forEach var="course" items="${allCourses}">
                                <tr>
                                    <td>${course.title}</td>
                                    <td>${course.teacher.firstName} ${course.teacher.lastName}</td>
                                    <td>${course.category}</td>
                                    <td>$${course.price}</td>
                                    <td>
                                            <span class="badge bg-${course.status == 'APPROVED' ? 'success' : course.status == 'PENDING' ? 'warning' : 'danger'}">
                                                    ${course.status}
                                            </span>
                                    </td>
                                    <td>${course.createdAt}</td>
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