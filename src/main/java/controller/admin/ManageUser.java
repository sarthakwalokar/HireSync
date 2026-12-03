package controller.admin;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.UserDao;
import model.User;

@WebServlet("/manageUsers")
public class ManageUser
extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        UserDao dao = new UserDao();

        List<User> users =
                dao.getAllUsers();

        request.setAttribute(
                "users",
                users);

        request.getRequestDispatcher(
                "/views/admin/manage-users.jsp")
                .forward(request, response);
    }
}