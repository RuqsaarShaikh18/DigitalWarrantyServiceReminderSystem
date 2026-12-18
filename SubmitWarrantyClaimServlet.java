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

@WebServlet("/submitWarrantyClaim")
public class SubmitWarrantyClaimServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
        );

        String productId = request.getParameter("productId");
        String claimType = request.getParameter("claimType");
        String description = request.getParameter("description");
        String claimDate = request.getParameter("claimDate");

        if (productId == null || productId.trim().isEmpty()
                || claimType == null || claimType.trim().isEmpty()
                || description == null || description.trim().isEmpty()
                || claimDate == null || claimDate.trim().isEmpty()) {

            response.sendRedirect(
                    "warrantyClaims.jsp?error=Please+fill+all+fields"
            );
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            /*
             * Get Customer ID
             */
            String customerSql =
                    "SELECT Customer_ID FROM customers WHERE User_ID = ?";

            ps = con.prepareStatement(customerSql);
            ps.setInt(1, userId);

            rs = ps.executeQuery();

            if (!rs.next()) {

                response.sendRedirect(
                        "warrantyClaims.jsp?error=Customer+not+found"
                );
                return;
            }

            int customerId = rs.getInt("Customer_ID");

            rs.close();
            ps.close();


            /*
             * Check Product
             */
            String productSql =
                    "SELECT Brand, Model FROM products " +
                    "WHERE Product_ID = ? AND Customer_ID = ?";

            ps = con.prepareStatement(productSql);

            ps.setInt(1, Integer.parseInt(productId));
            ps.setInt(2, customerId);

            rs = ps.executeQuery();

            if (!rs.next()) {

                response.sendRedirect(
                        "warrantyClaims.jsp?error=Invalid+product"
                );
                return;
            }

            String brand = rs.getString("Brand");
            String model = rs.getString("Model");

            rs.close();
            ps.close();


            /*
             * Insert Warranty Claim
             */
            String claimSql =
                    "INSERT INTO warranty_claims " +
                    "(Product_ID, Customer_ID, Claim_Type, " +
                    "Description, Claim_Date, Status) " +
                    "VALUES (?, ?, ?, ?, ?, 'Pending')";

            ps = con.prepareStatement(claimSql);

            ps.setInt(1, Integer.parseInt(productId));
            ps.setInt(2, customerId);
            ps.setString(3, claimType);
            ps.setString(4, description);
            ps.setDate(
                    5,
                    java.sql.Date.valueOf(claimDate)
            );

            ps.executeUpdate();

            ps.close();


            /*
             * Create Notification
             */
            String notificationSql =
                    "INSERT INTO notifications " +
                    "(User_ID, Title, Message, Notification_Type, Status) " +
                    "VALUES (?, ?, ?, ?, 'Unread')";

            ps = con.prepareStatement(notificationSql);

            ps.setInt(1, userId);

            ps.setString(
                    2,
                    "Warranty Claim Pending"
            );

            ps.setString(
                    3,
                    "Your warranty claim for "
                    + brand + " " + model
                    + " has been submitted successfully and is currently Pending."
            );

            ps.setString(
                    4,
                    "Warranty Claim"
            );

            ps.executeUpdate();

            ps.close();


            /*
             * Success
             */
            response.sendRedirect(
                    "warrantyClaims.jsp?success=Warranty+claim+submitted+successfully"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html;charset=UTF-8");

            response.getWriter().println(
                    "<h2>Warranty Claim Error</h2>"
            );

            response.getWriter().println(
                    "<p>" + e.getMessage() + "</p>"
            );

        } finally {

            try {
                if (rs != null) {
                    rs.close();
                }
            } catch (Exception e) {
            }

            try {
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception e) {
            }

            try {
                if (con != null) {
                    con.close();
                }
            } catch (Exception e) {
            }
        }
    }
}