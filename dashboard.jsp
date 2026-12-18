<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String fullName = (String) session.getAttribute("fullName");
    String username = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("email");

    if (fullName == null || fullName.trim().isEmpty()) {
        fullName = username;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>User Dashboard | Digital Warranty System</title>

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
    background: #f4faff;
    color: #34495e;
}

/* SIDEBAR */

.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 245px;
    height: 100vh;
    background: #e5f5fc;
    border-right: 1px solid #d4eaf5;
    padding: 22px 15px;
    z-index: 1000;
}

.logo {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 10px 22px;
    border-bottom: 1px solid #cfe7f2;
    margin-bottom: 18px;
}

.logo-icon {
    width: 43px;
    height: 43px;
    border-radius: 13px;
    background: #c6e9f8;
    color: #438eaf;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 21px;
}

.logo h5 {
    margin: 0;
    color: #315d72;
    font-weight: 700;
    font-size: 16px;
}

.logo small {
    color: #829eac;
    font-size: 10px;
}

.menu-title {
    color: #8ba7b5;
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 1px;
    padding: 8px 11px;
}

.sidebar a {
    display: flex;
    align-items: center;
    gap: 12px;
    text-decoration: none;
    color: #557585;
    padding: 11px 12px;
    border-radius: 10px;
    margin-bottom: 4px;
    font-size: 13px;
    transition: .2s;
}

.sidebar a i {
    width: 20px;
    font-size: 17px;
}

.sidebar a:hover,
.sidebar a.active {
    background: #c8eafa;
    color: #27799d;
}

.sidebar .logout {
    position: absolute;
    left: 15px;
    right: 15px;
    bottom: 20px;
    background: #fff0f1;
    color: #c56b72;
}

.sidebar .logout:hover {
    background: #fbd5d8;
    color: #b84d56;
}

/* MAIN */

.main {
    margin-left: 245px;
    min-height: 100vh;
}

/* TOPBAR */

.topbar {
    height: 73px;
    background: rgba(255,255,255,.95);
    border-bottom: 1px solid #e2eef4;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 30px;
}

.page-title h3 {
    margin: 0;
    color: #31586b;
    font-size: 20px;
    font-weight: 700;
}

.page-title small {
    color: #91a4ae;
    font-size: 11px;
}

.profile {
    display: flex;
    align-items: center;
    gap: 10px;
}

.profile-icon {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: #d8f0fb;
    color: #4a98ba;
    display: flex;
    align-items: center;
    justify-content: center;
}

.profile-name {
    font-size: 13px;
    font-weight: 700;
    color: #405d6b;
}

.profile-email {
    font-size: 10px;
    color: #94a5ae;
}

/* CONTENT */

.content {
    padding: 28px;
}

/* WELCOME */

.welcome {
    background: linear-gradient(120deg, #c7eafb, #e2f6fd);
    border: 1px solid #d2edf7;
    border-radius: 18px;
    padding: 27px;
    margin-bottom: 25px;
}

.welcome h2 {
    color: #315f75;
    font-size: 23px;
    font-weight: 700;
    margin-bottom: 7px;
}

.welcome p {
    margin: 0;
    color: #6d8b9a;
    font-size: 13px;
}

/* STATS */

.stat-card {
    background: white;
    border: 1px solid #e1edf3;
    border-radius: 15px;
    padding: 19px;
    transition: .2s;
}

.stat-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 22px rgba(80,150,180,.10);
}

.stat-icon {
    width: 45px;
    height: 45px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 13px;
    font-size: 19px;
}

/* PASTEL COLORS */

.blue {
    background: #dff3fc;
    color: #4798bb;
}

.green {
    background: #e1f6e9;
    color: #5a9b70;
}

.yellow {
    background: #fff4d8;
    color: #c4953d;
}

.red {
    background: #ffe5e7;
    color: #c7747c;
}

.stat-card h3 {
    color: #405e6d;
    font-size: 24px;
    margin: 0;
}

.stat-card p {
    color: #91a1a9;
    font-size: 12px;
    margin: 4px 0 0;
}

/* SECTION */

.section-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin: 29px 0 14px;
}

.section-header h5 {
    margin: 0;
    color: #426476;
    font-weight: 700;
    font-size: 17px;
}

/* ACTIONS */

.action-card {
    display: block;
    height: 100%;
    background: white;
    border: 1px solid #e1edf3;
    border-radius: 15px;
    padding: 20px;
    text-decoration: none;
    color: #405e6d;
    transition: .2s;
}

.action-card:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 22px rgba(80,150,180,.10);
    color: #405e6d;
}

.action-icon {
    width: 44px;
    height: 44px;
    border-radius: 11px;
    background: #e0f3fb;
    color: #4b99b9;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 13px;
    font-size: 19px;
}

