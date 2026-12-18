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

@WebServlet("/AddProductServlet")
public class AddProductServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        // Login check
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String brand = request.getParameter("brand");
        String model = request.getParameter("model");
        String serialNumber = request.getParameter("serialNumber");
        String purchaseDate = request.getParameter("purchaseDate");
        String seller = request.getParameter("seller");
        String priceText = request.getParameter("price");
        String warrantyMonthsText = request.getParameter("warrantyMonths");

        try {

            Connection con = DBConnection.getConnection();

            // Find Customer_ID
            String customerSql =
                    "SELECT Customer_ID FROM customers WHERE User_ID = ?";

            PreparedStatement customerPs =
                    con.prepareStatement(customerSql);

            customerPs.setInt(1, userId);

            ResultSet customerRs =
                    customerPs.executeQuery();

            if (!customerRs.next()) {

                customerRs.close();
                customerPs.close();
                con.close();

                response.sendRedirect("product.jsp?error=customer");
                return;
            }

            int customerId =
                    customerRs.getInt("Customer_ID");

            customerRs.close();
            customerPs.close();


            // Convert optional price
            BigDecimal price = null;

            if (priceText != null &&
                !priceText.trim().isEmpty()) {

                price = new BigDecimal(priceText);
            }


            // Convert warranty months
            Integer warrantyMonths = null;

            if (warrantyMonthsText != null &&
                !warrantyMonthsText.trim().isEmpty()) {

                warrantyMonths =
                        Integer.parseInt(warrantyMonthsText);
            }


            // Convert purchase date
            Date purchaseDateValue =
                    Date.valueOf(purchaseDate);


            // Save product
            String insertSql =
                    "INSERT INTO products " +
                    "(Customer_ID, Brand, Model, Serial_Number, " +
                    "Purchase_Date, Seller, Price, " +
                    "Warranty_Duration_Months) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(insertSql);

            ps.setInt(1, customerId);
            ps.setString(2, brand);
            ps.setString(3, model);
            ps.setString(4, serialNumber);
            ps.setDate(5, purchaseDateValue);
            ps.setString(6, seller);

            if (price != null) {
                ps.setBigDecimal(7, price);
            } else {
                ps.setNull(7, java.sql.Types.DECIMAL);
            }

            if (warrantyMonths != null) {
                ps.setInt(8, warrantyMonths);
            } else {
                ps.setNull(8, java.sql.Types.INTEGER);
            }

            ps.executeUpdate();

            ps.close();
            con.close();


            // Product successfully added
            response.sendRedirect(
                    "ProductServlet?success=added"
            );

        } catch (java.sql.SQLIntegrityConstraintViolationException e) {

            e.printStackTrace();

            // Duplicate serial number
            response.sendRedirect(
                    "product.jsp?error=duplicate"
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "product.jsp?error=failed"
            );
        }
    }
}