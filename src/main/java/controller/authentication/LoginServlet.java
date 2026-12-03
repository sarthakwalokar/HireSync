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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDao dao = new UserDao();
        User user = dao.login(email, password);

        if (user != null) {

            HttpSession session = request.getSession();

            // Complete User Object Store
            session.setAttribute("loggedUser", user);
            session.setAttribute("user", user);
            session.setAttribute("user_id", user.getUserId());
            session.setAttribute("name", user.getFullName());
            session.setAttribute("email", user.getEmail());
            session.setAttribute("role", user.getRole());

            String role = user.getRole();

            if ("ADMIN".equalsIgnoreCase(role)) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/adminDashboard?success=true");

            } else if ("RECRUITER".equalsIgnoreCase(role)) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/recruiterDashboard?success=true");

            } else if ("CANDIDATE".equalsIgnoreCase(role)) {

            	response.sendRedirect(
            			request.getContextPath()
            			+ "/candidateDashboard?success=true");

            } else {

                session.invalidate();

               // request.setAttribute("error", "Invalid Role");

                request.getRequestDispatcher(
                        "/views/authentication/login.jsp?error=true")
                        .forward(request, response);
            }

        } else {

        

            request.getRequestDispatcher(
                    "/views/authentication/login.jsp?error=true")
                    .forward(request, response);
        }
    }
}