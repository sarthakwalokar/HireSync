<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Upload Resume" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="resume" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="Resume Management" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Upload Resume</h1>
                    <p>Upload your latest resume in PDF, DOC, or DOCX format (max 5 MB).</p>
                </div>
                <a href="${pageContext.request.contextPath}/candidateDashboard" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Dashboard</span>
                </a>
            </div>

            <div class="hs-card" style="max-width: 620px;">
                <form action="${pageContext.request.contextPath}/uploadResume" method="post" enctype="multipart/form-data">
                    <div class="hs-form-group">
                        <label for="resumeFile">Select Resume File</label>
                        <input id="resumeFile" type="file" name="resume" class="hs-input" accept=".pdf,.doc,.docx" required>
                    </div>
                    <button type="submit" class="hs-btn hs-btn-primary">
                        <i class="bi bi-upload"></i>
                        <span>Upload Resume</span>
                    </button>
                </form>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
