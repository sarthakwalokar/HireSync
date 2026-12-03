package controller.recruiter;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.CompanyDAO;
import dao.RecruiterDAO;
import model.Company;
import model.Recruiter;
import model.User;

@WebServlet("/viewRecruiterProfile")
public class ViewRecruiterProfile extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        User user =
                (User) session.getAttribute("loggedUser");

        RecruiterDAO dao =
                new RecruiterDAO();

        Recruiter recruiter =
                dao.getRecruiterByUserId(
                        user.getUserId());
        CompanyDAO companyDao =
                new CompanyDAO();

        Company company =
                companyDao.getCompanyById(
                        recruiter.getCompanyId());

    
        request.setAttribute("company", company);
        request.setAttribute(
                "recruiter",
                recruiter);
        request.setAttribute("user", user);
        request.getRequestDispatcher(
                "/views/recruiter/view-recruiter-profile.jsp")
                .forward(request, response);
    }
}