<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
if (session.getAttribute("userId") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Warranty Claims</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>

body {
    margin: 0;
    background: #f4f7fb;
    font-family: Arial, sans-serif;
}

.navbar {
    background: linear-gradient(90deg, #173ea5, #2563eb);
    padding: 15px 25px;
}

.navbar-brand {
    color: white !important;
    font-size: 22px;
    font-weight: bold;
}

.back-btn {
    color: white;
    text-decoration: none;
    font-weight: bold;
}

.container-box {
    max-width: 950px;
    margin: 40px auto;
}

.header-box {
    background: white;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
    margin-bottom: 25px;
}

.header-box h1 {
    color: #173ea5;
    font-weight: bold;
}

.claim-card {
    background: white;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
}

.form-label {
    font-weight: bold;
}

.form-control,
.form-select {
    padding: 12px;
    border-radius: 8px;
}

.submit-btn {
    width: 100%;
    padding: 13px;
    border: none;
    border-radius: 8px;
    background: #2563eb;
    color: white;
    font-size: 17px;
    font-weight: bold;
}

.submit-btn:hover {
    background: #173ea5;
}

.required {
    color: red;
}

.info-box {
    background: #eef4ff;
    border-left: 5px solid #2563eb;
    padding: 15px;
    border-radius: 8px;
    margin-bottom: 25px;
}

</style>

</head>

<body>

<nav class="navbar">

    <div class="container-fluid">

        <span class="navbar-brand">
            🛡️ Digital Warranty System
        </span>

        <a href="dashboard.jsp" class="back-btn">
            ← Dashboard
        </a>

    </div>

</nav>


<div class="container-box">

    <div class="header-box">

        <h1>📋 Warranty Claims</h1>

        <p class="text-muted mb-0">
            Submit and track your product warranty claims.
        </p>

    </div>


    <div class="claim-card">

        <div class="info-box">

            <strong>Warranty Claim</strong><br>

            Enter your product and problem details below.
            Your claim will be submitted for review.

        </div>


        <form action="submitWarrantyClaim" method="post">


            <div class="mb-3">

                <label class="form-label">
                    Product
                    <span class="required">*</span>
                </label>

                <select name="productId"
                        class="form-select"
                        required>

                    <option value="">
                        -- Select Product --
                    </option>

                    <option value="1">
                        My Registered Product
                    </option>

                </select>

            </div>


            <div class="mb-3">

                <label class="form-label">
                    Claim Type
                    <span class="required">*</span>
                </label>

                <select name="claimType"
                        class="form-select"
                        required>

                    <option value="">
                        -- Select Claim Type --
                    </option>

                    <option value="Product Defect">
                        Product Defect
                    </option>

                    <option value="Product Damage">
                        Product Damage
                    </option>

                    <option value="Repair">
                        Repair Required
                    </option>

                    <option value="Replacement">
                        Replacement Required
                    </option>

                </select>

            </div>


            <div class="mb-3">

                <label class="form-label">
                    Problem Description
                    <span class="required">*</span>
                </label>

                <textarea name="description"
                          class="form-control"
                          rows="5"
                          placeholder="Describe the problem with your product..."
                          required></textarea>

            </div>


            <div class="mb-3">

                <label class="form-label">
                    Preferred Date
                </label>

                <input type="date"
                       name="preferredDate"
                       class="form-control">

            </div>


            <div class="mb-4">

                <label class="form-label">
                    Additional Information
                </label>

                <textarea name="additionalInfo"
                          class="form-control"
                          rows="3"
                          placeholder="Any additional information..."></textarea>

            </div>


            <button type="submit"
                    class="submit-btn">

                Submit Warranty Claim

            </button>


        </form>

    </div>

</div>

</body>
</html>