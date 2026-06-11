package com.fitnesstracker.servlet;

import com.fitnesstracker.dao.TrackingDAO;
import com.fitnesstracker.model.TrackingSession;
import com.fitnesstracker.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/logSession")
public class SessionServlet extends HttpServlet {
    private TrackingDAO trackingDAO = new TrackingDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String dateStr = req.getParameter("date");
        String trackingType = req.getParameter("trackingType");
        int duration = Integer.parseInt(req.getParameter("duration"));
        double caloriesBurned = Double.parseDouble(req.getParameter("caloriesBurned"));
        
        String stepsStr = req.getParameter("stepsCount");
        int stepsCount = (stepsStr != null && !stepsStr.isEmpty()) ? Integer.parseInt(stepsStr) : 0;
        
        String heartRateStr = req.getParameter("heartRateAvg");
        int heartRateAvg = (heartRateStr != null && !heartRateStr.isEmpty()) ? Integer.parseInt(heartRateStr) : 0;

        TrackingSession trackingSession = new TrackingSession();
        trackingSession.setUserId(user.getUserId());
        trackingSession.setDate(Date.valueOf(dateStr));
        trackingSession.setTrackingType(trackingType);
        trackingSession.setDuration(duration);
        trackingSession.setCaloriesBurned(caloriesBurned);
        trackingSession.setStepsCount(stepsCount);
        trackingSession.setHeartRateAvg(heartRateAvg);

        trackingDAO.addSession(trackingSession);

        resp.sendRedirect("dashboard");
    }
}
