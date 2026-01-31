package org.example.bmi_12.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.bmi_12.dao.CourseDao;
import org.example.bmi_12.entity.User;
import org.example.bmi_12.entity.enums.CourseStatus;

import java.io.IOException;

@WebServlet(name = "HomeController", value = {"/", "/home"})
public class HomeController extends HttpServlet {
    private CourseDao courseDao = new CourseDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User currentUser = (User) req.getSession().getAttribute("currentUser");

        if (currentUser != null) {
            if (currentUser.isAdmin()) {
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
            } else if (currentUser.isTeacher()) {
                resp.sendRedirect(req.getContextPath() + "/teacher/dashboard");
            } else {
                resp.sendRedirect(req.getContextPath() + "/student/dashboard");
            }
        } else {
            req.setAttribute("featuredCourses", courseDao.findByStatus(CourseStatus.APPROVED));
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }
}