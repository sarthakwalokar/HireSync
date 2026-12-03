<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Application" %>
<%@ page import="model.Job" %>
<%
    String name = (String) session.getAttribute("name");
    if (name == null) {
        name = "Recruiter";
    }
    Integer totalJobs = (Integer) request.getAttribute("totalJobs");
    Integer totalApplicants = (Integer) request.getAttribute("totalApplicants");
    Integer shortlisted = (Integer) request.getAttribute("shortlisted");
    Integer rejected = (Integer) request.getAttribute("rejected");
    List<Application> recentApplications = (List<Application>) request.getAttribute("recentApplications");
    List<Job> activeJobs = (List<Job>) request.getAttribute("activeJobs");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Recruiter Dashboard" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="dashboard" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Recruiter Workspace" />
        </jsp:include>

        <main class="hs-content">
            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="hs-alert hs-alert-success">
                    <i class="bi bi-check-circle"></i>
                    <span>Signed in successfully. Welcome back, <%= name %>.</span>
                </div>
            <% } %>

            <div class="hs-page-header">
                <div>
                    <h1>Recruiter Dashboard</h1>
                    <p>Manage job postings, review applicants, and track your hiring pipeline.</p>
                </div>
                <a href="${pageContext.request.contextPath}/views/recruiter/post-job.jsp" class="hs-btn hs-btn-primary">
                    <i class="bi bi-plus-circle"></i>
                    <span>Post a New Job</span>
                </a>
            </div>

            <div class="hs-stat-grid">
                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Total Jobs</span>
                        <span class="hs-stat-icon"><i class="bi bi-briefcase"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalJobs != null ? totalJobs : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Applicants</span>
                        <span class="hs-stat-icon"><i class="bi bi-people"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalApplicants != null ? totalApplicants : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Shortlisted</span>
                        <span class="hs-stat-icon"><i class="bi bi-check-circle"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= shortlisted != null ? shortlisted : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Rejected</span>
                        <span class="hs-stat-icon"><i class="bi bi-x-circle"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= rejected != null ? rejected : 0 %></div>
                </div>
            </div>

            <div class="hs-grid-2">
                <div class="hs-card">
                    <div class="hs-card-header">
                        <h2 class="hs-card-title">Recent Applications</h2>
                        <a href="${pageContext.request.contextPath}/viewApplicants" class="hs-btn hs-btn-secondary hs-btn-sm">
                            View All
                        </a>
                    </div>

                    <% if (recentApplications != null && !recentApplications.isEmpty()) { %>
                        <div class="hs-table-wrap">
                            <table class="hs-table">
                                <thead>
                                    <tr>
                                        <th>Candidate</th>
                                        <th>Job</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Application app : recentApplications) {
                                        String st = app.getStatus() != null ? app.getStatus().toUpperCase() : "APPLIED";
                                    %>
                                        <tr>
                                            <td><strong><%= app.getCandidateName() %></strong></td>
                                            <td><%= app.getJobTitle() %></td>
                                            <td><span class="hs-badge hs-badge-<%= st.toLowerCase() %>"><%= st %></span></td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="hs-empty-state">
                            <i class="bi bi-people"></i>
                            <h3>No recent applications</h3>
                            <p>Incoming candidate applications will appear here.</p>
                        </div>
                    <% } %>
                </div>

                <div class="hs-card">
                    <div class="hs-card-header">
                        <h2 class="hs-card-title">Active Jobs</h2>
                        <a href="${pageContext.request.contextPath}/manageJobs" class="hs-btn hs-btn-secondary hs-btn-sm">
                            Manage Jobs
                        </a>
                    </div>

                    <% if (activeJobs != null && !activeJobs.isEmpty()) { %>
                        <div class="hs-table-wrap">
                            <table class="hs-table">
                                <thead>
                                    <tr>
                                        <th>Title</th>
                                        <th>Location</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% for (Job job : activeJobs) {
                                        String jst = job.getStatus() != null ? job.getStatus().toUpperCase() : "OPEN";
                                    %>
                                        <tr>
                                            <td><strong><%= job.getTitle() %></strong></td>
                                            <td><%= job.getLocation() != null ? job.getLocation() : "Remote" %></td>
                                            <td><span class="hs-badge hs-badge-<%= jst.toLowerCase() %>"><%= jst %></span></td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="hs-empty-state">
                            <i class="bi bi-briefcase"></i>
                            <h3>No active jobs</h3>
                            <p>Post your first job listing to start receiving applications.</p>
                            <a href="${pageContext.request.contextPath}/views/recruiter/post-job.jsp" class="hs-btn hs-btn-primary hs-btn-sm">Post a Job</a>
                        </div>
                    <% } %>
                </div>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
