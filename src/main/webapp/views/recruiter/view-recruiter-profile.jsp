<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Recruiter,model.Company,model.User" %>
<%
    Recruiter recruiter = (Recruiter) request.getAttribute("recruiter");
    Company company = (Company) request.getAttribute("company");
    User user = (User) request.getAttribute("user");
    String name = (String) session.getAttribute("name");
    if (name == null && user != null) {
        name = user.getFullName();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Recruiter Profile" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="profile" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Recruiter Profile" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1><%= name != null ? name : "Recruiter Profile" %></h1>
                    <p><%= user != null ? user.getEmail() : "" %></p>
                </div>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <a href="${pageContext.request.contextPath}/viewCompany" class="hs-btn hs-btn-secondary">
                        <i class="bi bi-building"></i>
                        <span>Company Profile</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/recruiterDashboard" class="hs-btn hs-btn-primary">
                        <i class="bi bi-grid"></i>
                        <span>Dashboard</span>
                    </a>
                </div>
            </div>

            <div class="hs-card" style="max-width: 680px;">
                <div class="hs-form-group">
                    <label>Full Name</label>
                    <p style="color:var(--hs-text-secondary);"><%= name != null ? name : "Not available" %></p>
                </div>
                <div class="hs-form-group">
                    <label>Email</label>
                    <p style="color:var(--hs-text-secondary);"><%= user != null ? user.getEmail() : "Not available" %></p>
                </div>
                <div class="hs-form-group">
                    <label>Designation</label>
                    <p style="color:var(--hs-text-secondary);"><%= recruiter != null && recruiter.getDesignation() != null ? recruiter.getDesignation() : "Not set" %></p>
                </div>
                <div class="hs-form-group" style="margin-bottom:0;">
                    <label>Company</label>
                    <p style="color:var(--hs-text-secondary);"><%= company != null ? company.getCompanyName() : "Not available" %></p>
                </div>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
