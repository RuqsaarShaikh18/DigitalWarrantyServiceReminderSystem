<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer productId = (Integer) request.getAttribute("productId");
    String brand = (String) request.getAttribute("brand");
    String model = (String) request.getAttribute("model");
    String serialNumber = (String) request.getAttribute("serialNumber");

    java.sql.Date purchaseDate =
        (java.sql.Date) request.getAttribute("purchaseDate");

    String seller = (String) request.getAttribute("seller");

    java.math.BigDecimal price =
        (java.math.BigDecimal) request.getAttribute("price");

    Integer warrantyMonths =
        (Integer) request.getAttribute("warrantyMonths");

    String warrantyDuration =
        (String) request.getAttribute("warrantyDuration");

    java.sql.Timestamp createdAt =
        (java.sql.Timestamp) request.getAttribute("createdAt");

    String warranty = warrantyDuration;

    if (warranty == null || warranty.trim().isEmpty()) {

        if (warrantyMonths != null) {

            if (warrantyMonths == 6) {
                warranty = "6 Months";
            } else if (warrantyMonths == 12) {
                warranty = "1 Year";
            } else if (warrantyMonths == 24) {
                warranty = "2 Years";
            } else if (warrantyMonths == 36) {
                warranty = "3 Years";
            } else if (warrantyMonths == 48) {
                warranty = "4 Years";
            } else if (warrantyMonths == 60) {
                warranty = "5 Years";
            } else {
                warranty = warrantyMonths + " Months";
            }

        } else {
            warranty = "Not Available";
        }
    }
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Product Details | Digital Warranty</title>

<meta name="viewport"
      content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #f1f8f4;
    font-family: "Segoe UI", Arial, sans-serif;
    color: #263a31;
}

.topbar {
    height: 75px;
    background: #ffffff;
    padding: 0 35px;

    display: flex;
    align-items: center;
    justify-content: space-between;

    border-bottom: 1px solid #dce8e1;
}

.logo {
    color: #315c4a;
    font-size: 21px;
    font-weight: 700;
}

.top-link {
    color: #315c4a;
    text-decoration: none;
    font-weight: 600;
}

.top-link:hover {
    color: #527c67;
}

.container-box {
    max-width: 950px;
    margin: 40px auto;
    padding: 0 20px;
}

.details-card {
    background: #ffffff;
    border-radius: 22px;
    padding: 35px;

    border: 1px solid #dfeae3;

    box-shadow: 0 10px 30px rgba(49,92,74,0.08);
}

.product-header {
    display: flex;
    align-items: center;
    gap: 18px;

    padding-bottom: 25px;
    margin-bottom: 25px;

    border-bottom: 1px solid #e4eee8;
}

.product-icon {
    width: 70px;
    height: 70px;

    border-radius: 17px;

    background: #dceee4;
    color: #315c4a;

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 30px;
}

.product-title {
    color: #315c4a;
    font-size: 25px;
    font-weight: 700;
    margin: 0;
}

.product-subtitle {
    color: #718078;
    margin: 5px 0 0;
}

.info-box {
    background: #f7fbf8;

    border: 1px solid #e1ece5;

    border-radius: 14px;

    padding: 18px;

    height: 100%;
}

.label {
    color: #718078;

    font-size: 11px;

    font-weight: 700;

    text-transform: uppercase;

    margin-bottom: 7px;
}

.value {
    color: #263a31;

    font-size: 15px;

    font-weight: 600;

    word-break: break-word;
}

.price {
    color: #315c4a;

    font-size: 20px;

    font-weight: 700;
}

.warranty-badge {
    display: inline-flex;

    align-items: center;

    gap: 6px;

    background: #dff1e6;

    color: #397257;

    padding: 8px 14px;

    border-radius: 25px;

    font-size: 13px;

    font-weight: 700;
}

.button-area {
    margin-top: 30px;

    padding-top: 22px;

    border-top: 1px solid #e4eee8;

    display: flex;

    gap: 12px;

    flex-wrap: wrap;
}

.edit-btn,
.claim-btn,
.delete-btn,
.back-btn {
    display: inline-flex;

    align-items: center;

    justify-content: center;

    gap: 7px;

    text-decoration: none;

    border-radius: 10px;

    padding: 12px 20px;

    font-weight: 600;

    cursor: pointer;

    position: relative;

    z-index: 10;
}

.edit-btn {
    background: #527c67;
    color: #ffffff;
}

.edit-btn:hover {
    background: #315c4a;
    color: #ffffff;
}

.claim-btn {
    background: #315c4a;
    color: #ffffff;
}

.claim-btn:hover {
    background: #527c67;
    color: #ffffff;
}

