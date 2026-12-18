package com.warranty.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.warranty.util.DBConnection;

@WebServlet("/DeleteProductServlet")
public class DeleteProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        String idText = request.getParameter("id");

        if (idText == null || idText.trim().isEmpty()) {

            response.sendRedirect(
                request.getContextPath() + "/ProductServlet"
            );
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;

        try {

            int productId = Integer.parseInt(idText);

            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            con = DBConnection.getConnection();

            String sql =
                "DELETE p FROM products p " +
                "INNER JOIN customers c " +
                "ON p.Customer_ID = c.Customer_ID " +
                "WHERE p.Product_ID = ? " +
                "AND c.User_ID = ?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, productId);
            ps.setInt(2, userId);

            int deleted = ps.executeUpdate();

            if (deleted > 0) {

                response.sendRedirect(
                    request.getContextPath() +
                    "/ProductServlet?success=deleted"
                );

            } else {

                response.sendRedirect(
                    request.getContextPath() +
                    "/ProductServlet?error=delete"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() +
                "/ProductServlet?error=delete"
            );

        } finally {

            try {
                if (ps != null) ps.close();
            } catch (Exception ignored) {}

            try {
                if (con != null) con.close();
            } catch (Exception ignored) {}
        }
    }
}