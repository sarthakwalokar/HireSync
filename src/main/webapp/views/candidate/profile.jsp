<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Candidate" %>
<%
    Candidate candidate = (Candidate) request.getAttribute("candidate");
    String msg = (String) request.getAttribute("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Edit Candidate Profile" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="profile" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Candidate Profile" />
        </jsp:include>

        <main class="hs-content">
            <% if (msg != null && !msg.trim().isEmpty()) { %>
                <div class="hs-alert hs-alert-info">
                    <i class="bi bi-info-circle"></i>
                    <span><%= msg %></span>
                </div>
            <% } %>

            <div class="hs-page-header">
                <div>
                    <h1>Candidate Profile</h1>
                    <p>Keep your skills, experience, and links current so recruiters can evaluate your fit.</p>
                </div>
                <a href="${pageContext.request.contextPath}/viewProfile" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>View Profile</span>
                </a>
            </div>

            <div class="hs-card">
                <form action="${pageContext.request.contextPath}/CandidateProfile" method="post">
                    <div class="hs-form-grid">
                        <div class="hs-form-group">
                            <label for="headline">Professional Headline</label>
                            <input id="headline" type="text" name="headline" class="hs-input"
                                   value="<%= candidate != null && candidate.getHeadline() != null ? candidate.getHeadline() : "" %>"
                                   placeholder="e.g. Java Backend Developer">
                        </div>

                        <div class="hs-form-group">
                            <label for="experienceYears">Experience (Years)</label>
                            <input id="experienceYears" type="number" min="0" name="experienceYears" class="hs-input"
                                   value="<%= candidate != null ? candidate.getExperienceYears() : 0 %>">
                        </div>
                    </div>

                    <div class="hs-form-group">
                        <label for="education">Education</label>
                        <input id="education" type="text" name="education" class="hs-input"
                               value="<%= candidate != null && candidate.getEducation() != null ? candidate.getEducation() : "" %>"
                               placeholder="e.g. B.Tech Computer Science">
                    </div>

                    <div class="hs-form-group">
                        <label for="skills">Skills (comma-separated)</label>
                        <textarea id="skills" name="skills" class="hs-textarea"
                                  placeholder="Java, JDBC, MySQL, Servlets, JSP"><%= candidate != null && candidate.getSkills() != null ? candidate.getSkills() : "" %></textarea>
                    </div>

                    <div class="hs-form-grid">
                        <div class="hs-form-group">
                            <label for="linkedinUrl">LinkedIn URL</label>
                            <input id="linkedinUrl" type="text" name="linkedinUrl" class="hs-input"
                                   value="<%= candidate != null && candidate.getLinkedInUrl() != null ? candidate.getLinkedInUrl() : "" %>"
                                   placeholder="https://linkedin.com/in/...">
                        </div>

                        <div class="hs-form-group">
                            <label for="githubUrl">GitHub URL</label>
                            <input id="githubUrl" type="text" name="githubUrl" class="hs-input"
                                   value="<%= candidate != null && candidate.getGitUrl() != null ? candidate.getGitUrl() : "" %>"
                                   placeholder="https://github.com/...">
                        </div>
                    </div>

                    <div style="display:flex; gap:10px; margin-top:8px;">
                        <button type="submit" class="hs-btn hs-btn-primary">
                            <i class="bi bi-check-lg"></i>
                            <span>Save Profile</span>
                        </button>
                        <a href="${pageContext.request.contextPath}/candidateDashboard" class="hs-btn hs-btn-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
