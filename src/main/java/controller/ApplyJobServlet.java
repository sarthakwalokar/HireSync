package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.ApplicationDAO;
import model.Application;
import model.User;

@WebServlet("/applyJob")
public class ApplyJobServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        User user = (session != null)
                ? (User) session.getAttribute("loggedUser")
                : null;

        if (user == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/views/authentication/login.jsp");
            return;
        }

        int jobId = Integer.parseInt(
                request.getParameter("jobId"));

        ApplicationDAO dao = new ApplicationDAO();

        // Duplicate apply check
        if (dao.hasApplied(user.getUserId(), jobId)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/browseJobs?already=true");
            return;
        }

        Application application = new Application();

        application.setUserId(user.getUserId());
        application.setJobId(jobId);
        application.setStatus("APPLIED");

        boolean status = dao.applyJob(application);

        if (status) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/browseJobs?success=true");

        } else {

            response.sendRedirect(
                    request.getContextPath()
                    + "/browseJobs?error=true");
        }
    }
}