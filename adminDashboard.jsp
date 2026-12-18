<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Digital Warranty System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: #f5f3fa;
    color: #29213d;
}

/* SIDEBAR */

.sidebar {
    position: fixed;
    left: 0;
    top: 0;
    width: 260px;
    height: 100vh;
    background: linear-gradient(180deg, #4b1d78, #241039);
    padding: 25px 15px;
    color: white;
    box-shadow: 4px 0 15px rgba(0,0,0,0.15);
}

.logo {
    text-align: center;
    padding-bottom: 25px;
    border-bottom: 1px solid rgba(255,255,255,0.2);
    margin-bottom: 20px;
}

.logo i {
    font-size: 38px;
}

.logo h4 {
    margin-top: 8px;
    font-weight: 700;
}

.logo small {
    color: #d8bdf5;
}

.menu-title {
    color: #bfa7d9;
    font-size: 12px;
    text-transform: uppercase;
    margin: 18px 12px 8px;
    letter-spacing: 1px;
}

.sidebar a {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 12px 14px;
    margin: 5px 0;
    color: #eee5f8;
    text-decoration: none;
    border-radius: 10px;
    transition: 0.25s;
}

.sidebar a i {
    font-size: 18px;
}

.sidebar a:hover,
.sidebar a.active {
    background: #7b3fb5;
    color: white;
    transform: translateX(3px);
}

.logout {
    position: absolute;
    bottom: 20px;
    left: 15px;
    right: 15px;
}

/* MAIN */

.main {
    margin-left: 260px;
    min-height: 100vh;
}

/* TOPBAR */

.topbar {
    height: 75px;
    background: white;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 35px;
    box-shadow: 0 2px 12px rgba(0,0,0,0.07);
}

.topbar h5 {
    margin: 0;
    font-weight: 700;
    color: #40205f;
}

.admin-profile {
    display: flex;
    align-items: center;
    gap: 12px;
}

.admin-icon {
    width: 42px;
    height: 42px;
    background: #eee1fa;
    color: #602a91;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
}

/* CONTENT */

.content {
    padding: 35px;
}

.welcome {
    background: linear-gradient(135deg, #63339a, #8c55c0);
    color: white;
    padding: 28px;
    border-radius: 18px;
    margin-bottom: 30px;
    box-shadow: 0 8px 25px rgba(89,43,132,0.25);
}

.welcome h2 {
    font-weight: 700;
}

.welcome p {
    margin: 5px 0 0;
    color: #eee1fa;
}

/* CARDS */

.stat-card {
    background: white;
    border: none;
    border-radius: 16px;
    padding: 22px;
    height: 150px;
    box-shadow: 0 5px 20px rgba(45,25,70,0.08);
    transition: 0.25s;
}

.stat-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 25px rgba(45,25,70,0.14);
}

.stat-icon {
    width: 48px;
    height: 48px;
    border-radius: 12px;
    background: #eee2fa;
    color: #68379b;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
    margin-bottom: 10px;
}

.stat-card h3 {
    font-weight: 700;
    margin: 0;
}

.stat-card p {
    color: #777;
    margin: 3px 0 0;
}

/* MODULES */

.section-title {
    margin: 35px 0 18px;
    font-weight: 700;
    color: #40205f;
}

.module-card {
    background: white;
    border-radius: 16px;
    padding: 25px;
    height: 180px;
    box-shadow: 0 5px 20px rgba(45,25,70,0.08);
    transition: 0.25s;
    cursor: pointer;
}

.module-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 28px rgba(70,35,100,0.15);
}

.module-icon {
    font-size: 34px;
    color: #713aa6;
    margin-bottom: 12px;
}

.module-card h5 {
    font-weight: 700;
}

.module-card p {
    color: #777;
    font-size: 14px;
}

.open-btn {
    color: #713aa6;
    text-decoration: none;
    font-weight: 600;
}

.open-btn:hover {
    color: #4b1d78;
}

