package controller.authentication;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import dao.UserDao;
import model.User;
import util.EmailUtil;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = trimOrNull(request.getParameter("name"));
        String email = trimOrNull(request.getParameter("email"));
        String password = request.getParameter("password");
        String role = trimOrNull(request.getParameter("role"));

        if (name == null || email == null || password == null || password.isEmpty() || role == null) {
            forwardError(request, response, "All fields are required.");
            return;
        }

        String normalizedRole = role.toUpperCase();
        if (!"CANDIDATE".equals(normalizedRole) && !"RECRUITER".equals(normalizedRole)) {
            forwardError(request, response, "Invalid role selected.");
            return;
        }

        UserDao dao = new UserDao();
        if (dao.emailExist(email)) {
            forwardError(request, response, "An account with this email already exists.");
            return;
        }

        User user = new User();
        user.setFullName(name);
        user.setEmail(email);
        user.setPasswordHash(password);
        user.setRole(normalizedRole);

        boolean status = dao.registerUser(user);
        if (status) {
            EmailUtil.sendWelcomeEmail(email, name);

            User loggedUser = dao.login(email, password);
            if (loggedUser == null) {
                response.sendRedirect(request.getContextPath() + "/views/authentication/login.jsp");
                return;
            }

            HttpSession session = request.getSession();
            session.setAttribute("loggedUser", loggedUser);
            session.setAttribute("user", loggedUser);
            session.setAttribute("user_id", loggedUser.getUserId());
            session.setAttribute("name", loggedUser.getFullName());
            session.setAttribute("email", loggedUser.getEmail());
            session.setAttribute("role", loggedUser.getRole());

            if ("CANDIDATE".equalsIgnoreCase(normalizedRole)) {
                response.sendRedirect(request.getContextPath() + "/CandidateProfile");
            } else {
                response.sendRedirect(request.getContextPath() + "/views/recruiter/recruiter-onboarding.jsp");
            }
        } else {
            forwardError(request, response, "Registration failed. Please try again.");
        }
    }

    private void forwardError(HttpServletRequest request, HttpServletResponse response, String message)
            throws ServletException, IOException {
        request.setAttribute("error", message);
        request.getRequestDispatcher("/views/authentication/signup.jsp").forward(request, response);
    }

    private String trimOrNull(String value) {
        if (value == null) {
            return null;
        }
        String trimmed = value.trim();
        return trimmed.isEmpty() ? null : trimmed;
    }
}
