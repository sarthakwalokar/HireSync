package controller.recruiter;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ApplicationDAO;
import dao.JobDAO;
import dao.RecruiterDAO;
import model.Application;
import model.Job;
import model.Recruiter;
import model.User;

@WebServlet("/recruiterDashboard")
public class RecruiterDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        User user =
                (User) session.getAttribute("loggedUser");

        RecruiterDAO recruiterDao =
                new RecruiterDAO();

        Recruiter recruiter =
                recruiterDao.getRecruiterByUserId(
                        user.getUserId());

        if (recruiter == null) {
            response.sendRedirect(request.getContextPath() + "/views/recruiter/recruiter-onboarding.jsp");
            return;
        }

        JobDAO jobDao = new JobDAO();
        ApplicationDAO appDao = new ApplicationDAO();

        int totalJobs =
                jobDao.getTotalJobsByRecruiter(
                        recruiter.getRecruiterId());

        int totalApplicants =
                appDao.getTotalApplicantsByRecruiter(
                        recruiter.getRecruiterId());

        int shortlisted =
                appDao.getStatusCountByRecruiter(
                        recruiter.getRecruiterId(),
                        "SHORTLISTED");

        int rejected =
                appDao.getStatusCountByRecruiter(
                        recruiter.getRecruiterId(),
                        "REJECTED");
        List<Application> recentApplications =
                appDao.getRecentApplicationsByRecruiter(
                        recruiter.getRecruiterId());

        List<Job> recentJobs =
                jobDao.getRecentJobsByRecruiter(
                        recruiter.getRecruiterId());
        List<Job> activeJobs =
                jobDao.getJobsByRecruiter(
                        recruiter.getRecruiterId());

        request.setAttribute(
                "activeJobs",
                activeJobs);
        request.setAttribute(
                "recentApplications",
                recentApplications);

        request.setAttribute(
                "recentJobs",
                recentJobs);
        request.setAttribute("totalJobs", totalJobs);
        request.setAttribute("totalApplicants", totalApplicants);
        request.setAttribute("shortlisted", shortlisted);
        request.setAttribute("rejected", rejected);

        request.getRequestDispatcher(
                "/views/recruiter/dashboard.jsp")
                .forward(request, response);
    }
}