package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.bmi_12.dao.*;
import org.example.bmi_12.entity.*;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/student/quiz/*")
public class StudentQuizController extends HttpServlet {
    private QuizDao quizDao = new QuizDao();
    private QuizResultDao quizResultDao = new QuizResultDao();
    private EnrollmentDao enrollmentDao = new EnrollmentDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null || !currentUser.isStudent()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String pathInfo = req.getPathInfo();
        String path = (pathInfo == null) ? "/take" : pathInfo;

        switch (path) {
            case "/take":
                showTakeQuiz(req, resp, currentUser);
                break;
            case "/results":
                showStudentResults(req, resp, currentUser);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null || !currentUser.isStudent()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        if ("submit-quiz".equals(action)) {
            submitQuiz(req, resp, currentUser);
        }
    }

    private void showTakeQuiz(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            Long quizId = Long.parseLong(req.getParameter("quizId"));
            Quiz quiz = quizDao.findById(quizId).orElse(null);

            if (quiz != null) {
                boolean isEnrolled = enrollmentDao.findByStudentAndCourse(student, quiz.getCourse().getId()).isPresent();
                if (!isEnrolled) {
                    resp.sendRedirect(req.getContextPath() + "/student/courses?error=not_enrolled");
                    return;
                }

                req.setAttribute("quiz", quiz);
                req.getRequestDispatcher("/student-take-quiz.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=quiz_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=load_failed");
        }
    }

    private void showStudentResults(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            List<QuizResult> results = quizResultDao.findByStudent(student);
            req.setAttribute("results", results);
            req.getRequestDispatcher("/student-quiz-results.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/dashboard?error=load_failed");
        }
    }

    private void submitQuiz(HttpServletRequest req, HttpServletResponse resp, User student) throws IOException {
        try {
            Long quizId = Long.parseLong(req.getParameter("quizId"));
            Quiz quiz = quizDao.findById(quizId).orElse(null);

            if (quiz == null) {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=quiz_not_found");
                return;
            }

            boolean isEnrolled = enrollmentDao.findByStudentAndCourse(student, quiz.getCourse().getId()).isPresent();
            if (!isEnrolled) {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=not_enrolled");
                return;
            }

            int score = 0;
            int correctAnswers = 0;
            int totalQuestions = quiz.getQuestions().size();

            for (Question question : quiz.getQuestions()) {
                String userAnswer = req.getParameter("question_" + question.getId());
                if (question.getCorrectAnswer().equals(userAnswer)) {
                    score += question.getPoints();
                    correctAnswers++;
                }
            }

            QuizResult result = new QuizResult();
            result.setStudent(student);
            result.setQuiz(quiz);
            result.setScore(score);
            result.setCorrectAnswers(correctAnswers);
            result.setTotalQuestions(totalQuestions);
            result.setTimeSpent(Integer.parseInt(req.getParameter("timeSpent")));
            result.setCompletedAt(LocalDateTime.now());

            quizResultDao.save(result);

            resp.sendRedirect(req.getContextPath() + "/student/quiz/results?success=submitted&score=" + score);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=quiz_submit_failed");
        }
    }
}