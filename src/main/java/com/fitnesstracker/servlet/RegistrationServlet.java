package com.fitnesstracker.servlet;

import com.fitnesstracker.dao.UserDAO;
import com.fitnesstracker.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String name = req.getParameter("name");
        String gender = req.getParameter("gender");
        String dobStr = req.getParameter("dob");

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setName(name);
        user.setGender(gender);
        if (dobStr != null && !dobStr.isEmpty()) {
            user.setDateOfBirth(Date.valueOf(dobStr));
        }

        boolean success = userDAO.registerUser(user);
        if (success) {
            resp.sendRedirect("login.jsp?success=true");
        } else {
            req.setAttribute("errorMessage", "Registration failed. Username may already exist.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }
}
