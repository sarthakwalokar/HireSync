<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Company" %>
<%
    Company company = (Company) request.getAttribute("company");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Edit Company" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="company" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Edit Company Profile" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Edit Company Profile</h1>
                    <p>Update your organization details visible to candidates.</p>
                </div>
                <a href="${pageContext.request.contextPath}/viewCompany" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Company</span>
                </a>
            </div>

            <% if (company != null) { %>
                <div class="hs-card" style="max-width: 780px;">
                    <form action="${pageContext.request.contextPath}/editCompany" method="post">
                        <input type="hidden" name="companyId" value="<%= company.getCompanyId() %>">

                        <div class="hs-form-group">
                            <label for="companyName">Company Name</label>
                            <input id="companyName" type="text" name="companyName" class="hs-input"
                                   value="<%= company.getCompanyName() %>" required>
                        </div>

                        <div class="hs-form-grid">
                            <div class="hs-form-group">
                                <label for="website">Website</label>
                                <input id="website" type="text" name="website" class="hs-input"
                                       value="<%= company.getWebsite() != null ? company.getWebsite() : "" %>">
                            </div>

                            <div class="hs-form-group">
                                <label for="location">Location</label>
                                <input id="location" type="text" name="location" class="hs-input"
                                       value="<%= company.getLocation() != null ? company.getLocation() : "" %>">
                            </div>
                        </div>

                        <div class="hs-form-group">
                            <label for="description">Description</label>
                            <textarea id="description" name="description" class="hs-textarea" rows="5"><%= company.getDescription() != null ? company.getDescription() : "" %></textarea>
                        </div>

                        <div style="display:flex; gap:10px; margin-top:10px;">
                            <button type="submit" class="hs-btn hs-btn-primary">
                                <i class="bi bi-check-lg"></i>
                                <span>Update Company</span>
                            </button>
                            <a href="${pageContext.request.contextPath}/viewCompany" class="hs-btn hs-btn-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            <% } else { %>
                <div class="hs-empty-state">
                    <i class="bi bi-building"></i>
                    <h3>Company not found</h3>
                    <p>Unable to load company details for editing.</p>
                </div>
            <% } %>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
