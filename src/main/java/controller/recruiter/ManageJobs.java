package controller.recruiter;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import dao.RecruiterDAO;
import model.Job;
import model.Recruiter;
import model.User;

@WebServlet("/manageJobs")
public class ManageJobs extends HttpServlet {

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

        JobDAO dao = new JobDAO();

        List<Job> jobs =
            dao.getJobsByCompanyId(
                recruiter.getCompanyId());

        request.setAttribute("jobs", jobs);

        request.getRequestDispatcher(
            "/views/recruiter/manage-jobs.jsp")
            .forward(request, response);
    }
}