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

@WebServlet("/EditProductServlet")
public class EditProductServlet extends HttpServlet {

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
        ResultSet rs = null;

        try {

            int productId = Integer.parseInt(idText);

            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            con = DBConnection.getConnection();

            String sql =
                "SELECT p.Product_ID, p.Brand, p.Model, " +
                "p.Serial_Number, p.Purchase_Date, p.Seller, " +
                "p.Price, p.Warranty_Duration_Months " +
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

                request.setAttribute(
                    "price",
                    rs.getBigDecimal("Price")
                );

                request.setAttribute(
                    "warrantyMonths",
                    rs.getInt("Warranty_Duration_Months")
                );

                request.getRequestDispatcher(
                    "/editProduct.jsp"
                ).forward(request, response);

                return;

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/ProductServlet"
                );
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() +
                "/ProductServlet?error=edit"
            );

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


    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;

        try {

            int userId = Integer.parseInt(
                session.getAttribute("userId").toString()
            );

            int productId = Integer.parseInt(
                request.getParameter("productId")
            );

            String brand =
                request.getParameter("brand");

            String model =
                request.getParameter("model");

            String serialNumber =
                request.getParameter("serialNumber");

            String purchaseDateText =
                request.getParameter("purchaseDate");

            String seller =
                request.getParameter("seller");

            String priceText =
                request.getParameter("price");

            String warrantyMonthsText =
                request.getParameter("warrantyMonths");


            Date purchaseDate =
                Date.valueOf(purchaseDateText);


            BigDecimal price = null;

            if (priceText != null &&
                !priceText.trim().isEmpty()) {

                price = new BigDecimal(priceText);
            }


            int warrantyMonths =
                Integer.parseInt(warrantyMonthsText);


            con = DBConnection.getConnection();


            String sql =
                "UPDATE products p " +
                "INNER JOIN customers c " +
                "ON p.Customer_ID = c.Customer_ID " +
                "SET p.Brand = ?, " +
                "p.Model = ?, " +
                "p.Serial_Number = ?, " +
                "p.Purchase_Date = ?, " +
                "p.Seller = ?, " +
                "p.Price = ?, " +
                "p.Warranty_Duration_Months = ? " +
                "WHERE p.Product_ID = ? " +
                "AND c.User_ID = ?";


            ps = con.prepareStatement(sql);

            ps.setString(1, brand);
            ps.setString(2, model);
            ps.setString(3, serialNumber);
            ps.setDate(4, purchaseDate);
            ps.setString(5, seller);


            if (price != null) {

                ps.setBigDecimal(6, price);

            } else {

                ps.setNull(
                    6,
                    java.sql.Types.DECIMAL
                );
            }


            ps.setInt(7, warrantyMonths);

            ps.setInt(8, productId);

            ps.setInt(9, userId);


            ps.executeUpdate();


            response.sendRedirect(
                request.getContextPath() +
                "/ProductDetailsServlet?id=" +
                productId
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath() +
                "/ProductServlet?error=edit"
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