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

@WebServlet("/createServiceRequest")
public class CreateServiceRequestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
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

        String productIdStr = request.getParameter("productId");
        String serviceType = request.getParameter("serviceType");
        String description = request.getParameter("description");
        String preferredDate = request.getParameter("preferredDate");

        if (productIdStr == null || productIdStr.trim().isEmpty()
                || serviceType == null || serviceType.trim().isEmpty()
                || description == null || description.trim().isEmpty()
                || preferredDate == null || preferredDate.trim().isEmpty()) {

            response.sendRedirect(
                    "serviceRequests.jsp?error=Please+fill+all+fields"
            );
            return;
        }

        Connection con = null;
        PreparedStatement checkPs = null;
        PreparedStatement insertPs = null;
        PreparedStatement notificationPs = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            int productId = Integer.parseInt(productIdStr);

            // Check product belongs to logged-in customer
            String checkSql =
                    "SELECT p.Product_ID, p.Brand, p.Model " +
                    "FROM products p " +
                    "INNER JOIN customers c " +
                    "ON p.Customer_ID = c.Customer_ID " +
                    "WHERE p.Product_ID = ? AND c.User_ID = ?";

            checkPs = con.prepareStatement(checkSql);

            checkPs.setInt(1, productId);
            checkPs.setInt(2, userId);

            rs = checkPs.executeQuery();

            if (!rs.next()) {

                response.sendRedirect(
                        "serviceRequests.jsp?error=Invalid+product"
                );
                return;
            }

            String brand = rs.getString("Brand");
            String model = rs.getString("Model");

            rs.close();
            checkPs.close();

            // Insert service request
            String insertSql =
                    "INSERT INTO service_requests " +
                    "(Product_ID, Customer_ID, Service_Type, Description, Preferred_Date, Status) " +
                    "SELECT ?, Customer_ID, ?, ?, ?, 'Pending' " +
                    "FROM customers " +
                    "WHERE User_ID = ?";

            insertPs = con.prepareStatement(insertSql);

            insertPs.setInt(1, productId);
            insertPs.setString(2, serviceType);
            insertPs.setString(3, description);
            insertPs.setString(4, preferredDate);
            insertPs.setInt(5, userId);

            int rows = insertPs.executeUpdate();

            if (rows == 0) {

                response.sendRedirect(
                        "serviceRequests.jsp?error=Request+could+not+be+created"
                );
                return;
            }

            // Create automatic notification
            String notificationSql =
                    "INSERT INTO notifications " +
                    "(User_ID, Title, Message, Notification_Type, Status) " +
                    "VALUES (?, ?, ?, ?, 'Unread')";

            notificationPs = con.prepareStatement(notificationSql);

            notificationPs.setInt(1, userId);

            notificationPs.setString(
                    2,
                    "Service Request Pending"
            );

            notificationPs.setString(
                    3,
                    "Your service request for "
                    + brand + " " + model
                    + " has been submitted successfully and is currently Pending."
            );

            notificationPs.setString(
                    4,
                    "Service Request"
            );

            notificationPs.executeUpdate();

            // Back to service requests
            response.sendRedirect(
                    "serviceRequests.jsp?success=Request+submitted+successfully"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "serviceRequests.jsp?error=Request+submission+failed"
            );

        } finally {

            try {
                if (rs != null) rs.close();
            } catch (Exception e) {}

            try {
                if (checkPs != null) checkPs.close();
            } catch (Exception e) {}

            try {
                if (insertPs != null) insertPs.close();
            } catch (Exception e) {}

            try {
                if (notificationPs != null) notificationPs.close();
            } catch (Exception e) {}

            try {
                if (con != null) con.close();
            } catch (Exception e) {}
        }
    }
}