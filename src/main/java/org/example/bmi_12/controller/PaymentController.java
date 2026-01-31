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
import java.util.UUID;

@WebServlet("/payment/*")
public class PaymentController extends HttpServlet {
    private PaymentDao paymentDao = new PaymentDao();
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
            showPaymentPage(req, resp, currentUser);
            return;
        }

        switch (pathInfo) {
            case "/process":
                processPayment(req, resp, currentUser);
                break;
            case "/success":
                paymentSuccess(req, resp, currentUser);
                break;
            case "/history":
                showPaymentHistory(req, resp, currentUser);
                break;
            default:
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private void showPaymentPage(HttpServletRequest req, HttpServletResponse resp, User student)
            throws ServletException, IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            Course course = courseDao.findById(courseId).orElse(null);

            if (course != null) {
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

    private void processPayment(HttpServletRequest req, HttpServletResponse resp, User student)
            throws IOException {
        try {
            Long courseId = Long.parseLong(req.getParameter("courseId"));
            String paymentMethod = req.getParameter("paymentMethod");

            Course course = courseDao.findById(courseId).orElse(null);
            if (course == null) {
                resp.sendRedirect(req.getContextPath() + "/student/courses?error=course_not_found");
                return;
            }

            // Simulate payment processing
            Payment payment = new Payment();
            payment.setAmount(course.getPrice());
            payment.setPaymentMethod(paymentMethod);
            payment.setTransactionId(UUID.randomUUID().toString());
            payment.setStatus("COMPLETED");
            payment.setStudent(student);
            payment.setCourse(course);

            paymentDao.save(payment);

            // Auto-enroll student after successful payment
            Enrollment enrollment = new Enrollment();
            enrollment.setStudent(student);
            enrollment.setCourse(course);
            enrollmentDao.save(enrollment);

            resp.sendRedirect(req.getContextPath() + "/payment/success?transactionId=" + payment.getTransactionId());
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/courses?error=payment_failed");
        }
    }

    private void paymentSuccess(HttpServletRequest req, HttpServletResponse resp, User student)
            throws ServletException, IOException {
        String transactionId = req.getParameter("transactionId");
        req.setAttribute("transactionId", transactionId);
        req.getRequestDispatcher("/payment-success.jsp").forward(req, resp);
    }

    private void showPaymentHistory(HttpServletRequest req, HttpServletResponse resp, User student)
            throws ServletException, IOException {
        try {
            List<Payment> payments = paymentDao.findByStudent(student);
            req.setAttribute("payments", payments);
            req.getRequestDispatcher("/payment-history.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/student/dashboard?error=load_failed");
        }
    }
}