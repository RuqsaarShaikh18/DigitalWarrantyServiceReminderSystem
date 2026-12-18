package com.warranty.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLIntegrityConstraintViolationException;
import java.sql.Types;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.warranty.util.DBConnection;

@WebServlet("/registerProduct")
public class ProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {

            response.sendRedirect(
                request.getContextPath()
                + "/login.jsp?error=Please login first"
            );

            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String brand = request.getParameter("brand");
        String model = request.getParameter("model");
        String serialNumber = request.getParameter("serialNumber");
        String purchaseDate = request.getParameter("purchaseDate");
        String seller = request.getParameter("seller");
        String price = request.getParameter("price");
        String warrantyDuration = request.getParameter("warrantyDuration");

        String customerSQL =
            "SELECT Customer_ID FROM customers WHERE User_ID = ?";

        String insertSQL =
            "INSERT INTO products " +
            "(Customer_ID, Brand, Model, Serial_Number, Purchase_Date, Seller, Price, Warranty_Duration_Months) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            int customerId = -1;

            // FIND CUSTOMER ID
            try (PreparedStatement ps =
                    con.prepareStatement(customerSQL)) {

                ps.setInt(1, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        customerId = rs.getInt("Customer_ID");
                    }
                }
            }

            // CUSTOMER NOT FOUND
            if (customerId == -1) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/product.jsp?error=Customer profile not found"
                );

                return;
            }

            int months = Integer.parseInt(warrantyDuration);

            BigDecimal priceValue = null;

            if (price != null && !price.trim().isEmpty()) {
                priceValue = new BigDecimal(price);
            }

            // INSERT PRODUCT
            try (PreparedStatement ps =
                    con.prepareStatement(insertSQL)) {

                ps.setInt(1, customerId);
                ps.setString(2, brand);
                ps.setString(3, model);
                ps.setString(4, serialNumber);
                ps.setDate(5, Date.valueOf(purchaseDate));

                if (seller == null || seller.trim().isEmpty()) {
                    ps.setNull(6, Types.VARCHAR);
                } else {
                    ps.setString(6, seller);
                }

                if (priceValue == null) {
                    ps.setNull(7, Types.DECIMAL);
                } else {
                    ps.setBigDecimal(7, priceValue);
                }

                ps.setInt(8, months);

                ps.executeUpdate();
            }

            response.sendRedirect(
                request.getContextPath()
                + "/product.jsp?success=Product registered successfully"
            );

        } catch (SQLIntegrityConstraintViolationException e) {

            response.sendRedirect(
                request.getContextPath()
                + "/product.jsp?error=Serial number already exists"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath()
                + "/product.jsp?error=Error while registering product"
            );
        }
    }
}