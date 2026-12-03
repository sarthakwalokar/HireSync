<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    User navUser = (User) session.getAttribute("loggedUser");
    String navName = (navUser != null && navUser.getFullName() != null)
            ? navUser.getFullName()
            : (String) session.getAttribute("name");
    if (navName == null) {
        navName = "User";
    }
    String navRole = (navUser != null && navUser.getRole() != null)
            ? navUser.getRole()
            : (String) session.getAttribute("role");
    if (navRole == null) {
        navRole = "MEMBER";
    }
    String navTitle = request.getParameter("pageTitle");
    if (navTitle == null || navTitle.trim().isEmpty()) {
        navTitle = "Workspace";
    }
%>
<header class="hs-navbar">
    <div class="hs-navbar-left">
        <button type="button" class="hs-mobile-toggle" onclick="toggleHireSyncSidebar()" aria-label="Toggle navigation">
            <i class="bi bi-list"></i>
        </button>
        <span class="hs-navbar-title"><%= navTitle %></span>
    </div>
    <div class="hs-navbar-right">
        <span class="hs-role-pill"><%= navRole %></span>
        <span class="hs-user-chip">
            <i class="bi bi-person-circle"></i>
            <span><%= navName %></span>
        </span>
        <a href="${pageContext.request.contextPath}/logout" class="hs-btn hs-btn-secondary hs-btn-sm">
            <i class="bi bi-box-arrow-right"></i>
            <span>Logout</span>
        </a>
    </div>
</header>
