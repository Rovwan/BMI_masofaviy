<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduPlatform - Masofaviy Ta'lim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4e73df;
            --secondary: #1cc88a;
            --accent: #36b9cc;
            --dark: #2e3a59;
            --light: #f8f9fc;
            --gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--light);
            line-height: 1.6;
            overflow-x: hidden;
        }

        /* Navigation */
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
            padding: 1rem 0;
            transition: all 0.3s ease;
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.8rem;
            color: var(--primary);
            display: flex;
            align-items: center;
        }

        .navbar-brand i {
            margin-right: 10px;
        }

        .nav-link {
            font-weight: 500;
            margin: 0 0.5rem;
            color: var(--dark) !important;
            transition: color 0.3s;
            position: relative;
        }

        .nav-link:hover {
            color: var(--primary) !important;
        }

        .nav-link::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--primary);
            transition: width 0.3s;
        }

        .nav-link:hover::after {
            width: 100%;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary), #224abe);
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(78, 115, 223, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(78, 115, 223, 0.4);
        }

        /* Hero Section */
        .hero-section {
            min-height: 80vh;
            background: linear-gradient(135deg, rgba(78, 115, 223, 0.9), rgba(34, 74, 190, 0.9)),
            url('https://images.unsplash.com/photo-1523050854058-8df90110c9f1?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            display: flex;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M11 18c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm48 25c3.866 0 7-3.134 7-7s-3.134-7-7-7-7 3.134-7 7 3.134 7 7 7zm-43-7c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm63 31c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM34 90c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zm56-76c1.657 0 3-1.343 3-3s-1.343-3-3-3-3 1.343-3 3 1.343 3 3 3zM12 86c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm28-65c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm23-11c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-6 60c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm29 22c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zM32 63c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm57-13c2.76 0 5-2.24 5-5s-2.24-5-5-5-5 2.24-5 5 2.24 5 5 5zm-9-21c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM60 91c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM35 41c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2zM12 60c1.105 0 2-.895 2-2s-.895-2-2-2-2 .895-2 2 .895 2 2 2z' fill='%23ffffff' fill-opacity='0.1' fill-rule='evenodd'/%3E%3C/svg%3E");
        }

        .hero-content {
            position: relative;
            z-index: 2;
        }

        .hero-title {
            font-weight: 800;
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            line-height: 1.2;
        }

        .hero-subtitle {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            opacity: 0.9;
            max-width: 600px;
        }

        .btn-hero {
            padding: 1rem 2rem;
            border-radius: 8px;
            font-weight: 600;
            font-size: 1.1rem;
            transition: all 0.3s;
        }

        .btn-light {
            background: white;
            color: var(--primary);
            box-shadow: 0 4px 15px rgba(255, 255, 255, 0.3);
        }

        .btn-light:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(255, 255, 255, 0.4);
        }

        /* Stats Section */
        .stats-section {
            background: var(--gradient);
            padding: 4rem 0;
            color: white;
            position: relative;
            z-index: 1;
        }

        .stats-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('https://images.unsplash.com/photo-1557804506-669a67965ba0?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80');
            background-size: cover;
            background-position: center;
            opacity: 0.1;
            z-index: -1;
        }

        .stat-item {
            text-align: center;
            padding: 1.5rem;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* Features Section */
        .features-section {
            padding: 6rem 0;
            background: white;
        }

        .feature-card {
            text-align: center;
            padding: 2rem 1.5rem;
            border-radius: 15px;
            transition: all 0.3s;
            height: 100%;
            border: 1px solid rgba(0,0,0,0.05);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: var(--gradient);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            color: white;
            font-size: 2rem;
        }

        /* Courses Section */
        .courses-section {
            padding: 6rem 0;
            background: var(--light);
        }

        .section-title {
            text-align: center;
            margin-bottom: 4rem;
        }

        .section-title h2 {
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 1rem;
        }

        .section-title p {
            color: #666;
            max-width: 600px;
            margin: 0 auto;
            font-size: 1.1rem;
        }

        .course-card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            transition: all 0.3s;
            margin-bottom: 2rem;
            height: 100%;
        }

        .course-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }

        .course-img {
            height: 200px;
            object-fit: cover;
            width: 100%;
        }

        .course-content {
            padding: 1.5rem;
        }

        .course-category {
            display: inline-block;
            background: rgba(78, 115, 223, 0.1);
            color: var(--primary);
            padding: 0.3rem 0.8rem;
            border-radius: 50px;
            font-size: 0.8rem;
            font-weight: 600;
            margin-bottom: 0.8rem;
        }

        .course-title {
            font-weight: 600;
            margin-bottom: 0.8rem;
            color: var(--dark);
        }

        .course-description {
            color: #666;
            margin-bottom: 1.5rem;
            font-size: 0.95rem;
        }

        .course-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: auto;
        }

        .course-price {
            font-weight: 700;
            font-size: 1.2rem;
            color: var(--secondary);
        }

        /* Testimonials */
        .testimonials-section {
            padding: 6rem 0;
            background: white;
        }

        .testimonial-card {
            background: var(--light);
            border-radius: 15px;
            padding: 2rem;
            margin: 1rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            position: relative;
        }

        .testimonial-card::before {
            content: '"';
            font-size: 4rem;
            color: var(--primary);
            opacity: 0.2;
            position: absolute;
            top: 10px;
            left: 20px;
        }

        .testimonial-text {
            font-style: italic;
            margin-bottom: 1.5rem;
            position: relative;
            z-index: 1;
        }

        .testimonial-author {
            display: flex;
            align-items: center;
        }

        .author-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            margin-right: 1rem;
            object-fit: cover;
        }

        /* Footer */
        footer {
            background: var(--dark);
            color: white;
            padding: 4rem 0 1rem;
        }

        .footer-logo {
            font-weight: 700;
            font-size: 1.8rem;
            margin-bottom: 1.5rem;
            display: inline-block;
        }

        .footer-links h5 {
            font-weight: 600;
            margin-bottom: 1.5rem;
            position: relative;
            padding-bottom: 0.8rem;
        }

        .footer-links h5::after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            width: 40px;
            height: 3px;
            background: var(--primary);
        }

        .footer-links ul {
            list-style: none;
            padding: 0;
        }

        .footer-links ul li {
            margin-bottom: 0.8rem;
        }

        .footer-links ul li a {
            color: #aaa;
            text-decoration: none;
            transition: all 0.3s;
        }

        .footer-links ul li a:hover {
            color: white;
            padding-left: 5px;
        }

        .social-links a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            margin-right: 10px;
            transition: all 0.3s;
            color: white;
        }

        .social-links a:hover {
            background: var(--primary);
            transform: translateY(-3px);
        }

        .footer-bottom {
            background: #1a2235;
            padding: 1.5rem 0;
            margin-top: 3rem;
        }

        /* Animations */
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .floating {
            animation: float 3s ease-in-out infinite;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .hero-subtitle {
                font-size: 1.1rem;
            }

            .navbar-collapse {
                background: white;
                padding: 1rem;
                border-radius: 10px;
                margin-top: 1rem;
                box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            }

            .stat-number {
                font-size: 2rem;
            }
        }

        /* User dropdown */
        .dropdown-menu {
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            border-radius: 10px;
        }

        .dropdown-item {
            padding: 0.7rem 1.5rem;
            transition: all 0.3s;
        }

        .dropdown-item:hover {
            background: rgba(78, 115, 223, 0.1);
            color: var(--primary);
        }
    </style>
