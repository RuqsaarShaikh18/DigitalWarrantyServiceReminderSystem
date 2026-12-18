package com.warranty.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.warranty.util.DBConnection;

@WebServlet("/RaiseClaimServlet")
public class RaiseClaimServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            int productId = Integer.parseInt(
                request.getParameter("productId")
            );

            String description =
                request.getParameter("claimDescription");

            if (description == null ||
                description.trim().isEmpty()) {

                response.sendRedirect(
                    "raiseClaim.jsp?id=" + productId
                );

                return;
            }

            con = DBConnection.getConnection();

            /*
             * First check that this product
             * belongs to the logged-in customer.
             */

            String checkSql =
                "SELECT p.Product_ID, p.Customer_ID " +
                "FROM products p " +
                "INNER JOIN customers c " +
                "ON p.Customer_ID = c.Customer_ID " +
                "WHERE p.Product_ID = ? " +
                "AND c.User_ID = ?";

            ps = con.prepareStatement(checkSql);

            ps.setInt(1, productId);
            ps.setInt(2, userId);

            rs = ps.executeQuery();

            if (!rs.next()) {

                rs.close();
                ps.close();

                response.sendRedirect("ProductServlet");

                return;
            }

            int customerId =
                rs.getInt("Customer_ID");

            rs.close();
            ps.close();


            /*
             * Insert warranty claim.
             */

            String insertSql =
                "INSERT INTO claims " +
                "(Product_ID, Customer_ID, Claim_Date, " +
                "Claim_Description, Claim_Status) " +
                "VALUES (?, ?, ?, ?, ?)";

            ps = con.prepareStatement(insertSql);

            ps.setInt(1, productId);
            ps.setInt(2, customerId);

            ps.setDate(
                3,
                new Date(System.currentTimeMillis())
            );

            ps.setString(4, description);

            ps.setString(
                5,
                "UNDER_REVIEW"
            );

            ps.executeUpdate();

            ps.close();
            con.close();

            /*
             * After successful claim,
             * go back to product details.
             */

            response.sendRedirect(
                "ProductDetailsServlet?id=" + productId
            );

        } catch (Exception e) {

            e.printStackTrace();

            try {
                if (rs != null) rs.close();
            } catch (Exception ignored) {}

            try {
                if (ps != null) ps.close();
            } catch (Exception ignored) {}

            try {
                if (con != null) con.close();
            } catch (Exception ignored) {}

            response.sendRedirect(
                "ProductServlet?error=claim"
            );
        }
    }


    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("ProductServlet");
    }
}