package controller.admin;

import dao.AdminDao;
import dao.UserDao;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.User;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        AdminDao dao = new AdminDao();
        UserDao userDao = new UserDao();
        List<User> allUsers = userDao.getAllUsers();

        request.setAttribute("totalUsers", dao.getCount("users"));
        request.setAttribute("totalRecruiters", dao.getCount("recruiters"));
        request.setAttribute("totalCandidates", dao.getCount("candidates"));
        request.setAttribute("totalCompanies", dao.getCount("companies"));
        request.setAttribute("totalJobs", dao.getCount("jobs"));
        request.setAttribute("totalApplications", dao.getCount("applications"));
        request.setAttribute("recentUsers", allUsers.size() > 8 ? allUsers.subList(0, 8) : allUsers);

        request.getRequestDispatcher("/views/admin/dashboard.jsp").forward(request, response);
    }
}
