<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="model.Job" %>
<%
    String name = (String) session.getAttribute("name");
    if (name == null) {
        name = "Candidate";
    }
    Integer totalApplications = (Integer) request.getAttribute("totalApplications");
    Integer shortlisted = (Integer) request.getAttribute("shortlisted");
    List<Job> recentJobs = (List<Job>) request.getAttribute("recentJobs");
    Map<Integer, Integer> matchScores = (Map<Integer, Integer>) request.getAttribute("matchScores");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Candidate Dashboard" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="dashboard" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Candidate Workspace" />
        </jsp:include>

        <main class="hs-content">
            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="hs-alert hs-alert-success">
                    <i class="bi bi-check-circle"></i>
                    <span>Signed in successfully. Welcome back, <%= name %>.</span>
                </div>
            <% } else if ("resumeSaved".equals(request.getParameter("msg"))) { %>
                <div class="hs-alert hs-alert-success">
                    <i class="bi bi-check-circle"></i>
                    <span>Your resume has been uploaded and saved.</span>
                </div>
            <% } else if (request.getParameter("error") != null) { %>
                <div class="hs-alert hs-alert-danger">
                    <i class="bi bi-exclamation-circle"></i>
                    <span>Action could not be completed (<%= request.getParameter("error") %>). Please check your file and try again.</span>
                </div>
            <% } %>

            <div class="hs-page-header">
                <div>
                    <h1>Welcome back, <%= name %></h1>
                    <p>Explore open roles, track your applications, and keep your profile up to date.</p>
                </div>
                <a href="${pageContext.request.contextPath}/browseJobs" class="hs-btn hs-btn-primary">
                    <i class="bi bi-briefcase"></i>
                    <span>Browse All Jobs</span>
                </a>
            </div>

            <div class="hs-stat-grid">
                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Total Applications</span>
                        <span class="hs-stat-icon"><i class="bi bi-send"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= totalApplications != null ? totalApplications : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Shortlisted</span>
                        <span class="hs-stat-icon"><i class="bi bi-check2-circle"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= shortlisted != null ? shortlisted : 0 %></div>
                </div>

                <div class="hs-stat-card">
                    <div class="hs-stat-top">
                        <span class="hs-stat-label">Recent Openings</span>
                        <span class="hs-stat-icon"><i class="bi bi-briefcase"></i></span>
                    </div>
                    <div class="hs-stat-value"><%= recentJobs != null ? recentJobs.size() : 0 %></div>
                </div>
            </div>

            <div class="hs-card" style="margin-bottom: 24px;">
                <form action="${pageContext.request.contextPath}/searchJobs" method="get" class="hs-toolbar" style="margin-bottom: 0;">
                    <input type="text" name="keyword" class="hs-input" style="flex: 1; min-width: 220px;"
                           placeholder="Search jobs by title, skills, or location..."
                           value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
                    <button type="submit" class="hs-btn hs-btn-primary">
                        <i class="bi bi-search"></i>
                        <span>Search Jobs</span>
                    </button>
                </form>
            </div>

            <div class="hs-card">
                <div class="hs-card-header">
                    <h2 class="hs-card-title">Recent Opportunities</h2>
                    <a href="${pageContext.request.contextPath}/browseJobs" class="hs-btn hs-btn-secondary hs-btn-sm">
                        View All Jobs
                    </a>
                </div>

                <% if (recentJobs != null && !recentJobs.isEmpty()) { %>
                    <div class="hs-job-grid">
                        <% for (Job job : recentJobs) { %>
                            <div class="hs-job-card">
                                <div style="display:flex; justify-content:space-between; align-items:flex-start; gap:10px;">
                                    <h3 style="font-size:1.02rem; font-weight:600; color:var(--hs-text);"><%= job.getTitle() %></h3>
                                    <% if (matchScores != null && matchScores.containsKey(job.getJobId())) { %>
                                        <span class="hs-badge hs-badge-info"><%= matchScores.get(job.getJobId()) %>% Match</span>
                                    <% } %>
                                </div>

                                <div class="hs-job-meta">
                                    <span><i class="bi bi-geo-alt"></i> <%= job.getLocation() != null ? job.getLocation() : "Remote" %></span>
                                    <% if (job.getSalary() != null && !job.getSalary().isEmpty()) { %>
                                        <span><i class="bi bi-cash-stack"></i> <%= job.getSalary() %></span>
                                    <% } %>
                                    <span><i class="bi bi-clock"></i> <%= job.getExperienceReq() %>+ yrs</span>
                                </div>

                                <p class="hs-job-desc"><%= job.getDescription() != null ? job.getDescription() : "" %></p>

                                <div style="margin-top:auto; padding-top:8px;">
                                    <a href="${pageContext.request.contextPath}/viewJobDetails?jobId=<%= job.getJobId() %>"
                                       class="hs-btn hs-btn-secondary hs-btn-sm">
                                        <span>View Details</span>
                                        <i class="bi bi-arrow-right"></i>
                                    </a>
                                </div>
                            </div>
                        <% } %>
                    </div>
                <% } else { %>
                    <div class="hs-empty-state">
                        <i class="bi bi-briefcase"></i>
                        <h3>No matching jobs found</h3>
                        <p>Try a different search keyword or browse all open positions.</p>
                        <a href="${pageContext.request.contextPath}/browseJobs" class="hs-btn hs-btn-primary hs-btn-sm">Browse All Jobs</a>
                    </div>
                <% } %>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
