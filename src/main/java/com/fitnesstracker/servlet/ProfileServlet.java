package com.fitnesstracker.servlet;

import com.fitnesstracker.dao.UserDAO;
import com.fitnesstracker.model.FitnessProfile;
import com.fitnesstracker.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        double height = Double.parseDouble(req.getParameter("height"));
        double weight = Double.parseDouble(req.getParameter("weight"));
        String goal = req.getParameter("goal");
        String activityLevel = req.getParameter("activityLevel");

        FitnessProfile profile = new FitnessProfile();
        profile.setUserId(user.getUserId());
        profile.setHeight(height);
        profile.setWeight(weight);
        profile.setGoal(goal);
        profile.setActivityLevel(activityLevel);

        userDAO.saveOrUpdateFitnessProfile(profile);

        resp.sendRedirect("dashboard");
    }
}
