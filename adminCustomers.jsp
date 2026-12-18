```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.digitalwarranty.dao.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Admin - Customers</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: #f5f3fa;
    color: #30203d;
}

/* TOP BAR */

.topbar {
    height: 78px;
    background: linear-gradient(135deg, #4b1d78, #713aa6);
    color: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 35px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}

.topbar h4 {
    margin: 0;
    font-weight: 700;
}

.admin {
    display: flex;
    align-items: center;
    gap: 12px;
}

.admin small {
    color: #e8d9f4;
}

.admin-icon {
    width: 42px;
    height: 42px;
    border-radius: 50%;
    background: rgba(255,255,255,0.18);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
}

/* MAIN */

.container-main {
    padding: 35px;
}

/* HEADER */

.page-header {
    background: white;
    padding: 25px 30px;
    border-radius: 17px;
    box-shadow: 0 5px 20px rgba(50,25,75,0.08);
    margin-bottom: 25px;
}

.page-header h2 {
    color: #4b1d78;
    font-weight: 700;
    margin-bottom: 6px;
}

.page-header p {
    color: #777;
    margin: 0;
}

/* BACK BUTTON */

.btn-back {
    background: white;
    color: #4b1d78;
    border: 1px solid #713aa6;
    border-radius: 9px;
    padding: 10px 18px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.2s;
}

.btn-back:hover {
    background: #4b1d78;
    color: white;
}

/* TABLE CARD */

.table-card {
    background: white;
    border-radius: 17px;
    padding: 25px;
    box-shadow: 0 5px 20px rgba(50,25,75,0.08);
}

/* SEARCH */

.search-box {
    border: 1px solid #ddd;
    border-radius: 9px;
    padding: 10px 14px;
    width: 260px;
    outline: none;
}

.search-box:focus {
    border-color: #713aa6;
    box-shadow: 0 0 0 3px rgba(113,58,166,0.12);
}

/* TABLE */

.table {
    margin-bottom: 0;
}

.table thead th {
    background: #4b1d78;
    color: white;
    border: none;
    padding: 15px;
    white-space: nowrap;
}

.table tbody td {
    padding: 15px;
    vertical-align: middle;
}

.table tbody tr:hover {
    background: #f8f2fc;
}

.customer-id {
    display: inline-block;
    background: #eadcf7;
    color: #5b2787;
    padding: 6px 11px;
    border-radius: 20px;
    font-weight: 600;
}

.customer-name {
    color: #4b1d78;
    font-weight: 600;
}

/* DETAILS */

.btn-details {
    background: #713aa6;
    color: white;
    border: none;
    border-radius: 8px;
    padding: 8px 14px;
    text-decoration: none;
    font-weight: 500;
}

.btn-details:hover {
    background: #4b1d78;
    color: white;
}

/* EMPTY */

.empty-box {
    padding: 55px;
    text-align: center;
    color: #777;
}

.empty-box i {
    font-size: 45px;
    color: #a982c8;
}

</style>

<script>

function searchCustomers() {

    let input =
        document.getElementById("search").value.toLowerCase();

    let rows =
        document.querySelectorAll("#customerTable tbody tr.customer-row");

    rows.forEach(function(row) {

        let text = row.innerText.toLowerCase();

        if (text.includes(input)) {
            row.style.display = "";
        } else {
            row.style.display = "none";
        }

    });
}

</script>

</head>

<body>


<!-- TOP BAR -->

<div class="topbar">

    <h4>
        <i class="bi bi-people-fill me-2"></i>
        Customer Management
    </h4>

    <div class="admin">

        <div>
            <strong>Administrator</strong><br>
            <small>System Admin</small>
        </div>

        <div class="admin-icon">
            <i class="bi bi-person-fill"></i>
        </div>

    </div>

</div>


<!-- MAIN CONTENT -->

<div class="container-main">


    <!-- PAGE HEADER -->

    <div class="page-header">

        <div class="d-flex justify-content-between align-items-center">

            <div>

                <h2>
                    <i class="bi bi-people-fill me-2"></i>
                    Customers
                </h2>

                <p>
                    View and manage registered customers
                    and their product information.
                </p>

            </div>

            <a href="admindashboard.jsp" class="btn-back">

                <i class="bi bi-arrow-left me-2"></i>

                Back to Dashboard

            </a>

        </div>

    </div>


    <!-- TABLE -->

    <div class="table-card">

        <div class="d-flex justify-content-between align-items-center mb-4">

            <h5 class="fw-bold mb-0">

                <i class="bi bi-list-ul me-2"
                   style="color:#713aa6;"></i>

                Registered Customers

            </h5>

            <input
                type="text"
                id="search"
                class="search-box"
                placeholder="Search customer..."
                onkeyup="searchCustomers()">

        </div>


        <div class="table-responsive">

            <table class="table" id="customerTable">

                <thead>

                    <tr>

                        <th>Customer ID</th>

                        <th>Full Name</th>

                        <th>Mobile</th>

                        <th>Address</th>

                        <th>Created At</th>

                        <th>Action</th>

                    </tr>

                </thead>


                <tbody>

<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {

    con = DBConnection.getConnection();

    String sql =
        "SELECT Customer_ID, Full_Name, Mobile, Address, Created_At " +
        "FROM customers ORDER BY Customer_ID DESC";

    ps = con.prepareStatement(sql);

    rs = ps.executeQuery();

    boolean found = false;

    while (rs.next()) {

        found = true;

        int customerId =
            rs.getInt("Customer_ID");

        String name =
            rs.getString("Full_Name");

        String mobile =
            rs.getString("Mobile");

        String address =
            rs.getString("Address");

        Timestamp created =
            rs.getTimestamp("Created_At");

%>

                    <tr class="customer-row">

                        <td>

                            <span class="customer-id">

                                #<%= customerId %>

                            </span>

                        </td>


                        <td class="customer-name">

                            <%= name == null ? "-" : name %>

                        </td>


                        <td>

                            <%= mobile == null ? "-" : mobile %>

                        </td>


                        <td>

                            <%= address == null ? "-" : address %>

                        </td>


                        <td>

                            <%= created == null ? "-" : created %>

                        </td>


                        <td>

                            <a
                                href="admincustomerdetails.jsp?id=<%= customerId %>"
                                class="btn-details">

                                <i class="bi bi-eye-fill me-1"></i>

                                Details

                            </a>

                        </td>

                    </tr>

<%

    }

    if (!found) {

%>

                    <tr>

                        <td colspan="6">

                            <div class="empty-box">

                                <i class="bi bi-people"></i>

                                <br><br>

                                <h5>No Customers Found</h5>

                                <p>
                                    There are currently no registered
                                    customers in the system.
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

                            <div class="empty-box text-danger">

                                <i class="bi bi-exclamation-triangle"></i>

                                <br><br>

                                <h5>Database Connection Error</h5>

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
```
