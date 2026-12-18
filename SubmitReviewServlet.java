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

@WebServlet("/submitReview")
public class SubmitReviewServlet extends HttpServlet {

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
        String rating = request.getParameter("rating");
        String reviewText = request.getParameter("reviewText");
        String reviewDate = request.getParameter("reviewDate");

        if (productId == null || productId.trim().isEmpty()
                || rating == null || rating.trim().isEmpty()
                || reviewText == null || reviewText.trim().isEmpty()
                || reviewDate == null || reviewDate.trim().isEmpty()) {

            response.sendRedirect(
                    "reviews.jsp?error=Please+fill+all+fields"
            );
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            // Get customer ID
            String customerSql =
                    "SELECT Customer_ID FROM customers WHERE User_ID = ?";

            ps = con.prepareStatement(customerSql);
            ps.setInt(1, userId);

            rs = ps.executeQuery();

            if (!rs.next()) {
                response.sendRedirect(
                        "reviews.jsp?error=Customer+not+found"
                );
                return;
            }

            int customerId = rs.getInt("Customer_ID");

            rs.close();
            ps.close();

            // Check product belongs to customer
            String productSql =
                    "SELECT Brand, Model FROM products " +
                    "WHERE Product_ID = ? AND Customer_ID = ?";

            ps = con.prepareStatement(productSql);

            ps.setInt(1, Integer.parseInt(productId));
            ps.setInt(2, customerId);

            rs = ps.executeQuery();

            if (!rs.next()) {
                response.sendRedirect(
                        "reviews.jsp?error=Invalid+product"
                );
                return;
            }

            String brand = rs.getString("Brand");
            String model = rs.getString("Model");

            rs.close();
            ps.close();

            // Insert review
            String reviewSql =
                    "INSERT INTO reviews " +
                    "(Product_ID, Customer_ID, Rating, Review_Text, " +
                    "Review_Date, Status) " +
                    "VALUES (?, ?, ?, ?, ?, 'Published')";

            ps = con.prepareStatement(reviewSql);

            ps.setInt(1, Integer.parseInt(productId));
            ps.setInt(2, customerId);
            ps.setInt(3, Integer.parseInt(rating));
            ps.setString(4, reviewText);
            ps.setDate(
                    5,
                    java.sql.Date.valueOf(reviewDate)
            );

            ps.executeUpdate();

            ps.close();

            // Notification
            String notificationSql =
                    "INSERT INTO notifications " +
                    "(User_ID, Title, Message, Notification_Type, Status) " +
                    "VALUES (?, ?, ?, ?, 'Unread')";

            ps = con.prepareStatement(notificationSql);

            ps.setInt(1, userId);

            ps.setString(
                    2,
                    "Review Submitted"
            );

            ps.setString(
                    3,
                    "Your review for "
                    + brand + " " + model
                    + " has been submitted successfully."
            );

            ps.setString(
                    4,
                    "Review"
            );

            ps.executeUpdate();

            ps.close();

            response.sendRedirect(
                    "reviews.jsp?success=Review+submitted+successfully"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType(
                    "text/html;charset=UTF-8"
            );

            response.getWriter().println(
                    "<h2>Review Submission Error</h2>"
            );

            response.getWriter().println(
                    "<p>" + e.getMessage() + "</p>"
            );

        } finally {

            try {
                if (rs != null) rs.close();
            } catch (Exception e) {}

            try {
                if (ps != null) ps.close();
            } catch (Exception e) {}

            try {
                if (con != null) con.close();
            } catch (Exception e) {}
        }
    }
}