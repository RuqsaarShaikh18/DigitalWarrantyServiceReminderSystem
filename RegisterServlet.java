package com.warranty.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.warranty.util.DBConnection;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String address = request.getParameter("address");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Check password
        if (!password.equals(confirmPassword)) {

            response.sendRedirect("register.jsp?error=password");
            return;
        }

        Connection con = null;

        try {

            con = DBConnection.getConnection();

            // Check username or email already exists
            String checkSql =
                    "SELECT User_ID FROM users " +
                    "WHERE Username = ? OR Email = ?";

            PreparedStatement checkPs =
                    con.prepareStatement(checkSql);

            checkPs.setString(1, username);
            checkPs.setString(2, email);

            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {

                rs.close();
                checkPs.close();

                response.sendRedirect("register.jsp?error=exists");
                return;
            }

            rs.close();
            checkPs.close();


            // Start transaction
            con.setAutoCommit(false);


            // =========================
            // INSERT INTO USERS
            // =========================

            String userSql =
                    "INSERT INTO users " +
                    "(Username, Password, Email, Role, Status, Email_Verified) " +
                    "VALUES (?, ?, ?, 'CUSTOMER', 'ACTIVE', 0)";

            PreparedStatement userPs =
                    con.prepareStatement(
                            userSql,
                            java.sql.Statement.RETURN_GENERATED_KEYS
                    );

            userPs.setString(1, username);
            userPs.setString(2, password);
            userPs.setString(3, email);

            userPs.executeUpdate();


            // Get generated User_ID

            ResultSet generatedKeys =
                    userPs.getGeneratedKeys();

            int userId = 0;

            if (generatedKeys.next()) {

                userId =
                    generatedKeys.getInt(1);

            } else {

                throw new SQLException(
                    "User_ID could not be generated."
                );
            }


            generatedKeys.close();
            userPs.close();


            // =========================
            // INSERT INTO CUSTOMERS
            // =========================

            String customerSql =
                    "INSERT INTO customers " +
                    "(User_ID, Full_Name, Mobile, Address) " +
                    "VALUES (?, ?, ?, ?)";

            PreparedStatement customerPs =
                    con.prepareStatement(customerSql);

            customerPs.setInt(1, userId);
            customerPs.setString(2, fullName);
            customerPs.setString(3, mobile);
            customerPs.setString(4, address);

            customerPs.executeUpdate();

            customerPs.close();


            // Everything successful
            con.commit();

            con.close();


            // For now go to login
            response.sendRedirect(
                    "login.jsp?registered=success"
            );


        } catch (Exception e) {

            e.printStackTrace();

            try {

                if (con != null) {
                    con.rollback();
                }

            } catch (SQLException ex) {
                ex.printStackTrace();
            }

            response.sendRedirect(
                    "register.jsp?error=database"
            );
        }
    }
}