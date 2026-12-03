<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Post Job" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="postJob" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Post a Job" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Post a New Job</h1>
                    <p>Publish an open position for candidates to discover and apply.</p>
                </div>
                <a href="${pageContext.request.contextPath}/recruiterDashboard" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Dashboard</span>
                </a>
            </div>

            <div class="hs-card" style="max-width: 780px;">
                <form action="${pageContext.request.contextPath}/postJob" method="post">
                    <div class="hs-form-group">
                        <label for="title">Job Title</label>
                        <input id="title" type="text" name="title" class="hs-input" placeholder="e.g. Senior Java Backend Engineer" required>
                    </div>

                    <div class="hs-form-group">
                        <label for="description">Description &amp; Required Skills</label>
                        <textarea id="description" name="description" class="hs-textarea" rows="5"
                                  placeholder="Describe responsibilities, tech stack (e.g. Java, MySQL, Spring), and qualifications..." required></textarea>
                    </div>

                    <div class="hs-form-grid">
                        <div class="hs-form-group">
                            <label for="location">Location</label>
                            <input id="location" type="text" name="location" class="hs-input" placeholder="e.g. Pune / Remote" required>
                        </div>

                        <div class="hs-form-group">
                            <label for="salary">Salary Range</label>
                            <input id="salary" type="text" name="salary" class="hs-input" placeholder="e.g. 10-15 LPA">
                        </div>
                    </div>

                    <div class="hs-form-group" style="max-width: 260px;">
                        <label for="experienceRequired">Experience Required (Years)</label>
                        <input id="experienceRequired" type="number" min="0" name="experienceRequired" class="hs-input" value="0">
                    </div>

                    <div style="display:flex; gap:10px; margin-top:10px;">
                        <button type="submit" class="hs-btn hs-btn-primary">
                            <i class="bi bi-check-lg"></i>
                            <span>Publish Job</span>
                        </button>
                        <a href="${pageContext.request.contextPath}/manageJobs" class="hs-btn hs-btn-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
