<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Application" %>
<%
    List<Application> applications = (List<Application>) request.getAttribute("applications");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="My Applications" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="applications" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="My Applications" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>My Applications</h1>
                    <p>Track the status of every role you have applied to.</p>
                </div>
                <a href="${pageContext.request.contextPath}/browseJobs" class="hs-btn hs-btn-primary">
                    <i class="bi bi-briefcase"></i>
                    <span>Browse More Jobs</span>
                </a>
            </div>

            <div class="hs-card">
                <div class="hs-toolbar">
                    <input id="appSearchInput" type="text" class="hs-input" style="max-width: 320px;"
                           placeholder="Filter by job title or company..." onkeyup="filterApplications()">
                </div>

                <% if (applications != null && !applications.isEmpty()) { %>
                    <div class="hs-table-wrap">
                        <table class="hs-table">
                            <thead>
                                <tr>
                                    <th>Job Title</th>
                                    <th>Company</th>
                                    <th>Status</th>
                                    <th>Applied On</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Application app : applications) {
                                    String st = app.getStatus() != null ? app.getStatus().toUpperCase() : "APPLIED";
                                    String badgeClass = "hs-badge-" + st.toLowerCase();
                                %>
                                    <tr class="app-row">
                                        <td><strong><%= app.getJobTitle() %></strong></td>
                                        <td><%= app.getCompanyName() %></td>
                                        <td><span class="hs-badge <%= badgeClass %>"><%= st %></span></td>
                                        <td><%= app.getAppliedAt() %></td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div class="hs-empty-state">
                        <i class="bi bi-clipboard"></i>
                        <h3>No applications yet</h3>
                        <p>Start applying to open roles to track your hiring progress here.</p>
                        <a href="${pageContext.request.contextPath}/browseJobs" class="hs-btn hs-btn-primary hs-btn-sm">Browse Jobs</a>
                    </div>
                <% } %>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>

<script>
function filterApplications() {
    filterItems('appSearchInput', '.app-row');
}
</script>
</body>
</html>
