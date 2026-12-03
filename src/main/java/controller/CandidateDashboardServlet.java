package controller;

import dao.ApplicationDAO;
import dao.CandidateDAO;
import dao.JobDAO;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Candidate;
import model.Job;
import model.User;
import service.SkillMatchService;

@WebServlet("/candidateDashboard")
public class CandidateDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User loggedUser = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        JobDAO jobDao = new JobDAO();
        List<Job> recentJobs = jobDao.getRecentJobs();

        ApplicationDAO appDao = new ApplicationDAO();
        int totalApplications = 0;
        int shortlisted = 0;
        Map<Integer, Integer> matchScores = new HashMap<>();

        if (loggedUser != null) {
            CandidateDAO candidateDao = new CandidateDAO();
            Candidate candidate = candidateDao.getCandidateByUserId(loggedUser.getUserId());

            if (candidate != null) {
                totalApplications = appDao.getTotalApplications(candidate.getCandidateId());
                shortlisted = appDao.getShortlistedCount(candidate.getCandidateId());

                SkillMatchService matchService = new SkillMatchService();
                for (Job job : recentJobs) {
                    matchScores.put(job.getJobId(), matchService.calculateMatchScore(candidate, job));
                }
            }
        }

        request.setAttribute("totalApplications", totalApplications);
        request.setAttribute("shortlisted", shortlisted);
        request.setAttribute("recentJobs", recentJobs);
        request.setAttribute("matchScores", matchScores);

        request.getRequestDispatcher("/views/candidate/dashboard.jsp").forward(request, response);
    }
}