.action-card h6 {
    font-size: 14px;
    font-weight: 700;
    margin-bottom: 5px;
}

.action-card p {
    margin: 0;
    color: #91a1a9;
    font-size: 11px;
}

/* TABLE */

.table-card {
    background: white;
    border: 1px solid #e1edf3;
    border-radius: 15px;
    overflow: hidden;
}

.table {
    margin: 0;
}

.table thead th {
    background: #f3faff;
    color: #718d9b;
    font-size: 11px;
    padding: 14px 17px;
    border-bottom: 1px solid #e1edf3;
}

.table tbody td {
    color: #607985;
    font-size: 12px;
    padding: 14px 17px;
    vertical-align: middle;
}

/* STATUS */

.status {
    display: inline-block;
    padding: 5px 10px;
    border-radius: 20px;
    font-size: 10px;
    font-weight: 700;
}

.active-status {
    background: #e1f6e9;
    color: #57936b;
}

.pending-status {
    background: #fff3d3;
    color: #b78a32;
}

.rejected-status {
    background: #ffe3e5;
    color: #bf6971;
}

.info-status {
    background: #dff2fc;
    color: #4a91b1;
}

/* INFO */

.info-box {
    background: white;
    border: 1px solid #e1edf3;
    border-radius: 15px;
    padding: 20px;
}

.info-row {
    display: flex;
    justify-content: space-between;
    padding: 11px 0;
    border-bottom: 1px solid #edf3f6;
    font-size: 12px;
}

.info-row:last-child {
    border-bottom: none;
}

.info-label {
    color: #91a1a9;
}

.info-value {
    color: #526e7b;
    font-weight: 600;
}

/* BUTTON */

.btn-soft-blue {
    background: #c9eafa;
    border: none;
    color: #367e9e;
    border-radius: 8px;
    font-size: 11px;
    padding: 7px 13px;
}

.btn-soft-blue:hover {
    background: #b8e2f5;
    color: #2d708f;
}

/* MOBILE */

@media(max-width: 800px) {

    .sidebar {
        width: 210px;
    }

    .main {
        margin-left: 210px;
    }
}

@media(max-width: 650px) {

    .sidebar {
        position: relative;
        width: 100%;
        height: auto;
    }

    .sidebar .logout {
        position: relative;
        left: 0;
        right: 0;
        bottom: 0;
        margin-top: 10px;
    }

    .main {
        margin-left: 0;
    }

    .topbar {
        height: auto;
        padding: 15px;
    }

    .content {
        padding: 15px;
    }
}

</style>

</head>

<body>


<!-- SIDEBAR -->

<div class="sidebar">

    <div class="logo">

        <div class="logo-icon">
            <i class="bi bi-shield-check"></i>
        </div>

        <div>
            <h5>Warranty System</h5>
            <small>Customer Portal</small>
        </div>

    </div>


    <div class="menu-title">
        Main Menu
    </div>


    <a href="dashboard.jsp" class="active">
        <i class="bi bi-grid"></i>
        Dashboard
    </a>


    <a href="product.jsp">
        <i class="bi bi-box-seam"></i>
        My Products
    </a>


    <a href="warranties.jsp">
        <i class="bi bi-shield-check"></i>
        My Warranties
    </a>


    <a href="serviceschedule.jsp">
        <i class="bi bi-calendar-check"></i>
        Service Schedule
    </a>


    <a href="servicerequests.jsp">
        <i class="bi bi-tools"></i>
        Service Requests
    </a>


    <a href="documents.jsp">
        <i class="bi bi-file-earmark-text"></i>
        Documents
    </a>


    <a href="warrantyclaims.jsp">
        <i class="bi bi-clipboard-check"></i>
        Warranty Claims
    </a>


    <a href="reviews.jsp">
        <i class="bi bi-star"></i>
        Reviews
    </a>


    <div class="menu-title mt-3">
        Account
    </div>


    <a href="profile.jsp">
        <i class="bi bi-person"></i>
        My Profile
    </a>


    <a href="notifications.jsp">
        <i class="bi bi-bell"></i>
        Notifications
    </a>


    <a href="logout.jsp" class="logout">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>

</div>


<!-- MAIN -->

