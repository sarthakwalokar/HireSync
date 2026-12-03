<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>
<%
    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Browse Jobs" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="browseJobs" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Browse Jobs" />
        </jsp:include>

        <main class="hs-content">
            <% if ("true".equals(request.getParameter("success"))) { %>
                <div class="hs-alert hs-alert-success">
                    <i class="bi bi-check-circle"></i>
                    <span>Application submitted successfully.</span>
                </div>
            <% } else if ("true".equals(request.getParameter("already"))) { %>
                <div class="hs-alert hs-alert-info">
                    <i class="bi bi-info-circle"></i>
                    <span>You have already applied for this position.</span>
                </div>
            <% } else if ("true".equals(request.getParameter("error"))) { %>
                <div class="hs-alert hs-alert-danger">
                    <i class="bi bi-exclamation-circle"></i>
                    <span>Unable to submit application. Please try again.</span>
                </div>
            <% } %>

            <div class="hs-page-header">
                <div>
                    <h1>Open Positions</h1>
                    <p>Filter available opportunities by title, company, or location.</p>
                </div>
                <a href="${pageContext.request.contextPath}/candidateDashboard" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Dashboard</span>
                </a>
            </div>

            <div class="hs-toolbar">
                <input id="jobFilterInput" type="text" class="hs-input" style="max-width: 380px;"
                       placeholder="Filter by title, company, location, or skill..."
                       onkeyup="filterItems('jobFilterInput', '.hs-job-card')">
            </div>

            <% if (jobs != null && !jobs.isEmpty()) { %>
                <div class="hs-job-grid">
                    <% for (Job job : jobs) { %>
                        <div class="hs-job-card">
                            <div style="display:flex; justify-content:space-between; align-items:flex-start; gap:8px;">
                                <div>
                                    <h3 style="font-size:1.05rem; font-weight:600;"><%= job.getTitle() %></h3>
                                    <% if (job.getCompanyName() != null) { %>
                                        <span style="font-size:0.85rem; color:var(--hs-primary); font-weight:600;"><%= job.getCompanyName() %></span>
                                    <% } %>
                                </div>
                                <span class="hs-badge hs-badge-open"><%= job.getStatus() != null ? job.getStatus() : "OPEN" %></span>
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
                                   class="hs-btn hs-btn-primary hs-btn-sm">
                                    <span>View &amp; Apply</span>
                                    <i class="bi bi-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="hs-empty-state">
                    <i class="bi bi-briefcase"></i>
                    <h3>No open jobs available</h3>
                    <p>Check back soon for new openings from recruiters.</p>
                </div>
            <% } %>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
