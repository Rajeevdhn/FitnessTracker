package com.fitnesstracker.servlet;

import com.fitnesstracker.dao.TrackingDAO;
import com.fitnesstracker.dao.UserDAO;
import com.fitnesstracker.model.FitnessProfile;
import com.fitnesstracker.model.TrackingSession;
import com.fitnesstracker.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    private TrackingDAO trackingDAO = new TrackingDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        FitnessProfile profile = userDAO.getFitnessProfile(user.getUserId());
        List<TrackingSession> sessions = trackingDAO.getSessionsByUserId(user.getUserId());

        req.setAttribute("profile", profile);
        req.setAttribute("sessions", sessions);

        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }
}