</head>
<body>
<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-light fixed-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="fas fa-graduation-cap"></i>EduPlatform
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/">Bosh Sahifa</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#courses">Kurslar</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#features">Xususiyatlar</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#contact">Bog'lanish</a>
                </li>
            </ul>
            <ul class="navbar-nav">
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" role="button" data-bs-toggle="dropdown">
                                <div class="bg-primary rounded-circle d-flex align-items-center justify-content-center me-2" style="width: 32px; height: 32px;">
                                    <i class="fas fa-user text-white"></i>
                                </div>
                                    ${sessionScope.currentUser.firstName}
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end">
                                <c:if test="${sessionScope.currentUser.admin}">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/admin/dashboard">
                                        <i class="fas fa-cog me-2"></i>Admin Panel
                                    </a></li>
                                </c:if>
                                <c:if test="${sessionScope.currentUser.teacher}">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/teacher/dashboard">
                                        <i class="fas fa-chalkboard-teacher me-2"></i>O'qituvchi Panel
                                    </a></li>
                                </c:if>
                                <c:if test="${sessionScope.currentUser.student}">
                                    <li><a class="dropdown-item" href="${pageContext.request.contextPath}/student/dashboard">
                                        <i class="fas fa-user-graduate me-2"></i>Talaba Panel
                                    </a></li>
                                </c:if>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/login?action=logout">
                                    <i class="fas fa-sign-out-alt me-2"></i>Chiqish
                                </a></li>
                            </ul>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login">
                                <i class="fas fa-sign-in-alt me-1"></i>Kirish
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-primary ms-2" href="${pageContext.request.contextPath}/register">
                                <i class="fas fa-user-plus me-1"></i>Ro'yxatdan o'tish
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero-section" style="margin-top: 76px;">
    <div class="container">
        <div class="hero-content">
            <h1 class="hero-title">Masofaviy Ta'limning <span class="text-warning">Yangi Davri</span></h1>
            <p class="hero-subtitle">Har qanday joydan, har qanday vaqtda o'rganing. Sifatli ta'lim endi sizning qo'lingizda. Dunyoning istalgan nuqtasidan eng yaxshi o'qituvchilar bilan bog'laning.</p>
            <c:if test="${empty sessionScope.currentUser}">
                <a href="${pageContext.request.contextPath}/register" class="btn btn-light btn-hero">
                    <i class="fas fa-rocket me-2"></i>Boshlash
                </a>
            </c:if>
        </div>
    </div>
