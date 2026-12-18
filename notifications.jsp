<%@ page import="java.sql.*" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = Integer.parseInt(
        session.getAttribute("userId").toString()
    );

    String username = (String) session.getAttribute("username");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <title>Notifications - Digital Warranty</title>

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

        .notification-card {
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 20px;
            margin-bottom: 15px;
            background: #ffffff;
        }

        .notification-card:hover {
            box-shadow: 0 5px 18px rgba(16, 42, 67, 0.08);
        }

        .notification-title {
            font-weight: 700;
            color: #102a43;
            font-size: 17px;
        }

        .notification-message {
            color: #627d98;
            margin-top: 6px;
        }

        .notification-date {
            font-size: 13px;
            color: #829ab1;
            margin-top: 10px;
        }

        .status-unread {
            background: #fff3cd;
            color: #856404;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-read {
            background: #d1fae5;
            color: #065f46;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .empty-box {
            text-align: center;
            padding: 60px 20px;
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

        <h2>Notifications</h2>

        <p class="mb-0">
            View your warranty, service and system notifications.
        </p>

    </div>

</div>


<div class="container">

    <div class="main-card">

        <h4 class="mb-2">
            Your Notifications
        </h4>

        <p class="text-muted mb-4">
            Stay updated with important warranty and service information.
        </p>


<%

    try {

        con = com.warranty.util.DBConnection.getConnection();

        String sql =
            "SELECT Notification_ID, Title, Message, " +
            "Notification_Type, Status, Created_At " +
            "FROM notifications " +
            "WHERE User_ID = ? " +
            "ORDER BY Created_At DESC";

        ps = con.prepareStatement(sql);

        ps.setInt(1, userId);

        rs = ps.executeQuery();

        boolean found = false;

        while (rs.next()) {

            found = true;

            int notificationId =
                rs.getInt("Notification_ID");

            String title =
                rs.getString("Title");

            String message =
                rs.getString("Message");

            String type =
                rs.getString("Notification_Type");

            String status =
                rs.getString("Status");

            Timestamp createdAt =
                rs.getTimestamp("Created_At");

%>

        <div class="notification-card">

            <div class="d-flex justify-content-between align-items-start">

                <div>

                    <div class="notification-title">
                        <%= title %>
                    </div>

                    <div class="notification-message">
                        <%= message %>
                    </div>

                    <div class="notification-date">
                        <%= createdAt %>
                    </div>

                </div>

                <div>

                    <%
                        if ("Unread".equalsIgnoreCase(status)) {
                    %>

                        <span class="status-unread">
                            Unread
                        </span>

                    <%
                        } else {
                    %>

                        <span class="status-read">
                            Read
                        </span>

                    <%
                        }
                    %>

                </div>

            </div>

        </div>

<%

        }

        if (!found) {

%>

        <div class="empty-box">

            <h4>No Notifications</h4>

            <p>
                You currently have no notifications.
            </p>

        </div>

<%

        }

    } catch (Exception e) {

%>

        <div class="alert alert-danger">

            <strong>
                Unable to load notifications.
            </strong>

            <br>

            <%= e.getMessage() %>

        </div>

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

    </div>

</div>


<footer>

    Digital Warranty & Service Reminder System

    <br>

    <small>
        Warranty Management - Notifications - Service Support
    </small>

</footer>

</body>
</html>