.delete-btn {
    background: #f4e1df;
    color: #9b5149;
}

.delete-btn:hover {
    background: #edcfcb;
    color: #843f38;
}

.back-btn {
    background: #e8f0eb;
    color: #315c4a;
}

.back-btn:hover {
    background: #dce8e1;
    color: #315c4a;
}

@media(max-width:600px) {

    .topbar {
        padding: 0 18px;
    }

    .details-card {
        padding: 22px;
    }

    .product-title {
        font-size: 20px;
    }

    .button-area {
        flex-direction: column;
    }

    .edit-btn,
    .claim-btn,
    .delete-btn,
    .back-btn {
        width: 100%;
    }
}

</style>

</head>

<body>


<!-- TOP BAR -->

<div class="topbar">

    <div class="logo">

        <i class="bi bi-shield-check"></i>

        Digital Warranty System

    </div>

    <a href="<%= request.getContextPath() %>/ProductServlet"
       class="top-link">

        <i class="bi bi-arrow-left"></i>

        My Products

    </a>

</div>



<!-- MAIN -->

<div class="container-box">

<div class="details-card">


<!-- HEADER -->

<div class="product-header">

    <div class="product-icon">

        <i class="bi bi-box-seam"></i>

    </div>

    <div>

        <h1 class="product-title">

            <%= brand != null ? brand : "Product" %>
            -
            <%= model != null ? model : "" %>

        </h1>

        <p class="product-subtitle">

            Complete product and warranty information

        </p>

    </div>

</div>



<!-- DETAILS -->

<div class="row g-3">


<!-- BRAND -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Brand
        </div>

        <div class="value">

            <%= brand != null ? brand : "Not Available" %>

        </div>

    </div>

</div>



<!-- MODEL -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Model
        </div>

        <div class="value">

            <%= model != null ? model : "Not Available" %>

        </div>

    </div>

</div>



<!-- SERIAL -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Serial Number
        </div>

        <div class="value">

            <%= serialNumber != null
                ? serialNumber
                : "Not Available" %>

        </div>

    </div>

</div>



<!-- PRODUCT ID -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Product ID
        </div>

        <div class="value">

            #<%= productId != null
                ? productId
                : "N/A" %>

        </div>

    </div>

</div>



<!-- PURCHASE DATE -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Purchase Date
        </div>

        <div class="value">

            <%= purchaseDate != null
                ? purchaseDate
                : "Not Available" %>

        </div>

    </div>

</div>



<!-- SELLER -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Seller / Store
        </div>

        <div class="value">

            <%= seller != null &&
                !seller.trim().isEmpty()
                ? seller
                : "Not Available" %>

        </div>

    </div>

</div>



<!-- PRICE -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Product Price
        </div>

        <div class="price">

            <%
                if (price != null) {
            %>

                ₹ <%= price.setScale(
                    0,
                    java.math.RoundingMode.HALF_UP
                ) %>

            <%
                } else {
            %>

                Not Available

            <%
                }
            %>

        </div>

    </div>

</div>



<!-- WARRANTY -->

<div class="col-md-6">

    <div class="info-box">

        <div class="label">
            Warranty Duration
        </div>

        <span class="warranty-badge">

            <i class="bi bi-shield-check"></i>

            <%= warranty %>

        </span>

    </div>

</div>



<!-- REGISTERED -->

<div class="col-md-12">

    <div class="info-box">

        <div class="label">
            Registered On
        </div>

        <div class="value">

            <%= createdAt != null
                ? createdAt
                : "Not Available" %>

        </div>

    </div>

</div>


</div>



<!-- BUTTONS -->

<div class="button-area">


<!-- EDIT -->

<a class="edit-btn"
   href="<%= request.getContextPath() %>/EditProductServlet?id=<%= productId %>">

    <i class="bi bi-pencil-square"></i>

    Edit Product

</a>



<!-- CLAIM -->

<a class="claim-btn"
   href="<%= request.getContextPath() %>/raiseClaim.jsp?id=<%= productId %>">

    <i class="bi bi-shield-exclamation"></i>

    Raise Warranty Claim

</a>



<!-- DELETE -->

<a class="delete-btn"
   href="<%= request.getContextPath() %>/DeleteProductServlet?id=<%= productId %>"
   onclick="return confirm('Are you sure you want to delete this product?');">

    <i class="bi bi-trash3"></i>

    Delete Product

</a>



<!-- BACK -->

<a class="back-btn"
   href="<%= request.getContextPath() %>/ProductServlet">

    <i class="bi bi-arrow-left"></i>

    Back to My Products

</a>


</div>


</div>

</div>


</body>

</html>