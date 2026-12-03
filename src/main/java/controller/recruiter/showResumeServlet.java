package controller.recruiter;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.ResumeDao;
import model.Resume;

@WebServlet("/showResume")
public class showResumeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(
                request.getParameter("userId"));

        ResumeDao dao = new ResumeDao();

        Resume resume = dao.getResumeByUserId(userId);

        if (resume == null) {
            response.getWriter().println("Resume Not Found");
            return;
        }

        String absolutePath =
                getServletContext().getRealPath("/")
                + resume.getFilePath();

        File file = new File(absolutePath);

        if (!file.exists()) {
            response.getWriter().println("Resume File Not Found");
            return;
        }

        response.setContentType("application/pdf");

    
        response.setHeader(
                "Content-Disposition",
                "inline; filename=\"" +
                resume.getFileName() + "\"");

        response.setContentLengthLong(file.length());

        try (FileInputStream fis =
                     new FileInputStream(file)) {

            byte[] buffer = new byte[4096];
            int bytesRead;

            while ((bytesRead = fis.read(buffer)) != -1) {
                response.getOutputStream()
                        .write(buffer, 0, bytesRead);
            }
        }
    }
}