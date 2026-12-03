<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Application" %>
<%
    List<Application> applicants = (List<Application>) request.getAttribute("applicants");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Applicants" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="applicants" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Applicant Management" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Applicants</h1>
                    <p>Review candidates, inspect profiles, and update application statuses.</p>
                </div>
                <a href="${pageContext.request.contextPath}/recruiterDashboard" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Dashboard</span>
                </a>
            </div>

            <div class="hs-card">
                <div class="hs-toolbar">
                    <input id="applicantSearch" type="text" class="hs-input" style="max-width: 300px;"
                           placeholder="Search candidate, email, or job..." onkeyup="filterApplicants()">
                    <select id="applicantStatusFilter" class="hs-select" style="max-width: 190px;" onchange="filterApplicants()">
                        <option value="">All Statuses</option>
                        <option value="APPLIED">Applied</option>
                        <option value="SHORTLISTED">Shortlisted</option>
                        <option value="REJECTED">Rejected</option>
                    </select>
                </div>

                <% if (applicants != null && !applicants.isEmpty()) { %>
                    <div class="hs-table-wrap">
                        <table class="hs-table">
                            <thead>
                                <tr>
                                    <th>Candidate</th>
                                    <th>Email</th>
                                    <th>Job</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Application app : applicants) {
                                    String st = app.getStatus() != null ? app.getStatus().toUpperCase() : "APPLIED";
                                %>
                                    <tr class="applicant-row" data-status="<%= st %>">
                                        <td><strong><%= app.getCandidateName() %></strong></td>
                                        <td><%= app.getCandidateEmail() %></td>
                                        <td><%= app.getJobTitle() %></td>
                                        <td><span class="hs-badge hs-badge-<%= st.toLowerCase() %>"><%= st %></span></td>
                                        <td style="display:flex; gap:6px; flex-wrap:wrap;">
                                            <a class="hs-btn hs-btn-success hs-btn-sm"
                                               href="${pageContext.request.contextPath}/updateApplicationStatus?id=<%= app.getApplicationId() %>&status=SHORTLISTED">
                                                <i class="bi bi-check-lg"></i>
                                                <span>Shortlist</span>
                                            </a>
                                            <a class="hs-btn hs-btn-danger hs-btn-sm"
                                               href="${pageContext.request.contextPath}/updateApplicationStatus?id=<%= app.getApplicationId() %>&status=REJECTED">
                                                <i class="bi bi-x-lg"></i>
                                                <span>Reject</span>
                                            </a>
                                            <a class="hs-btn hs-btn-secondary hs-btn-sm"
                                               href="${pageContext.request.contextPath}/viewCandidateProfile?userId=<%= app.getUserId() %>">
                                                <i class="bi bi-person"></i>
                                                <span>View Profile</span>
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
                        <h3>No applicants yet</h3>
                        <p>When candidates apply to your job postings, they will appear here.</p>
                    </div>
                <% } %>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>

<script>
function filterApplicants() {
    var q = (document.getElementById('applicantSearch').value || '').toLowerCase().trim();
    var status = document.getElementById('applicantStatusFilter').value;
    document.querySelectorAll('.applicant-row').forEach(function (row) {
        var text = row.textContent.toLowerCase();
        var rowStatus = row.getAttribute('data-status') || '';
        row.style.display = (text.indexOf(q) !== -1 && (!status || rowStatus === status)) ? '' : 'none';
    });
}
</script>
</body>
</html>
