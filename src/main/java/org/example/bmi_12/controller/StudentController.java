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
import java.util.Optional;

@WebServlet("/student/*")
public class StudentController extends HttpServlet {
    private CourseDao courseDao = new CourseDao();
    private EnrollmentDao enrollmentDao = new EnrollmentDao();
    private LessonDao lessonDao = new LessonDao();
    private QuizDao quizDao = new QuizDao();
    private QuizResultDao quizResultDao = new QuizResultDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (!currentUser.isStudent() && !currentUser.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String pathInfo = req.getPathInfo();

        // Agar pathInfo null bo'lsa, dashboardga yo'naltirish
        if (pathInfo == null || pathInfo.equals("/")) {
            showDashboard(req, resp, currentUser);
            return;
        }

        switch (pathInfo) {
            case "/dashboard":
                showDashboard(req, resp, currentUser);
                break;
            case "/courses":
                showCourses(req, resp, currentUser);
                break;
            case "/course-detail":
                showCourseDetail(req, resp, currentUser);
                break;
            case "/lesson":
                showLesson(req, resp, currentUser);
                break;
            case "/take-quiz":
                showTakeQuiz(req, resp, currentUser);
                break;
            case "/quiz-results":
                showQuizResults(req, resp, currentUser);
                break;
            case "/progress":
                showProgress(req, resp, currentUser);
                break;
            case "/payment":
                showPaymentPage(req, resp, currentUser);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null || (!currentUser.isStudent() && !currentUser.isAdmin())) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        if ("enroll".equals(action)) {
            enrollInCourse(req, resp, currentUser);
        } else if ("complete-lesson".equals(action)) {
            completeLesson(req, resp, currentUser);
        } else if ("submit-quiz".equals(action)) {
            submitQuiz(req, resp, currentUser);
        }
    }

    private void showDashboard(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            List<Enrollment> enrollments = enrollmentDao.findByStudent(student);
            List<Course> availableCourses = courseDao.findAll();
            List<QuizResult> quizResults = quizResultDao.findByStudent(student);

            req.setAttribute("enrollments", enrollments);
            req.setAttribute("availableCourses", availableCourses);
            req.setAttribute("quizResults", quizResults);

            req.getRequestDispatcher("/student-dashboard.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/login?error=server");
        }
    }

    private void showCourses(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            List<Enrollment> enrollments = enrollmentDao.findByStudent(student);
            req.setAttribute("enrollments", enrollments);
            req.getRequestDispatcher("/student-courses.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/dashboard?error=load_failed");
        }
    }

    private void showCourseDetail(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("id"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null) {
                List<Lesson> lessons = lessonDao.findByCourseId(courseId);
                List<Quiz> quizzes = quizDao.findByCourseId(courseId);
                Optional<Enrollment> enrollment = enrollmentDao.findByStudentAndCourse(student, courseId);

                req.setAttribute("course", course);
                req.setAttribute("lessons", lessons);
                req.setAttribute("quizzes", quizzes);
                req.setAttribute("enrollment", enrollment.orElse(null));
                req.getRequestDispatcher("/student-course-detail.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=course_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=load_failed");
        }
    }

    private void showLesson(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            Long lessonId = Long.parseLong(req.getParameter("id"));
            Lesson lesson = lessonDao.findById(lessonId).orElse(null);

            if (lesson != null) {
                req.setAttribute("lesson", lesson);
                req.getRequestDispatcher("/student-lesson.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=lesson_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=load_failed");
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

    private void showQuizResults(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            List<QuizResult> results = quizResultDao.findByStudent(student);
            req.setAttribute("results", results);
            req.getRequestDispatcher("/student-quiz-results.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/dashboard?error=load_failed");
        }
    }

    private void showProgress(HttpServletRequest req, HttpServletResponse resp, User student) throws ServletException, IOException {
        try {
            List<Enrollment> enrollments = enrollmentDao.findByStudent(student);
            List<QuizResult> quizResults = quizResultDao.findByStudent(student);

            req.setAttribute("enrollments", enrollments);
            req.setAttribute("quizResults", quizResults);
            req.getRequestDispatcher("/student-progress.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/dashboard?error=load_failed");
        }
    }

    private void enrollInCourse(HttpServletRequest req, HttpServletResponse resp, User student) throws IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null) {
                Optional<Enrollment> existingEnrollment = enrollmentDao.findByStudentAndCourse(student, courseId);
                if (existingEnrollment.isPresent()) {
                    resp.sendRedirect(req.getContextPath() + "/student/course-detail?id=" + courseId + "&error=already_enrolled");
                    return;
                }

                Enrollment enrollment = new Enrollment();
                enrollment.setStudent(student);
                enrollment.setCourse(course);

                enrollmentDao.save(enrollment);
                resp.sendRedirect(req.getContextPath() + "/student/course-detail?id=" + courseId + "&success=enrolled");
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=course_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=enroll_failed");
        }
    }

    private void completeLesson(HttpServletRequest req, HttpServletResponse resp, User student) throws IOException {
        try {
            Long lessonId = Long.parseLong(req.getParameter("lessonId"));
            resp.sendRedirect(req.getContextPath() + "/student/lesson?id=" + lessonId + "&success=completed");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/lesson?error=completion_failed");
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

            resp.sendRedirect(req.getContextPath() + "/student/quiz-results?success=submitted&score=" + score);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=quiz_submit_failed");
        }
    }
    // StudentController classiga quyidagi metodlarni qo'shing

    private void showPaymentPage(HttpServletRequest req, HttpServletResponse resp, User student)
            throws ServletException, IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null) {
                // Check if already enrolled
                Optional<Enrollment> existingEnrollment = enrollmentDao.findByStudentAndCourse(student, courseId);
                if (existingEnrollment.isPresent()) {
                    resp.sendRedirect(req.getContextPath() + "/student/course-detail?id=" + courseId + "&error=already_enrolled");
                    return;
                }

                req.setAttribute("course", course);
                req.getRequestDispatcher("/payment-page.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=course_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=load_failed");
        }
    }




}