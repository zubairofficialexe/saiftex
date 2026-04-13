package com.saiftextiles.web;

import com.saiftextiles.model.Inquiry;
import com.saiftextiles.repository.InquiryRepository;
import jakarta.servlet.ServletContext;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet("/inquiry")
public class InquiryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");

        String clientName = trim(request.getParameter("clientName"));
        String company = trim(request.getParameter("company"));
        String email = trim(request.getParameter("email"));
        String phone = trim(request.getParameter("phone"));
        String yarnType = trim(request.getParameter("yarnType"));
        String monthlyVolume = trim(request.getParameter("monthlyVolume"));
        String duration = trim(request.getParameter("duration"));
        String message = trim(request.getParameter("message"));

        if (clientName.isEmpty() || email.isEmpty() || yarnType.isEmpty() || monthlyVolume.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/?error=missing");
            return;
        }

        long volume;
        try {
            volume = Long.parseLong(monthlyVolume.replace(",", ""));
        } catch (NumberFormatException ex) {
            response.sendRedirect(request.getContextPath() + "/?error=volume");
            return;
        }

        ServletContext context = getServletContext();
        InquiryRepository repository = (InquiryRepository) context.getAttribute("inquiryRepository");
        if (repository == null) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Repository not available");
            return;
        }

        long nextId = System.currentTimeMillis();
        repository.add(new Inquiry(
                nextId, clientName, company, email, phone, yarnType, monthlyVolume, duration, message,
                volume >= 200000, LocalDateTime.now()
        ));

        response.sendRedirect(request.getContextPath() + "/?submitted=1");
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
