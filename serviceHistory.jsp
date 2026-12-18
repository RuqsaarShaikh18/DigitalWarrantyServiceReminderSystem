<%@ page import="java.sql.*" %>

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
    <title>Service Requests - Digital Warranty</title>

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

        .form-card {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #243b53;
        }

        .form-control,
        .form-select {
            border-radius: 10px;
            padding: 11px 13px;
            border: 1px solid #cbd5e1;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #0f766e;
            box-shadow: 0 0 0 0.2rem rgba(15,118,110,.15);
        }

        .submit-btn {
            background: #0f766e;
            color: white;
            border: none;
            border-radius: 10px;
            padding: 11px 25px;
            font-weight: 600;
        }

        .submit-btn:hover {
            background: #115e59;
            color: white;
        }

        .table {
            vertical-align: middle;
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

        .status-pending {
            background: #fff3cd;
            color: #856404;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .status-accepted {
            background: #d1e7dd;
            color: #0f5132;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .status-rejected {
            background: #f8d7da;
            color: #842029;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .status-progress {
            background: #cfe2ff;
            color: #084298;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .status-completed {
            background: #d1e7dd;
            color: #0f5132;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .status-cancelled {
            background: #f8d7da;
            color: #842029;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .empty-box {
            text-align: center;
            padding: 55px 20px;
            color: #627d98;
        }

        .empty-box h4 {
            color: #243b53;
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

        <a href="dashboard.jsp" class="btn back-btn mb-3">
            Back to Dashboard
        </a>

        <h2>Service Requests</h2>

        <p class="mb-0">
            Create and track service requests for your registered products.
        </p>

    </div>

</div>


<div class="container">

    <div class="main-card">

        <div class="form-card">

            <h4 class="mb-2">
                Create New Service Request
            </h4>

            <p class="text-muted mb-4">
                Select your product and provide the required service details.
            </p>


            <form action="createServiceRequest"
                  method="post">

                <div class="row g-4">

                    <div class="col-md-6">

                        <label class="form-label">
                            Select Product
                        </label>

                        <select name="productId"
                                class="form-select"
                                required>

                            <option value="">
                                Select Product
                            </option>

<%
    Connection productCon = null;
    PreparedStatement productPs = null;
    ResultSet productRs = null;

    try {

        productCon = com.warranty.util.DBConnection.getConnection();

        String productSql =
            "SELECT p.Product_ID, p.Brand, p.Model, p.Serial_Number " +
            "FROM products p " +
            "INNER JOIN customers c ON p.Customer_ID = c.Customer_ID " +
            "WHERE c.User_ID = ? " +
            "ORDER BY p.Brand, p.Model";

        productPs = productCon.prepareStatement(productSql);
        productPs.setInt(1, userId);

        productRs = productPs.executeQuery();

        while (productRs.next()) {
%>

                            <option value="<%= productRs.getInt("Product_ID") %>">
                                <%= productRs.getString("Brand") %>
                                <%= productRs.getString("Model") %>
                                -
                                <%= productRs.getString("Serial_Number") %>
                            </option>

<%
        }

    } catch (Exception e) {
%>

                            <option value="">
                                Unable to load products
                            </option>

<%
    } finally {

        try {
            if (productRs != null) productRs.close();
        } catch (Exception e) {}

        try {
            if (productPs != null) productPs.close();
        } catch (Exception e) {}

        try {
            if (productCon != null) productCon.close();
        } catch (Exception e) {}
    }
%>

                        </select>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">
                            Service Type
                        </label>

                        <select name="serviceType"
                                class="form-select"
                                required>

                            <option value="">
                                Select Service Type
                            </option>

                            <option value="Warranty Service">
                                Warranty Service
                            </option>

                            <option value="Repair">
                                Repair
                            </option>

                            <option value="Maintenance">
                                Maintenance
                            </option>

                            <option value="Inspection">
                                Inspection
                            </option>

                            <option value="Other">
                                Other
                            </option>

                        </select>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">
                            Preferred Service Date
                        </label>

                        <input type="date"
                               name="preferredDate"
                               class="form-control"
                               required>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label">
                            Description
                        </label>

                        <textarea name="description"
                                  class="form-control"
                                  rows="3"
                                  placeholder="Describe the problem or service required"
                                  required></textarea>

                    </div>


                    <div class="col-12">

                        <button type="submit"
                                class="submit-btn">
                            Submit Service Request
                        </button>

                    </div>

                </div>

            </form>

        </div>


        <div>

            <h4 class="mb-2">
                My Service Requests
            </h4>

            <p class="text-muted mb-4">
                Track the current status of your submitted service requests.
            </p>


            <div class="table-responsive">

                <table class="table table-hover">

                    <thead>

                        <tr>
                            <th>Request ID</th>
                            <th>Product</th>
                            <th>Service Type</th>
                            <th>Description</th>
                            <th>Preferred Date</th>
                            <th>Status</th>
                            <th>Created On</th>
                        </tr>

                    </thead>

                    <tbody>

<%
    try {

        con = com.warranty.util.DBConnection.getConnection();

        String sql =
            "SELECT sr.Request_ID, sr.Service_Type, sr.Description, " +
            "sr.Preferred_Date, sr.Status, sr.Created_At, " +
            "p.Brand, p.Model, p.Serial_Number " +
            "FROM service_requests sr " +
            "INNER JOIN products p ON sr.Product_ID = p.Product_ID " +
            "INNER JOIN customers c ON sr.Customer_ID = c.Customer_ID " +
            "WHERE c.User_ID = ? " +
            "ORDER BY sr.Created_At DESC";

        ps = con.prepareStatement(sql);
        ps.setInt(1, userId);

        rs = ps.executeQuery();

        boolean found = false;

        while (rs.next()) {

            found = true;

            String status = rs.getString("Status");

            String statusClass = "status-pending";

            if ("Accepted".equalsIgnoreCase(status)) {
                statusClass = "status-accepted";
            }
            else if ("Rejected".equalsIgnoreCase(status)) {
                statusClass = "status-rejected";
            }
            else if ("In Progress".equalsIgnoreCase(status)) {
                statusClass = "status-progress";
            }
            else if ("Completed".equalsIgnoreCase(status)) {
                statusClass = "status-completed";
            }
            else if ("Cancelled".equalsIgnoreCase(status)) {
                statusClass = "status-cancelled";
            }
%>

                        <tr>

                            <td>
                                <strong>
                                    #<%= rs.getInt("Request_ID") %>
                                </strong>
                            </td>

                            <td>
                                <strong>
                                    <%= rs.getString("Brand") %>
                                    <%= rs.getString("Model") %>
                                </strong>
                                <br>
                                <small class="text-muted">
                                    <%= rs.getString("Serial_Number") %>
                                </small>
                            </td>

                            <td>
                                <%= rs.getString("Service_Type") %>
                            </td>

                            <td>
                                <%= rs.getString("Description") %>
                            </td>

                            <td>
                                <%= rs.getDate("Preferred_Date") %>
                            </td>

                            <td>
                                <span class="<%= statusClass %>">
                                    <%= status %>
                                </span>
                            </td>

                            <td>
                                <%= rs.getTimestamp("Created_At") %>
                            </td>

                        </tr>

<%
        }

        if (!found) {
%>

                        <tr>

                            <td colspan="7">

                                <div class="empty-box">

                                    <h4>
                                        No Service Requests
                                    </h4>

                                    <p>
                                        You have not submitted any service requests yet.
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

                                <div class="alert alert-danger">
                                    <strong>
                                        Unable to load service requests.
                                    </strong>
                                    <br>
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

</div>


<footer>
    Digital Warranty & Service Reminder System
    <br>
    <small>
        Warranty Management - Service Requests - Customer Support
    </small>
</footer>

</body>
</html>