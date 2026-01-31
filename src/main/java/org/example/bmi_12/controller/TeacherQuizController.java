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
import java.util.ArrayList;
import java.util.List;

@WebServlet("/teacher/quiz/*")
public class TeacherQuizController extends HttpServlet {
    private QuizDao quizDao = new QuizDao();
    private CourseDao courseDao = new CourseDao();
    private QuizResultDao quizResultDao = new QuizResultDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null || !currentUser.isTeacher()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String pathInfo = req.getPathInfo();
        String path = (pathInfo == null) ? "/create" : pathInfo;

        switch (path) {
            case "/create":
                showCreateQuiz(req, resp, currentUser);
                break;
            case "/manage":
                showManageQuizzes(req, resp, currentUser);
                break;
            case "/results":
                showQuizResults(req, resp, currentUser);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null || !currentUser.isTeacher()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        if ("create-quiz".equals(action)) {
            createQuiz(req, resp, currentUser);
        }
    }

    private void showCreateQuiz(HttpServletRequest req, HttpServletResponse resp, User teacher) throws ServletException, IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null && course.getTeacher().getId().equals(teacher.getId())) {
                req.setAttribute("course", course);
                req.getRequestDispatcher("/teacher-create-quiz.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=unauthorized");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=load_failed");
        }
    }

    private void showManageQuizzes(HttpServletRequest req, HttpServletResponse resp, User teacher) throws ServletException, IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null && course.getTeacher().getId().equals(teacher.getId())) {
                List<Quiz> quizzes = quizDao.findByCourseId(courseId);

                req.setAttribute("course", course);
                req.setAttribute("quizzes", quizzes);
                req.getRequestDispatcher("/teacher-manage-quizzes.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=unauthorized");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=load_failed");
        }
    }

    private void showQuizResults(HttpServletRequest req, HttpServletResponse resp, User teacher) throws ServletException, IOException {
        try {
            Long quizId = Long.parseLong(req.getParameter("quizId"));
            Quiz quiz = quizDao.findById(quizId).orElse(null);

            if (quiz != null && quiz.getCourse().getTeacher().getId().equals(teacher.getId())) {
                List<QuizResult> results = quizResultDao.findByQuizId(quizId);

                int totalStudents = results.size();
                double averageScore = results.stream().mapToInt(QuizResult::getScore).average().orElse(0.0);
                int maxScore = results.stream().mapToInt(QuizResult::getScore).max().orElse(0);
                int minScore = results.stream().mapToInt(QuizResult::getScore).min().orElse(0);

                req.setAttribute("quiz", quiz);
                req.setAttribute("results", results);
                req.setAttribute("totalStudents", totalStudents);
                req.setAttribute("averageScore", averageScore);
                req.setAttribute("maxScore", maxScore);
                req.setAttribute("minScore", minScore);
                req.getRequestDispatcher("/teacher-quiz-results.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=unauthorized");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=load_failed");
        }
    }

    private void createQuiz(HttpServletRequest req, HttpServletResponse resp, User teacher) throws IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            String title = req.getParameter("title");
            String description = req.getParameter("description");
            Integer timeLimit = Integer.parseInt(req.getParameter("timeLimit"));
            Integer maxAttempts = Integer.parseInt(req.getParameter("maxAttempts"));

            Course course = courseDao.findById(courseId).orElse(null);
            if (course == null || !course.getTeacher().getId().equals(teacher.getId())) {
                resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=unauthorized");
                return;
            }

            Quiz quiz = new Quiz();
            quiz.setTitle(title);
            quiz.setDescription(description);
            quiz.setTimeLimit(timeLimit);
            quiz.setMaxAttempts(maxAttempts);
            quiz.setCourse(course);
            quiz.setCreatedAt(LocalDateTime.now());

            String[] questions = req.getParameterValues("questions[]");
            String[] optionAs = req.getParameterValues("optionA[]");
            String[] optionBs = req.getParameterValues("optionB[]");
            String[] optionCs = req.getParameterValues("optionC[]");
            String[] optionDs = req.getParameterValues("optionD[]");
            String[] correctAnswers = req.getParameterValues("correctAnswer[]");
            String[] points = req.getParameterValues("points[]");

            List<Question> questionList = new ArrayList<>();
            if (questions != null) {
                for (int i = 0; i < questions.length; i++) {
                    Question question = new Question();
                    question.setQuestionText(questions[i]);
                    question.setOptionA(optionAs[i]);
                    question.setOptionB(optionBs[i]);
                    question.setOptionC(optionCs[i]);
                    question.setOptionD(optionDs[i]);
                    question.setCorrectAnswer(correctAnswers[i]);
                    question.setPoints(Integer.parseInt(points[i]));
                    question.setQuiz(quiz);
                    questionList.add(question);
                }
            }
            quiz.setQuestions(questionList);

            quizDao.save(quiz);
            resp.sendRedirect(req.getContextPath() + "/teacher/quiz/manage?courseId=" + courseId + "&success=created");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/quiz/create?error=create_failed");
        }
    }
}