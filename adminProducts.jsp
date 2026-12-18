<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.PreparedStatement"%>
<%@ page import="java.sql.ResultSet"%>
<%@ page import="com.warranty.util.DBConnection"%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String role = (String) session.getAttribute("role");

    if (role == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");

    if (fullName == null) {
        fullName = "Administrator";
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Admin - Products</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>

/* ================= BODY ================= */

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #0f172a;
    color: white;
}


/* ================= SIDEBAR ================= */

.sidebar {
    position: fixed;
    left: 0;
    top: 0;
    width: 250px;
    height: 100vh;

    background: linear-gradient(180deg, #111827, #24104f);

    color: white;

    padding-top: 25px;

    box-shadow: 5px 0 20px rgba(0,0,0,0.25);
}

.logo {
    text-align: center;

    font-size: 23px;

    font-weight: bold;

    margin-bottom: 30px;

    color: white;
}

.logo i {
    color: #a855f7;
    margin-right: 8px;
}

.sidebar a {
    display: block;

    color: #cbd5e1;

    text-decoration: none;

    padding: 14px 25px;

    font-size: 15px;

    transition: 0.2s;
}

.sidebar a:hover,
.sidebar a.active {

    background: linear-gradient(90deg, #6d28d9, #7c3aed);

    color: white;
}

.sidebar a i {
    width: 25px;
}


/* ================= MAIN ================= */

.main {

    margin-left: 250px;

    min-height: 100vh;

    padding: 30px;

    background:
        radial-gradient(circle at top right, #3b1b70 0%, transparent 35%),
        linear-gradient(135deg, #0f172a, #24104f);
}


/* ================= TOPBAR ================= */

.topbar {

    background: rgba(255,255,255,0.08);

    border: 1px solid rgba(255,255,255,0.12);

    padding: 20px 25px;

    border-radius: 16px;

    margin-bottom: 25px;

    box-shadow: 0 8px 30px rgba(0,0,0,0.25);

    display: flex;

    justify-content: space-between;

    align-items: center;
}

.topbar h2 {

    margin: 0;

    color: white;

    font-weight: bold;
}

.topbar h2 i {

    color: #a855f7;

    margin-right: 8px;
}

.admin-name {

    color: #c084fc;

    font-weight: bold;
}


/* ================= BACK BUTTON ================= */

.back-btn {

    display: inline-block;

    margin-bottom: 20px;

    padding: 10px 18px;

    background: #6d28d9;

    color: white;

    text-decoration: none;

    border-radius: 10px;

    font-weight: bold;

    transition: 0.2s;
}

.back-btn:hover {

    background: #7c3aed;

    color: white;

    transform: translateX(-2px);
}


/* ================= CARD ================= */

.card-box {

    background: rgba(255,255,255,0.08);

    border: 1px solid rgba(255,255,255,0.12);

    border-radius: 18px;

    padding: 25px;

    box-shadow: 0 8px 30px rgba(0,0,0,0.25);
}

.page-title {

    color: white;

    font-weight: bold;

    margin-bottom: 5px;
}

.page-subtitle {

    color: #cbd5e1;

    margin-bottom: 0;
}


/* ================= TABLE CONTAINER ================= */

.table-container {

    margin-top: 25px;

    overflow-x: auto;

    border-radius: 12px;
}


/* ================= TABLE ================= */

table {

    width: 100%;

    border-collapse: collapse;

    background: rgba(15,23,42,0.75);
}

thead {

    background: linear-gradient(90deg, #4c1d95, #6d28d9);

    color: white;
}

th {

    padding: 15px;

    font-size: 14px;

    white-space: nowrap;

    border-bottom: 1px solid rgba(255,255,255,0.15);
}

td {

    padding: 15px;

    color: #e5e7eb;

    border-bottom: 1px solid rgba(255,255,255,0.08);

    vertical-align: middle;
}

tbody tr {

    transition: 0.2s;
}

tbody tr:hover {

    background: rgba(124,58,237,0.15);
}


/* ================= PRODUCT ID ================= */

.product-id {

    color: #c084fc;

    font-weight: bold;
}


/* ================= CUSTOMER ================= */

.customer-name {

    font-weight: bold;

    color: white;
}


/* ================= BRAND ================= */

.brand {

    font-weight: bold;

    color: #f3e8ff;
}


/* ================= SERIAL ================= */

.serial {

    font-family: monospace;

    color: #cbd5e1;
}


/* ================= BADGE ================= */

.badge-product {

    background: rgba(168,85,247,0.18);

    color: #d8b4fe;

    padding: 7px 12px;

    border-radius: 20px;

    font-size: 12px;

    font-weight: bold;

    border: 1px solid rgba(168,85,247,0.3);
}


/* ================= EMPTY ================= */

.empty {

    text-align: center;

    padding: 50px;

    color: #cbd5e1;
}

.empty i {

    font-size: 45px;

    color: #a855f7;

    display: block;

    margin-bottom: 15px;
}

.empty h5 {

    color: white;
}


/* ================= MOBILE ================= */

@media (max-width: 900px) {

    .sidebar {

        width: 210px;
    }

    .main {

        margin-left: 210px;

        padding: 20px;
    }
}

</style>

</head>


<body>


<!-- ================= SIDEBAR ================= -->

<div class="sidebar">

    <div class="logo">

        <i class="bi bi-shield-check"></i>

        Warranty Admin

    </div>


    <a href="adminDashboard.jsp">

        <i class="bi bi-speedometer2"></i>

        Dashboard

    </a>


    <a href="adminCustomers.jsp">

        <i class="bi bi-people"></i>

        Customers

    </a>


    <a href="adminProducts.jsp" class="active">

        <i class="bi bi-box-seam"></i>

        Products

    </a>


    <a href="adminServiceRequests.jsp">

        <i class="bi bi-tools"></i>

        Service Requests

    </a>


    <a href="adminWarrantyClaims.jsp">

        <i class="bi bi-file-earmark-text"></i>

        Warranty Claims

    </a>


    <a href="adminServiceHistory.jsp">

        <i class="bi bi-clock-history"></i>

        Service History

    </a>


    <a href="adminNotifications.jsp">

        <i class="bi bi-bell"></i>

        Notifications

    </a>


    <a href="logout">

        <i class="bi bi-box-arrow-right"></i>

        Logout

    </a>

</div>



<!-- ================= MAIN ================= -->

<div class="main">


    <!-- TOPBAR -->

    <div class="topbar">

        <h2>

            <i class="bi bi-box-seam"></i>

            Products

        </h2>


        <div>

            Welcome,

            <span class="admin-name">

                <%= fullName %>

            </span>

        </div>

    </div>



    <!-- BACK BUTTON -->

    <a href="adminDashboard.jsp" class="back-btn">

        <i class="bi bi-arrow-left"></i>

        Back to Dashboard

    </a>



    <!-- PRODUCT CARD -->

    <div class="card-box">


        <h3 class="page-title">

            Registered Products

        </h3>


        <p class="page-subtitle">

            View all products registered by customers in the warranty system.

        </p>



        <div class="table-container">


<%

    Connection con = null;

    PreparedStatement ps = null;

    ResultSet rs = null;

    boolean hasProducts = false;


    try {

        con = DBConnection.getConnection();


        String sql =
            "SELECT p.Product_ID, p.Brand, p.Model, p.Serial_Number, " +
            "c.Customer_ID, c.Full_Name " +
            "FROM products p " +
            "INNER JOIN customers c ON p.Customer_ID = c.Customer_ID " +
            "ORDER BY p.Product_ID DESC";


        ps = con.prepareStatement(sql);

        rs = ps.executeQuery();

%>


            <table>


                <thead>

                    <tr>

                        <th>Product ID</th>

                        <th>Customer ID</th>

                        <th>Customer</th>

                        <th>Brand</th>

                        <th>Model</th>

                        <th>Serial Number</th>

                        <th>Type</th>

                    </tr>

                </thead>


                <tbody>


<%

        while (rs.next()) {

            hasProducts = true;

%>


                    <tr>


                        <td>

                            <span class="product-id">

                                #<%= rs.getInt("Product_ID") %>

                            </span>

                        </td>


                        <td>

                            <%= rs.getInt("Customer_ID") %>

                        </td>


                        <td>

                            <span class="customer-name">

                                <%= rs.getString("Full_Name") %>

                            </span>

                        </td>


                        <td>

                            <span class="brand">

                                <%= rs.getString("Brand") %>

                            </span>

                        </td>


                        <td>

                            <%= rs.getString("Model") %>

                        </td>


                        <td>

                            <span class="serial">

                                <%= rs.getString("Serial_Number") %>

                            </span>

                        </td>


                        <td>

                            <span class="badge-product">

                                Registered

                            </span>

                        </td>


                    </tr>


<%

        }


        if (!hasProducts) {

%>


                    <tr>

                        <td colspan="7">

                            <div class="empty">

                                <i class="bi bi-box-seam"></i>

                                <h5>No Products Found</h5>

                                <p>
                                    No products have been registered yet.
                                </p>

                            </div>

                        </td>

                    </tr>


<%

        }


    } catch (Exception e) {

%>


                    <tr>

                        <td colspan="7">

                            <div class="empty">

                                <i class="bi bi-exclamation-triangle"></i>

                                <h5>Unable to Load Products</h5>

                                <p>

                                    <%= e.getMessage() %>

                                </p>

                            </div>

                        </td>

                    </tr>


<%

    } finally {


        try {

            if (rs != null)

                rs.close();

        } catch (Exception e) {}


        try {

            if (ps != null)

                ps.close();

        } catch (Exception e) {}


        try {

            if (con != null)

                con.close();

        } catch (Exception e) {}

    }

%>


                </tbody>

            </table>


        </div>

    </div>

</div>


</body>

</html>