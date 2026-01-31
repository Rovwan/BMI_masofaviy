package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.bmi_12.dao.UserDao;
import org.example.bmi_12.entity.User;
import org.example.bmi_12.entity.enums.Role;

import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/register")
public class RegisterController extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String firstName = req.getParameter("firstName");
        String lastName = req.getParameter("lastName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String role = req.getParameter("role");
        String phone = req.getParameter("phone");

        System.out.println("Registration attempt: " + email + ", Role: " + role);

        // Validation
        if (firstName == null || firstName.trim().isEmpty() ||
                lastName == null || lastName.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=empty_fields");
            return;
        }

        if (!password.equals(confirmPassword)) {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=password");
            return;
        }

        if (userDao.findByEmail(email).isPresent()) {
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=email");
            return;
        }

        try {
            User user = new User();
            user.setFirstName(firstName.trim());
            user.setLastName(lastName.trim());
            user.setEmail(email.trim().toLowerCase());
            user.setPassword(password);
            user.setRole(Role.valueOf(role));
            user.setPhone(phone);
            user.setCreatedAt(LocalDateTime.now());

            userDao.save(user);
            System.out.println("User registered successfully: " + user.getEmail());
            resp.sendRedirect(req.getContextPath() + "/login.jsp?registered=1");
        } catch (Exception e) {
            System.err.println("Registration error: " + e.getMessage());
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/register.jsp?error=server");
        }
    }
}