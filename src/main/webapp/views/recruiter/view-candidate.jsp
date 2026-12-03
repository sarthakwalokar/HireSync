<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Candidate" %>
<%@ page import="model.Resume" %>
<%
    Candidate candidate = (Candidate) request.getAttribute("candidate");
    Resume resume = (Resume) request.getAttribute("resume");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Candidate Profile" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="applicants" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Candidate Review" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Candidate Profile</h1>
                    <p><%= (candidate != null && candidate.getHeadline() != null) ? candidate.getHeadline() : "Applicant qualifications and resume" %></p>
                </div>
                <a href="${pageContext.request.contextPath}/viewApplicants" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Applicants</span>
                </a>
            </div>

            <% if (candidate != null) { %>
                <div class="hs-grid-2">
                    <div class="hs-card">
                        <div class="hs-card-header">
                            <h2 class="hs-card-title">Background</h2>
                        </div>
                        <div class="hs-form-group">
                            <label>Headline</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getHeadline() != null ? candidate.getHeadline() : "Not provided" %></p>
                        </div>
                        <div class="hs-form-group">
                            <label>Education</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getEducation() != null ? candidate.getEducation() : "Not provided" %></p>
                        </div>
                        <div class="hs-form-group" style="margin-bottom:0;">
                            <label>Experience</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getExperienceYears() %> years</p>
                        </div>
                    </div>

                    <div class="hs-card">
                        <div class="hs-card-header">
                            <h2 class="hs-card-title">Skills, Links &amp; Resume</h2>
                        </div>
                        <div class="hs-form-group">
                            <label>Skills</label>
                            <p style="color:var(--hs-text-secondary);"><%= candidate.getSkills() != null ? candidate.getSkills() : "Not listed" %></p>
                        </div>
                        <div class="hs-form-group">
                            <label>Links</label>
                            <div style="display:flex; gap:10px; flex-wrap:wrap;">
                                <% if (candidate.getLinkedInUrl() != null && !candidate.getLinkedInUrl().isEmpty()) { %>
                                    <a href="<%= candidate.getLinkedInUrl() %>" target="_blank" class="hs-btn hs-btn-secondary hs-btn-sm">
                                        <i class="bi bi-linkedin"></i><span>LinkedIn</span>
                                    </a>
                                <% } %>
                                <% if (candidate.getGitUrl() != null && !candidate.getGitUrl().isEmpty()) { %>
                                    <a href="<%= candidate.getGitUrl() %>" target="_blank" class="hs-btn hs-btn-secondary hs-btn-sm">
                                        <i class="bi bi-github"></i><span>GitHub</span>
                                    </a>
                                <% } %>
                            </div>
                        </div>
                        <div class="hs-form-group" style="margin-bottom:0;">
                            <label>Resume</label>
                            <% if (resume != null) { %>
                                <a href="${pageContext.request.contextPath}/showResume?userId=<%= candidate.getUserId() %>"
                                   target="_blank" class="hs-btn hs-btn-primary hs-btn-sm">
                                    <i class="bi bi-file-earmark-pdf"></i>
                                    <span>View Resume (<%= resume.getFileName() %>)</span>
                                </a>
                            <% } else { %>
                                <p style="color:var(--hs-text-muted);">No resume uploaded by candidate.</p>
                            <% } %>
                        </div>
                    </div>
                </div>
            <% } else { %>
                <div class="hs-empty-state">
                    <i class="bi bi-person"></i>
                    <h3>Candidate profile unavailable</h3>
                    <p>This candidate has not completed their profile yet.</p>
                    <a href="${pageContext.request.contextPath}/viewApplicants" class="hs-btn hs-btn-primary hs-btn-sm">Back to Applicants</a>
                </div>
            <% } %>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
