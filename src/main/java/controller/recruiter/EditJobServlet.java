package controller.recruiter;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import model.Job;

@WebServlet("/editJob")
public class EditJobServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int jobId =
            Integer.parseInt(request.getParameter("id"));

        JobDAO dao = new JobDAO();

        Job job = dao.getJobById(jobId);

        request.setAttribute("job", job);

        request.getRequestDispatcher(
            "/views/recruiter/edit-job.jsp")
            .forward(request, response);
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Job job = new Job();

        job.setJobId(
            Integer.parseInt(
                request.getParameter("jobId")));

        job.setTitle(
            request.getParameter("title"));

        job.setDescription(
            request.getParameter("description"));

        job.setLocation(
            request.getParameter("location"));

        job.setSalary(
            request.getParameter("salary"));

        job.setExperienceReq(
            Integer.parseInt(
                request.getParameter("experienceRequired")));

        job.setStatus(
            request.getParameter("status"));

        JobDAO dao = new JobDAO();

        boolean status =
            dao.updateJob(job);

        if(status) {

            response.sendRedirect(
                request.getContextPath()
                + "/manageJobs");

        } else {

            request.setAttribute("job", job);

            request.getRequestDispatcher(
                "/views/recruiter/edit-job.jsp")
                .forward(request, response);
        }
    }
}