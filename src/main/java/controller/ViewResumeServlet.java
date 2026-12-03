package controller;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ResumeDao;
import model.Resume;

@WebServlet("/viewResume")
public class ViewResumeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedUser") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/views/authentication/login.jsp");
            return;
        }

        int userId =
                (Integer) session.getAttribute("user_id");

        ResumeDao dao = new ResumeDao();

        Resume resume = dao.getResumeByUserId(userId);

        // Resume not uploaded
        if (resume == null) {

            request.setAttribute(
                    "message",
                    "No resume uploaded yet.");

            request.getRequestDispatcher(
                    "/views/candidate/resume-not-found.jsp")
                    .forward(request, response);

            return;
        }

        String path = getServletContext().getRealPath("")
                + File.separator
                + resume.getFilePath();

        File file = new File(path);

        if (!file.exists()) {

            request.setAttribute(
                    "message",
                    "Resume file not found.");

            request.getRequestDispatcher(
                    "/views/candidate/resume-not-found.jsp")
                    .forward(request, response);

            return;
        }

        response.setContentType("application/pdf");
        response.setHeader(
                "Content-Disposition",
                "inline; filename=\"" + resume.getFileName() + "\"");

        try (FileInputStream fis = new FileInputStream(file);
             OutputStream os = response.getOutputStream()) {

            byte[] buffer = new byte[4096];
            int bytesRead;

            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
        }
    }
}