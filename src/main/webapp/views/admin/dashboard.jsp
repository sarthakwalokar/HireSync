<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%
    String adminName = (String) session.getAttribute("name");
    if (adminName == null) {
        adminName = "Administrator";
    }
    Integer totalUsers = (Integer) request.getAttribute("totalUsers");
    Integer totalRecruiters = (Integer) request.getAttribute("totalRecruiters");
    Integer totalCandidates = (Integer) request.getAttribute("totalCandidates");
    Integer totalCompanies = (Integer) request.getAttribute("totalCompanies");
    Integer totalJobs = (Integer) request.getAttribute("totalJobs");
    Integer totalApplications = (Integer) request.getAttribute("totalApplications");
    List<User> recentUsers = (List<User>) request.getAttribute("recentUsers");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Admin Dashboard" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="dashboard" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Admin Overview" />
        </jsp:include>

        <main class="hs-content">
            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="hs-alert hs-alert-success">
                    <i class="bi bi-check-circle"></i>
                    <span>Signed in to the HireSync Admin workspace.</span>
                </div>
            <% } %>

            <div class="hs-page-header">
                <div>
                    <h1>Welcome back, <%= adminName %></h1>
                    <p>Monitor platform metrics and manage registered accounts across HireSync.</p>
                </div>
                <a href="${pageContext.request.contextPath}/manageUsers" class="hs-btn hs-btn-primary">
                    <i class="bi bi-people"></i>
                    <span>Manage All Users</span>
                </a>
            </div>

            <div class="hs-stat-grid">
                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Total Users</span>
                        <span class="hs-stat-icon"><i class="bi bi-people"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalUsers != null ? totalUsers : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Recruiters</span>
                        <span class="hs-stat-icon"><i class="bi bi-person-badge"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalRecruiters != null ? totalRecruiters : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Candidates</span>
                        <span class="hs-stat-icon"><i class="bi bi-mortarboard"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalCandidates != null ? totalCandidates : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Companies</span>
                        <span class="hs-stat-icon"><i class="bi bi-building"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalCompanies != null ? totalCompanies : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Total Jobs</span>
                        <span class="hs-stat-icon"><i class="bi bi-briefcase"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalJobs != null ? totalJobs : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Applications</span>
                        <span class="hs-stat-icon"><i class="bi bi-file-earmark-text"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalApplications != null ? totalApplications : 0 %></div>
                </div>
            </div>

            <div class="hs-card">
                <div class="hs-card-header">
                    <h2 class="hs-card-title">Recent Platform Users</h2>
                    <a href="${pageContext.request.contextPath}/manageUsers" class="hs-btn hs-btn-secondary hs-btn-sm">
                        View All
                    </a>
                </div>

                <% if (recentUsers != null && !recentUsers.isEmpty()) { %>
                    <div class="hs-table-wrap">
                        <table class="hs-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (User u : recentUsers) {
                                    String role = u.getRole() != null ? u.getRole().toUpperCase() : "USER";
                                    String badgeClass = "ADMIN".equals(role) ? "hs-badge-danger"
                                            : ("RECRUITER".equals(role) ? "hs-badge-info" : "hs-badge-success");
                                %>
                                    <tr>
                                        <td>#<%= u.getUserId() %></td>
                                        <td><strong><%= u.getFullName() %></strong></td>
                                        <td><%= u.getEmail() %></td>
                                        <td><span class="hs-badge <%= badgeClass %>"><%= role %></span></td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/deleteUser?id=<%= u.getUserId() %>"
                                               class="hs-btn hs-btn-danger hs-btn-sm"
                                               onclick="return confirm('Delete user <%= u.getFullName() %>?');">
                                                <i class="bi bi-trash"></i>
                                                <span>Delete</span>
                                            </a>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div class="hs-empty-state">
                        <i class="bi bi-people"></i>
                        <h3>No users found</h3>
                        <p>Registered accounts will appear here as users join the platform.</p>
                    </div>
                <% } %>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
