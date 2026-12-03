package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.CandidateDAO;
import model.Candidate;
import model.User;

@WebServlet("/CandidateProfile")
public class CandidateProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("loggedUser");

        CandidateDAO dao = new CandidateDAO();

        Candidate candidate =
                dao.getCandidateByUserId(user.getUserId());

        request.setAttribute("candidate", candidate);

        request.getRequestDispatcher(
                "views/candidate/profile.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/views/authentication/login.jsp");
            return;
        }

        Candidate candidate = new Candidate();

        candidate.setUserId(user.getUserId());
        candidate.setHeadline(request.getParameter("headline"));
        candidate.setEducation(request.getParameter("education"));
        candidate.setSkills(request.getParameter("skills"));

        String exp = request.getParameter("experienceYears");

        candidate.setExperienceYears(
                (exp != null && !exp.isEmpty())
                        ? Integer.parseInt(exp)
                        : 0
        );

        candidate.setLinkedInUrl(
                request.getParameter("linkedinUrl"));

        candidate.setGitUrl(
                request.getParameter("githubUrl"));

        CandidateDAO dao = new CandidateDAO();

        Candidate existing =
                dao.getCandidateByUserId(user.getUserId());

        boolean status;

        if (existing == null) {

            status = dao.saveCandidate(candidate);

        } else {

            status = dao.updateCandidate(candidate);

        }

        if (status) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/viewProfile");

        } else {

            request.setAttribute("candidate", candidate);
            request.setAttribute("msg", "error");

            request.getRequestDispatcher(
                    "views/candidate/profile.jsp")
                    .forward(request, response);
        }
    }}