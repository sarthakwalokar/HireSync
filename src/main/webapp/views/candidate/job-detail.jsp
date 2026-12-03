<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Job" %>
<%
    Job job = (Job) request.getAttribute("job");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Job Details" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="browseJobs" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Job Details" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1><%= job != null ? job.getTitle() : "Job Not Found" %></h1>
                    <p><%= (job != null && job.getCompanyName() != null) ? job.getCompanyName() : "Position overview and requirements" %></p>
                </div>
                <a href="${pageContext.request.contextPath}/browseJobs" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Jobs</span>
                </a>
            </div>

            <% if (job != null) { %>
                <div class="hs-card">
                    <div class="hs-job-meta" style="margin-bottom: 20px; padding-bottom: 16px; border-bottom: 1px solid var(--hs-border);">
                        <span><i class="bi bi-geo-alt"></i> <%= job.getLocation() != null ? job.getLocation() : "Not specified" %></span>
                        <span><i class="bi bi-cash-stack"></i> <%= job.getSalary() != null ? job.getSalary() : "Competitive" %></span>
                        <span><i class="bi bi-clock"></i> <%= job.getExperienceReq() %>+ years experience</span>
                        <span class="hs-badge hs-badge-open"><%= job.getStatus() != null ? job.getStatus() : "OPEN" %></span>
                    </div>

                    <div class="hs-form-group">
                        <label>Role Description</label>
                        <div style="color: var(--hs-text-secondary); white-space: pre-line; line-height: 1.7;"><%= job.getDescription() %></div>
                    </div>

                    <div style="display:flex; gap:12px; flex-wrap:wrap; margin-top: 24px; padding-top: 18px; border-top: 1px solid var(--hs-border);">
                        <a href="${pageContext.request.contextPath}/applyJob?jobId=<%= job.getJobId() %>"
                           class="hs-btn hs-btn-primary">
                            <i class="bi bi-send"></i>
                            <span>Apply Now</span>
                        </a>
                        <a href="${pageContext.request.contextPath}/candidateDashboard" class="hs-btn hs-btn-secondary">
                            <span>Return to Dashboard</span>
                        </a>
                    </div>
                </div>
            <% } else { %>
                <div class="hs-empty-state">
                    <i class="bi bi-exclamation-circle"></i>
                    <h3>Job listing not found</h3>
                    <p>This job posting may have been closed or removed.</p>
                    <a href="${pageContext.request.contextPath}/browseJobs" class="hs-btn hs-btn-primary hs-btn-sm">Browse Jobs</a>
                </div>
            <% } %>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
