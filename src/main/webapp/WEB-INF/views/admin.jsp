<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*,com.saiftextiles.model.Inquiry" %>
<%
    Boolean authed = (Boolean) request.getAttribute("authed");
    if (authed == null) authed = false;
    String error = request.getParameter("error");
    String filter = request.getAttribute("filter") == null ? "all" : String.valueOf(request.getAttribute("filter"));
    String q = request.getAttribute("q") == null ? "" : String.valueOf(request.getAttribute("q"));
    long totalCount = request.getAttribute("totalCount") == null ? 0L : (Long) request.getAttribute("totalCount");
    long longTermCount = request.getAttribute("longTermCount") == null ? 0L : (Long) request.getAttribute("longTermCount");
    long monthCount = request.getAttribute("monthCount") == null ? 0L : (Long) request.getAttribute("monthCount");
    long displayCount = request.getAttribute("displayCount") == null ? 0L : (Long) request.getAttribute("displayCount");
    List<Inquiry> inquiries = (List<Inquiry>) request.getAttribute("inquiries");
    if (inquiries == null) inquiries = java.util.Collections.emptyList();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saif Textiles | Admin</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Barlow:wght@300;400;500;600;700;800;900&family=Barlow+Condensed:wght@300;400;600;700;800;900&family=IBM+Plex+Mono:wght@300;400;500&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/styles.css">
</head>
<body class="admin-body">
<nav class="navbar navbar-dark fixed-top glass-nav">
    <div class="container-fluid px-3 px-md-5">
        <span class="navbar-brand brand-mark">
            <span>Saif Textiles</span>
            <small>Admin Dashboard</small>
        </span>
        <div class="d-flex gap-2">
            <a class="btn btn-outline-light btn-sm" href="<%= request.getContextPath() %>/">Back to Site</a>
            <% if (authed) { %>
            <a class="btn btn-outline-warning btn-sm" href="<%= request.getContextPath() %>/admin?action=logout">Sign Out</a>
            <% } %>
        </div>
    </div>
</nav>

<main class="admin-shell">
    <div class="container-fluid px-3 px-md-5">
        <% if (!authed) { %>
            <div class="row justify-content-center">
                <div class="col-12 col-md-8 col-lg-5">
                    <div class="panel-box">
                        <div class="section-label">Secure Access</div>
                        <h1 class="section-title mb-3">Admin Portal</h1>
                        <p class="section-copy mb-4">Enter administrator credentials to access the inquiry dashboard.</p>

                        <% if ("badpass".equals(error)) { %>
                        <div class="alert alert-danger rounded-0">Invalid credentials.</div>
                        <% } %>

                        <form method="post" action="<%= request.getContextPath() %>/admin" class="d-grid gap-3">
                            <input type="hidden" name="action" value="login">
                            <div>
                                <label class="form-label">Password</label>
                                <input type="password" name="password" class="form-control" placeholder="Enter password">
                            </div>
                            <button class="btn btn-primary btn-lg" type="submit">Access Dashboard</button>
                            <a class="btn btn-outline-light" href="<%= request.getContextPath() %>/">Back to Site</a>
                        </form>
                        <div class="mt-3 small text-muted">
                            Default password: <code>saif2024</code> (change in production)
                        </div>
                    </div>
                </div>
            </div>
        <% } else { %>
            <div class="row g-3 g-md-4 mb-4">
                <div class="col-12 col-lg-4">
                    <div class="panel-box admin-stat">
                        <div class="stat-box w-100">
                            <div class="stat-label">Total Inquiries</div>
                            <div class="stat-value"><%= totalCount %></div>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-lg-4">
                    <div class="panel-box admin-stat">
                        <div class="stat-box w-100">
                            <div class="stat-label">Long-Term Leads</div>
                            <div class="stat-value text-success"><%= longTermCount %></div>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-lg-4">
                    <div class="panel-box admin-stat">
                        <div class="stat-box w-100">
                            <div class="stat-label">This Month</div>
                            <div class="stat-value text-warning"><%= monthCount %></div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="panel-box mb-4">
                <div class="d-flex flex-column flex-xl-row justify-content-between gap-3 align-items-xl-center">
                    <div>
                        <div class="section-label">Inquiry Management</div>
                        <h1 class="section-title mb-0">Lead Dashboard</h1>
                    </div>
                    <div class="d-flex flex-wrap gap-2">
                        <a class="btn btn-outline-info btn-sm" href="<%= request.getContextPath() %>/admin?action=export">Export CSV</a>
                    </div>
                </div>

                <form method="get" action="<%= request.getContextPath() %>/admin" class="row g-3 mt-3">
                    <div class="col-12 col-lg-3">
                        <label class="form-label">Filter</label>
                        <select name="filter" class="form-select">
                            <option value="all" <%= "all".equalsIgnoreCase(filter) ? "selected" : "" %>>All</option>
                            <option value="longterm" <%= "longterm".equalsIgnoreCase(filter) ? "selected" : "" %>>Long-Term (≥200K)</option>
                            <option value="shortterm" <%= "shortterm".equalsIgnoreCase(filter) ? "selected" : "" %>>Sub-Volume</option>
                        </select>
                    </div>
                    <div class="col-12 col-lg-6">
                        <label class="form-label">Search</label>
                        <input type="text" name="q" value="<%= q == null ? "" : q %>" class="form-control" placeholder="Search by name, company, email, yarn type">
                    </div>
                    <div class="col-12 col-lg-3 d-flex align-items-end gap-2">
                        <button class="btn btn-primary w-100" type="submit">Apply</button>
                    </div>
                </form>

                <div class="table-responsive mt-4">
                    <table class="table table-dark table-hover align-middle mb-0 admin-table">
                        <thead>
                            <tr>
                                <th>Client</th>
                                <th>Yarn Type</th>
                                <th>Monthly Vol.</th>
                                <th>Duration</th>
                                <th>Status</th>
                                <th>Submitted</th>
                                <th>Contact</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (inquiries.isEmpty()) { %>
                            <tr>
                                <td colspan="7" class="text-center text-muted py-4">No inquiries found.</td>
                            </tr>
                            <% } else { %>
                                <% for (Inquiry inq : inquiries) { %>
                                <tr>
                                    <td>
                                        <div class="fw-semibold text-white"><%= inq.getClientName() %></div>
                                        <div class="small text-muted"><%= inq.getCompany() == null ? "" : inq.getCompany() %></div>
                                    </td>
                                    <td><%= inq.getYarnType() %></td>
                                    <td class="<%= inq.isLongTerm() ? "text-success" : "text-muted" %>"><%= inq.getMonthlyVolume() %> m</td>
                                    <td><%= inq.getDuration() == null || inq.getDuration().isBlank() ? "—" : inq.getDuration() %></td>
                                    <td>
                                        <span class="badge rounded-0 <%= inq.isLongTerm() ? "text-bg-info" : "text-bg-secondary" %>">
                                            <%= inq.isLongTerm() ? "Long-Term" : "Sub-Volume" %>
                                        </span>
                                    </td>
                                    <td><%= inq.getSubmittedAt() == null ? "—" : inq.getSubmittedAt().toLocalDate().toString() %></td>
                                    <td>
                                        <a class="link-info text-decoration-none" href="mailto:<%= inq.getEmail() %>"><%= inq.getEmail() %></a>
                                    </td>
                                </tr>
                                <% } %>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <div class="small text-muted mt-3">
                    Showing <%= displayCount %> of <%= totalCount %> inquiries
                </div>
            </div>
        <% } %>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