</section>

<!-- Stats Section -->
<section class="stats-section">
    <div class="container">
        <div class="row text-center">
            <div class="col-md-3 col-6">
                <div class="stat-item floating">
                    <div class="stat-number">500+</div>
                    <div class="stat-label">Kurslar</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-item floating" style="animation-delay: 0.5s;">
                    <div class="stat-number">10K+</div>
                    <div class="stat-label">O'quvchilar</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-item floating" style="animation-delay: 1s;">
                    <div class="stat-number">50+</div>
                    <div class="stat-label">O'qituvchilar</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-item floating" style="animation-delay: 1.5s;">
                    <div class="stat-number">98%</div>
                    <div class="stat-label">Muvaffaqiyat Darajasi</div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features Section -->
<section id="features" class="features-section">
    <div class="container">
        <div class="section-title">
            <h2>Nega Bizni Tanlashadi?</h2>
            <p>Platformamizning asosiy afzalliklari bilan tanishing</p>
        </div>
        <div class="row">
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-laptop"></i>
                    </div>
                    <h4>Har qanday qurilmada</h4>
                    <p>Kompyuter, planshet yoki telefonda - barcha qurilmalarda mukammal ishlaydi</p>
                </div>
            </div>
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h4>O'zingizga qulay vaqt</h4>
                    <p>Kun istalgan vaqtida o'rganing, o'z tezligingizda oldinga siljang</p>
                </div>
            </div>
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-certificate"></i>
                    </div>
                    <h4>Sertifikatlar</h4>
                    <p>Kurslarni muvaffaqiyatli tugatgandan so'ng rasmiy sertifikat oling</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Courses Section -->
<section id="courses" class="courses-section">
    <div class="container">
        <div class="section-title">
            <h2>Mashhur Kurslar</h2>
            <p>Eng so'nggi va eng yaxshi kurslarimiz bilan tanishing</p>
        </div>
        <div class="row">
            <c:forEach var="course" items="${featuredCourses}" end="5">
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="card course-card h-100">
                        <c:if test="${not empty course.thumbnail}">
                            <img src="${pageContext.request.contextPath}/uploads/thumbnails/${course.thumbnail}"
                                 class="course-img" alt="${course.title}">
                        </c:if>
                        <c:if test="${empty course.thumbnail}">
                            <div class="course-img bg-primary d-flex align-items-center justify-content-center">
                                <i class="fas fa-book fa-3x text-white"></i>
                            </div>
                        </c:if>
                        <div class="course-content">
                            <span class="course-category">${course.category}</span>
                            <h5 class="course-title">${course.title}</h5>
                            <p class="course-description">
                                <c:choose>
                                    <c:when test="${not empty course.description && course.description.length() > 100}">
                                        ${course.description.substring(0, 100)}...
                                    </c:when>
                                    <c:otherwise>
                                        ${course.description}
                                    </c:otherwise>
                                </c:choose>
                            </p>
                            <div class="course-meta">
                                <div class="course-price">$${course.price}</div>
                                <div class="text-muted small">
                                    <i class="fas fa-user-tie me-1"></i>
                                        ${course.teacher.firstName} ${course.teacher.lastName}
                                </div>
                            </div>
                        </div>
                        <div class="card-footer bg-white border-0">
                            <c:choose>
                                <c:when test="${not empty sessionScope.currentUser && sessionScope.currentUser.student}">
                                    <a href="${pageContext.request.contextPath}/student/course-detail?id=${course.id}"
                                       class="btn btn-primary w-100">Ko'rish</a>
                                </c:when>
                                <c:otherwise>
                                    <a href="${pageContext.request.contextPath}/login"
                                       class="btn btn-outline-primary w-100">Ko'rish uchun kiring</a>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</section>

