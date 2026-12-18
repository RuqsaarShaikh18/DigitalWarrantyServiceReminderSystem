package com.warranty.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.warranty.util.DBConnection;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String sql =
            "SELECT u.User_ID, u.Username, u.Email, u.Role, u.Status, " +
            "c.Full_Name " +
            "FROM users u " +
            "LEFT JOIN customers c ON u.User_ID = c.User_ID " +
            "WHERE u.Username = ? AND u.Password = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String status = rs.getString("Status");
                    String role = rs.getString("Role");

                    if (status == null || !status.equalsIgnoreCase("ACTIVE")) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/login.jsp?error=Account is not active"
                        );
                        return;
                    }

                    HttpSession session = request.getSession();

                    session.setAttribute("userId",
                            rs.getInt("User_ID"));

                    session.setAttribute("username",
                            rs.getString("Username"));

                    session.setAttribute("email",
                            rs.getString("Email"));

                    session.setAttribute("role", role);

                    String fullName = rs.getString("Full_Name");

                    if (fullName == null || fullName.trim().isEmpty()) {
                        fullName = rs.getString("Username");
                    }

                    session.setAttribute("fullName", fullName);

                    if ("ADMIN".equalsIgnoreCase(role)) {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/admindashboard.jsp"
                        );

                    } else {

                        response.sendRedirect(
                            request.getContextPath()
                            + "/dashboard.jsp"
                        );
                    }

                } else {

                    response.sendRedirect(
                        request.getContextPath()
                        + "/login.jsp?error=Invalid username or password"
                    );
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath()
                + "/login.jsp?error=Database connection error"
            );
        }
    }
}