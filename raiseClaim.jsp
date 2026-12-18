<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String productId = request.getParameter("id");

    if (productId == null || productId.trim().isEmpty()) {
        response.sendRedirect("ProductServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Raise Warranty Claim</title>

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

.back-link {
    color: #315c4a;
    text-decoration: none;
    font-weight: 600;
}

.container-box {
    max-width: 700px;
    margin: 45px auto;
    padding: 0 20px;
}

.card-box {
    background: white;
    border-radius: 22px;
    padding: 35px;

    border: 1px solid #dfeae3;

    box-shadow: 0 10px 30px rgba(49,92,74,0.08);
}

.title-area {
    text-align: center;
    margin-bottom: 30px;
}

.claim-icon {
    width: 70px;
    height: 70px;

    margin: 0 auto 15px;

    border-radius: 18px;

    background: #dceee4;
    color: #315c4a;

    display: flex;
    align-items: center;
    justify-content: center;

    font-size: 32px;
}

h1 {
    color: #315c4a;
    font-size: 26px;
    font-weight: 700;
}

.subtitle {
    color: #718078;
}

.form-label {
    color: #315c4a;
    font-weight: 600;
}

.form-control,
.form-select {
    border: 1px solid #d5e3db;
    border-radius: 10px;
    padding: 12px;
}

.form-control:focus,
.form-select:focus {
    border-color: #527c67;
    box-shadow: 0 0 0 0.2rem rgba(82,124,103,.15);
}

.submit-btn {
    background: #315c4a;
    color: white;

    border: none;

    border-radius: 10px;

    padding: 13px 25px;

    font-weight: 600;

    width: 100%;
}

.submit-btn:hover {
    background: #527c67;
}

.cancel-btn {
    display: block;

    text-align: center;

    margin-top: 12px;

    padding: 12px;

    border-radius: 10px;

    background: #e8f0eb;

    color: #315c4a;

    text-decoration: none;

    font-weight: 600;
}

.cancel-btn:hover {
    background: #dce8e1;
    color: #315c4a;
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

    <a class="back-link"
       href="<%= request.getContextPath() %>/ProductDetailsServlet?id=<%= productId %>">

        <i class="bi bi-arrow-left"></i>

        Product Details

    </a>

</div>



<!-- FORM -->

<div class="container-box">

<div class="card-box">


<div class="title-area">

    <div class="claim-icon">

        <i class="bi bi-shield-exclamation"></i>

    </div>

    <h1>Raise Warranty Claim</h1>

    <div class="subtitle">

        Submit a warranty claim for your registered product.

    </div>

</div>



<form action="<%= request.getContextPath() %>/ClaimServlet"
      method="post">


<!-- PRODUCT ID -->

<div class="mb-3">

    <label class="form-label">
        Product ID
    </label>

    <input type="text"
           class="form-control"
           name="productId"
           value="<%= productId %>"
           readonly>

</div>



<!-- CLAIM DESCRIPTION -->

<div class="mb-3">

    <label class="form-label">
        Claim Description
    </label>

    <textarea class="form-control"
              name="claimDescription"
              rows="5"
              placeholder="Describe the problem with your product..."
              required></textarea>

</div>



<!-- SUBMIT -->

<button type="submit"
        class="submit-btn">

    <i class="bi bi-send"></i>

    Submit Warranty Claim

</button>



<!-- CANCEL -->

<a href="<%= request.getContextPath() %>/ProductDetailsServlet?id=<%= productId %>"
   class="cancel-btn">

    Cancel

</a>


</form>


</div>

</div>


</body>

</html>