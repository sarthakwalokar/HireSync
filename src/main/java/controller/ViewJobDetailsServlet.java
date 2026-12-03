package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import model.Job;

@WebServlet("/viewJobDetails")
public class ViewJobDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int jobId =
            Integer.parseInt(
                request.getParameter("jobId"));

        JobDAO dao = new JobDAO();

        Job job =
            dao.getJobById(jobId);

        request.setAttribute("job", job);

        request.getRequestDispatcher(
            "/views/candidate/job-detail.jsp")
            .forward(request, response);
    }
}