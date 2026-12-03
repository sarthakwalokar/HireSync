package controller.recruiter;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;

@WebServlet("/deleteJob")
public class DeleteJobsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int jobId =
            Integer.parseInt(
                request.getParameter("id"));

        JobDAO dao = new JobDAO();

        dao.deleteJob(jobId);

        response.sendRedirect(
            request.getContextPath()
            + "/manageJobs");
    }
}