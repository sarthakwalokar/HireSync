package controller.recruiter;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.CandidateDAO;
import dao.ResumeDao;
import model.Candidate;
import model.Resume;

@WebServlet("/viewCandidateProfile")
public class ViewCandidateProfileServlet
extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int userId =
            Integer.parseInt(
                request.getParameter("userId"));

        CandidateDAO candidateDAO =
            new CandidateDAO();

        ResumeDao resumeDAO =
            new ResumeDao();

        Candidate candidate =
            candidateDAO.getCandidateByUserId(
                userId);

        Resume resume =
            resumeDAO.getResumeByUserId(
                userId);

        request.setAttribute(
            "candidate",
            candidate);

        request.setAttribute(
            "resume",
            resume);

        request.getRequestDispatcher(
            "/views/recruiter/view-candidate.jsp")
            .forward(request,response);
    }
}
