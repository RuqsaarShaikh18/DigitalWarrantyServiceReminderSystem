<%@ page import="java.sql.*" %>
<%@ page import="java.time.*" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (Integer) session.getAttribute("userId");
    String username = (String) session.getAttribute("username");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Service Schedule - Digital Warranty</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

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
            color: #e6fffa !important;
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

        .schedule-card {
            background: white;
            border-radius: 18px;
            padding: 25px;
            margin-top: 30px;
            box-shadow: 0 8px 25px rgba(16, 42, 67, 0.08);
        }

        .service-icon {
            width: 50px;
            height: 50px;
            border-radius: 14px;
            background: #e6fffa;
            color: #0f766e;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
        }

        table {
            vertical-align: middle !important;
        }

        thead {
            background: #102a43;
            color: white;
        }

        th {
            padding: 15px !important;
            white-space: nowrap;
        }

        td {
            padding: 15px !important;
        }

        .service-badge {
            background: #e6fffa;
            color: #0f766e;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .date-badge {
            background: #eef2ff;
            color: #3730a3;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .empty-box {
            text-align: center;
            padding: 60px 20px;
            color: #627d98;
        }

        .empty-box i {
            font-size: 55px;
            color: #0f766e;
        }

        .back-btn {
            background: white;
            color: #0f766e;
            border: none;
            font-weight: 600;
            padding: 10px 18px;
            border-radius: 10px;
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

<nav class="navbar navbar-expand-lg">
    <div class="container-fluid">

        <a class="navbar-brand" href="dashboard.jsp">
            <i class="bi bi-shield-check"></i>
            Digital Warranty
        </a>

        <div class="d-flex align-items-center gap-3">
            <span class="text-white">
                <i class="bi bi-person-circle"></i>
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

        <a href="dashboard.jsp" class="btn back-btn mb-3">
            <i class="bi bi-arrow-left"></i> Dashboard
        </a>

        <h2>
            <i class="bi bi-calendar-check"></i>
            Service Schedule
        </h2>

        <p class="mb-0">
            View upcoming service dates for your registered products.
        </p>

    </div>
</div>

<div class="container">

    <div class="schedule-card">

        <div class="d-flex align-items-center gap-3 mb-4">
            <div class="service-icon">
                <i class="bi bi-tools"></i>
            </div>

            <div>
                <h4 class="mb-1">Upcoming Service Schedule</h4>
                <p class="text-muted mb-0">
                    Service reminders are calculated from the product purchase date.
                </p>
            </div>
        </div>

        <div class="table-responsive">

            <table class="table table-hover">

                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Brand</th>
                        <th>Serial Number</th>
                        <th>Purchase Date</th>
                        <th>Service Type</th>
                        <th>Scheduled Date</th>
                    </tr>
                </thead>

                <tbody>

<%
    try {

        con = com.warranty.util.DBConnection.getConnection();

        String sql =
            "SELECT p.Product_ID, p.Brand, p.Model, p.Serial_Number, p.Purchase_Date " +
            "FROM products p " +
            "INNER JOIN customers c ON p.Customer_ID = c.Customer_ID " +
            "WHERE c.User_ID = ? " +
            "ORDER BY p.Purchase_Date DESC";

        ps = con.prepareStatement(sql);
        ps.setInt(1, userId);

        rs = ps.executeQuery();

        boolean found = false;

        while (rs.next()) {

            found = true;

            String brand = rs.getString("Brand");
            String model = rs.getString("Model");
            String serial = rs.getString("Serial_Number");

            Date purchaseSql = rs.getDate("Purchase_Date");
            LocalDate purchaseDate = purchaseSql.toLocalDate();

            LocalDate service3 = purchaseDate.plusMonths(3);
            LocalDate service6 = purchaseDate.plusMonths(6);
            LocalDate service12 = purchaseDate.plusMonths(12);
%>

                    <tr>
                        <td>
                            <strong><%= brand %> <%= model %></strong>
                        </td>

                        <td>
                            <%= brand %>
                        </td>

                        <td>
                            <span class="text-muted">
                                <%= serial %>
                            </span>
                        </td>

                        <td>
                            <%= purchaseDate %>
                        </td>

                        <td>
                            <span class="service-badge">
                                3 Months
                            </span>
                        </td>

                        <td>
                            <span class="date-badge">
                                <%= service3 %>
                            </span>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <strong><%= brand %> <%= model %></strong>
                        </td>

                        <td>
                            <%= brand %>
                        </td>

                        <td>
                            <span class="text-muted">
                                <%= serial %>
                            </span>
                        </td>

                        <td>
                            <%= purchaseDate %>
                        </td>

                        <td>
                            <span class="service-badge">
                                6 Months
                            </span>
                        </td>

                        <td>
                            <span class="date-badge">
                                <%= service6 %>
                            </span>
                        </td>
                    </tr>

                    <tr>
                        <td>
                            <strong><%= brand %> <%= model %></strong>
                        </td>

                        <td>
                            <%= brand %>
                        </td>

                        <td>
                            <span class="text-muted">
                                <%= serial %>
                            </span>
                        </td>

                        <td>
                            <%= purchaseDate %>
                        </td>

                        <td>
                            <span class="service-badge">
                                12 Months
                            </span>
                        </td>

                        <td>
                            <span class="date-badge">
                                <%= service12 %>
                            </span>
                        </td>
                    </tr>

<%
        }

        if (!found) {
%>

                    <tr>
                        <td colspan="6">

                            <div class="empty-box">

                                <i class="bi bi-calendar-x"></i>

                                <h4 class="mt-3">
                                    No Service Schedule Found
                                </h4>

                                <p>
                                    Register a product first to view its service schedule.
                                </p>

                                <a href="product.jsp"
                                   class="btn btn-success">
                                    <i class="bi bi-plus-circle"></i>
                                    Register Product
                                </a>

                            </div>

                        </td>
                    </tr>

<%
        }

    } catch (Exception e) {
%>

                    <tr>
                        <td colspan="6">

                            <div class="alert alert-danger m-3">
                                <strong>Unable to load service schedule.</strong><br>
                                <%= e.getMessage() %>
                            </div>

                        </td>
                    </tr>

<%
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

                </tbody>

            </table>

        </div>

    </div>

</div>

<footer>
    Digital Warranty & Service Reminder System
    <br>
    <small>Warranty Management • Service Scheduling • Customer Support</small>
</footer>

</body>
</html>