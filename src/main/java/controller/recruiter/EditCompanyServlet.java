package controller.recruiter;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.CompanyDAO;
import model.Company;
@WebServlet("/editCompany")
public class EditCompanyServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int companyId =
            Integer.parseInt(
                request.getParameter("id"));

        CompanyDAO dao =
            new CompanyDAO();

        Company company =
            dao.getCompanyById(companyId);

        request.setAttribute(
            "company",
            company);

        request.getRequestDispatcher(
            "/views/recruiter/edit-company.jsp")
            .forward(request,response);
    }

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Company company =
            new Company();

        company.setCompanyId(
            Integer.parseInt(
                request.getParameter("companyId")));

        company.setCompanyName(
            request.getParameter("companyName"));

        company.setWebsite(
            request.getParameter("website"));

        company.setLocation(
            request.getParameter("location"));

        company.setDescription(
            request.getParameter("description"));

        CompanyDAO dao =
            new CompanyDAO();

        dao.updateCompany(company);

        response.sendRedirect(
            request.getContextPath()
            + "/viewCompany");
    }
}