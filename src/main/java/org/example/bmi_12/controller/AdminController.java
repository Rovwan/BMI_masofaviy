package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.bmi_12.dao.CourseDao;
import org.example.bmi_12.dao.QuizResultDao;
import org.example.bmi_12.dao.UserDao;
import org.example.bmi_12.entity.Course;
import org.example.bmi_12.entity.QuizResult;
import org.example.bmi_12.entity.User;
import org.example.bmi_12.entity.enums.CourseStatus;
import org.example.bmi_12.entity.enums.Role;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

@WebServlet("/admin/*")
public class AdminController extends HttpServlet {
    private UserDao userDao = new UserDao();
    private CourseDao courseDao = new CourseDao();
    private QuizResultDao quizResultDao = new QuizResultDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();

        // Agar pathInfo null bo'lsa, dashboardga yo'naltirish
        if (pathInfo == null || pathInfo.equals("/")) {
            showDashboard(req, resp);
            return;
        }

        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        if (!currentUser.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        switch (pathInfo) {
            case "/dashboard":
                showDashboard(req, resp);
                break;
            case "/users":
                showUsers(req, resp);
                break;
            case "/courses":
                showCourses(req, resp);
                break;
            case "/add-user":
                showAddUser(req, resp);
                break;
            case "/statistics":
                showStatistics(req, resp);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null || !currentUser.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if ("approve-course".equals(action)) {
            approveCourse(req, resp);
        } else if ("reject-course".equals(action)) {
            rejectCourse(req, resp);
        } else if ("delete-user".equals(action)) {
            deleteUser(req, resp);
        } else if ("add-user".equals(action)) {
            addUser(req, resp);
        }
    }

    private void showDashboard(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<User> allUsers = userDao.findAll();
            List<User> teachers = userDao.findByRole(Role.TEACHER);
            List<User> students = userDao.findByRole(Role.STUDENT);
            List<Course> pendingCourses = courseDao.findByStatus(CourseStatus.PENDING);

            List<StudentStats> studentStatsList = new ArrayList<>();
            for (User student : students) {
                List<QuizResult> studentResults = quizResultDao.findByStudent(student);
                int totalTests = studentResults.size();
                int totalCorrect = 0;
                int totalQuestions = 0;
                double totalScore = 0;

                for (QuizResult result : studentResults) {
                    totalCorrect += result.getCorrectAnswers();
                    totalQuestions += result.getTotalQuestions();
                    totalScore += result.getScore();
                }

                double averageScore = totalTests > 0 ? totalScore / totalTests : 0;
                double successRate = totalQuestions > 0 ? (double) totalCorrect / totalQuestions * 100 : 0;

                studentStatsList.add(new StudentStats(student, totalTests, totalCorrect, totalQuestions, averageScore, successRate));
            }

            studentStatsList.sort(Comparator.comparingDouble(StudentStats::getAverageScore).reversed());

            req.setAttribute("totalUsers", allUsers.size());
            req.setAttribute("totalTeachers", teachers.size());
            req.setAttribute("totalStudents", students.size());
            req.setAttribute("pendingCourses", pendingCourses.size());
            req.setAttribute("studentStats", studentStatsList);

            req.getRequestDispatcher("/admin-dashboard.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/login?error=server");
        }
    }

    private void showStatistics(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<User> students = userDao.findByRole(Role.STUDENT);

            List<StudentStats> studentStatsList = new ArrayList<>();
            for (User student : students) {
                List<QuizResult> studentResults = quizResultDao.findByStudent(student);
                int totalTests = studentResults.size();
                int totalCorrect = 0;
                int totalQuestions = 0;
                double totalScore = 0;

                for (QuizResult result : studentResults) {
                    totalCorrect += result.getCorrectAnswers();
                    totalQuestions += result.getTotalQuestions();
                    totalScore += result.getScore();
                }

                double averageScore = totalTests > 0 ? totalScore / totalTests : 0;
                double successRate = totalQuestions > 0 ? (double) totalCorrect / totalQuestions * 100 : 0;

                studentStatsList.add(new StudentStats(student, totalTests, totalCorrect, totalQuestions, averageScore, successRate));
            }

            studentStatsList.sort(Comparator.comparingDouble(StudentStats::getAverageScore).reversed());

            req.setAttribute("studentStats", studentStatsList);
            req.setAttribute("totalStudents", students.size());

            req.getRequestDispatcher("/admin-statistics.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=statistics_failed");
        }
    }

    private void showUsers(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<User> users = userDao.findAll();
            req.setAttribute("users", users);
            req.getRequestDispatcher("/admin-users.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=users_load_failed");
        }
    }

    private void showCourses(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Course> pendingCourses = courseDao.findByStatus(CourseStatus.PENDING);
            List<Course> allCourses = courseDao.findAll();

            req.setAttribute("pendingCourses", pendingCourses);
            req.setAttribute("allCourses", allCourses);
            req.getRequestDispatcher("/admin-courses.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard?error=courses_load_failed");
        }
    }

    private void approveCourse(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);
            if (course != null) {
                course.setStatus(CourseStatus.APPROVED);
                courseDao.save(course);
                resp.sendRedirect(req.getContextPath() + "/admin/courses?success=approved");
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/courses?error=course_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/courses?error=approve_failed");
        }
    }

    private void rejectCourse(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);
            if (course != null) {
                course.setStatus(CourseStatus.REJECTED);
                courseDao.save(course);
                resp.sendRedirect(req.getContextPath() + "/admin/courses?success=rejected");
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/courses?error=course_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/courses?error=reject_failed");
        }
    }

    private void deleteUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long userId = Long.parseLong(req.getParameter("userId"));
            User user = userDao.findById(userId).orElse(null);
            if (user != null) {
                userDao.delete(user);
                resp.sendRedirect(req.getContextPath() + "/admin/users?success=deleted");
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin/users?error=user_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/users?error=delete_failed");
        }
    }

    private void addUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            String firstName = req.getParameter("firstName");
            String lastName = req.getParameter("lastName");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String role = req.getParameter("role");
            String phone = req.getParameter("phone");

            if (userDao.findByEmail(email).isPresent()) {
                resp.sendRedirect(req.getContextPath() + "/admin/users?error=email_exists");
                return;
            }

            User user = new User();
            user.setFirstName(firstName);
            user.setLastName(lastName);
            user.setEmail(email);
            user.setPassword(password);
            user.setRole(Role.valueOf(role));
            user.setPhone(phone);
            user.setCreatedAt(LocalDateTime.now());

            userDao.save(user);
            resp.sendRedirect(req.getContextPath() + "/admin/users?success=user_added");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/users?error=add_failed");
        }
    }

    private void showAddUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/admin-add-user.jsp").forward(req, resp);
    }

    public static class StudentStats {
        private User student;
        private int totalTests;
        private int totalCorrectAnswers;
        private int totalQuestions;
        private double averageScore;
        private double successRate;

        public StudentStats(User student, int totalTests, int totalCorrectAnswers, int totalQuestions, double averageScore, double successRate) {
            this.student = student;
            this.totalTests = totalTests;
            this.totalCorrectAnswers = totalCorrectAnswers;
            this.totalQuestions = totalQuestions;
            this.averageScore = averageScore;
            this.successRate = successRate;
        }

        public User getStudent() { return student; }
        public int getTotalTests() { return totalTests; }
        public int getTotalCorrectAnswers() { return totalCorrectAnswers; }
        public int getTotalQuestions() { return totalQuestions; }
        public double getAverageScore() { return averageScore; }
        public double getSuccessRate() { return successRate; }
    }
}