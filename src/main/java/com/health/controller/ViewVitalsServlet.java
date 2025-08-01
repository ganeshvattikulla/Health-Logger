package com.health.controller;

import com.health.dao.VitalsDAO;
import com.health.model.Vitals;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ViewVitalsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        int patientId = Integer.parseInt(req.getParameter("patientId"));
        List<Vitals> vitals = VitalsDAO.getVitalsByPatientId(patientId);
        req.setAttribute("vitals", vitals);
        RequestDispatcher rd = req.getRequestDispatcher("viewVitals.jsp");
        rd.forward(req, res);
    }
}
