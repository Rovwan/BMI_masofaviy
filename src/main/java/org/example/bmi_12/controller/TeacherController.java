package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.example.bmi_12.dao.CourseDao;
import org.example.bmi_12.dao.LessonDao;
import org.example.bmi_12.entity.Course;
import org.example.bmi_12.entity.Lesson;
import org.example.bmi_12.entity.User;
import org.example.bmi_12.entity.enums.CourseStatus;

import java.io.File;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/teacher/*")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 50
)
public class TeacherController extends HttpServlet {
    private CourseDao courseDao = new CourseDao();
    private LessonDao lessonDao = new LessonDao();
    private static final String UPLOAD_DIR = "C:/elearning-uploads/";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        System.out.println("=== TEACHER CONTROLLER CALLED ===");
        System.out.println("Current User: " + (currentUser != null ? currentUser.getEmail() : "null"));
        System.out.println("Path Info: " + req.getPathInfo());

        // Session tekshirish
        if (currentUser == null) {
            System.out.println("No user session, redirecting to login");
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Role tekshirish
        if (!currentUser.isTeacher() && !currentUser.isAdmin()) {
            System.out.println("User is not teacher or admin, redirecting to login");
            resp.sendRedirect(req.getContextPath() + "/login?error=access_denied");
            return;
        }

        String pathInfo = req.getPathInfo();
        System.out.println("Processing path: " + pathInfo);

        // Agar pathInfo null bo'lsa, dashboardga yo'naltirish
        if (pathInfo == null || pathInfo.equals("/")) {
            System.out.println("Redirecting to dashboard");
            resp.sendRedirect(req.getContextPath() + "/teacher/dashboard");
            return;
        }

        try {
            switch (pathInfo) {
                case "/dashboard":
                    System.out.println("Showing dashboard");
                    showDashboard(req, resp, currentUser);
                    break;
                case "/courses":
                    System.out.println("Showing courses");
                    showCourses(req, resp, currentUser);
                    break;
                case "/create-course":
                    System.out.println("Showing create course form");
                    showCreateCourse(req, resp);
                    break;
                case "/add-lesson":
                    System.out.println("Showing add lesson form");
                    showAddLesson(req, resp, currentUser);
                    break;
                default:
                    System.out.println("Path not found: " + pathInfo);
                    resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            System.err.println("ERROR in TeacherController: " + e.getMessage());
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/dashboard?error=server");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null || (!currentUser.isTeacher() && !currentUser.isAdmin())) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        System.out.println("Teacher POST action: " + action);

        if ("create-course".equals(action)) {
            createCourse(req, resp, currentUser);
        } else if ("add-lesson".equals(action)) {
            addLesson(req, resp, currentUser);
        } else {
            resp.sendRedirect(req.getContextPath() + "/teacher/dashboard?error=unknown_action");
        }
    }

    private void showDashboard(HttpServletRequest req, HttpServletResponse resp, User teacher) throws ServletException, IOException {
        try {
            System.out.println("=== TEACHER DASHBOARD ===");
            System.out.println("Teacher ID: " + teacher.getId());

            List<Course> courses = courseDao.findByTeacher(teacher);
            System.out.println("Found courses: " + courses.size());

            // Xatosiz talabalar sonini hisoblash
            long totalStudents = 0;
            for (Course course : courses) {
                if (course.getEnrollments() != null) {
                    totalStudents += course.getEnrollments().size();
                }
            }

            System.out.println("Total students: " + totalStudents);

            req.setAttribute("courses", courses);
            req.setAttribute("totalStudents", totalStudents);
            req.getRequestDispatcher("/teacher-dashboard.jsp").forward(req, resp);
        } catch (Exception e) {
            System.err.println("ERROR in teacher dashboard: " + e.getMessage());
            e.printStackTrace();
            throw new ServletException("Dashboard error", e);
        }
    }

    private void showCourses(HttpServletRequest req, HttpServletResponse resp, User teacher) throws ServletException, IOException {
        try {
            List<Course> courses = courseDao.findByTeacher(teacher);
            req.setAttribute("courses", courses);
            req.getRequestDispatcher("/teacher-courses.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Courses error", e);
        }
    }

    private void showCreateCourse(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/teacher-create-course.jsp").forward(req, resp);
    }

    private void showAddLesson(HttpServletRequest req, HttpServletResponse resp, User teacher) throws ServletException, IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null && course.getTeacher().getId().equals(teacher.getId())) {
                req.setAttribute("course", course);
                req.getRequestDispatcher("/teacher-add-lesson.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=course_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=load_failed");
        }
    }

    private void createCourse(HttpServletRequest req, HttpServletResponse resp, User teacher) throws IOException, ServletException {
        try {
            String title = req.getParameter("title");
            String description = req.getParameter("description");
            Double price = Double.parseDouble(req.getParameter("price"));
            String category = req.getParameter("category");

            File uploadDir = new File(UPLOAD_DIR + "thumbnails/");
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            String thumbnailName = null;
            Part thumbnailPart = req.getPart("thumbnail");
            if (thumbnailPart != null && thumbnailPart.getSize() > 0) {
                thumbnailName = System.currentTimeMillis() + "_" + thumbnailPart.getSubmittedFileName();
                thumbnailPart.write(uploadDir.getAbsolutePath() + File.separator + thumbnailName);
            }

            Course course = new Course();
            course.setTitle(title);
            course.setDescription(description);
            course.setPrice(price);
            course.setCategory(category);
            course.setTeacher(teacher);
            course.setThumbnail(thumbnailName);
            course.setStatus(CourseStatus.PENDING);
            course.setCreatedAt(LocalDateTime.now());

            courseDao.save(course);
            resp.sendRedirect(req.getContextPath() + "/teacher/courses?success=created");
        } catch (Exception e) {
            System.err.println("ERROR creating course: " + e.getMessage());
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/create-course?error=create_failed");
        }
    }

    private void addLesson(HttpServletRequest req, HttpServletResponse resp, User teacher) throws IOException, ServletException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            String title = req.getParameter("title");
            String content = req.getParameter("content");
            Integer orderNumber = Integer.parseInt(req.getParameter("orderNumber"));
            Integer duration = Integer.parseInt(req.getParameter("duration"));

            Course course = courseDao.findById(courseId).orElse(null);

            if (course == null || !course.getTeacher().getId().equals(teacher.getId())) {
                resp.sendRedirect(req.getContextPath() + "/teacher/courses?error=course_not_found");
                return;
            }

            String videoUrl = null;
            Part videoPart = req.getPart("video");
            if (videoPart != null && videoPart.getSize() > 0) {
                File videoDir = new File(UPLOAD_DIR + "videos/");
                if (!videoDir.exists()) videoDir.mkdirs();

                String videoName = System.currentTimeMillis() + "_" + videoPart.getSubmittedFileName();
                videoPart.write(videoDir.getAbsolutePath() + File.separator + videoName);
                videoUrl = videoName;
            }

            String attachmentUrl = null;
            Part attachmentPart = req.getPart("attachment");
            if (attachmentPart != null && attachmentPart.getSize() > 0) {
                File attachmentDir = new File(UPLOAD_DIR + "attachments/");
                if (!attachmentDir.exists()) attachmentDir.mkdirs();

                String attachmentName = System.currentTimeMillis() + "_" + attachmentPart.getSubmittedFileName();
                attachmentPart.write(attachmentDir.getAbsolutePath() + File.separator + attachmentName);
                attachmentUrl = attachmentName;
            }

            Lesson lesson = new Lesson();
            lesson.setTitle(title);
            lesson.setContent(content);
            lesson.setVideoUrl(videoUrl);
            lesson.setAttachmentUrl(attachmentUrl);
            lesson.setOrderNumber(orderNumber);
            lesson.setDuration(duration);
            lesson.setCourse(course);
            lesson.setCreatedAt(LocalDateTime.now());

            lessonDao.save(lesson);
            resp.sendRedirect(req.getContextPath() + "/teacher/courses?success=lesson_added");
        } catch (Exception e) {
            System.err.println("ERROR adding lesson: " + e.getMessage());
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/teacher/add-lesson?error=add_failed");
        }
    }
}