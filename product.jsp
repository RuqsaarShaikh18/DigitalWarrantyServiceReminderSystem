<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.warranty.util.DBConnection" %>

<%
if (session.getAttribute("userId") == null) {
    response.sendRedirect("login.jsp");
    return;
}

int userId = (Integer) session.getAttribute("userId");

String fullName = (String) session.getAttribute("fullName");
if (fullName == null || fullName.trim().isEmpty()) {
    fullName = (String) session.getAttribute("username");
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>My Products | Digital Warranty System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>

body{
    margin:0;
    font-family:"Segoe UI",Arial,sans-serif;
    background:#f3faff;
    color:#405e6d;
}

/* SIDEBAR */

.sidebar{
    position:fixed;
    left:0;
    top:0;
    bottom:0;
    width:235px;
    background:#fff;
    border-right:1px solid #dcecf3;
    padding:22px 15px;
}

.logo{
    display:flex;
    align-items:center;
    gap:10px;
    padding:0 10px 25px;
    color:#315d72;
    font-size:16px;
    font-weight:700;
}

.logo-icon{
    width:40px;
    height:40px;
    background:#dff3fc;
    color:#4798bb;
    border-radius:11px;
    display:flex;
    align-items:center;
    justify-content:center;
}

.nav-title{
    color:#a0b1b9;
    font-size:10px;
    font-weight:700;
    padding:12px 12px 7px;
    text-transform:uppercase;
}

.nav-link{
    display:flex;
    align-items:center;
    gap:11px;
    text-decoration:none;
    color:#708892;
    font-size:12px;
    padding:11px 12px;
    margin-bottom:4px;
    border-radius:9px;
}

.nav-link:hover,
.nav-link.active{
    background:#e8f6fc;
    color:#438eac;
}

/* MAIN */

.main{
    margin-left:235px;
    min-height:100vh;
}

.topbar{
    height:72px;
    background:#fff;
    border-bottom:1px solid #dcecf3;
    display:flex;
    align-items:center;
    justify-content:space-between;
    padding:0 35px;
}

.top-title{
    color:#315d72;
    font-size:20px;
    font-weight:700;
}

.user-info{
    display:flex;
    align-items:center;
    gap:10px;
}

.user-avatar{
    width:38px;
    height:38px;
    border-radius:50%;
    background:#dff3fc;
    color:#4798bb;
    display:flex;
    align-items:center;
    justify-content:center;
    font-weight:700;
}

.user-name{
    color:#587482;
    font-size:12px;
    font-weight:600;
}

/* CONTENT */

.content{
    padding:32px;
}

.page-header{
    display:flex;
    align-items:center;
    justify-content:space-between;
    margin-bottom:25px;
}

.page-header h2{
    color:#315d72;
    font-size:25px;
    font-weight:700;
    margin:0;
}

.page-header p{
    color:#91a3ad;
    font-size:12px;
    margin:5px 0 0;
}

.add-btn{
    text-decoration:none;
    background:#79c1df;
    color:#fff;
    padding:11px 17px;
    border-radius:9px;
    font-size:12px;
    font-weight:600;
}

.add-btn:hover{
    background:#61b0d3;
    color:#fff;
}

/* CARD */

.product-card{
    background:#fff;
    border:1px solid #dcecf3;
    border-radius:16px;
    margin-bottom:18px;
    overflow:hidden;
    box-shadow:0 7px 22px rgba(70,145,175,.06);
}

.product-header{
    display:flex;
    align-items:center;
    justify-content:space-between;
    padding:20px 22px;
    border-bottom:1px solid #edf3f6;
}

.product-name{
    display:flex;
    align-items:center;
    gap:13px;
}

.product-icon{
    width:45px;
    height:45px;
    border-radius:11px;
    background:#e8f6fc;
    color:#4798bb;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:20px;
}

.product-name h5{
    margin:0;
    color:#3e6171;
    font-size:15px;
    font-weight:700;
}

.product-name small{
    color:#99aab2;
    font-size:10px;
}

.serial{
    background:#eff9fd;
    color:#52889c;
    padding:7px 10px;
    border-radius:7px;
    font-size:10px;
    font-weight:600;
}

/* DETAILS */

.details{
    padding:20px 22px;
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:15px;
}

.detail{
    background:#f8fcfe;
    border:1px solid #edf4f7;
    border-radius:9px;
    padding:13px;
}

.detail-label{
    color:#9aabb3;
    font-size:10px;
    margin-bottom:5px;
}

.detail-value{
    color:#506f7d;
    font-size:12px;
    font-weight:600;
}

/* EMPTY */

.empty{
    background:#fff;
    border:1px solid #dcecf3;
    border-radius:16px;
    padding:60px 20px;
    text-align:center;
}

.empty-icon{
    width:65px;
    height:65px;
    margin:0 auto 15px;
    border-radius:50%;
    background:#e8f6fc;
    color:#65a8c2;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:28px;
}

.empty h4{
    color:#527383;
    font-size:17px;
}

.empty p{
    color:#9aaeb7;
    font-size:12px;
}

/* MOBILE */

@media(max-width:800px){

    .sidebar{
        display:none;
    }

    .main{
        margin-left:0;
    }

    .content{
        padding:20px;
    }

    .details{
        grid-template-columns:1fr 1fr;
    }
}

@media(max-width:500px){

    .page-header{
        flex-direction:column;
        align-items:flex-start;
        gap:15px;
    }

    .details{
        grid-template-columns:1fr;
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

        Warranty System

    </div>


    <div class="nav-title">Main Menu</div>


    <a href="dashboard.jsp" class="nav-link">
        <i class="bi bi-grid"></i>
        Dashboard
    </a>


    <a href="products.jsp" class="nav-link active">
        <i class="bi bi-box-seam"></i>
        My Products
    </a>


    <a href="warranties.jsp" class="nav-link">
        <i class="bi bi-shield-check"></i>
        My Warranties
    </a>


    <a href="serviceschedule.jsp" class="nav-link">
        <i class="bi bi-calendar-check"></i>
        Service Schedule
    </a>


    <a href="servicerequests.jsp" class="nav-link">
        <i class="bi bi-tools"></i>
        Service Requests
    </a>


    <a href="documents.jsp" class="nav-link">
        <i class="bi bi-file-earmark-text"></i>
        Documents
    </a>


    <a href="warrantyclaims.jsp" class="nav-link">
        <i class="bi bi-clipboard-check"></i>
        Warranty Claims
    </a>


    <a href="reviews.jsp" class="nav-link">
        <i class="bi bi-star"></i>
        Reviews
    </a>


    <div class="nav-title">Account</div>


    <a href="profile.jsp" class="nav-link">
        <i class="bi bi-person"></i>
        Profile
    </a>


    <a href="notifications.jsp" class="nav-link">
        <i class="bi bi-bell"></i>
        Notifications
    </a>


    <a href="logout.jsp" class="nav-link">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>

</div>


<!-- MAIN -->

<div class="main">


    <div class="topbar">

        <div class="top-title">
            My Products
        </div>


        <div class="user-info">

            <div class="user-avatar">

                <%= fullName.substring(0,1).toUpperCase() %>

            </div>

            <div class="user-name">

                <%= fullName %>

            </div>

        </div>

    </div>


    <div class="content">


        <div class="page-header">

            <div>

                <h2>My Products</h2>

                <p>
                    All products registered under your account.
                </p>

            </div>


            <a href="product.jsp" class="add-btn">

                <i class="bi bi-plus-circle me-1"></i>

                Register Product

            </a>

        </div>


        <%

        boolean found = false;

        String sql =
            "SELECT p.Product_ID, p.Brand, p.Model, " +
            "p.Serial_Number, p.Purchase_Date, p.Seller, " +
            "p.Price, p.Warranty_Duration_Months " +
            "FROM products p " +
            "JOIN customers c ON p.Customer_ID = c.Customer_ID " +
            "WHERE c.User_ID = ? " +
            "ORDER BY p.Product_ID DESC";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1,userId);

            try(ResultSet rs = ps.executeQuery()){

                while(rs.next()){

                    found = true;

        %>


        <div class="product-card">


            <div class="product-header">


                <div class="product-name">

                    <div class="product-icon">

                        <i class="bi bi-box-seam"></i>

                    </div>


                    <div>

                        <h5>

                            <%= rs.getString("Brand") %>
                            <%= rs.getString("Model") %>

                        </h5>

                        <small>

                            Product ID:
                            #<%= rs.getInt("Product_ID") %>

                        </small>

                    </div>

                </div>


                <div class="serial">

                    Serial:
                    <%= rs.getString("Serial_Number") %>

                </div>

            </div>


            <div class="details">


                <div class="detail">

                    <div class="detail-label">
                        Brand
                    </div>

                    <div class="detail-value">
                        <%= rs.getString("Brand") %>
                    </div>

                </div>


                <div class="detail">

                    <div class="detail-label">
                        Model
                    </div>

                    <div class="detail-value">
                        <%= rs.getString("Model") %>
                    </div>

                </div>


                <div class="detail">

                    <div class="detail-label">
                        Purchase Date
                    </div>

                    <div class="detail-value">
                        <%= rs.getDate("Purchase_Date") %>
                    </div>

                </div>


                <div class="detail">

                    <div class="detail-label">
                        Seller
                    </div>

                    <div class="detail-value">

                        <%
                        String seller = rs.getString("Seller");

                        if(seller == null || seller.trim().isEmpty()){
                        %>

                            Not Provided

                        <%
                        }else{
                        %>

                            <%= seller %>

                        <%
                        }
                        %>

                    </div>

                </div>


                <div class="detail">

                    <div class="detail-label">
                        Purchase Price
                    </div>

                    <div class="detail-value">

                        <%
                        java.math.BigDecimal price =
                            rs.getBigDecimal("Price");

                        if(price == null){
                        %>

                            Not Provided

                        <%
                        }else{
                        %>

                            ₹ <%= price %>

                        <%
                        }
                        %>

                    </div>

                </div>


                <div class="detail">

                    <div class="detail-label">
                        Warranty Duration
                    </div>

                    <div class="detail-value">

                        <%= rs.getInt("Warranty_Duration_Months") %>
                        Months

                    </div>

                </div>


            </div>

        </div>


        <%

                }

            }

        }catch(Exception e){

            e.printStackTrace();

        %>


            <div class="alert alert-danger">

                <i class="bi bi-exclamation-triangle me-2"></i>

                Unable to load products from database.

            </div>


        <%

        }


        if(!found){

        %>


        <div class="empty">

            <div class="empty-icon">

                <i class="bi bi-box-seam"></i>

            </div>

            <h4>No Products Registered</h4>

            <p>
                Register your first product to see it here.
            </p>

            <a href="product.jsp" class="add-btn">

                <i class="bi bi-plus-circle me-1"></i>

                Register Product

            </a>

        </div>


        <%

        }

        %>


    </div>

</div>


</body>
</html>