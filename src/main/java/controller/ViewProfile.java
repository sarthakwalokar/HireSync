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


@WebServlet("/viewProfile")
public class ViewProfile extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();

	    User user =
	        (User) session.getAttribute("loggedUser");

	    CandidateDAO dao = new CandidateDAO();

	    Candidate candidate =
	        dao.getCandidateByUserId(user.getUserId());

	    request.setAttribute("candidate", candidate);

	    request.getRequestDispatcher(
	        "/views/candidate/viewprofile.jsp")
	        .forward(request, response);
	}

}
