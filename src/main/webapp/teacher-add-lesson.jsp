<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yangi Dars Qo'shish</title>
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
                    <li class="nav-item"><a class="nav-link text-white active" href="#">Yangi Dars</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Yangi Dars Qo'shish</h2>
                <a href="/teacher/courses" class="btn btn-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Kurslarga qaytish
                </a>
            </div>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show">
                    Dars qo'shishda xatolik yuz berdi
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row">
                <div class="col-lg-8">
                    <div class="card shadow">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0">"${course.title}" kursiga yangi dars</h5>
                        </div>
                        <div class="card-body">
                            <form action="/teacher/add-lesson" method="post" enctype="multipart/form-data">
                                <input type="hidden" name="action" value="add-lesson">
                                <input type="hidden" name="courseId" value="${course.id}">

                                <div class="mb-3">
                                    <label for="title" class="form-label">Dars Nomi *</label>
                                    <input type="text" class="form-control" id="title" name="title" required>
                                </div>

                                <div class="mb-3">
                                    <label for="content" class="form-label">Dars Matni</label>
                                    <textarea class="form-control" id="content" name="content" rows="6" placeholder="Darsning batafsil tavsifi..."></textarea>
                                </div>

                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="orderNumber" class="form-label">Dars Tartibi *</label>
                                        <input type="number" class="form-control" id="orderNumber" name="orderNumber" min="1" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="duration" class="form-label">Davomiylik (daqiqa) *</label>
                                        <input type="number" class="form-control" id="duration" name="duration" min="1" required>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="video" class="form-label">Video Fayl</label>
                                    <input type="file" class="form-control" id="video" name="video" accept="video/*">
                                    <div class="form-text">Qo'llab-quvvatlanadigan formatlar: MP4, AVI, MOV. Maksimal hajm: 100MB</div>
                                </div>

                                <div class="mb-3">
                                    <label for="attachment" class="form-label">Qo'shimcha Materiallar</label>
                                    <input type="file" class="form-control" id="attachment" name="attachment">
                                    <div class="form-text">PDF, Word, PowerPoint yoki boshqa fayllar</div>
                                </div>

                                <div class="text-center mt-4">
                                    <button type="submit" class="btn btn-success btn-lg">
                                        <i class="fas fa-save me-2"></i>Darsni Saqlash
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card">
                        <div class="card-header bg-info text-white">
                            <h6 class="mb-0">Kurs Ma'lumotlari</h6>
                        </div>
                        <div class="card-body">
                            <h6>${course.title}</h6>
                            <p class="small text-muted">${course.description}</p>
                            <div class="d-flex justify-content-between small">
                                <span>Kategoriya:</span>
                                <strong>${course.category}</strong>
                            </div>
                            <div class="d-flex justify-content-between small mt-2">
                                <span>Status:</span>
                                <span class="badge bg-${course.status == 'APPROVED' ? 'success' : 'warning'}">${course.status}</span>
                            </div>
                        </div>
                    </div>

                    <div class="card mt-3">
                        <div class="card-body">
                            <h6>Ko'rsatmalar</h6>
                            <ul class="small text-muted">
                                <li>Dars nomi va tartibini to'ldiring</li>
                                <li>Video yuklash ixtiyoriy</li>
                                <li>Materiallar talabalar uchun foydali bo'lsin</li>
                                <li>Darslar tartib bo'yicha ko'rsatiladi</li>
                            </ul>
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