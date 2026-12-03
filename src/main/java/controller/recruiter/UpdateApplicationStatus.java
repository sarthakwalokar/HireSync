package controller.recruiter;

import dao.ApplicationDAO;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Application;
import util.EmailUtil;

@WebServlet("/updateApplicationStatus")
public class UpdateApplicationStatus extends HttpServlet {

    private static final Set<String> VALID_STATUSES = new HashSet<>(Arrays.asList(
            "APPLIED", "SCREENING", "INTERVIEW_SCHEDULED", "SHORTLISTED", "OFFERED", "HIRED", "REJECTED"
    ));

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processStatusUpdate(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processStatusUpdate(request, response);
    }

    private void processStatusUpdate(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String idParam = request.getParameter("id");
        String statusParam = request.getParameter("status");

        if (idParam == null || statusParam == null) {
            response.sendRedirect(request.getContextPath() + "/viewApplicants?error=invalidParams");
            return;
        }

        String normalizedStatus = statusParam.trim().toUpperCase();
        if (!VALID_STATUSES.contains(normalizedStatus)) {
            response.sendRedirect(request.getContextPath() + "/viewApplicants?error=invalidStatus");
            return;
        }

        int applicationId;
        try {
            applicationId = Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/viewApplicants?error=invalidId");
            return;
        }

        ApplicationDAO dao = new ApplicationDAO();
        boolean updated = dao.updateStatus(applicationId, normalizedStatus);

        if (updated) {
            Application details = dao.getApplicationNotificationDetails(applicationId);
            if (details != null && details.getCandidateEmail() != null) {
                EmailUtil.sendApplicationStatusEmail(
                        details.getCandidateEmail(),
                        details.getCandidateName(),
                        details.getJobTitle(),
                        normalizedStatus
                );
            }
        }

        response.sendRedirect(request.getContextPath() + "/viewApplicants");
    }
}