<!-- Testimonials Section -->
<section class="testimonials-section">
    <div class="container">
        <div class="section-title">
            <h2>O'quvchilarimizning Fikrlari</h2>
            <p>Platformamiz haqida nima deyishadi</p>
        </div>
        <div class="row">
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="testimonial-card">
                    <p class="testimonial-text">"Bu platforma mening karyeramni butunlay o'zgartirdi. Ajoyib o'qituvchilar va qulay interfeys!"</p>
                    <div class="testimonial-author">
                        <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=100&q=80"
                             alt="User" class="author-avatar">
                        <div>
                            <h6>Dilnoza Xolmatova</h6>
                            <small>Dasturchi</small>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="testimonial-card">
                    <p class="testimonial-text">"Ish vaqtimda ham o'qish imkoniyati bergani uchun minnatdorman. Juda qulay va samarali!"</p>
                    <div class="testimonial-author">
                        <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=100&q=80"
                             alt="User" class="author-avatar">
                        <div>
                            <h6>Javohir Ismoilov</h6>
                            <small>Dizayner</small>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="testimonial-card">
                    <p class="testimonial-text">"Sifatli kontent va qo'llab-quvvatlovchi jamoaga ega eng yaxshi onlayn platforma!"</p>
                    <div class="testimonial-author">
                        <img src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&auto=format&fit=crop&w=100&q=80"
                             alt="User" class="author-avatar">
                        <div>
                            <h6>Madina Karimova</h6>
                            <small>Marketing Menejeri</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer id="contact">
    <div class="container">
        <div class="row">
            <div class="col-lg-4 col-md-6 mb-4">
                <a href="${pageContext.request.contextPath}/" class="footer-logo">
                    <i class="fas fa-graduation-cap me-2"></i>EduPlatform
                </a>
                <p class="mb-4">Biz eng yaxshi sifatli onlayn ta'lim platformasini taklif qilamiz. O'quvchilarimizning muvaffaqiyati - bu bizning muvaffaqiyatimiz.</p>
                <div class="social-links">
                    <a href="#"><i class="fab fa-telegram"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-youtube"></i></a>
                    <a href="#"><i class="fab fa-facebook"></i></a>
                </div>
            </div>
            <div class="col-lg-2 col-md-6 mb-4 footer-links">
                <h5>Tez Havolalar</h5>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/">Bosh Sahifa</a></li>
                    <li><a href="#courses">Kurslar</a></li>
                    <li><a href="#features">Xususiyatlar</a></li>
                    <li><a href="#contact">Bog'lanish</a></li>
                </ul>
            </div>
            <div class="col-lg-3 col-md-6 mb-4 footer-links">
                <h5>Kurs Kategoriyalari</h5>
                <ul>
                    <li><a href="#">Dasturlash</a></li>
                    <li><a href="#">Dizayn</a></li>
                    <li><a href="#">Marketing</a></li>
                    <li><a href="#">Biznes</a></li>
                    <li><a href="#">Shaxsiy Rivojlanish</a></li>
                </ul>
            </div>
            <div class="col-lg-3 col-md-6 mb-4 footer-links">
                <h5>Bog'lanish</h5>
                <ul>
                    <li><i class="fas fa-map-marker-alt me-2"></i> Toshkent sh., Yunusobod t.</li>
                    <li><i class="fas fa-phone me-2"></i> +998 71 123 45 67</li>
                    <li><i class="fas fa-envelope me-2"></i> info@eduplatform.uz</li>
                </ul>
            </div>
        </div>
    </div>
    <div class="footer-bottom">
        <div class="container">
            <div class="row">
                <div class="col-md-6">
                    <p>&copy; 2024 EduPlatform. Barcha huquqlar himoyalangan.</p>
                </div>
                <div class="col-md-6 text-md-end">
                    <a href="#" class="text-white me-3">Maxfiylik Siyosati</a>
                    <a href="#" class="text-white">Foydalanish Shartlari</a>
                </div>
            </div>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Navbar scroll effect
    window.addEventListener('scroll', function() {
        const navbar = document.querySelector('.navbar');
        if (window.scrollY > 100) {
            navbar.style.background = 'rgba(255, 255, 255, 0.98)';
            navbar.style.boxShadow = '0 5px 30px rgba(0, 0, 0, 0.15)';
        } else {
            navbar.style.background = 'rgba(255, 255, 255, 0.95)';
            navbar.style.boxShadow = '0 2px 20px rgba(0, 0, 0, 0.1)';
        }
    });

    // Smooth scrolling
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const targetId = this.getAttribute('href');
            if (targetId === '#') return;

            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                const offsetTop = targetElement.offsetTop - 80;
                window.scrollTo({
                    top: offsetTop,
                    behavior: 'smooth'
                });
            }
        });
    });

    // Animation on scroll
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);

    // Observe elements for animation
    document.querySelectorAll('.feature-card, .course-card, .testimonial-card').forEach(el => {
        el.style.opacity = '0';
        el.style.transform = 'translateY(20px)';
        el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(el);
    });
</script>
</body>
</html>