<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.warranty.util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Reviews & Ratings - Warranty System</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>

body {
    margin: 0;
    background: #f4f7fb;
    font-family: Arial, sans-serif;
    color: #263238;
}

.navbar {
    background: linear-gradient(135deg, #102a43, #0f766e);
    padding: 15px 30px;
}

.navbar-brand {
    color: white !important;
    font-size: 22px;
    font-weight: 700;
}

.nav-link {
    color: #e8f1f5 !important;
    margin-left: 15px;
}

.nav-link:hover {
    color: white !important;
}

.container-main {
    max-width: 1100px;
    margin: 40px auto;
    padding: 0 20px;
}

.page-header {
    background: linear-gradient(135deg, #102a43, #0f766e);
    color: white;
    padding: 30px;
    border-radius: 18px;
    margin-bottom: 30px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}

.page-header h2 {
    margin: 0;
    font-weight: 700;
}

.page-header p {
    margin: 8px 0 0;
    opacity: 0.9;
}

.form-card,
.review-card {
    background: white;
    border-radius: 18px;
    padding: 25px;
    margin-bottom: 25px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.07);
}

.section-title {
    color: #102a43;
    font-weight: 700;
    margin-bottom: 20px;
}

.form-label {
    font-weight: 600;
    color: #334e68;
}

.form-control,
.form-select {
    border-radius: 10px;
    padding: 11px;
}

.form-control:focus,
.form-select:focus {
    border-color: #0f766e;
    box-shadow: 0 0 0 0.2rem rgba(15,118,110,0.15);
}

.btn-submit {
    background: #0f766e;
    border: none;
    color: white;
    padding: 11px 25px;
    border-radius: 10px;
    font-weight: 600;
}

.btn-submit:hover {
    background: #0b5f59;
    color: white;
}

.review-item {
    border-bottom: 1px solid #e5e7eb;
    padding: 20px 0;
}

.review-item:last-child {
    border-bottom: none;
}

.product-name {
    font-size: 18px;
    font-weight: 700;
    color: #102a43;
}

.rating {
    color: #d97706;
    font-weight: 700;
}

.review-date {
    color: #64748b;
    font-size: 13px;
}

.review-text {
    margin-top: 10px;
    color: #475569;
    line-height: 1.6;
}

.status {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 600;
}

.status-published {
    background: #d1fae5;
    color: #047857;
}

.status-pending {
    background: #fef3c7;
    color: #b45309;
}

.status-default {
    background: #e2e8f0;
    color: #475569;
}

.empty-box {
    text-align: center;
    padding: 35px 20px;
    color: #64748b;
}

.footer {
    margin-top: 60px;
    background: #102a43;
    color: #cbd5e1;
    text-align: center;
    padding: 20px;
    font-size: 14px;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg">

    <div class="container-fluid">

        <a class="navbar-brand" href="dashboard.jsp">
            Warranty System
        </a>

        <div>

            <a class="nav-link d-inline-block"
               href="dashboard.jsp">
                Dashboard
            </a>

            <a class="nav-link d-inline-block"
               href="serviceHistory.jsp">
                Service History
            </a>

        </div>

    </div>

</nav>


<div class="container-main">

    <div class="page-header">

        <h2>Reviews & Ratings</h2>

        <p>
            Share your experience about the service received for your products.
        </p>

    </div>


    <div class="form-card">

        <h4 class="section-title">
            Submit a Review
        </h4>

        <%
            String success = request.getParameter("success");
            String error = request.getParameter("error");

            if (success != null) {
        %>

            <div class="alert alert-success">
                <%= success %>
            </div>

        <%
            }

            if (error != null) {
        %>

            <div class="alert alert-danger">
                <%= error %>
            </div>

        <%
            }
        %>


        <form action="<%= request.getContextPath() %>/submitReview"
              method="post">

            <div class="mb-3">

                <label class="form-label">
                    Select Product
                </label>

                <select name="productId"
                        class="form-select"
                        required>

                    <option value="">
                        Select your product
                    </option>

                    <%
                        Connection productCon = null;
                        PreparedStatement productPs = null;
                        ResultSet productRs = null;

                        try {

                            Object uid = session.getAttribute("userId");

                            if (uid == null) {
                    %>

                                <option value="">
                                    Please login again
                                </option>

                    <%
                            } else {

                                int loggedUserId =
                                    Integer.parseInt(uid.toString());

                                productCon =
                                    DBConnection.getConnection();

                                String productSql =
                                    "SELECT p.Product_ID, p.Brand, p.Model, p.Serial_Number " +
                                    "FROM products p " +
                                    "INNER JOIN customers c " +
                                    "ON p.Customer_ID = c.Customer_ID " +
                                    "WHERE c.User_ID = ? " +
                                    "ORDER BY p.Product_ID DESC";

                                productPs =
                                    productCon.prepareStatement(productSql);

                                productPs.setInt(1, loggedUserId);

                                productRs =
                                    productPs.executeQuery();

                                boolean productFound = false;

                                while (productRs.next()) {

                                    productFound = true;
                    %>

                                    <option value="<%= productRs.getInt("Product_ID") %>">
                                        <%= productRs.getString("Brand") %>
                                        -
                                        <%= productRs.getString("Model") %>
                                        -
                                        <%= productRs.getString("Serial_Number") %>
                                    </option>

                    <%
                                }

                                if (!productFound) {
                    %>

                                    <option value="">
                                        No products registered
                                    </option>

                    <%
                                }
                            }

                        } catch (Exception e) {

                            e.printStackTrace();
                    %>

                            <option value="">
                                Error loading products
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


            <div class="mb-3">

                <label class="form-label">
                    Rating
                </label>

                <select name="rating"
                        class="form-select"
                        required>

                    <option value="">
                        Select rating
                    </option>

                    <option value="5">5 - Excellent</option>
                    <option value="4">4 - Very Good</option>
                    <option value="3">3 - Good</option>
                    <option value="2">2 - Average</option>
                    <option value="1">1 - Poor</option>

                </select>

            </div>


            <div class="mb-3">

                <label class="form-label">
                    Your Review
                </label>

                <textarea name="reviewText"
                          class="form-control"
                          rows="4"
                          placeholder="Write your experience..."
                          required></textarea>

            </div>


            <div class="mb-4">

                <label class="form-label">
                    Review Date
                </label>

                <input type="date"
                       name="reviewDate"
                       class="form-control"
                       required>

            </div>


            <button type="submit"
                    class="btn btn-submit">
                Submit Review
            </button>

        </form>

    </div>


    <div class="review-card">

        <h4 class="section-title">
            Your Previous Reviews
        </h4>

        <%
            Object reviewUserId =
                session.getAttribute("userId");

            if (reviewUserId != null) {

                int userId =
                    Integer.parseInt(reviewUserId.toString());

                Connection con = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                boolean hasReviews = false;

                try {

                    con = DBConnection.getConnection();

                    String sql =
                        "SELECT r.Rating, r.Review_Text, " +
                        "r.Review_Date, r.Status, " +
                        "p.Brand, p.Model " +
                        "FROM reviews r " +
                        "INNER JOIN products p " +
                        "ON r.Product_ID = p.Product_ID " +
                        "INNER JOIN customers c " +
                        "ON r.Customer_ID = c.Customer_ID " +
                        "WHERE c.User_ID = ? " +
                        "ORDER BY r.Created_At DESC";

                    ps = con.prepareStatement(sql);

                    ps.setInt(1, userId);

                    rs = ps.executeQuery();

                    while (rs.next()) {

                        hasReviews = true;

                        String status =
                            rs.getString("Status");

                        String statusClass =
                            "status-default";

                        if ("Published".equalsIgnoreCase(status)) {
                            statusClass = "status-published";
                        } else if ("Pending".equalsIgnoreCase(status)) {
                            statusClass = "status-pending";
                        }
        %>

        <div class="review-item">

            <div class="d-flex justify-content-between">

                <div class="product-name">
                    <%= rs.getString("Brand") %>
                    <%= rs.getString("Model") %>
                </div>

                <span class="status <%= statusClass %>">
                    <%= status %>
                </span>

            </div>

            <div class="mt-2 rating">
                Rating: <%= rs.getInt("Rating") %> / 5
            </div>

            <div class="review-date">
                Review Date: <%= rs.getDate("Review_Date") %>
            </div>

            <div class="review-text">
                <%= rs.getString("Review_Text") %>
            </div>

        </div>

        <%
                    }

                    if (!hasReviews) {
        %>

        <div class="empty-box">

            <h5>No Reviews Yet</h5>

            <p>
                Your submitted reviews will appear here.
            </p>

        </div>

        <%
                    }

                } catch (Exception e) {
        %>

        <div class="alert alert-danger">
            Error loading reviews:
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
            }
        %>

    </div>

</div>


<div class="footer">

    Digital Warranty & Service Reminder System
    <br>
    Warranty Management Portal

</div>

</body>
</html>