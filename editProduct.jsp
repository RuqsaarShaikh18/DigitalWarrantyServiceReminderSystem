<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer productId =
        (Integer) request.getAttribute("productId");

    String brand =
        (String) request.getAttribute("brand");

    String model =
        (String) request.getAttribute("model");

    String serialNumber =
        (String) request.getAttribute("serialNumber");

    java.sql.Date purchaseDate =
        (java.sql.Date) request.getAttribute("purchaseDate");

    String seller =
        (String) request.getAttribute("seller");

    java.math.BigDecimal price =
        (java.math.BigDecimal) request.getAttribute("price");

    Integer warrantyMonths =
        (Integer) request.getAttribute("warrantyMonths");

    if (warrantyMonths == null) {
        warrantyMonths = 12;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Product | Digital Warranty</title>

<meta name="viewport"
      content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body {
    margin: 0;
    background: #f1f8f4;
    font-family: "Segoe UI", Arial, sans-serif;
    color: #263a31;
}

.topbar {
    height: 75px;
    background: white;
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
    max-width: 850px;
    margin: 40px auto;
    padding: 0 20px;
}

.form-card {
    background: white;
    border-radius: 22px;
    padding: 35px;

    border: 1px solid #dfeae3;

    box-shadow:
        0 10px 30px rgba(49,92,74,0.08);
}

.header {
    display: flex;
    align-items: center;
    gap: 16px;

    padding-bottom: 25px;
    margin-bottom: 25px;

    border-bottom: 1px solid #e4eee8;
}

.icon-box {
    width: 60px;
    height: 60px;

    background: #dceee4;
    color: #315c4a;

    border-radius: 15px;

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 27px;
}

h1 {
    margin: 0;
    color: #315c4a;
    font-size: 25px;
    font-weight: 700;
}

.subtitle {
    margin: 5px 0 0;
    color: #718078;
}

.form-label {
    color: #52665d;
    font-size: 13px;
    font-weight: 700;
}

.form-control,
.form-select {
    border: 1px solid #d5e3da;
    border-radius: 10px;
    padding: 11px 13px;
}

.form-control:focus,
.form-select:focus {
    border-color: #527c67;
    box-shadow: 0 0 0 3px rgba(82,124,103,0.12);
}

.required {
    color: #b85c52;
}

.button-area {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;

    margin-top: 30px;
    padding-top: 25px;

    border-top: 1px solid #e4eee8;
}

.save-btn {
    background: #527c67;
    color: white;

    border: none;
    border-radius: 10px;

    padding: 12px 22px;

    font-weight: 600;
}

.save-btn:hover {
    background: #315c4a;
}

.cancel-btn {
    background: #e8f0eb;
    color: #315c4a;

    text-decoration: none;

    border-radius: 10px;

    padding: 12px 22px;

    font-weight: 600;
}

.cancel-btn:hover {
    background: #dce8e1;
    color: #315c4a;
}

@media(max-width:600px) {

    .topbar {
        padding: 0 18px;
    }

    .form-card {
        padding: 22px;
    }

    .button-area {
        flex-direction: column;
    }

    .save-btn,
    .cancel-btn {
        text-align: center;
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



<!-- FORM -->

<div class="container-box">

<div class="form-card">


<div class="header">

    <div class="icon-box">

        <i class="bi bi-pencil-square"></i>

    </div>

    <div>

        <h1>Edit Product</h1>

        <p class="subtitle">
            Update your registered product information
        </p>

    </div>

</div>



<form action="<%= request.getContextPath() %>/EditProductServlet"
      method="post">


<!-- PRODUCT ID -->

<input type="hidden"
       name="productId"
       value="<%= productId %>">



<div class="row g-4">


<!-- BRAND -->

<div class="col-md-6">

    <label class="form-label">

        Brand <span class="required">*</span>

    </label>

    <input type="text"
           name="brand"
           class="form-control"
           value="<%= brand != null ? brand : "" %>"
           required>

</div>



<!-- MODEL -->

<div class="col-md-6">

    <label class="form-label">

        Model <span class="required">*</span>

    </label>

    <input type="text"
           name="model"
           class="form-control"
           value="<%= model != null ? model : "" %>"
           required>

</div>



<!-- SERIAL NUMBER -->

<div class="col-md-6">

    <label class="form-label">

        Serial Number <span class="required">*</span>

    </label>

    <input type="text"
           name="serialNumber"
           class="form-control"
           value="<%= serialNumber != null ? serialNumber : "" %>"
           required>

</div>



<!-- PURCHASE DATE -->

<div class="col-md-6">

    <label class="form-label">

        Purchase Date <span class="required">*</span>

    </label>

    <input type="date"
           name="purchaseDate"
           class="form-control"
           value="<%= purchaseDate != null ? purchaseDate : "" %>"
           required>

</div>



<!-- SELLER -->

<div class="col-md-6">

    <label class="form-label">

        Seller / Store

    </label>

    <input type="text"
           name="seller"
           class="form-control"
           value="<%= seller != null ? seller : "" %>">

</div>



<!-- PRICE -->

<div class="col-md-6">

    <label class="form-label">

        Price

    </label>

    <input type="number"
           name="price"
           class="form-control"
           step="0.01"
           min="0"
           value="<%= price != null ? price : "" %>">

</div>



<!-- WARRANTY -->

<div class="col-md-6">

    <label class="form-label">

        Warranty Duration <span class="required">*</span>

    </label>

    <select name="warrantyMonths"
            class="form-select"
            required>

        <option value="6"
            <%= warrantyMonths == 6 ? "selected" : "" %>>
            6 Months
        </option>

        <option value="12"
            <%= warrantyMonths == 12 ? "selected" : "" %>>
            1 Year
        </option>

        <option value="24"
            <%= warrantyMonths == 24 ? "selected" : "" %>>
            2 Years
        </option>

        <option value="36"
            <%= warrantyMonths == 36 ? "selected" : "" %>>
            3 Years
        </option>

        <option value="48"
            <%= warrantyMonths == 48 ? "selected" : "" %>>
            4 Years
        </option>

        <option value="60"
            <%= warrantyMonths == 60 ? "selected" : "" %>>
            5 Years
        </option>

    </select>

</div>


</div>



<!-- BUTTONS -->

<div class="button-area">

    <button type="submit"
            class="save-btn">

        <i class="bi bi-check-circle"></i>

        Save Changes

    </button>


    <a href="<%= request.getContextPath() %>/ProductDetailsServlet?id=<%= productId %>"
       class="cancel-btn">

        <i class="bi bi-x-circle"></i>

        Cancel

    </a>

</div>


</form>


</div>

</div>


</body>

</html>