package controller.recruiter;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.CompanyDAO;
import dao.RecruiterDAO;
import model.Company;
import model.Recruiter;
import model.User;

@WebServlet("/recruiterOnboarding")
public class RecruiterOnboardingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        User user =
                (User) session.getAttribute("loggedUser");

        String companyName =
                request.getParameter("companyName");

        String website =
                request.getParameter("website");

        String location =
                request.getParameter("location");

        String description =
                request.getParameter("description");

        String designation =
                request.getParameter("designation");

        Company company = new Company();

        company.setCompanyName(companyName);
        company.setWebsite(website);
        company.setLocation(location);
        company.setDescription(description);

        CompanyDAO companyDAO =
                new CompanyDAO();

        int companyId =
                companyDAO.addCompany(company);

        if(companyId > 0){

            Recruiter recruiter =
                    new Recruiter();

            recruiter.setUserId(
                    user.getUserId());

            recruiter.setCompanyId(
                    companyId);

            recruiter.setDesignation(
                    designation);

            RecruiterDAO recruiterDAO =
                    new RecruiterDAO();

            boolean status =
                    recruiterDAO.saveRecruiter(
                            recruiter);

            if(status){

                response.sendRedirect(
                        request.getContextPath()
                        + "/views/recruiter/dashboard.jsp");

            }else{

                response.sendRedirect(
                        request.getContextPath()
                        + "/views/recruiter/recruiter-onboarding.jsp?error=true");
            }

        }else{

            response.sendRedirect(
                    request.getContextPath()
                    + "/views/recruiter/recruiter-onboarding.jsp?error=true");
        }
    }
}