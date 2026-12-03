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
        <jsp:param name="title" value="Manage Jobs" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="manageJobs" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Manage Jobs" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Manage Jobs</h1>
                    <p>Edit, close, or remove your published job listings.</p>
                </div>
                <a href="${pageContext.request.contextPath}/views/recruiter/post-job.jsp" class="hs-btn hs-btn-primary">
                    <i class="bi bi-plus-circle"></i>
                    <span>Post a Job</span>
                </a>
            </div>

            <div class="hs-card">
                <div class="hs-toolbar">
                    <input id="recruiterJobSearch" type="text" class="hs-input" style="max-width: 320px;"
                           placeholder="Filter jobs by title or location..." onkeyup="filterItems('recruiterJobSearch', '.job-row')">
                </div>

                <% if (jobs != null && !jobs.isEmpty()) { %>
                    <div class="hs-table-wrap">
                        <table class="hs-table">
                            <thead>
                                <tr>
                                    <th>Title</th>
                                    <th>Location</th>
                                    <th>Salary</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Job job : jobs) {
                                    String jst = job.getStatus() != null ? job.getStatus().toUpperCase() : "OPEN";
                                %>
                                    <tr class="job-row">
                                        <td><strong><%= job.getTitle() %></strong></td>
                                        <td><%= job.getLocation() != null ? job.getLocation() : "Remote" %></td>
                                        <td><%= job.getSalary() != null ? job.getSalary() : "-" %></td>
                                        <td><span class="hs-badge hs-badge-<%= jst.toLowerCase() %>"><%= jst %></span></td>
                                        <td style="display:flex; gap:8px; flex-wrap:wrap;">
                                            <a href="${pageContext.request.contextPath}/editJob?id=<%= job.getJobId() %>"
                                               class="hs-btn hs-btn-secondary hs-btn-sm">
                                                <i class="bi bi-pencil"></i>
                                                <span>Edit</span>
                                            </a>
                                            <a href="${pageContext.request.contextPath}/deleteJob?id=<%= job.getJobId() %>"
                                               class="hs-btn hs-btn-danger hs-btn-sm"
                                               onclick="return confirm('Delete job <%= job.getTitle() %>?');">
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
                        <i class="bi bi-briefcase"></i>
                        <h3>No jobs posted yet</h3>
                        <p>Create your first job listing to start hiring.</p>
                        <a href="${pageContext.request.contextPath}/views/recruiter/post-job.jsp" class="hs-btn hs-btn-primary hs-btn-sm">Post a Job</a>
                    </div>
                <% } %>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
