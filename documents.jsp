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
    <title>Documents - Digital Warranty</title>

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

        .upload-card {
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
            box-shadow: 0 0 0 0.2rem rgba(15, 118, 110, 0.15);
        }

        .upload-btn {
            background: #0f766e;
            color: white;
            border: none;
            border-radius: 10px;
            padding: 11px 25px;
            font-weight: 600;
        }

        .upload-btn:hover {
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

        .type-badge {
            background: #eef2ff;
            color: #3730a3;
            padding: 7px 12px;
            border-radius: 20px;
            font-weight: 600;
        }

        .view-btn {
            background: #0f766e;
            color: white;
            border-radius: 8px;
            padding: 8px 15px;
            text-decoration: none;
            font-weight: 600;
        }

        .view-btn:hover {
            background: #115e59;
            color: white;
        }

        .back-btn {
            background: white;
            color: #0f766e;
            border: none;
            font-weight: 600;
            padding: 10px 18px;
            border-radius: 10px;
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

        <a href="dashboard.jsp" class="btn back-btn mb-3">
            Back to Dashboard
        </a>

        <h2>My Documents</h2>

        <p class="mb-0">
            Upload and manage documents related to your registered products.
        </p>

    </div>

</div>


<div class="container">

    <div class="main-card">

        <div class="upload-card">

            <h4 class="mb-2">
                Upload Document
            </h4>

            <p class="text-muted mb-4">
                Upload warranty cards, invoices, receipts or other product documents.
            </p>

            <form action="uploadDocument"
                  method="post"
                  enctype="multipart/form-data">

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
                            Document Type
                        </label>

                        <select name="documentType"
                                class="form-select"
                                required>

                            <option value="">
                                Select Document Type
                            </option>

                            <option value="Warranty Card">
                                Warranty Card
                            </option>

                            <option value="Invoice">
                                Invoice
                            </option>

                            <option value="Purchase Receipt">
                                Purchase Receipt
                            </option>

                            <option value="Product Document">
                                Product Document
                            </option>

                            <option value="Other">
                                Other
                            </option>

                        </select>

                    </div>


                    <div class="col-md-8">

                        <label class="form-label">
                            Select File
                        </label>

                        <input type="file"
                               name="documentFile"
                               class="form-control"
                               accept=".pdf,.jpg,.jpeg,.png"
                               required>

                        <small class="text-muted">
                            Supported formats: PDF, JPG, JPEG, PNG
                        </small>

                    </div>


                    <div class="col-md-4 d-flex align-items-end">

                        <button type="submit"
                                class="upload-btn w-100">
                            Upload Document
                        </button>

                    </div>

                </div>

            </form>

        </div>


        <div>

            <h4 class="mb-2">
                Uploaded Documents
            </h4>

            <p class="text-muted mb-4">
                View documents uploaded for your registered products.
            </p>


            <div class="table-responsive">

                <table class="table table-hover">

                    <thead>

                        <tr>
                            <th>Document ID</th>
                            <th>Product</th>
                            <th>Serial Number</th>
                            <th>Document Type</th>
                            <th>Uploaded Date</th>
                            <th>Action</th>
                        </tr>

                    </thead>

                    <tbody>

<%
    try {

        con = com.warranty.util.DBConnection.getConnection();

        String sql =
            "SELECT d.Document_ID, d.Document_Type, d.File_Path, " +
            "d.Uploaded_At, p.Brand, p.Model, p.Serial_Number " +
            "FROM documents d " +
            "INNER JOIN products p ON d.Product_ID = p.Product_ID " +
            "INNER JOIN customers c ON p.Customer_ID = c.Customer_ID " +
            "WHERE c.User_ID = ? " +
            "ORDER BY d.Uploaded_At DESC";

        ps = con.prepareStatement(sql);
        ps.setInt(1, userId);

        rs = ps.executeQuery();

        boolean found = false;

        while (rs.next()) {

            found = true;

            int documentId = rs.getInt("Document_ID");
            String type = rs.getString("Document_Type");
            String filePath = rs.getString("File_Path");
            Timestamp uploadedAt = rs.getTimestamp("Uploaded_At");

            String brand = rs.getString("Brand");
            String model = rs.getString("Model");
            String serial = rs.getString("Serial_Number");
%>

                        <tr>

                            <td>
                                <strong>
                                    #<%= documentId %>
                                </strong>
                            </td>

                            <td>
                                <strong>
                                    <%= brand %> <%= model %>
                                </strong>
                            </td>

                            <td>
                                <span class="text-muted">
                                    <%= serial %>
                                </span>
                            </td>

                            <td>
                                <span class="type-badge">
                                    <%= type %>
                                </span>
                            </td>

                            <td>
                                <%= uploadedAt %>
                            </td>

                            <td>

                                <% if (filePath != null &&
                                       !filePath.trim().isEmpty()) { %>

                                    <a href="<%= filePath %>"
                                       target="_blank"
                                       class="view-btn">
                                        View
                                    </a>

                                <% } else { %>

                                    <span class="text-muted">
                                        File unavailable
                                    </span>

                                <% } %>

                            </td>

                        </tr>

<%
        }

        if (!found) {
%>

                        <tr>

                            <td colspan="6">

                                <div class="empty-box">

                                    <h4>
                                        No Documents Found
                                    </h4>

                                    <p>
                                        No documents have been uploaded for your products yet.
                                    </p>

                                </div>

                            </td>

                        </tr>

<%
        }

    } catch (Exception e) {
%>

                        <tr>

                            <td colspan="6">

                                <div class="alert alert-danger">
                                    <strong>
                                        Unable to load documents.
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
        Warranty Management - Documents - Service Support
    </small>
</footer>

</body>
</html>