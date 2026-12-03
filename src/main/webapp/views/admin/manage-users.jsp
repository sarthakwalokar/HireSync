<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <jsp:include page="/views/common/head.jsp">
        <jsp:param name="title" value="Manage Users" />
    </jsp:include>
</head>
<body>
<div class="hs-app-shell">
    <jsp:include page="/views/common/sidebar.jsp">
        <jsp:param name="activeNav" value="manageUsers" />
    </jsp:include>

    <div class="hs-main-wrapper">
        <jsp:include page="/views/common/navbar.jsp">
            <jsp:param name="pageTitle" value="User Management" />
        </jsp:include>

        <main class="hs-content">
            <div class="hs-page-header">
                <div>
                    <h1>Manage Users</h1>
                    <p>Search, filter by role, and manage all registered HireSync accounts.</p>
                </div>
                <a href="${pageContext.request.contextPath}/adminDashboard" class="hs-btn hs-btn-secondary">
                    <i class="bi bi-arrow-left"></i>
                    <span>Back to Overview</span>
                </a>
            </div>

            <div class="hs-card">
                <div class="hs-toolbar">
                    <input id="userSearchInput" type="text" class="hs-input" style="max-width: 320px;"
                           placeholder="Search by name or email..." onkeyup="filterUsersTable()">
                    <select id="roleFilterSelect" class="hs-select" style="max-width: 180px;" onchange="filterUsersTable()">
                        <option value="">All Roles</option>
                        <option value="CANDIDATE">Candidate</option>
                        <option value="RECRUITER">Recruiter</option>
                        <option value="ADMIN">Admin</option>
                    </select>
                </div>

                <% if (users != null && !users.isEmpty()) { %>
                    <div class="hs-table-wrap">
                        <table class="hs-table" id="usersTable">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Full Name</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (User u : users) {
                                    String role = u.getRole() != null ? u.getRole().toUpperCase() : "USER";
                                    String badgeClass = "ADMIN".equals(role) ? "hs-badge-danger"
                                            : ("RECRUITER".equals(role) ? "hs-badge-info" : "hs-badge-success");
                                %>
                                    <tr class="user-row" data-role="<%= role %>">
                                        <td>#<%= u.getUserId() %></td>
                                        <td><strong><%= u.getFullName() %></strong></td>
                                        <td><%= u.getEmail() %></td>
                                        <td><span class="hs-badge <%= badgeClass %>"><%= role %></span></td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/deleteUser?id=<%= u.getUserId() %>"
                                               class="hs-btn hs-btn-danger hs-btn-sm"
                                               onclick="return confirm('Permanently delete user <%= u.getFullName() %>?');">
                                                <i class="bi bi-trash"></i>
                                                <span>Delete</span>
                                            </a>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <div class="hs-empty-state">
                        <i class="bi bi-people"></i>
                        <h3>No users registered</h3>
                        <p>There are currently no users in the database.</p>
                    </div>
                <% } %>
            </div>
        </main>

        <jsp:include page="/views/common/footer.jsp" />
    </div>
</div>

<script>
function filterUsersTable() {
    var q = (document.getElementById('userSearchInput').value || '').toLowerCase().trim();
    var role = document.getElementById('roleFilterSelect').value;
    document.querySelectorAll('.user-row').forEach(function (row) {
        var text = row.textContent.toLowerCase();
        var rowRole = row.getAttribute('data-role') || '';
        var matchesText = text.indexOf(q) !== -1;
        var matchesRole = !role || rowRole === role;
        row.style.display = (matchesText && matchesRole) ? '' : 'none';
    });
}
</script>
</body>
</html>