</style>
</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

    <div class="logo">
        <i class="bi bi-shield-check"></i>
        <h4>Warranty System</h4>
        <small>Admin Panel</small>
    </div>

    <div class="menu-title">Main Menu</div>

    <a href="admindashboard.jsp" class="active">
        <i class="bi bi-grid-1x2-fill"></i>
        Dashboard
    </a>

    <a href="admincustomers.jsp">
        <i class="bi bi-people-fill"></i>
        Customers
    </a>

    <a href="adminproducts.jsp">
        <i class="bi bi-box-seam-fill"></i>
        Products
    </a>

    <a href="adminwarranties.jsp">
        <i class="bi bi-shield-fill-check"></i>
        Warranties
    </a>

    <a href="adminclaims.jsp">
        <i class="bi bi-file-earmark-text-fill"></i>
        Warranty Claims
    </a>

    <a href="adminservicerequests.jsp">
        <i class="bi bi-tools"></i>
        Service Requests
    </a>

    <a href="adminserviceschedules.jsp">
        <i class="bi bi-calendar-check-fill"></i>
        Service Schedule
    </a>

    <a href="adminreviews.jsp">
        <i class="bi bi-star-fill"></i>
        Reviews
    </a>

    <a href="admininvoices.jsp">
        <i class="bi bi-receipt"></i>
        Invoices
    </a>

    <div class="menu-title">Account</div>

    <a href="login.jsp" class="logout">
        <i class="bi bi-box-arrow-left"></i>
        Logout
    </a>

</div>


<!-- MAIN -->

<div class="main">

    <!-- TOPBAR -->

    <div class="topbar">

        <h5>
            <i class="bi bi-grid-1x2-fill me-2"></i>
            Admin Dashboard
        </h5>

        <div class="admin-profile">
            <div>
                <strong>Administrator</strong><br>
                <small class="text-muted">System Admin</small>
            </div>

            <div class="admin-icon">
                <i class="bi bi-person-fill"></i>
            </div>
        </div>

    </div>


    <!-- CONTENT -->

    <div class="content">

        <div class="welcome">

            <h2>
                Welcome, Administrator 👋
            </h2>

            <p>
                Manage customers, products, warranties, claims,
                services and system activities from one place.
            </p>

        </div>


        <!-- STATISTICS -->

        <div class="row g-4">

            <div class="col-md-3">
                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-people-fill"></i>
                    </div>

                    <h3>Customers</h3>
                    <p>Registered customers</p>

                </div>
            </div>


            <div class="col-md-3">
                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-box-seam-fill"></i>
                    </div>

                    <h3>Products</h3>
                    <p>Registered products</p>

                </div>
            </div>


            <div class="col-md-3">
                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-shield-check"></i>
                    </div>

                    <h3>Warranties</h3>
                    <p>Active warranties</p>

                </div>
            </div>


            <div class="col-md-3">
                <div class="stat-card">

                    <div class="stat-icon">
                        <i class="bi bi-tools"></i>
                    </div>

                    <h3>Services</h3>
                    <p>Service requests</p>

                </div>
            </div>

        </div>


        <!-- MANAGEMENT -->

        <h4 class="section-title">
            System Management
        </h4>


        <div class="row g-4">

            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-people-fill"></i>
                    </div>

                    <h5>Customer Management</h5>

                    <p>
                        View and manage all registered customers
                        and their information.
                    </p>

                    <a href="admincustomers.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>


            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-box-seam-fill"></i>
                    </div>

                    <h5>Product Management</h5>

                    <p>
                        View registered products and
                        customer product details.
                    </p>

                    <a href="adminproducts.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>


            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-shield-fill-check"></i>
                    </div>

                    <h5>Warranty Management</h5>

                    <p>
                        Manage warranties and warranty
                        information.
                    </p>

                    <a href="adminwarranties.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>


            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-file-earmark-text-fill"></i>
                    </div>

                    <h5>Warranty Claims</h5>

                    <p>
                        Review and manage customer
                        warranty claims.
                    </p>

                    <a href="adminclaims.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>


            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-tools"></i>
                    </div>

                    <h5>Service Requests</h5>

                    <p>
                        Monitor customer service requests
                        and their status.
                    </p>

                    <a href="adminservicerequests.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>


            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-calendar-check-fill"></i>
                    </div>

                    <h5>Service Schedule</h5>

                    <p>
                        View and manage scheduled
                        warranty services.
                    </p>

                    <a href="adminserviceschedules.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>


            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-star-fill"></i>
                    </div>

                    <h5>Customer Reviews</h5>

                    <p>
                        View customer reviews and
                        feedback.
                    </p>

                    <a href="adminreviews.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>


            <div class="col-md-4">
                <div class="module-card">

                    <div class="module-icon">
                        <i class="bi bi-receipt"></i>
                    </div>

                    <h5>Invoices</h5>

                    <p>
                        View customer invoices and
                        payment information.
                    </p>

                    <a href="admininvoices.jsp" class="open-btn">
                        Open Details →
                    </a>

                </div>
            </div>

        </div>

    </div>

</div>

</body>
</html>