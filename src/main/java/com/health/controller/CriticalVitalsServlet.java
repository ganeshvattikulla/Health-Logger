package com.health.controller;

import com.health.dao.VitalsDAO;
import com.health.model.Vitals;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class CriticalVitalsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        List<Vitals> list = VitalsDAO.getCriticalPatients();
        req.setAttribute("vitals", list);
        RequestDispatcher rd = req.getRequestDispatcher("criticalVitals.jsp");
        rd.forward(req, res);
    }
}
