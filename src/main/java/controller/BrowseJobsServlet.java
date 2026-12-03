package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import model.Job;

@WebServlet("/browseJobs")
public class BrowseJobsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        JobDAO dao = new JobDAO();

        List<Job> jobs = dao.getAllJobs();

        request.setAttribute("jobs", jobs);

        request.getRequestDispatcher(
                "/views/candidate/browse-jobs.jsp")
                .forward(request, response);
    }
}