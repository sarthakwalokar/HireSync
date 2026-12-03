<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    User sideUser = (User) session.getAttribute("loggedUser");
    String sideRole = (sideUser != null && sideUser.getRole() != null)
            ? sideUser.getRole().toUpperCase()
            : "";
    String activeNav = request.getParameter("activeNav");
    if (activeNav == null) {
        activeNav = "";
    }
    String ctx = request.getContextPath();
    String homeUrl = ctx + "/index.jsp";
    if ("ADMIN".equals(sideRole)) {
        homeUrl = ctx + "/adminDashboard";
    } else if ("RECRUITER".equals(sideRole)) {
        homeUrl = ctx + "/recruiterDashboard";
    } else if ("CANDIDATE".equals(sideRole)) {
        homeUrl = ctx + "/candidateDashboard";
    }
%>
<aside id="hsSidebar" class="hs-sidebar">
    <a href="<%= homeUrl %>" class="hs-sidebar-brand">
        <span class="hs-brand-mark">H</span>
        <span>HireSync</span>
    </a>

    <nav class="hs-sidebar-nav">
        <% if ("CANDIDATE".equals(sideRole)) { %>
            <span class="hs-nav-section">Candidate</span>
            <a href="<%= ctx %>/candidateDashboard" class="hs-nav-link <%= "dashboard".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-grid"></i><span>Dashboard</span>
            </a>
            <a href="<%= ctx %>/browseJobs" class="hs-nav-link <%= "browseJobs".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-briefcase"></i><span>Browse Jobs</span>
            </a>
            <a href="<%= ctx %>/myApplications" class="hs-nav-link <%= "applications".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-clipboard-check"></i><span>My Applications</span>
            </a>
            <span class="hs-nav-section">Account</span>
            <a href="<%= ctx %>/viewProfile" class="hs-nav-link <%= "profile".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-person"></i><span>My Profile</span>
            </a>
            <a href="<%= ctx %>/viewResume" class="hs-nav-link <%= "resume".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-file-earmark-text"></i><span>My Resume</span>
            </a>
        <% } else if ("RECRUITER".equals(sideRole)) { %>
            <span class="hs-nav-section">Recruiter</span>
            <a href="<%= ctx %>/recruiterDashboard" class="hs-nav-link <%= "dashboard".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-grid"></i><span>Dashboard</span>
            </a>
            <a href="<%= ctx %>/views/recruiter/post-job.jsp" class="hs-nav-link <%= "postJob".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-plus-circle"></i><span>Post a Job</span>
            </a>
            <a href="<%= ctx %>/manageJobs" class="hs-nav-link <%= "manageJobs".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-briefcase"></i><span>Manage Jobs</span>
            </a>
            <a href="<%= ctx %>/viewApplicants" class="hs-nav-link <%= "applicants".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-people"></i><span>Applicants</span>
            </a>
            <span class="hs-nav-section">Organization</span>
            <a href="<%= ctx %>/viewCompany" class="hs-nav-link <%= "company".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-building"></i><span>Company Profile</span>
            </a>
            <a href="<%= ctx %>/viewRecruiterProfile" class="hs-nav-link <%= "profile".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-person"></i><span>My Profile</span>
            </a>
        <% } else if ("ADMIN".equals(sideRole)) { %>
            <span class="hs-nav-section">Administration</span>
            <a href="<%= ctx %>/adminDashboard" class="hs-nav-link <%= "dashboard".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-speedometer2"></i><span>Overview</span>
            </a>
            <a href="<%= ctx %>/manageUsers" class="hs-nav-link <%= "manageUsers".equals(activeNav) ? "active" : "" %>">
                <i class="bi bi-people"></i><span>Manage Users</span>
            </a>
        <% } %>
    </nav>

    <div class="hs-sidebar-footer">
        <a href="<%= ctx %>/logout" class="hs-nav-link">
            <i class="bi bi-box-arrow-right"></i><span>Sign Out</span>
        </a>
    </div>
</aside>
