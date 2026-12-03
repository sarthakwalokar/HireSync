<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Company" %>
<%
    Company company = (Company) request.getAttribute("company");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Company Profile" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="company" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Company Profile" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1><%= company != null ? company.getCompanyName() : "Company Profile" %></h1>
                    <p><%= (company != null && company.getLocation() != null) ? company.getLocation() : "Organization details" %></p>
                </div>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <% if (company != null) { %>
                        <a href="${pageContext.request.contextPath}/editCompany?id=<%= company.getCompanyId() %>" class="hs-btn hs-btn-primary">
                            <i class="bi bi-pencil"></i>
                            <span>Edit Company</span>
                        </a>
                    <% } %>
                    <a href="${pageContext.request.contextPath}/recruiterDashboard" class="hs-btn hs-btn-secondary">
                        <i class="bi bi-arrow-left"></i>
                        <span>Back to Dashboard</span>
                    </a>
                </div>
            </div>

            <% if (company != null) { %>
                <div class="hs-card" style="max-width: 780px;">
                    <div class="hs-form-group">
                        <label>Company Name</label>
                        <p style="color:var(--hs-text-secondary);"><%= company.getCompanyName() %></p>
                    </div>
                    <div class="hs-form-group">
                        <label>Website</label>
                        <p>
                            <% if (company.getWebsite() != null && !company.getWebsite().isEmpty()) { %>
                                <a href="<%= company.getWebsite() %>" target="_blank" style="color:var(--hs-primary);"><%= company.getWebsite() %></a>
                            <% } else { %>
                                <span style="color:var(--hs-text-muted);">Not provided</span>
                            <% } %>
                        </p>
                    </div>
                    <div class="hs-form-group">
                        <label>Location</label>
                        <p style="color:var(--hs-text-secondary);"><%= company.getLocation() != null ? company.getLocation() : "Not provided" %></p>
                    </div>
                    <div class="hs-form-group" style="margin-bottom:0;">
                        <label>Description</label>
                        <p style="color:var(--hs-text-secondary); white-space:pre-line;"><%= company.getDescription() != null ? company.getDescription() : "No description added." %></p>
                    </div>
                </div>
            <% } else { %>
                <div class="hs-empty-state">
                    <i class="bi bi-building"></i>
                    <h3>No company profile found</h3>
                    <p>Complete recruiter onboarding to set up your company profile.</p>
                    <a href="${pageContext.request.contextPath}/views/recruiter/recruiter-onboarding.jsp" class="hs-btn hs-btn-primary hs-btn-sm">Complete Setup</a>
                </div>
            <% } %>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
