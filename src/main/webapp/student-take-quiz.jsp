<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="uz">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Testni Topshirish</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .quiz-timer {
            position: fixed;
            top: 20px;
            right: 20px;
            background: #dc3545;
            color: white;
            padding: 10px 15px;
            border-radius: 5px;
            font-weight: bold;
            z-index: 1000;
        }
        .question-card {
            border-left: 4px solid #007bff;
        }
    </style>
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
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/student/dashboard">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/student/courses">Kurslar</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/student/quiz-results">Test Natijalarim</a></li>
                    <li class="nav-item"><a class="nav-link text-white" href="${pageContext.request.contextPath}/login?action=logout">Chiqish</a></li>
                </ul>
            </div>
        </nav>

        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
            <div class="quiz-timer" id="quizTimer">
                <i class="fas fa-clock me-2"></i>
                <span id="timeRemaining">${quiz.timeLimit}:00</span>
            </div>

            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">${quiz.title}</h4>
                    <small>${quiz.description}</small>
                    <div class="mt-2">
                        <span class="badge bg-light text-dark me-2">
                            <i class="fas fa-question-circle me-1"></i>${quiz.questions.size()} savol
                        </span>
                        <span class="badge bg-light text-dark">
                            <i class="fas fa-clock me-1"></i>${quiz.timeLimit} daqiqa
                        </span>
                    </div>
                </div>
                <div class="card-body">
                    <form id="quizForm" action="${pageContext.request.contextPath}/student/quiz" method="post">
                        <input type="hidden" name="action" value="submit-quiz">
                        <input type="hidden" name="quizId" value="${quiz.id}">
                        <input type="hidden" name="timeSpent" id="timeSpent" value="0">

                        <c:forEach var="question" items="${quiz.questions}" varStatus="status">
                            <div class="question-card mb-4 p-4 border rounded">
                                <h5 class="text-primary">${status.index + 1}. ${question.questionText}</h5>
                                <div class="form-check mb-2">
                                    <input class="form-check-input" type="radio" name="question_${question.id}" id="q${question.id}_a" value="A" required>
                                    <label class="form-check-label" for="q${question.id}_a">
                                        <strong>A)</strong> ${question.optionA}
                                    </label>
                                </div>
                                <div class="form-check mb-2">
                                    <input class="form-check-input" type="radio" name="question_${question.id}" id="q${question.id}_b" value="B">
                                    <label class="form-check-label" for="q${question.id}_b">
                                        <strong>B)</strong> ${question.optionB}
                                    </label>
                                </div>
                                <c:if test="${not empty question.optionC}">
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="question_${question.id}" id="q${question.id}_c" value="C">
                                        <label class="form-check-label" for="q${question.id}_c">
                                            <strong>C)</strong> ${question.optionC}
                                        </label>
                                    </div>
                                </c:if>
                                <c:if test="${not empty question.optionD}">
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="question_${question.id}" id="q${question.id}_d" value="D">
                                        <label class="form-check-label" for="q${question.id}_d">
                                            <strong>D)</strong> ${question.optionD}
                                        </label>
                                    </div>
                                </c:if>
                                <div class="mt-2 text-muted small">
                                    <i class="fas fa-star me-1"></i>Bu savol ${question.points} ball
                                </div>
                            </div>
                        </c:forEach>

                        <div class="text-center mt-4">
                            <button type="submit" class="btn btn-success btn-lg">
                                <i class="fas fa-paper-plane me-2"></i>Testni Yakunlash
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>
</div>

<script>
    let timeLimit = ${quiz.timeLimit} * 60; // Convert to seconds
    let timeSpent = 0;

    function updateTimer() {
        timeSpent++;
        const remaining = timeLimit - timeSpent;

        if (remaining <= 0) {
            document.getElementById('timeSpent').value = timeSpent;
            document.getElementById('quizForm').submit();
            return;
        }

        const minutes = Math.floor(remaining / 60);
        const seconds = remaining % 60;
        document.getElementById('timeRemaining').textContent =
            `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;

        document.getElementById('timeSpent').value = timeSpent;

        // Change color when less than 5 minutes remaining
        if (remaining < 300) {
            document.getElementById('quizTimer').style.background = '#dc3545';
        }
    }

    setInterval(updateTimer, 1000);

    // Form validation
    document.getElementById('quizForm').addEventListener('submit', function(e) {
        const totalQuestions = ${quiz.questions.size()};
        let answered = 0;

        for (let i = 0; i < totalQuestions; i++) {
            const question = document.querySelectorAll('input[name^="question_"]')[i];
            if (question && question.checked) {
                answered++;
            }
        }

        if (answered < totalQuestions) {
            if (!confirm(`Siz ${answered} ta savolga javob berdingiz. ${totalQuestions - answered} ta savolga javob bermadingiz. Testni shu holatda topshirmoqchimisiz?`)) {
                e.preventDefault();
            }
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>