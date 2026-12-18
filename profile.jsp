<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>My Profile | Digital Warranty System</title>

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
    background: white;
    height: 75px;
    padding: 0 30px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 1px solid #dce8e1;
}

.title {
    color: #315c4a;
    font-weight: 700;
    font-size: 21px;
}

.back {
    color: #315c4a;
    text-decoration: none;
    font-weight: 600;
}

.container-box {
    max-width: 900px;
    margin: 35px auto;
    padding: 0 20px;
}

.profile-card {
    background: white;
    border-radius: 20px;
    padding: 35px;
    box-shadow: 0 8px 30px rgba(49,92,74,0.08);
    border: 1px solid #dfebe4;
}

.profile-header {
    text-align: center;
    margin-bottom: 30px;
}

.profile-icon {
    width: 80px;
    height: 80px;
    margin: auto;
    border-radius: 50%;
    background: #dceee4;
    color: #315c4a;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 35px;
}

.profile-header h2 {
    margin-top: 15px;
    color: #315c4a;
    font-weight: 700;
}

.info-box {
    background: #f7fbf8;
    border: 1px solid #e0ebe4;
    border-radius: 12px;
    padding: 16px;
    height: 100%;
}

.info-label {
    color: #718078;
    font-size: 12px;
    margin-bottom: 5px;
}

.info-value {
    color: #263a31;
    font-size: 15px;
    font-weight: 600;
}

.status {
    color: #3d795d;
}

</style>

</head>

<body>


<div class="topbar">

    <div class="title">
        <i class="bi bi-person-circle"></i>
        My Profile
    </div>

    <a href="dashboard.jsp"
       class="back">

        <i class="bi bi-arrow-left"></i>
        Dashboard

    </a>

</div>


<div class="container-box">

<div class="profile-card">


<div class="profile-header">

    <div class="profile-icon">
        <i class="bi bi-person-fill"></i>
    </div>

    <h2>
        <%= request.getAttribute("fullName") %>
    </h2>

    <p class="text-muted">
        Customer Account
    </p>

</div>


<div class="row g-3">


<div class="col-md-6">

<div class="info-box">

<div class="info-label">
    FULL NAME
</div>

<div class="info-value">
    <%= request.getAttribute("fullName") %>
</div>

</div>

</div>


<div class="col-md-6">

<div class="info-box">

<div class="info-label">
    USERNAME
</div>

<div class="info-value">
    <%= request.getAttribute("username") %>
</div>

</div>

</div>


<div class="col-md-6">

<div class="info-box">

<div class="info-label">
    EMAIL
</div>

<div class="info-value">
    <%= request.getAttribute("email") %>
</div>

</div>

</div>


<div class="col-md-6">

<div class="info-box">

<div class="info-label">
    MOBILE NUMBER
</div>

<div class="info-value">
    <%= request.getAttribute("mobile") %>
</div>

</div>

</div>


<div class="col-md-6">

<div class="info-box">

<div class="info-label">
    ACCOUNT ROLE
</div>

<div class="info-value">
    <%= request.getAttribute("role") %>
</div>

</div>

</div>


<div class="col-md-6">

<div class="info-box">

<div class="info-label">
    ACCOUNT STATUS
</div>

<div class="info-value status">

    <i class="bi bi-check-circle-fill"></i>

    <%= request.getAttribute("status") %>

</div>

</div>

</div>


<div class="col-12">

<div class="info-box">

<div class="info-label">
    ADDRESS
</div>

<div class="info-value">
    <%= request.getAttribute("address") %>
</div>

</div>

</div>


</div>


</div>

</div>

</body>
</html>