<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Resume Not Found" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="resume" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="My Resume" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-empty-state">
                <i class="bi bi-file-earmark-x"></i>
                <h3>No Resume Uploaded</h3>
                <p>Upload your resume to strengthen your applications and let recruiters review your background.</p>
                <a class="hs-btn hs-btn-primary" href="${pageContext.request.contextPath}/views/candidate/resume.jsp">
                    <i class="bi bi-upload"></i>
                    <span>Upload Resume</span>
                </a>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>
</body>
</html>
