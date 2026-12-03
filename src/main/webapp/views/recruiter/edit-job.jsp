<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Job" %>
<%
    Job job = (Job) request.getAttribute("job");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Edit Job" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="manageJobs" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Edit Job" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Edit Job Posting</h1>
                    <p>Update role requirements, compensation, or open/closed status.</p>
                </div>
                <a href="${pageContext.request.contextPath}/manageJobs" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Manage Jobs</span>
                </a>
            </div>

            <% if (job != null) { %>
                <div class="hs-card" style="max-width: 780px;">
                    <form action="${pageContext.request.contextPath}/editJob" method="post">
                        <input type="hidden" name="jobId" value="<%= job.getJobId() %>">

                        <div class="hs-form-group">
                            <label for="title">Job Title</label>
                            <input id="title" type="text" name="title" class="hs-input" value="<%= job.getTitle() %>" required>
                        </div>

                        <div class="hs-form-group">
                            <label for="description">Description</label>
                            <textarea id="description" name="description" class="hs-textarea" rows="5"><%= job.getDescription() %></textarea>
                        </div>

                        <div class="hs-form-grid">
                            <div class="hs-form-group">
                                <label for="location">Location</label>
                                <input id="location" type="text" name="location" class="hs-input" value="<%= job.getLocation() %>">
                            </div>

                            <div class="hs-form-group">
                                <label for="salary">Salary</label>
                                <input id="salary" type="text" name="salary" class="hs-input" value="<%= job.getSalary() %>">
                            </div>
                        </div>

                        <div class="hs-form-grid">
                            <div class="hs-form-group">
                                <label for="experienceRequired">Experience Required (Years)</label>
                                <input id="experienceRequired" type="number" min="0" name="experienceRequired" class="hs-input" value="<%= job.getExperienceReq() %>">
                            </div>

                            <div class="hs-form-group">
                                <label for="status">Status</label>
                                <select id="status" name="status" class="hs-select">
                                    <option value="OPEN" <%= "OPEN".equals(job.getStatus()) ? "selected" : "" %>>OPEN</option>
                                    <option value="CLOSED" <%= "CLOSED".equals(job.getStatus()) ? "selected" : "" %>>CLOSED</option>
                                </select>
                            </div>
                        </div>

                        <div style="display:flex; gap:10px; margin-top:10px;">
                            <button type="submit" class="hs-btn hs-btn-primary">
                                <i class="bi bi-check-lg"></i>
                                <span>Update Job</span>
                            </button>
                            <a href="${pageContext.request.contextPath}/manageJobs" class="hs-btn hs-btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            <% } else { %>
                <div class="hs-empty-state">
                    <i class="bi bi-exclamation-circle"></i>
                    <h3>Job not found</h3>
                    <p>Unable to load this job posting for editing.</p>
                </div>
            <% } %>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
