package filter;

import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;

/**
 * Enforces session authentication, role-based access control, direct-JSP protection,
 * and security headers across HireSync.
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    private static final Set<String> PUBLIC_PATHS = new HashSet<>(Arrays.asList(
            "", "/", "/index.jsp", "/about.jsp", "/login", "/register", "/logout"
    ));

    private static final Set<String> ADMIN_PATHS = new HashSet<>(Arrays.asList(
            "/adminDashboard", "/manageUsers", "/deleteUser"
    ));

    private static final Set<String> RECRUITER_PATHS = new HashSet<>(Arrays.asList(
            "/recruiterDashboard", "/recruiterOnboarding", "/postJob", "/manageJobs",
            "/editJob", "/deleteJob", "/viewCompany", "/editCompany",
            "/viewRecruiterProfile", "/viewApplicants", "/updateApplicationStatus",
            "/viewCandidateProfile", "/showResume"
    ));

    private static final Set<String> CANDIDATE_PATHS = new HashSet<>(Arrays.asList(
            "/candidateDashboard", "/CandidateProfile", "/viewProfile", "/browseJobs",
            "/searchJobs", "/viewJobDetails", "/applyJob", "/myApplications",
            "/uploadResume", "/viewResume"
    ));

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void destroy() {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        res.setHeader("X-Content-Type-Options", "nosniff");
        res.setHeader("X-Frame-Options", "SAMEORIGIN");

        String ctx = req.getContextPath();
        String path = req.getRequestURI().substring(ctx.length());

        if (isPublicPath(path)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        User loggedUser = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        if (loggedUser == null) {
            res.sendRedirect(ctx + "/views/authentication/login.jsp");
            return;
        }

        res.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
        res.setHeader("Pragma", "no-cache");

        String role = loggedUser.getRole() != null ? loggedUser.getRole().toUpperCase() : "";
        String homeDashboard = dashboardForRole(ctx, role);

        // Prevent direct access to protected dashboard JSPs; route through controller servlets
        if ("/views/admin/dashboard.jsp".equals(path) && "ADMIN".equals(role)) {
            res.sendRedirect(ctx + "/adminDashboard");
            return;
        }
        if ("/views/recruiter/dashboard.jsp".equals(path) && "RECRUITER".equals(role)) {
            res.sendRedirect(ctx + "/recruiterDashboard");
            return;
        }
        if ("/views/candidate/dashboard.jsp".equals(path) && "CANDIDATE".equals(role)) {
            res.sendRedirect(ctx + "/candidateDashboard");
            return;
        }

        // Redirect unauthorized role access to the user's own dashboard
        if ((path.startsWith("/views/admin/") || ADMIN_PATHS.contains(path)) && !"ADMIN".equals(role)) {
            res.sendRedirect(homeDashboard);
            return;
        }

        if ((path.startsWith("/views/recruiter/") || RECRUITER_PATHS.contains(path)) && !"RECRUITER".equals(role)) {
            res.sendRedirect(homeDashboard);
            return;
        }

        if ((path.startsWith("/views/candidate/") || CANDIDATE_PATHS.contains(path)) && !"CANDIDATE".equals(role)) {
            res.sendRedirect(homeDashboard);
            return;
        }

        chain.doFilter(request, response);
    }

    private String dashboardForRole(String ctx, String role) {
        if ("ADMIN".equals(role)) {
            return ctx + "/adminDashboard";
        }
        if ("RECRUITER".equals(role)) {
            return ctx + "/recruiterDashboard";
        }
        if ("CANDIDATE".equals(role)) {
            return ctx + "/candidateDashboard";
        }
        return ctx + "/views/authentication/login.jsp";
    }

    private boolean isPublicPath(String path) {
        if (PUBLIC_PATHS.contains(path)) {
            return true;
        }
        return path.startsWith("/views/authentication/")
                || path.startsWith("/css/")
                || path.startsWith("/images/")
                || path.startsWith("/js/");
    }
}
