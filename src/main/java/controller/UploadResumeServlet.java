package controller;

import dao.ResumeDao;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import model.Resume;

@WebServlet("/uploadResume")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024,
        maxFileSize = 5 * 1024 * 1024,
        maxRequestSize = 6 * 1024 * 1024
)
public class UploadResumeServlet extends HttpServlet {

    private static final Set<String> ALLOWED_EXTENSIONS = new HashSet<>(Arrays.asList(".pdf", ".doc", ".docx"));

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/views/authentication/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("user_id");
        Part filePart = request.getPart("resume");
        if (filePart == null || filePart.getSize() == 0) {
            response.sendRedirect(request.getContextPath() + "/candidateDashboard?error=emptyFile");
            return;
        }

        String submittedName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String sanitizedName = submittedName.replaceAll("[^a-zA-Z0-9._-]", "_");
        String lowerName = sanitizedName.toLowerCase(Locale.ROOT);

        boolean validExtension = ALLOWED_EXTENSIONS.stream().anyMatch(lowerName::endsWith);
        if (!validExtension) {
            response.sendRedirect(request.getContextPath() + "/candidateDashboard?error=invalidFileType");
            return;
        }

        String storedFileName = userId + "_" + sanitizedName;
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File dir = new File(uploadPath);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        String fullPath = uploadPath + File.separator + storedFileName;
        filePart.write(fullPath);

        Resume resume = new Resume();
        resume.setUserId(userId);
        resume.setFileName(sanitizedName);
        resume.setFilePath("uploads/" + storedFileName);

        ResumeDao dao = new ResumeDao();
        boolean status = dao.resumeExists(userId) ? dao.updateResume(resume) : dao.addResume(resume);

        if (status) {
            response.sendRedirect(request.getContextPath() + "/candidateDashboard?msg=resumeSaved");
        } else {
            response.sendRedirect(request.getContextPath() + "/candidateDashboard?error=resumeFailed");
        }
    }
}
