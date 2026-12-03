package controller.recruiter;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import dao.RecruiterDAO;
import model.Job;
import model.Recruiter;
import model.User;

@WebServlet("/postJob")
public class PostJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        User user =
                (User) session.getAttribute("loggedUser");

        RecruiterDAO recruiterDAO =
                new RecruiterDAO();

        Recruiter recruiter =
                recruiterDAO.getRecruiterByUserId(
                        user.getUserId());

        Job job = new Job();

        job.setRecruiterId(
                recruiter.getRecruiterId());

        job.setCompanyId(
                recruiter.getCompanyId());

        job.setTitle(
                request.getParameter("title"));

        job.setDescription(
                request.getParameter("description"));

        job.setLocation(
                request.getParameter("location"));

        job.setSalary(
                request.getParameter("salary"));

        String exp =
                request.getParameter(
                        "experienceRequired");

        job.setExperienceReq(
                Integer.parseInt(exp));

        JobDAO dao =
                new JobDAO();

        boolean status =
                dao.addJob(job);

        if(status){

            response.sendRedirect(
                    request.getContextPath()
                    + "/manageJobs");

        }else{

            response.sendRedirect(
                    request.getContextPath()
                    + "/views/recruiter/post-job.jsp?error=true");

        }
    }
}