package com.saiftextiles.web;

import com.saiftextiles.model.Inquiry;
import com.saiftextiles.repository.InquiryRepository;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String ADMIN_PASSWORD = "saif2024";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession(false);

        if ("logout".equalsIgnoreCase(action)) {
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/admin");
            return;
        }

        if ("export".equalsIgnoreCase(action)) {
            if (!isAuthed(session)) {
                response.sendRedirect(request.getContextPath() + "/admin");
                return;
            }
            exportCsv(response);
            return;
        }

        forwardDashboard(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        request.setCharacterEncoding("UTF-8");
        String action = trim(request.getParameter("action"));

        if ("login".equalsIgnoreCase(action)) {
            String password = trim(request.getParameter("password"));
            if (ADMIN_PASSWORD.equals(password)) {
                request.getSession(true).setAttribute("adminAuth", Boolean.TRUE);
                response.sendRedirect(request.getContextPath() + "/admin");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin?error=badpass");
            }
            return;
        }

        response.sendRedirect(request.getContextPath() + "/admin");
    }

    private void forwardDashboard(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        boolean authed = isAuthed(session);
        request.setAttribute("authed", authed);

        if (!authed) {
            request.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(request, response);
            return;
        }

        ServletContext context = getServletContext();
        InquiryRepository repository = (InquiryRepository) context.getAttribute("inquiryRepository");
        if (repository == null) {
            throw new ServletException("Repository not available");
        }

        String filter = request.getParameter("filter");
        String q = request.getParameter("q");
        List<Inquiry> inquiries = repository.findFiltered(filter, q);

        request.setAttribute("filter", filter == null ? "all" : filter);
        request.setAttribute("q", q == null ? "" : q);
        request.setAttribute("inquiries", inquiries);
        request.setAttribute("totalCount", repository.countAll());
        request.setAttribute("longTermCount", repository.countLongTerm());
        request.setAttribute("monthCount", repository.countThisMonth());
        request.setAttribute("displayCount", inquiries.size());
        request.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(request, response);
    }

    private void exportCsv(HttpServletResponse response) throws IOException {
        ServletContext context = getServletContext();
        InquiryRepository repository = (InquiryRepository) context.getAttribute("inquiryRepository");
        List<Inquiry> inquiries = repository == null ? List.of() : repository.findAll();

        response.setContentType("text/csv; charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=\"saif_inquiries.csv\"");

        try (PrintWriter out = response.getWriter()) {
            out.println("ID,Client Name,Company,Email,Phone,Yarn Type,Monthly Volume,Duration,Long Term,Submitted At,Message");
            for (Inquiry i : inquiries) {
                out.println(csv(i.getId()) + "," +
                        csv(i.getClientName()) + "," +
                        csv(i.getCompany()) + "," +
                        csv(i.getEmail()) + "," +
                        csv(i.getPhone()) + "," +
                        csv(i.getYarnType()) + "," +
                        csv(i.getMonthlyVolume()) + "," +
                        csv(i.getDuration()) + "," +
                        csv(i.isLongTerm() ? "Yes" : "No") + "," +
                        csv(i.getSubmittedAt() == null ? "" : i.getSubmittedAt().toString()) + "," +
                        csv(i.getMessage()));
            }
        }
    }

    private boolean isAuthed(HttpSession session) {
        return session != null && Boolean.TRUE.equals(session.getAttribute("adminAuth"));
    }

    private String csv(Object value) {
        String s = value == null ? "" : String.valueOf(value);
        return "\"" + s.replace("\"", "\"\"") + "\"";
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }
}
