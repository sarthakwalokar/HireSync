<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Candidate" %>
<%
    Candidate candidate = (Candidate) request.getAttribute("candidate");
    String name = (String) session.getAttribute("name");
    String email = (String) session.getAttribute("email");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="My Profile" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="profile" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="My Profile" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1><%= name != null ? name : "Candidate Profile" %></h1>
                    <p><%= email != null ? email : "" %></p>
                </div>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <a href="${pageContext.request.contextPath}/CandidateProfile" class="hs-btn hs-btn-primary">
                        <i class="bi bi-pencil"></i>
                        <span>Edit Profile</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/viewResume" class="hs-btn hs-btn-secondary">
                        <i class="bi bi-file-earmark-text"></i>
                        <span>View Resume</span>
                    </a>
                </div>
            </div>

            <% if (candidate != null) { %>
                <div class="hs-grid-2">
                    <div class="hs-card">
                        <div class="hs-card-header">
                            <h2 class="hs-card-title">Professional Summary</h2>
                        </div>
                        <div class="hs-form-group">
                            <label>Headline</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getHeadline() != null ? candidate.getHeadline() : "Not set" %></p>
                        </div>
                        <div class="hs-form-group">
                            <label>Education</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getEducation() != null ? candidate.getEducation() : "Not set" %></p>
                        </div>
                        <div class="hs-form-group" style="margin-bottom:0;">
                            <label>Experience</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getExperienceYears() %> years</p>
                        </div>
                    </div>

                    <div class="hs-card">
                        <div class="hs-card-header">
                            <h2 class="hs-card-title">Skills &amp; Links</h2>
                        </div>
                        <div class="hs-form-group">
                            <label>Skills</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getSkills() != null ? candidate.getSkills() : "No skills added" %></p>
                        </div>
                        <div class="hs-form-group">
                            <label>LinkedIn</label>
                            <p>
                                <% if (candidate.getLinkedInUrl() != null && !candidate.getLinkedInUrl().isEmpty()) { %>
                                    <a href="<%= candidate.getLinkedInUrl() %>" target="_blank" style="color:var(--hs-primary);"><%= candidate.getLinkedInUrl() %></a>
                                <% } else { %>
                                    <span style="color:var(--hs-text-muted);">Not provided</span>
                                <% } %>
                            </p>
                        </div>
                        <div class="hs-form-group" style="margin-bottom:0;">
                            <label>GitHub</label>
                            <p>
                                <% if (candidate.getGitUrl() != null && !candidate.getGitUrl().isEmpty()) { %>
                                    <a href="<%= candidate.getGitUrl() %>" target="_blank" style="color:var(--hs-primary);"><%= candidate.getGitUrl() %></a>
                                <% } else { %>
                                    <span style="color:var(--hs-text-muted);">Not provided</span>
                                <% } %>
                            </p>
                        </div>
                    </div>
                </div>
            <% } else { %>
                <div class="hs-empty-state">
                    <i class="bi bi-person"></i>
                    <h3>Profile not completed yet</h3>
                    <p>Add your skills, education, and experience to get matched with relevant roles.</p>
                    <a href="${pageContext.request.contextPath}/CandidateProfile" class="hs-btn hs-btn-primary hs-btn-sm">Complete Profile</a>
                </div>
            <% } %>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
