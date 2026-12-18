<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login - Digital Warranty System</title>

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
    min-height: 100vh;
    font-family: "Segoe UI", Arial, sans-serif;
    background: #eaf6ff;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #334155;
}

/* Background */

.background-shape {
    position: fixed;
    width: 100%;
    height: 100%;
    overflow: hidden;
    z-index: -1;
}

.circle-one {
    position: absolute;
    width: 330px;
    height: 330px;
    background: #d5efff;
    border-radius: 50%;
    top: -100px;
    left: -90px;
}

.circle-two {
    position: absolute;
    width: 400px;
    height: 400px;
    background: #dff4ff;
    border-radius: 50%;
    right: -150px;
    bottom: -150px;
}

/* Main Card */

.login-container {
    width: 920px;
    max-width: 94%;
    min-height: 560px;
    background: white;
    border-radius: 24px;
    box-shadow: 0 15px 45px rgba(72, 142, 180, 0.15);
    overflow: hidden;
    display: flex;
}

/* Left */

.left-section {
    width: 46%;
    background: linear-gradient(145deg, #bfe7fa, #dff4ff);
    padding: 50px 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    position: relative;
}

.left-section h1 {
    font-size: 32px;
    font-weight: 700;
    color: #185a7d;
    margin-bottom: 12px;
}

.left-section p {
    color: #52758a;
    line-height: 1.7;
    font-size: 14px;
}

.shield {
    width: 82px;
    height: 82px;
    background: rgba(255,255,255,.72);
    border-radius: 22px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 25px;
    color: #3d91bd;
    font-size: 42px;
    box-shadow: 0 8px 20px rgba(72,142,180,.12);
}

.feature {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-top: 18px;
    color: #426c81;
    font-size: 13px;
}

.feature i {
    color: #3b9bc9;
    font-size: 18px;
}

/* Right */

.right-section {
    width: 54%;
    padding: 50px 55px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.login-title {
    color: #214b63;
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 6px;
}

.login-subtitle {
    color: #8a9eaa;
    font-size: 13px;
    margin-bottom: 30px;
}

/* Form */

.form-label {
    font-size: 13px;
    font-weight: 600;
    color: #526b78;
    margin-bottom: 7px;
}

.input-group {
    margin-bottom: 20px;
}

.input-group-text {
    background: #f0f9ff;
    border: 1px solid #d6edf9;
    color: #5b9bc0;
    border-radius: 10px 0 0 10px;
}

.form-control {
    height: 48px;
    border: 1px solid #d6edf9;
    border-radius: 0 10px 10px 0;
    font-size: 14px;
    color: #334155;
    box-shadow: none !important;
}

.form-control:focus {
    border-color: #8acbea;
}

.form-control::placeholder {
    color: #aab8c0;
}

/* Login Button */

.login-btn {
    width: 100%;
    height: 49px;
    border: none;
    border-radius: 11px;
    background: #75bfe2;
    color: white;
    font-weight: 600;
    font-size: 14px;
    transition: .2s;
    box-shadow: 0 7px 18px rgba(92,170,207,.22);
}

.login-btn:hover {
    background: #5eafd5;
    transform: translateY(-1px);
}

/* Register */

.register-box {
    text-align: center;
    margin-top: 25px;
    font-size: 13px;
    color: #8999a4;
}

.register-box a {
    color: #3c91bd;
    font-weight: 700;
    text-decoration: none;
}

.register-box a:hover {
    text-decoration: underline;
}

/* Error */

.error-box {
    background: #fff1f2;
    border: 1px solid #fecdd3;
    color: #be123c;
    padding: 11px 13px;
    border-radius: 9px;
    font-size: 13px;
    margin-bottom: 18px;
}

/* Responsive */

@media(max-width: 750px) {

    .login-container {
        flex-direction: column;
    }

    .left-section,
    .right-section {
        width: 100%;
    }

    .left-section {
        padding: 35px;
    }

    .right-section {
        padding: 35px;
    }

}

</style>

</head>

<body>

<div class="background-shape">
    <div class="circle-one"></div>
    <div class="circle-two"></div>
</div>


<div class="login-container">

    <!-- LEFT SIDE -->

    <div class="left-section">

        <div class="shield">
            <i class="bi bi-shield-check"></i>
        </div>

        <h1>Digital Warranty</h1>

        <p>
            Manage your products, warranties, service requests
            and warranty claims easily from one secure platform.
        </p>

        <div class="feature">
            <i class="bi bi-check-circle-fill"></i>
            Secure Warranty Management
        </div>

        <div class="feature">
            <i class="bi bi-check-circle-fill"></i>
            Easy Product Registration
        </div>

        <div class="feature">
            <i class="bi bi-check-circle-fill"></i>
            Track Service & Claims
        </div>

    </div>


    <!-- RIGHT SIDE -->

    <div class="right-section">

        <div class="login-title">
            Welcome Back
        </div>

        <div class="login-subtitle">
            Sign in to your warranty account
        </div>


        <% 
            String error = request.getParameter("error");

            if (error != null && !error.trim().isEmpty()) {
        %>

            <div class="error-box">
                <i class="bi bi-exclamation-circle me-2"></i>
                <%= error %>
            </div>

        <%
            }
        %>


        <form action="${pageContext.request.contextPath}/login"
              method="post">


            <label class="form-label">
                Username
            </label>

            <div class="input-group">

                <span class="input-group-text">
                    <i class="bi bi-person"></i>
                </span>

                <input type="text"
                       name="username"
                       class="form-control"
                       placeholder="Enter your username"
                       required>

            </div>


            <label class="form-label">
                Password
            </label>

            <div class="input-group">

                <span class="input-group-text">
                    <i class="bi bi-lock"></i>
                </span>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter your password"
                       required>

            </div>


            <button type="submit" class="login-btn">

                <i class="bi bi-box-arrow-in-right me-2"></i>

                Sign In

            </button>

        </form>


        <div class="register-box">

            Don't have an account?

            <a href="register.jsp">
                Create Account
            </a>

        </div>

    </div>

</div>

</body>
</html>