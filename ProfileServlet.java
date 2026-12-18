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

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        int userId =
            (Integer) session.getAttribute("userId");

        try {

            Connection con =
                DBConnection.getConnection();

            String sql =
                "SELECT u.Username, u.Email, u.Role, u.Status, " +
                "c.Full_Name, c.Mobile, c.Address " +
                "FROM users u " +
                "LEFT JOIN customers c ON u.User_ID = c.User_ID " +
                "WHERE u.User_ID = ?";

            PreparedStatement ps =
                con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs =
                ps.executeQuery();

            if (rs.next()) {

                request.setAttribute(
                    "username",
                    rs.getString("Username")
                );

                request.setAttribute(
                    "email",
                    rs.getString("Email")
                );

                request.setAttribute(
                    "role",
                    rs.getString("Role")
                );

                request.setAttribute(
                    "status",
                    rs.getString("Status")
                );

                request.setAttribute(
                    "fullName",
                    rs.getString("Full_Name")
                );

                request.setAttribute(
                    "mobile",
                    rs.getString("Mobile")
                );

                request.setAttribute(
                    "address",
                    rs.getString("Address")
                );
            }

            rs.close();
            ps.close();
            con.close();

            request.getRequestDispatcher(
                "profile.jsp"
            ).forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "dashboard.jsp"
            );
        }
    }
}