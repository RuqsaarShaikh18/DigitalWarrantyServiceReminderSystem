<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.warranty.util.DBConnection" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = Integer.parseInt(
        session.getAttribute("userId").toString()
    );

    String username = (String) session.getAttribute("username");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>My Warranties - Digital Warranty</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>

body {
    margin: 0;
    background: #f4f7fb;
    font-family: Arial, sans-serif;
    color: #243b53;
}

.navbar {
    background: linear-gradient(135deg, #102a43, #0f766e);
    padding: 15px 35px;
}

.navbar-brand {
    color: white !important;
    font-size: 22px;
    font-weight: bold;
}

.nav-link {
    color: white !important;
}

.page-header {
    background: linear-gradient(135deg, #102a43, #0f766e);
    color: white;
    padding: 45px 30px;
    border-radius: 0 0 30px 30px;
}

.page-header h2 {
    font-weight: 700;
}

.main-card {
    background: white;
    border-radius: 20px;
    padding: 30px;
    margin-top: 30px;
    box-shadow: 0 8px 25px rgba(16, 42, 67, 0.08);
}

.warranty-card {
    border: 1px solid #e2e8f0;
    border-radius: 15px;
    padding: 22px;
    margin-bottom: 20px;
    background: #ffffff;
}

.product-name {
    color: #102a43;
    font-size: 20px;
    font-weight: 700;
}

.serial {
    color: #64748b;
}

.badge-active {
    background: #d1fae5;
    color: #047857;
    padding: 7px 13px;
    border-radius: 20px;
    font-weight: 600;
}

.badge-expired {
    background: #fee2e2;
    color: #b91c1c;
    padding: 7px 13px;
    border-radius: 20px;
    font-weight: 600;
}

.badge-other {
    background: #e2e8f0;
    color: #475569;
    padding: 7px 13px;
    border-radius: 20px;
    font-weight: 600;
}

.info-label {
    color: #64748b;
    font-size: 13px;
    font-weight: 600;
}

.info-value {
    color: #243b53;
    font-weight: 600;
}

.back-btn {
    background: white;
    color: #0f766e;
    border: none;
    font-weight: 600;
    padding: 10px 18px;
    border-radius: 10px;
    text-decoration: none;
    display: inline-block;
}

.empty-box {
    text-align: center;
    padding: 55px 20px;
    color: #627d98;
}

.empty-box h4 {
    color: #243b53;
}

footer {
    margin-top: 50px;
    background: #102a43;
    color: #bcccdc;
    text-align: center;
    padding: 20px;
}

</style>

</head>

<body>

<nav class="navbar">

    <div class="container-fluid">

        <a class="navbar-brand" href="dashboard.jsp">
            Digital Warranty
        </a>

        <div class="d-flex align-items-center gap-4">

            <span class="text-white">
                <%= username != null ? username : "User" %>
            </span>

            <a href="dashboard.jsp" class="nav-link">
                Dashboard
            </a>

        </div>

    </div>

</nav>


<div class="page-header">

    <div class="container">

        <a href="dashboard.jsp" class="back-btn mb-3">
            Back to Dashboard
        </a>

        <h2>My Warranties</h2>

        <p class="mb-0">
            View warranty details and coverage status for your registered products.
        </p>

    </div>

</div>


<div class="container">

    <div class="main-card">

        <h4 class="mb-2">
            Warranty Details
        </h4>

        <p class="text-muted mb-4">
            All warranty information for your registered products.
        </p>


        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            boolean found = false;

            try {

                con = DBConnection.getConnection();

                String sql =
                    "SELECT " +
                    "p.Product_ID, " +
                    "p.Brand, " +
                    "p.Model, " +
                    "p.Serial_Number, " +
                    "p.Purchase_Date, " +
                    "p.Warranty_Start_Date, " +
                    "p.Warranty_End_Date " +
                    "FROM products p " +
                    "INNER JOIN customers c " +
                    "ON p.Customer_ID = c.Customer_ID " +
                    "WHERE c.User_ID = ? " +
                    "ORDER BY p.Warranty_End_Date DESC";

                ps = con.prepareStatement(sql);

                ps.setInt(1, userId);

                rs = ps.executeQuery();


                while (rs.next()) {

                    found = true;

                    int productId =
                        rs.getInt("Product_ID");

                    String brand =
                        rs.getString("Brand");

                    String model =
                        rs.getString("Model");

                    String serial =
                        rs.getString("Serial_Number");

                    Date purchaseDate =
                        rs.getDate("Purchase_Date");

                    Date startDate =
                        rs.getDate("Warranty_Start_Date");

                    Date endDate =
                        rs.getDate("Warranty_End_Date");


                    String warrantyStatus =
                        "Active";

                    String statusClass =
                        "badge-active";


                    if (endDate != null) {

                        java.util.Date today =
                            new java.util.Date();

                        if (endDate.before(today)) {

                            warrantyStatus =
                                "Expired";

                            statusClass =
                                "badge-expired";
                        }
                    }

        %>

        <div class="warranty-card">

            <div class="d-flex justify-content-between align-items-start mb-4">

                <div>

                    <div class="product-name">
                        <%= brand %> <%= model %>
                    </div>

                    <div class="serial mt-1">
                        Serial Number: <%= serial %>
                    </div>

                </div>

                <span class="<%= statusClass %>">
                    <%= warrantyStatus %>
                </span>

            </div>


            <div class="row g-4">

                <div class="col-md-3">

                    <div class="info-label">
                        Product ID
                    </div>

                    <div class="info-value">
                        #<%= productId %>
                    </div>

                </div>


                <div class="col-md-3">

                    <div class="info-label">
                        Purchase Date
                    </div>

                    <div class="info-value">

                        <%= purchaseDate != null
                            ? purchaseDate
                            : "Not Available" %>

                    </div>

                </div>


                <div class="col-md-3">

                    <div class="info-label">
                        Warranty Start
                    </div>

                    <div class="info-value">

                        <%= startDate != null
                            ? startDate
                            : "Not Available" %>

                    </div>

                </div>


                <div class="col-md-3">

                    <div class="info-label">
                        Warranty End
                    </div>

                    <div class="info-value">

                        <%= endDate != null
                            ? endDate
                            : "Not Available" %>

                    </div>

                </div>

            </div>

        </div>

        <%

                }


                if (!found) {

        %>

        <div class="empty-box">

            <h4>
                No Warranty Records Found
            </h4>

            <p>
                No warranty information is available for your registered products.
            </p>

        </div>

        <%

                }

            } catch (Exception e) {

        %>

        <div class="alert alert-danger">

            <strong>
                Unable to load warranty details.
            </strong>

            <br>

            <%= e.getMessage() %>

        </div>

        <%

                e.printStackTrace();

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

        %>

    </div>

</div>


<footer>

    Digital Warranty & Service Reminder System

    <br>

    <small>
        Warranty Management - Products - Warranties - Services
    </small>

</footer>


</body>
</html>