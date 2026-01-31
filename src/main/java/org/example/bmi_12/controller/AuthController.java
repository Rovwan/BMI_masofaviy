package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.bmi_12.dao.UserDao;
import org.example.bmi_12.entity.User;

import java.io.IOException;

@WebServlet("/login")
public class AuthController extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("logout".equals(action)) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/login?message=logout_success");
            return;
        }

        User currentUser = (User) req.getSession().getAttribute("currentUser");
        if (currentUser != null) {
            redirectByRole(resp, currentUser, req.getContextPath());
            return;
        }

        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        System.out.println("Login attempt for: " + email);

        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/login?error=empty_fields");
            return;
        }

        try {
            var userOptional = userDao.findByEmail(email.trim());

            if (userOptional.isPresent()) {
                User user = userOptional.get();
                System.out.println("User found: " + user.getEmail() + ", Role: " + user.getRole());

                // Password tekshirish
                if (password.equals(user.getPassword())) {
                    HttpSession session = req.getSession();
                    session.setAttribute("currentUser", user);
                    session.setMaxInactiveInterval(30 * 60);

                    System.out.println("Login successful, redirecting to: " + user.getRole() + " dashboard");
                    redirectByRole(resp, user, req.getContextPath());
                } else {
                    System.out.println("Password mismatch");
                    resp.sendRedirect(req.getContextPath() + "/login?error=invalid_credentials");
                }
            } else {
                System.out.println("User not found: " + email);
                resp.sendRedirect(req.getContextPath() + "/login?error=user_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/login?error=server_error");
        }
    }

    private void redirectByRole(HttpServletResponse resp, User user, String contextPath) throws IOException {
        switch (user.getRole()) {
            case ADMIN:
                resp.sendRedirect(contextPath + "/admin/dashboard");
                break;
            case TEACHER:
                resp.sendRedirect(contextPath + "/teacher/dashboard");
                break;
            case STUDENT:
                resp.sendRedirect(contextPath + "/student/dashboard");
                break;
            default:
                resp.sendRedirect(contextPath + "/login?error=invalid_role");
        }
    }
}