package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.ApplicationDAO;
import model.Application;
import model.User;

@WebServlet("/myApplications")
public class MyApplicationServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        User user = (session != null)
                ? (User) session.getAttribute("loggedUser")
                : null;

        if(user == null){

            response.sendRedirect(
                request.getContextPath()
                + "/views/authentication/login.jsp");

            return;
        }

        ApplicationDAO dao = new ApplicationDAO();

        List<Application> applications =
                dao.getApplicationsByUserId(
                        user.getUserId());

        request.setAttribute(
                "applications",
                applications);

        request.getRequestDispatcher(
                "/views/candidate/my-application.jsp")
                .forward(request, response);
    }
}