<div class="main">


    <!-- TOPBAR -->

    <div class="topbar">

        <div class="page-title">

            <h3>Dashboard</h3>

            <small>
                Digital Warranty Management System
            </small>

        </div>


        <div class="profile">

            <div class="profile-icon">
                <i class="bi bi-person"></i>
            </div>

            <div>

                <div class="profile-name">
                    <%= fullName %>
                </div>

                <div class="profile-email">
                    <%= email != null ? email : "" %>
                </div>

            </div>

        </div>

    </div>


    <!-- CONTENT -->

    <div class="content">


        <!-- WELCOME -->

        <div class="welcome">

            <h2>
                Welcome back, <%= fullName %> 👋
            </h2>

            <p>
                Manage your products, warranties, services and claims
                from your personal dashboard.
            </p>

        </div>


        <!-- STATS -->

        <div class="row g-4">

            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon blue">
                        <i class="bi bi-box-seam"></i>
                    </div>

                    <h3>0</h3>

                    <p>
                        Registered Products
                    </p>

                </div>

            </div>


            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon green">
                        <i class="bi bi-shield-check"></i>
                    </div>

                    <h3>0</h3>

                    <p>
                        Active Warranties
                    </p>

                </div>

            </div>


            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon yellow">
                        <i class="bi bi-clock-history"></i>
                    </div>

                    <h3>0</h3>

                    <p>
                        Pending Requests
                    </p>

                </div>

            </div>


            <div class="col-xl-3 col-md-6">

                <div class="stat-card">

                    <div class="stat-icon red">
                        <i class="bi bi-clipboard-x"></i>
                    </div>

                    <h3>0</h3>

                    <p>
                        Warranty Claims
                    </p>

                </div>

            </div>

        </div>


        <!-- QUICK ACTIONS -->

        <div class="section-header">

            <h5>
                Quick Actions
            </h5>

        </div>


        <div class="row g-4">


            <div class="col-lg-3 col-md-6">

                <a href="product.jsp" class="action-card">

                    <div class="action-icon">
                        <i class="bi bi-plus-lg"></i>
                    </div>

                    <h6>
                        Register Product
                    </h6>

                    <p>
                        Add your product and warranty details.
                    </p>

                </a>

            </div>


            <div class="col-lg-3 col-md-6">

                <a href="servicerequests.jsp" class="action-card">

                    <div class="action-icon">
                        <i class="bi bi-tools"></i>
                    </div>

                    <h6>
                        Request Service
                    </h6>

                    <p>
                        Raise a service request.
                    </p>

                </a>

            </div>


            <div class="col-lg-3 col-md-6">

                <a href="warrantyclaims.jsp" class="action-card">

                    <div class="action-icon">
                        <i class="bi bi-file-earmark-check"></i>
                    </div>

                    <h6>
                        Warranty Claim
                    </h6>

                    <p>
                        Submit and track your claim.
                    </p>

                </a>

            </div>


            <div class="col-lg-3 col-md-6">

                <a href="documents.jsp" class="action-card">

                    <div class="action-icon">
                        <i class="bi bi-folder2-open"></i>
                    </div>

                    <h6>
                        My Documents
                    </h6>

                    <p>
                        View invoices and documents.
                    </p>

                </a>

            </div>

        </div>


        <!-- RECENT ACTIVITY -->

        <div class="section-header">

            <h5>
                Recent Activity
            </h5>

        </div>


        <div class="table-card">

            <div class="table-responsive">

                <table class="table">

                    <thead>

                        <tr>
                            <th>Activity</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>

                    </thead>

                    <tbody>

                        <tr>

                            <td>
                                <i class="bi bi-info-circle me-2"></i>
                                No recent activity
                            </td>

                            <td>
                                -
                            </td>

                            <td>
                                <span class="status info-status">
                                    INFO
                                </span>
                            </td>

                            <td>

                                <button class="btn-soft-blue">
                                    View
                                </button>

                            </td>

                        </tr>

                    </tbody>

                </table>

            </div>

        </div>


        <!-- ACCOUNT -->

        <div class="section-header">

            <h5>
                Account Information
            </h5>

        </div>


        <div class="row g-4">


            <div class="col-lg-6">

                <div class="info-box">

                    <div class="info-row">

                        <span class="info-label">
                            Username
                        </span>

                        <span class="info-value">
                            <%= username %>
                        </span>

                    </div>


                    <div class="info-row">

                        <span class="info-label">
                            Email
                        </span>

                        <span class="info-value">
                            <%= email %>
                        </span>

                    </div>


                    <div class="info-row">

                        <span class="info-label">
                            Account Status
                        </span>

                        <span class="status active-status">
                            ACTIVE
                        </span>

                    </div>


                    <div class="info-row">

                        <span class="info-label">
                            Account Type
                        </span>

                        <span class="status info-status">
                            CUSTOMER
                        </span>

                    </div>

                </div>

            </div>


            <div class="col-lg-6">

                <div class="info-box">

                    <h6 class="fw-bold"
                        style="color:#426476;">

                        Warranty Management

                    </h6>

                    <p style="font-size:12px;color:#91a1a9;">

                        Register products, manage warranties,
                        request services and track warranty claims
                        from one place.

                    </p>

                    <a href="product.jsp"
                       class="btn-soft-blue text-decoration-none">

                        <i class="bi bi-box-seam me-1"></i>
                        Manage Products

                    </a>

                </div>

            </div>

        </div>

    </div>

</div>

</body>
</html>