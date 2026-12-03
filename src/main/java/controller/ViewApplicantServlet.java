package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.ApplicationDAO;
import dao.RecruiterDAO;
import model.Application;
import model.Recruiter;
import model.User;

@WebServlet("/viewApplicants")
public class ViewApplicantServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        User user =
            (User) request.getSession()
            .getAttribute("loggedUser");

        RecruiterDAO recruiterDAO =
            new RecruiterDAO();

        Recruiter recruiter =
            recruiterDAO.getRecruiterByUserId(
                user.getUserId());

        if (recruiter == null) {
            response.sendRedirect(request.getContextPath() + "/views/recruiter/recruiter-onboarding.jsp");
            return;
        }

        ApplicationDAO dao =
            new ApplicationDAO();

        List<Application> applicants =
            dao.getApplicantsByRecruiter(
                recruiter.getRecruiterId());

        request.setAttribute("applicants", applicants);

        request.getRequestDispatcher(
            "/views/recruiter/applicants.jsp")
            .forward(request, response);
    }
}