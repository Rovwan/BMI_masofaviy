<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yangi Test Yaratish</title>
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
                    <li class="nav-item"><a class="nav-link text-white active" href="#">Test Yaratish</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2>Yangi Test Yaratish</h2>
                <a href="/teacher/courses" class="btn btn-secondary">
                    <i class="fas fa-arrow-left me-2"></i>Ortga
                </a>
            </div>

            <div class="card shadow">
                <div class="card-body">
                    <form action="/teacher/quiz/create" method="post">
                        <input type="hidden" name="action" value="create-quiz">
                        <input type="hidden" name="courseId" value="${course.id}">

                        <div class="row mb-4">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label for="title" class="form-label">Test Nomi *</label>
                                    <input type="text" class="form-control" id="title" name="title" required>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label for="timeLimit" class="form-label">Vaqt Cheklovi (daqiqa) *</label>
                                    <input type="number" class="form-control" id="timeLimit" name="timeLimit" min="1" required>
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="description" class="form-label">Test Tavsifi</label>
                            <textarea class="form-control" id="description" name="description" rows="3"></textarea>
                        </div>

                        <div class="mb-3">
                            <label for="maxAttempts" class="form-label">Maksimal Urinishlar Son</label>
                            <input type="number" class="form-control" id="maxAttempts" name="maxAttempts" value="1" min="1">
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h5>Savollar</h5>
                            <button type="button" class="btn btn-success btn-sm" onclick="addQuestion()">
                                <i class="fas fa-plus me-1"></i>Yangi Savol
                            </button>
                        </div>

                        <div id="questions-container">
                            <div class="question-card card mb-3">
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-12 mb-3">
                                            <label class="form-label">Savol Matni *</label>
                                            <textarea class="form-control" name="questions[]" required></textarea>
                                        </div>
                                        <div class="col-md-6 mb-2">
                                            <label class="form-label">A Variant *</label>
                                            <input type="text" class="form-control" name="optionA[]" required>
                                        </div>
                                        <div class="col-md-6 mb-2">
                                            <label class="form-label">B Variant *</label>
                                            <input type="text" class="form-control" name="optionB[]" required>
                                        </div>
                                        <div class="col-md-6 mb-2">
                                            <label class="form-label">C Variant</label>
                                            <input type="text" class="form-control" name="optionC[]">
                                        </div>
                                        <div class="col-md-6 mb-2">
                                            <label class="form-label">D Variant</label>
                                            <input type="text" class="form-control" name="optionD[]">
                                        </div>
                                        <div class="col-md-6 mb-2">
                                            <label class="form-label">To'g'ri Javob *</label>
                                            <select class="form-select" name="correctAnswer[]" required>
                                                <option value="A">A</option>
                                                <option value="B">B</option>
                                                <option value="C">C</option>
                                                <option value="D">D</option>
                                            </select>
                                        </div>
                                        <div class="col-md-6 mb-2">
                                            <label class="form-label">Ball *</label>
                                            <input type="number" class="form-control" name="points[]" value="1" min="1" required>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-success btn-lg">
                                <i class="fas fa-save me-2"></i>Testni Saqlash
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</div>

<script>
    let questionCount = 1;

    function addQuestion() {
        questionCount++;
        const container = document.getElementById('questions-container');
        const newQuestion = document.createElement('div');
        newQuestion.className = 'question-card card mb-3';
        newQuestion.innerHTML = `
            <div class="card-body">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h6 class="mb-0">Savol ${questionCount}</h6>
                    <button type="button" class="btn btn-danger btn-sm" onclick="this.parentElement.parentElement.parentElement.remove()">
                        <i class="fas fa-times"></i>
                    </button>
                </div>
                <div class="row">
                    <div class="col-12 mb-3">
                        <label class="form-label">Savol Matni *</label>
                        <textarea class="form-control" name="questions[]" required></textarea>
                    </div>
                    <div class="col-md-6 mb-2">
                        <label class="form-label">A Variant *</label>
                        <input type="text" class="form-control" name="optionA[]" required>
                    </div>
                    <div class="col-md-6 mb-2">
                        <label class="form-label">B Variant *</label>
                        <input type="text" class="form-control" name="optionB[]" required>
                    </div>
                    <div class="col-md-6 mb-2">
                        <label class="form-label">C Variant</label>
                        <input type="text" class="form-control" name="optionC[]">
                    </div>
                    <div class="col-md-6 mb-2">
                        <label class="form-label">D Variant</label>
                        <input type="text" class="form-control" name="optionD[]">
                    </div>
                    <div class="col-md-6 mb-2">
                        <label class="form-label">To'g'ri Javob *</label>
                        <select class="form-select" name="correctAnswer[]" required>
                            <option value="A">A</option>
                            <option value="B">B</option>
                            <option value="C">C</option>
                            <option value="D">D</option>
                        </select>
                    </div>
                    <div class="col-md-6 mb-2">
                        <label class="form-label">Ball *</label>
                        <input type="number" class="form-control" name="points[]" value="1" min="1" required>
                    </div>
                </div>
            </div>
        `;
        container.appendChild(newQuestion);
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>