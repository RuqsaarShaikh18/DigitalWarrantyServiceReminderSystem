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

@WebServlet("/uploadDocument")
public class UploadDocumentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
        );

        String productId = request.getParameter("productId");
        String documentType = request.getParameter("documentType");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            /*
             * Check whether selected product belongs
             * to logged-in customer
             */
            String checkSQL =
                    "SELECT p.Product_ID " +
                    "FROM products p " +
                    "JOIN customers c ON p.Customer_ID = c.Customer_ID " +
                    "WHERE p.Product_ID = ? AND c.User_ID = ?";

            ps = con.prepareStatement(checkSQL);
            ps.setInt(1, Integer.parseInt(productId));
            ps.setInt(2, userId);

            rs = ps.executeQuery();

            if (!rs.next()) {
                response.sendRedirect(
                        "documents.jsp?error=Invalid+product"
                );
                return;
            }

            rs.close();
            ps.close();

            /*
             * For now save document record in database.
             * File upload can be connected after this works.
             */
            String insertSQL =
                    "INSERT INTO documents " +
                    "(Product_ID, Document_Type, File_Path) " +
                    "VALUES (?, ?, ?)";

            ps = con.prepareStatement(insertSQL);

            ps.setInt(1, Integer.parseInt(productId));
            ps.setString(2, documentType);
            ps.setString(3, "Not uploaded yet");

            ps.executeUpdate();

            response.sendRedirect(
                    "documents.jsp?success=Document+uploaded+successfully"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "documents.jsp?error=Upload+failed"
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