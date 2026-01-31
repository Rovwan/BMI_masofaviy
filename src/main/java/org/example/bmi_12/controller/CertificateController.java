package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.bmi_12.dao.*;
import org.example.bmi_12.entity.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/certificate/*")
public class CertificateController extends HttpServlet {
    private CertificateDao certificateDao = new CertificateDao();
    private CourseDao courseDao = new CourseDao();
    private EnrollmentDao enrollmentDao = new EnrollmentDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            showMyCertificates(req, resp, currentUser);
            return;
        }

        switch (pathInfo) {
            case "/my-certificates":
                showMyCertificates(req, resp, currentUser);
                break;
            case "/generate":
                generateCertificate(req, resp, currentUser);
                break;
            case "/view":
                viewCertificate(req, resp, currentUser);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showMyCertificates(HttpServletRequest req, HttpServletResponse resp, User student)
            throws ServletException, IOException {
        try {
            List<Certificate> certificates = certificateDao.findByStudent(student);
            req.setAttribute("certificates", certificates);
            req.getRequestDispatcher("/student-certificates.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/dashboard?error=load_failed");
        }
    }

    private void generateCertificate(HttpServletRequest req, HttpServletResponse resp, User student)
            throws IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null) {
                // Check if student is enrolled and completed the course
                Enrollment enrollment = enrollmentDao.findByStudentAndCourse(student, courseId)
                        .orElse(null);

                if (enrollment != null && enrollment.getProgress() >= 100) {
                    // Check if certificate already exists
                    if (certificateDao.findByStudentAndCourse(student, courseId).isPresent()) {
                        resp.sendRedirect(req.getContextPath() + "/student/course-detail?id=" + courseId + "&error=certificate_exists");
                        return;
                    }

                    Certificate certificate = new Certificate();
                    certificate.setStudent(student);
                    certificate.setCourse(course);

                    certificateDao.save(certificate);
                    resp.sendRedirect(req.getContextPath() + "/certificate/my-certificates?success=generated");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/student/course-detail?id=" + courseId + "&error=course_not_completed");
                }
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=course_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=certificate_failed");
        }
    }

    private void viewCertificate(HttpServletRequest req, HttpServletResponse resp, User student)
            throws ServletException, IOException {
        try {
            Long certificateId = Long.parseLong(req.getParameter("id"));
            // Here you would implement PDF generation logic
            // For now, redirect to certificate view page
            resp.sendRedirect(req.getContextPath() + "/certificate/my-certificates");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/certificate/my-certificates?error=view_failed");
        }
    }
}