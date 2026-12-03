package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import model.Job;

@WebServlet("/searchJobs")
public class SearchJobsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String keyword =
                request.getParameter("keyword");

        JobDAO dao = new JobDAO();

        List<Job> recentJobs =
                dao.searchJobs(keyword);

        request.setAttribute(
                "recentJobs",
                recentJobs);

        request.getRequestDispatcher(
                "/views/candidate/dashboard.jsp")
                .forward(request, response);
    }
}