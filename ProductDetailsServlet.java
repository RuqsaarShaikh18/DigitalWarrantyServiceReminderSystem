package com.warranty.servlet;

import java.io.IOException;
import java.math.BigDecimal;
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

@WebServlet("/ProductDetailsServlet")
public class ProductDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idText = request.getParameter("id");

        if (idText == null || idText.trim().isEmpty()) {
            response.sendRedirect("ProductServlet");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            int productId = Integer.parseInt(idText);

            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            con = DBConnection.getConnection();

            String sql =
                "SELECT p.Product_ID, p.Customer_ID, p.Brand, " +
                "p.Model, p.Serial_Number, p.Purchase_Date, " +
                "p.Seller, p.Price, p.Warranty_Duration_Months, " +
                "p.warranty_duration, p.Created_At " +
                "FROM products p " +
                "INNER JOIN customers c " +
                "ON p.Customer_ID = c.Customer_ID " +
                "WHERE p.Product_ID = ? " +
                "AND c.User_ID = ?";

            ps = con.prepareStatement(sql);

            ps.setInt(1, productId);
            ps.setInt(2, userId);

            rs = ps.executeQuery();

            if (rs.next()) {

                // Product data
                request.setAttribute(
                    "productId",
                    rs.getInt("Product_ID")
                );

                request.setAttribute(
                    "brand",
                    rs.getString("Brand")
                );

                request.setAttribute(
                    "model",
                    rs.getString("Model")
                );

                request.setAttribute(
                    "serialNumber",
                    rs.getString("Serial_Number")
                );

                request.setAttribute(
                    "purchaseDate",
                    rs.getDate("Purchase_Date")
                );

                request.setAttribute(
                    "seller",
                    rs.getString("Seller")
                );

                BigDecimal price =
                    rs.getBigDecimal("Price");

                request.setAttribute(
                    "price",
                    price
                );

                int warrantyMonths =
                    rs.getInt("Warranty_Duration_Months");

                request.setAttribute(
                    "warrantyMonths",
                    warrantyMonths
                );

                String warrantyDuration =
                    rs.getString("warranty_duration");

                request.setAttribute(
                    "warrantyDuration",
                    warrantyDuration
                );

                request.setAttribute(
                    "createdAt",
                    rs.getTimestamp("Created_At")
                );

                // Open details page
                request.getRequestDispatcher(
                    "/productDetails.jsp"
                ).forward(request, response);

            } else {

                response.sendRedirect("ProductServlet");
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect("ProductServlet");

        } finally {

            try {
                if (rs != null) rs.close();
            } catch (Exception ignored) {}

            try {
                if (ps != null) ps.close();
            } catch (Exception ignored) {}

            try {
                if (con != null) con.close();
            } catch (Exception ignored) {}
        }
    }
}