<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <jsp:include page="/views/common/head.jsp">
            <jsp:param name="title" value="Recruiter Onboarding" />
        </jsp:include>
    </head>

    <body>
        <div class="hs-app-shell">
            <jsp:include page="/views/common/sidebar.jsp">
                <jsp:param name="activeNav" value="dashboard" />
            </jsp:include>

            <div class="hs-main-wrapper">
                <jsp:include page="/views/common/navbar.jsp">
                    <jsp:param name="pageTitle" value="Recruiter Setup" />
                </jsp:include>

                <main class="hs-content">
                    <div class="hs-page-header">
                        <div>
                            <h1>Complete Your Recruiter Setup</h1>
                            <p>Add your company and role details to start posting jobs and reviewing applicants.</p>
                        </div>
                    </div>

                    <div class="hs-card" style="max-width: 760px;">
                        <form action="${pageContext.request.contextPath}/recruiterOnboarding" method="post">
                            <h2 class="hs-card-title" style="margin-bottom: 14px;">Company Information</h2>

                            <div class="hs-form-group">
                                <label for="companyName">Company Name</label>
                                <input id="companyName" type="text" name="companyName" class="hs-input" required>
                            </div>

                            <div class="hs-form-grid">
                                <div class="hs-form-group">
                                    <label for="website">Website</label>
                                    <input id="website" type="text" name="website" class="hs-input"
                                        placeholder="https://...">
                                </div>

                                <div class="hs-form-group">
                                    <label for="location">Location</label>
                                    <input id="location" type="text" name="location" class="hs-input" required>
                                </div>
                            </div>

                            <div class="hs-form-group">
                                <label for="description">Description</label>
                                <textarea id="description" name="description" class="hs-textarea" rows="4"></textarea>
                            </div>

                            <h2 class="hs-card-title" style="margin: 20px 0 14px;">Recruiter Information</h2>

                            <div class="hs-form-group">
                                <label for="designation">Your Designation</label>
                                <input id="designation" type="text" name="designation" class="hs-input"
                                    placeholder="e.g. Technical Recruiter" required>
                            </div>

                            <button type="submit" class="hs-btn hs-btn-primary">
                                <i class="bi bi-check-lg"></i>
                                <span>Complete Setup</span>
                            </button>
                        </form>
                    </div>
                </main>

                <jsp:include page="/views/common/footer.jsp" />
            </div>
        </div>
    </body>

    </html>